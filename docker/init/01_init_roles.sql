-- ============================================
-- Development-only roles and schema bootstrap
-- NOTE: passwords here are dummy values for local dev.
-- ============================================

-- flyway用(DDL)ユーザー
CREATE ROLE flyway_user WITH LOGIN PASSWORD 'flyway_pass_dev_only';

-- app用(DML)ユーザー
CREATE ROLE app_user WITH LOGIN PASSWORD 'app_pass_dev_only';

-- appスキーマ（flywayが管理）
CREATE SCHEMA IF NOT EXISTS app AUTHORIZATION flyway_user;

-- 権限
GRANT USAGE ON SCHEMA app TO app_user;
GRANT CREATE ON SCHEMA app TO flyway_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA app
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA app
  GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO app_user;
