# Практика 3. GitHub Actions + self-hosted runner + Docker Compose

Workflow: `.github/workflows/ci-deploy.yml` (триггер: push в `main`, вручную).

## Шаги
1. Repo → Settings → Actions → Runners → **New self-hosted runner** (Linux x64). Выполнить на сервере команды со страницы, затем `./run.sh` или `sudo ./svc.sh install && sudo ./svc.sh start`. Статус должен быть **Idle/Online**.
2. Пользователь раннера должен быть в группе docker: `sudo usermod -aG docker $USER`.
3. Settings → Secrets and variables → Actions: `DB_NAME, DB_USER, DB_PASSWORD, APP_PORT (8080), APP_SECRET, API_KEY`.
4. `git push origin main` — пайплайн: .env из секретов → `docker compose up -d` → проверка контейнеров → `scripts/test.sh` (health, БД, сравнение БД/API/HTML) → артефакты.

## Что сдавать (критерии, 10 баллов)
| Критерий | Где |
|---|---|
| Runner Online, `runs-on: self-hosted` (3) | скриншот Runners + workflow |
| `docker compose up -d`, `ps` running (2) | лог шага Deploy |
| Secrets → .env, артефакты (3) | шаг Create .env, `deployment-artifacts` |
| Тесты приложения/БД и сверка данных (2) | `scripts/test.sh`, `test-report.md` |

Примечание: в артефакт кладётся **маскированный** `env.masked`, а не реальный `.env` (секреты в артефактах доступны всем с доступом к репозиторию).
