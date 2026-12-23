# Вариант
TechStore, Магазин №3, TS-13.

# Среда и CVE
ОС: Ubuntu 24.04.5 LTS (noble). curl проверял в codespaces.

- CVE: CVE-2026-87866 (https://ubuntu.com/security/CVE-2026-87866)
- CVSS v3.1: 9.1 (SUSE/NVD)
- Суть: ошибка проверки закрепленного хеша ключа при сборке с wolfSSL.
- Применимость: не затрагивает (Not affected), Ubuntu собирает curl с OpenSSL/3.0.13.

# Обновление curl
`sudo apt update` нашел 179 пакетов. После него `apt-cache policy curl` показал, что доступна версия 8.5.0-2ubuntu10.17 вместо 8.5.0-2ubuntu10.16.

Симуляция `apt-get -s install --only-upgrade curl`: 4 upgraded, 0 newly installed, 0 to remove. Обновились только curl и три библиотеки libcurl.

| Проверка | До | После |
|---|---|---|
| dpkg-query -W curl | 8.5.0-2ubuntu10.16 | 8.5.0-2ubuntu10.17 |
| curl --version | 8.5.0-2ubuntu10.16 | 8.5.0-2ubuntu10.17 |
| docker compose ps | app, db (healthy), nginx | работают |
| GET /api/health | 200 OK (connected) | 200 OK (connected) |

Контейнеры этим обновлением не затрагивались.

# Контроль целостности
Создал файл `work/sprint-03/TS-13/checksums.sha256`. Проверка `sha256sum -c`:

```text
nginx/default.conf: OK
compose.yaml: OK
app/server.mjs: OK
```

# Учебный опыт
Проверял `sprint-03/examples/integrity/` в `/tmp/s3-1` и `/tmp/s3-2` под именем demo.txt. Рабочие файлы и trusted.sha256 не менял.

- /tmp/s3-1, trusted.sha256: demo.txt: OK
- diff -u:

```text
 mode=training
-limit=20
+limit=30
```

- /tmp/s3-2, trusted.sha256: demo.txt: FAILED
- /tmp/s3-2, second.sha256: demo.txt: OK

# Вывод
curl обновлен до 8.5.0-2ubuntu10.17, CVE-2026-87866 не затрагивает, стенд работает, три файла дали OK.

OK по second.sha256 не доказывает подлинность: хеш показывает только совпадение текста, но не автора. Проверять нужно по независимому экземпляру.