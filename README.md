<!-- GitHub profile README for @K4RF -->
<div align="center">

<img src="./assets/profile/banner.png" alt="Kaarf (K4RF) — Backend Developer. Java, Spring Boot, and infrastructure." width="860">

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

<img src="./assets/profile/github-activity.png" width="405" alt="Public GitHub activity: 1,033 commits (69.8%), 227 pull requests (15.3%), 220 issues (14.9%), and 0 code reviews across 5 repositories.">
<img src="./assets/profile/commit-timing.png" width="405" alt="Commit timing in UTC+09:00: morning 58 (5.5%), daytime 170 (16.0%), evening 507 (47.8%), and night 325 (30.7%).">

</div>

<sub>Snapshot: Dec 29, 2025 – Dec 29, 2026. Activity uses GitHub contribution records for public repositories. Commit timing uses unique commits authored by K4RF on the default branches of K4RF's public repositories. Morning 06:00–11:59 · Daytime 12:00–17:59 · Evening 18:00–23:59 · Night 00:00–05:59 (UTC+09:00).</sub>
