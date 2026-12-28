<!-- GitHub profile README for @K4RF -->
<div align="center">

<img src="https://capsule-render.vercel.app/api?type=soft&amp;color=0:0E1B30,100:245D74&amp;height=240&amp;section=header&amp;text=Kaarf&amp;fontSize=72&amp;fontColor=F5F9FF&amp;fontAlignY=38&amp;desc=Backend%20Developer%20%C2%B7%20K4RF&amp;descAlignY=68&amp;descSize=23" alt="Kaarf (K4RF) — Backend Developer" width="860">

[![Portfolio](https://img.shields.io/badge/Explore_Portfolio-1D4ED8?style=for-the-badge&logo=googlechrome&logoColor=white)](https://reservation-platform-portfolio.web.app/)
[![Featured Project](https://img.shields.io/badge/Reservation_Platform-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/K4RF/reservation-platform)

</div>

I build backend APIs with **Java and Spring Boot**. My recent work has focused on keeping bookings consistent when requests arrive at the same time and making failures easier to reproduce and diagnose.

## Projects

### [Reservation Platform](https://github.com/K4RF/reservation-platform)

I built this to explore what happens when two people try to book the same room. It covers booking, changes, cancellations, and inventory management.

- **Booking consistency** — Redisson locks and JPA optimistic locking protect inventory. Idempotency keys let clients retry a request safely.
- **Event delivery** — A transactional outbox publishes booking events to Kafka. Consumers handle retries and duplicate delivery.
- **Verification** — I exercised concurrent bookings with k6 and used Prometheus and Grafana to track system behavior.

[Static demo](https://reservation-platform-portfolio.web.app/) · [v1.0.0 release](https://github.com/K4RF/reservation-platform/releases/tag/v1.0.0)

[![Backend CI](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml)
[![Portfolio CI](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml)

### Korean Dialect Translator

For my team capstone at Gachon University, I built account and admin APIs, a dialect quiz, and the API that sends approved translation feedback to a FastAPI retraining service. I also handled most of the department server setup, including CI and the deployment workflow. A push to the server branch triggers a Gradle build over SSH and a Podman restart.

## Tech stack

![Java, Spring, MySQL, Redis, Kafka, Docker, GitHub Actions, Prometheus, and Grafana](https://skillicons.dev/icons?i=java,spring,mysql,redis,kafka,docker,githubactions,prometheus,grafana&perline=9&theme=dark)

## GitHub activity

<div align="center">

<img src="https://github-profile-summary-cards.vercel.app/api/cards/stats?username=K4RF&amp;theme=github_dark" alt="K4RF GitHub statistics" width="405">
<img src="https://github-profile-summary-cards.vercel.app/api/cards/productive-time?username=K4RF&amp;theme=github_dark&amp;utcOffset=9" alt="K4RF hourly commit activity in UTC+09:00" width="405">

</div>
