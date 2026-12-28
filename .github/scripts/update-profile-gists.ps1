param(
    [Parameter(Mandatory)][string] $Snapshot,
    [string] $StatsId,
    [string] $RhythmId
)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$OutputEncoding = [Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = $OutputEncoding
$data = Get-Content -LiteralPath $Snapshot -Raw -Encoding utf8 | ConvertFrom-Json
$culture = [Globalization.CultureInfo]::InvariantCulture

$statsContent = @(
    ('{0,-20}{1,8:N0}' -f 'Stars received', $data.stars)
    ('{0,-20}{1,8:N0}' -f 'Commits', $data.activity.commits)
    ('{0,-20}{1,8:N0}' -f 'Pull requests', $data.activity.prs)
    ('{0,-20}{1,8:N0}' -f 'Issues', $data.activity.issues)
    ('{0,-20}{1,8:N0}' -f 'Contributed to', $data.contributedRepos)
) -join "`n"
$rhythmContent = @(foreach ($label in @('Morning', 'Daytime', 'Evening', 'Night')) {
    $count = [int]$data.hourly.$label
    $share = if ($data.hourlyTotal) { $count / $data.hourlyTotal } else { 0 }
    $filled = [int][Math]::Round(14 * $share)
    $bar = ('█' * $filled) + ('░' * (14 - $filled))
    $percentage = $share.ToString('P1', $culture).Replace(' ', '')
    '{0,-7} {1,4} {2} {3,6}' -f $label, $count, $bar, $percentage
}) -join "`n"
$cards = @(
    @{
        Name = 'K4RF GitHub Stats'
        Description = 'Public GitHub activity over the last 365 days. Stars are the current total on public repositories owned by K4RF.'
        Content = "$statsContent`n"
        Id = $StatsId
    }
    @{
        Name = 'K4RF Commit Rhythm'
        Description = 'Commit author times on the default branches of public repositories owned by K4RF, over the last 365 days in UTC+09:00.'
        Content = "$rhythmContent`n"
        Id = $RhythmId
    }
)
if ($StatsId -notmatch '^[0-9a-f]{32}$' -or $RhythmId -notmatch '^[0-9a-f]{32}$' -or $StatsId -eq $RhythmId) {
    throw 'Two distinct Gist IDs are required.'
}

foreach ($card in $cards) {
    $files = @{}
    $files[$card.Name] = @{ content = $card.Content }
    $gist = gh api "gists/$($card.Id)" | ConvertFrom-Json
    if ($gist.owner.login -ne 'K4RF' -or !$gist.public -or @($gist.files.PSObject.Properties).Count -ne 1) {
        throw "Unexpected Gist owner, visibility, or file count for $($card.Name)."
    }
    $current = $gist.files.PSObject.Properties[$card.Name]
    if (!$current) { throw "Expected file missing from $($card.Name)." }
    if ($current.Value.content -cne $card.Content -or $gist.description -cne $card.Description) {
        @{ description = $card.Description; files = $files } |
            ConvertTo-Json -Depth 5 -Compress |
            gh api --method PATCH "gists/$($card.Id)" --input - --silent
        $gist = gh api "gists/$($card.Id)" | ConvertFrom-Json
        if ($gist.files.PSObject.Properties[$card.Name].Value.content -cne $card.Content) {
            throw "Updated Gist was not verified for $($card.Name)."
        }
    }
    [pscustomobject]@{ Name = $card.Name; Id = $gist.id; Url = $gist.html_url }
}
