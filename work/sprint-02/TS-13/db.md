# S2-02 · TechStore

**Вариант:** 1.3  
**Код:** TS-13  
**Компания:** Магазин №3  
**Схема и таблица:** `s2_ts.inventory`

## Матрица доступа

| Операция | s2_reader | s2_editor |
|---|---|---|
| SELECT | Разрешено | Разрешено |
| INSERT | Запрещено | Разрешено |
| UPDATE | Запрещено | Разрешено |
| DELETE | Запрещено | Запрещено |

## Проверка

Учебные данные загружены с кодом TS-13.


Для `s2_reader`:

- `SELECT` выполнен успешно.
- `INSERT` завершен отказом `permission denied`.
- `UPDATE` завершен отказом `permission denied`.
- `DELETE` завершен отказом `permission denied`.



Для `s2_editor`:

- `INSERT` выполнен успешно.
- `UPDATE` выполнен успешно.
- `DELETE` завершен отказом `permission denied`.

После тестов выполнен `ROLLBACK`. Роли проверялись через `SET ROLE`.

## API

Проверка:

```text
curl -i http://127.0.0.1:8080/api/health