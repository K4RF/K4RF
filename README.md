<div align="center">

# Kaarf · K4RF

**バックエンド開発 | Backend Development**

Java・Spring Boot を使い、データの整合性と運用を意識した API を開発しています。

[ポートフォリオ](https://reservation-platform-portfolio.web.app/) · [Reservation Platform](https://github.com/K4RF/reservation-platform)

</div>

## Projects

### Reservation Platform · 個人開発

同時予約が発生しても、客室在庫と予約データの整合性を保つ宿泊予約システムです。

- **予約の整合性** — Redisson のロック、JPA の楽観ロック、リクエストの冪等性で重複予約を防止
- **イベント処理** — Transactional Outbox と Kafka で予約イベントを配信し、コンシューマー側で重複処理を防止
- **検証と運用** — GitHub Actions で CI を構成。k6 で負荷を検証し、Prometheus と Grafana でメトリクスを可視化

[![Backend CI](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/backend-ci.yml)
[![Portfolio CI](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml/badge.svg)](https://github.com/K4RF/reservation-platform/actions/workflows/portfolio-ci.yml)
[![Release v1.0.0](https://img.shields.io/badge/release-v1.0.0-2563EB?style=flat-square)](https://github.com/K4RF/reservation-platform/releases/tag/v1.0.0)

[設計・実装](https://github.com/K4RF/reservation-platform#readme) · [公開ポートフォリオ（静的デモ）](https://reservation-platform-portfolio.web.app/)

### 方言翻訳サービス · 卒業制作（チーム開発）

- **バックエンド** — 会員認証、管理者機能、方言クイズ API を担当。翻訳へのフィードバックを FastAPI の再学習 API に連携
- **サーバー** — 大学の学科サーバーの初期設定、CI、デプロイ環境の整備を担当。GitHub Actions から SSH 経由で Gradle ビルドと Podman コンテナの再起動を自動化

## Tech Stack

![Java](https://img.shields.io/badge/Java-215387?style=flat-square)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-39742E?style=flat-square&logo=springboot&logoColor=white)
![Spring Security](https://img.shields.io/badge/Spring_Security-39742E?style=flat-square&logo=springsecurity&logoColor=white)
![JPA](https://img.shields.io/badge/JPA-59666C?style=flat-square)
![MySQL](https://img.shields.io/badge/MySQL-315C91?style=flat-square&logo=mysql&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-A52625?style=flat-square&logo=redis&logoColor=white)
![Apache Kafka](https://img.shields.io/badge/Apache_Kafka-231F20?style=flat-square&logo=apachekafka&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-1767AA?style=flat-square&logo=docker&logoColor=white)
![Podman](https://img.shields.io/badge/Podman-6C3FB3?style=flat-square&logo=podman&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-185EA9?style=flat-square&logo=githubactions&logoColor=white)

## In English

I build backend APIs with Java and Spring Boot. My main project, Reservation Platform, demonstrates concurrency control, event-driven processing, and observability. For my capstone project, I implemented backend features and set up the university department server and its deployment workflow.
