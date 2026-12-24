# INC-03 · Отчет

TechStore, 1.3 (TS-13), ветка `sprint-03/incident-03`.
Чистая копия: `~/INC-03-trusted`, ID из commit.txt: `7657000793452276ff6f2484ea026ed5d894b29f`.

## 1. HTTP при работающей БД

| Метод и путь | До | После |
|---|---|---|
| GET /api/health | 200 OK (connected) | 200 OK (connected) |
| GET /api/tickets | 200 OK (count=0) | 200 OK (count=0) |
| GET /s3-audit/ | 200 OK (список файлов) | 403 Forbidden |
| GET /s3-audit/sample.txt | 200 OK | 200 OK |

## 2. Независимая диагностика БД

| Этап | Состояние db | Health | Tickets |
|---|---|---|---|
| До, доступна | Up (healthy) | 200 OK (connected) | 200 OK (count=0) |
| До, остановлена | Exited (0) | 200 OK (connected) | 500 Internal Server Error |
| До, восстановлена | Up (healthy) | 200 OK (connected) | 200 OK (count=0) |
| После, доступна | Up (healthy) | 200 OK (connected) | 200 OK (count=0) |
| После, остановлена | Exited (0) | 500 Internal Server Error | 500 Internal Server Error |
| После, восстановлена | Up (healthy) | 200 OK (connected) | 200 OK (count=0) |

## 3. Журнал

Проверял через `docker compose logs nginx`:
- До исправления: в журнале видны `/api/health` и `/api/tickets`, а `/s3-audit/` и `sample.txt` не записывались.
- После исправления: в журнале видны все четыре запроса, включая 403 для `/s3-audit/` и 200 для `sample.txt`.

## 4. Целостность

До исправления:
- локальный `checksums.sha256` показал OK для всех трех файлов;
- эталон из `~/INC-03-trusted/checksums.sha256` показал FAILED для `nginx/default.conf` и `app/server.mjs` (compose.yaml - OK);
- сравнение списков через `diff -u` подтвердило, что локальные хеши этих двух файлов были изменены.

После исправления:
- локальный и эталонный списки показывают OK для всех трех файлов;
- `diff -u` между списками пустой (файлы совпадают).

## 5. Причины, последствия и восстановление

- в `nginx/default.conf` было `autoindex on` (открывался список файлов 200 вместо 403) и `access_log off` (запросы не писались в журнал);
- в `app/server.mjs` не было строки `await pool.query('SELECT 1');` (health отдавал 200 при выключенной БД).

Что сделал для восстановления:
- скопировал чистые `nginx/default.conf`, `app/server.mjs` и `checksums.sha256` из `~/INC-03-trusted`;
- проверил синтаксис через `nginx -t` и `node --check app/server.mjs` (ошибок нет);
- пересобрал контейнер app и перезагрузил nginx.

Итог: `/s3-audit/` возвращает 403, `sample.txt` - 200, оба есть в журнале, при остановленной БД health возвращает 500, хеши совпадают с эталоном.