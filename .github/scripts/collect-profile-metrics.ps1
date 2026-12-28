param([string] $SnapshotPath = 'work/profile-metrics/snapshot.json')

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$end = [DateTimeOffset]::Now.ToOffset([TimeSpan]::FromHours(9))
$start = $end.AddDays(-365)
$since = $start.UtcDateTime.ToString('yyyy-MM-ddTHH:mm:ssZ')
$until = $end.UtcDateTime.ToString('yyyy-MM-ddTHH:mm:ssZ')
$query = @'
query($from: DateTime!, $to: DateTime!) {
  user(login: "K4RF") {
    contributionsCollection(from: $from, to: $to) {
      commits: commitContributionsByRepository(maxRepositories: 100) {
        repository { nameWithOwner visibility }
        contributions(first: 100) { totalCount nodes { commitCount } pageInfo { hasNextPage } }
      }
      prs: pullRequestContributionsByRepository(maxRepositories: 100) {
        repository { nameWithOwner visibility }
        contributions { totalCount }
      }
      issues: issueContributionsByRepository(maxRepositories: 100) {
        repository { nameWithOwner visibility }
        contributions { totalCount }
      }
      reviews: pullRequestReviewContributionsByRepository(maxRepositories: 100) {
        repository { nameWithOwner visibility }
        contributions { totalCount }
      }
    }
  }
}
'@
$collection = (gh api graphql -f "query=$query" -f "from=$since" -f "to=$until" | ConvertFrom-Json).data.user.contributionsCollection
if (!$collection) { throw 'Could not read contribution activity.' }
$totals = [ordered]@{}
$activityRepositories = @()
foreach ($kind in @('commits', 'prs', 'issues', 'reviews')) {
    $publicEntries = @($collection.$kind | Where-Object { $_.repository.visibility -eq 'PUBLIC' })
    $totals[$kind] = [int](($publicEntries | ForEach-Object { $_.contributions.totalCount } | Measure-Object -Sum).Sum)
    $activityRepositories += @($publicEntries | ForEach-Object { $_.repository.nameWithOwner })
}
foreach ($entry in $collection.commits | Where-Object { $_.repository.visibility -eq 'PUBLIC' -and !$_.contributions.pageInfo.hasNextPage }) {
    $byDay = ($entry.contributions.nodes | Measure-Object -Property commitCount -Sum).Sum
    if ($entry.contributions.totalCount -ne $byDay) { throw 'Commit contribution totals did not match daily counts.' }
}
$pages = gh api --paginate --slurp 'users/K4RF/repos?per_page=100&type=owner' | ConvertFrom-Json -NoEnumerate
$repositories = @($pages | ForEach-Object { $_ } | ForEach-Object { $_ } | Where-Object { $_.visibility -eq 'public' })
if (!$repositories.Count) { throw 'Could not find public repositories.' }
$commitDates = @{}
foreach ($repo in $repositories) {
    $name = $repo.full_name
    $ref = [Uri]::EscapeDataString($repo.default_branch)
    $rows = gh api --paginate "repos/$name/commits?sha=$ref&author=K4RF&since=$since&until=$until&per_page=100" --jq '.[] | [.sha,.commit.author.date] | @tsv'
    foreach ($row in $rows) {
        $pair = $row -split "`t"
        $date = [DateTimeOffset]::Parse($pair[1]).ToOffset([TimeSpan]::FromHours(9))
        if ($date -ge $start -and $date -le $end) { $commitDates[$pair[0]] = $date }
    }
}
$hours = [ordered]@{ Morning = 0; Daytime = 0; Evening = 0; Night = 0 }
foreach ($date in $commitDates.Values) {
    $bucket = switch ($date.Hour) {
        { $_ -ge 6 -and $_ -lt 12 } { 'Morning'; break }
        { $_ -ge 12 -and $_ -lt 18 } { 'Daytime'; break }
        { $_ -ge 18 } { 'Evening'; break }
        default { 'Night' }
    }
    $hours[$bucket]++
}
[ordered]@{
    start = $start.ToString('yyyy-MM-dd')
    end = $end.ToString('yyyy-MM-dd')
    activity = $totals
    contributedRepos = @($activityRepositories | Sort-Object -Unique).Count
    stars = ($repositories | Measure-Object stargazers_count -Sum).Sum
    publicRepoCount = $repositories.Count
    hourly = $hours
    hourlyTotal = $commitDates.Count
} | ConvertTo-Json -Depth 10 | Tee-Object -FilePath $SnapshotPath
