# Timecraft

**Timecraft（タイムクラフト）** は、チームや個人の作業時間を記録・管理し、  
プロジェクトの工数を可視化するための工数管理システムです。

作業カテゴリ、タスク、稼働時間の記録、およびレポート生成を行うための  
Web アプリケーションとして開発されています。

## 📦 技術スタック

### バックエンド
- Spring Boot 3.5.x
- Spring Web
- Spring Security
- Spring Data JPA
- Spring Validation
- Spring Boot Actuator
- Spring Modulith
- Jakarta Bean Validation

### インフラ
- PostgreSQL
- Flyway
- Docker Compose
- DevContainer

### テスト
- JUnit 5
- Testcontainers

## 🚀 セットアップ手順

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd timecraft
```

### 2. DevContainer で開く

VS Code で本リポジトリを開き、
「Reopen in Container」 を実行してください。

開発に必要な環境（JDK・Docker CLI など）が自動で構築され、
ローカル環境に依存せず開発が可能になります。

### 3. データベースの起動

```bash
docker compose up -d
```

#### DB構成

| ユーザー名     | 役割                     |
|----------------|---------------------------|
| `flyway_user`  | マイグレーション（DDL）   |
| `app_user`     | アプリケーション（DML）   |

- 使用スキーマ：`app`
- Flyway によりスキーマを管理
- アプリケーションは app_user 経由でアクセス

### 4. アプリケーションの起動

```bash
./gradlew bootRun
```

デフォルトの起動ポート：
```
http://localhost:8080
```

### 5. テスト実行

Testcontainers により、テスト専用の PostgreSQL コンテナが起動します。

```bash
./gradlew test
```

## 📄 ライセンス

MIT License
