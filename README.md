<!-- GitHub profile README for @K4RF -->
<div align="center">

<img src="https://capsule-render.vercel.app/api?type=soft&amp;color=0:0E1B30,100:245D74&amp;height=240&amp;section=header&amp;text=Kaarf&amp;fontSize=72&amp;fontColor=F5F9FF&amp;fontAlignY=38&amp;desc=Backend%20Developer%20%C2%B7%20K4RF&amp;descAlignY=68&amp;descSize=23" alt="Kaarf (K4RF) — Backend Developer" width="860">

[![Portfolio](https://img.shields.io/badge/Explore_Portfolio-1D4ED8?style=for-the-badge&logo=googlechrome&logoColor=white)](https://reservation-platform-portfolio.web.app/)
[![Featured Project](https://img.shields.io/badge/Reservation_Platform-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/K4RF/reservation-platform)

</div>

I build backend systems with **Java and Spring Boot**. I'm interested in what happens when requests overlap, events arrive twice, or a service has to recover. That usually leads me to transaction boundaries, idempotency, and the metrics that tell me whether a design holds up.

## Selected work

### Reservation Platform

A personal project about keeping room inventory and reservations consistent under concurrent requests. I used **Redisson locks, JPA optimistic locking, and idempotent requests** for booking, then added a **transactional outbox and Kafka** for events. I validated the system with k6 and used Prometheus and Grafana to observe it.

[Repository](https://github.com/K4RF/reservation-platform) · [Static portfolio demo](https://reservation-platform-portfolio.web.app/) · [v1.0.0 release](https://github.com/K4RF/reservation-platform/releases/tag/v1.0.0)

[![Backend CI](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml)
[![Portfolio CI](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml)

### Korean Dialect Translator

A team capstone at Gachon University. I implemented account and admin APIs, a dialect quiz, and the backend workflow that sends reviewed translation feedback to a FastAPI retraining endpoint. I also handled most of the department server work, including the initial setup, CI configuration, and **GitHub Actions → SSH → Gradle → Podman** deployment workflow.

## Tools I work with

![Java, Spring, MySQL, Redis, Kafka, Docker, GitHub Actions, Prometheus, and Grafana](https://skillicons.dev/icons?i=java,spring,mysql,redis,kafka,docker,githubactions,prometheus,grafana&perline=9&theme=dark)

**Backend** · Java, Spring Boot, Spring Security, JPA  
**Data & messaging** · MySQL, Redis, Kafka  
**Infrastructure & verification** · Docker, Podman, GitHub Actions, Prometheus, Grafana, k6

## GitHub activity

<div align="center">

<img src="https://github-profile-summary-cards.vercel.app/api/cards/stats?username=K4RF&amp;theme=github_dark" alt="K4RF GitHub statistics" width="405">
<img src="https://github-profile-summary-cards.vercel.app/api/cards/productive-time?username=K4RF&amp;theme=github_dark&amp;utcOffset=9" alt="K4RF hourly commit activity in UTC+09:00" width="405">

</div>
