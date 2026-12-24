# INC-04. Потеря заявок и восстановление

TechStore, 1.3 (TS-13).

## 1. Исходная заявка и симптомы

В `labdb` создана заявка: id 1, unit_code TS-13, title Backup test TS-13, open.

Начало диагностики: `2026-12-24 17:34:53 UTC`.

На порту 18081 (`inc04`):
- `/api/health`: 200 OK (database connected)
- `/api/tickets`: пустой список (count 0)
- SQL в `inc04` по id 1: 0 строк
- строк в `labdb`: 1, в `inc04`: 0

## 2. Проверка A и B, выбор копии

Исходные суммы SHA-256:
- A.dump: `104de86e30f9a9e6afae12cffe0c0134cf692273bb98c9e3cd0aff1018c42efb`
- B.dump: `104de86e30f9a9e6afae12cffe0c0134cf692273bb98c9e3cd0aff1018c42efb`

После проверки `sha256sum -c`:
- A.dump: OK
- B.dump: FAILED

Выбран `A.dump`. В `pg_restore -l` есть строка:
`3464; 0 16386 TABLE DATA public tickets labuser`

## 3. Целевая БД и восстановление
В пустую `inc04` загружены данные из `A.dump`:
```text
pg_restore -U labuser -d inc04 --data-only --schema=public --single-transaction --exit-on-error
```
Код выхода: 0.
Исходная `labdb` не менялась.

## 4. SQL и API до и после

| Проверка | До | После |
|---|---|---|
| GET /api/health (18081) | 200 OK (connected) | 200 OK (connected) |
| GET /api/tickets (18081) | count 0 | count 1 |
| SQL inc04 по id 1 | 0 строк | 1 строка |
| Строк labdb / inc04 | 1 / 0 | 1 / 1 |

## 5. Время и потери

- Начало: `2026-12-24 17:34:53 UTC`
- Конец: `2026-12-24 17:49:56 UTC`
- Длительность: 15 минут 3 секунды
- Потери заявок: 0