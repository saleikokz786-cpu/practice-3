#!/usr/bin/env bash
# Тест: приложение живо, БД подключена, данные в БД == данные в веб-интерфейсе
set -euo pipefail
source .env
BASE="http://localhost:${APP_PORT}"

echo "1. Health"; curl -fsS "$BASE/health"; echo
echo "2. Подключение к БД через приложение"; curl -fsS "$BASE/api/data" >/dev/null && echo OK

echo "3. Сравнение БД и веб-интерфейса"
DB_COUNT=$(docker compose exec -T db psql -U "$DB_USER" -d "$DB_NAME" -tAc "SELECT COUNT(*) FROM items")
WEB_COUNT=$(curl -fsS "$BASE/api/items/count")
HTML_COUNT=$(curl -fsS "$BASE/" | grep -oP "id='count'>\K[0-9]+")
echo "DB=$DB_COUNT API=$WEB_COUNT HTML=$HTML_COUNT"
[ "$DB_COUNT" = "$WEB_COUNT" ] && [ "$DB_COUNT" = "$HTML_COUNT" ] || { echo "MISMATCH"; exit 1; }

cat > test-report.md <<R
# Deployment Test Report
- Date: $(date -u)
- Application: healthy
- Database: connected
- Data consistency: passed
- Records in DB: $DB_COUNT / API: $WEB_COUNT / HTML: $HTML_COUNT
R
echo "PASSED"
