# S4-01. Резервное копирование
TechStore, 1.3 (TS-13).

## 1. Стенд и контрольная заявка
Службы app, db (healthy) и nginx запущены.
`/api/info`: TechStore, 1.3, TS-13, Магазин №3.
`/api/health`: ok, database connected.

Контрольная заявка в GET /api/tickets и SQL (`public.tickets`) совпадает:
id 1, unit_code TS-13, title Backup test TS-13, status open.

## 2. Время UTC и состав копий
Время: `2026-12-24 16:18:13 UTC`.
Папка вне Git: `/home/codespace/pm04.K9ZJzM`.
Дамп `labdb.dump`: 5.4K, код выхода `pg_dump` 0.
Архив `config.tar.gz`: `compose.yaml` и `nginx/default.conf`.

## 3. Проверка содержимого
В `pg_restore -l` (код 0) есть строка: `3464; 0 16386 TABLE DATA public tickets labuser`.
В `tar -tzf`: `compose.yaml` и `nginx/default.conf`.
После распаковки сравнение через `diff` для обоих файлов вернуло 0 (расхождений нет).

## 4. SHA-256 и вывод
Проверка `sha256sum -c checksums.sha256`:
- `labdb.dump: OK`
- `config.tar.gz: OK`

Суммы подтверждают, что файлы не изменились после копирования.
На деле убедиться, что копия рабочая, можно только после пробного восстановления в отдельную базу.