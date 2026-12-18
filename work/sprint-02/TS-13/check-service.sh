#!/usr/bin/env bash

url="${1:-http://127.0.0.1:8080/api/health}"

if status=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$url"); then
    if [ "$status" = "200" ]; then
        echo "Сервис работает: HTTP 200"
        exit 0
    fi

    echo "Сервис ответил: HTTP $status" >&2
    exit 1
fi
echo "HTTP-ответ не получен" >&2
exit 1