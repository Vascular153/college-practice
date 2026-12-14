**Вариант:** 1.3  
**Код:** TS-13 

### Матрица

**Ресурс:** /opt/pm01-s2/status.txt \
**Владелец и группа каталога и файла:** root (группа s2readers)


### Этап проверки: исходно, до ACL
| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| Оператор | Ожидаю доступ / прочитал `unit=TS-13` | Ожидаю отказ / получил отказ | Ожидаю проход / прошел
| Гость | Ожидаю отказ / получил отказ | Ожидаю отказ / получил отказ | Ожидаю отказ / проход закрыт по правам `750` |


### Этап проверки: с временной ACL
| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| Оператор | Ожидаю доступ / чтение сохранилось | Ожидаю отказ / запись запрещена | Ожидаю проход / доступ есть
| Гость | Ожидаю доступ / прочитал `unit=TS-13` | Ожидаю отказ / право записи не выдавали |  Ожидаю проход / смог прочитать файл |


### Команды

```bash
sudo groupadd s2readers
sudo useradd -m -s /bin/bash s2guest
sudo useradd -m -s /bin/bash s2operator
sudo usermod -aG s2readers s2operator
printf 'unit=TS-13\n' | sudo tee /opt/pm01-s2/status.txt
sudo chown root:s2readers /opt/pm01-s2
sudo chown root:s2readers /opt/pm01-s2/status.txt
sudo chmod 750 /opt/pm01-s2
sudo chmod 640 /opt/pm01-s2/status.txt
```

### Проверка доступа

```bash
getent group s2readers
id s2operator
id s2guest
ls -ld /opt/pm01-s2
sudo ls -l /opt/pm01-s2/status.txt
sudo sudo -u s2operator cat /opt/pm01-s2/status.txt
sudo sudo -u s2operator test -w /opt/pm01-s2/status.txt
echo $?
sudo sudo -u s2guest cat /opt/pm01-s2/status.txt
sudo sudo -u s2guest test -w /opt/pm01-s2/status.txt
echo $?
```

### ACL

```bash
sudo apt-get update
sudo apt-get install -y acl
sudo setfacl -m u:s2guest:x /opt/pm01-s2
sudo setfacl -m u:s2guest:r /opt/pm01-s2/status.txt
sudo getfacl /opt/pm01-s2 /opt/pm01-s2/status.txt
sudo sudo -u s2guest cat /opt/pm01-s2/status.txt
sudo setfacl -x u:s2guest /opt/pm01-s2/status.txt
sudo setfacl -x u:s2guest /opt/pm01-s2
sudo sudo -u s2guest cat /opt/pm01-s2/status.txt
sudo sudo -u s2operator cat /opt/pm01-s2/status.txt
```

### check-service.sh

```text
bash work/sprint-02/TS-13/check-service.sh
Сервис работает: HTTP 200
echo $?
0

bash work/sprint-02/TS-13/check-service.sh http://127.0.0.1:8080/does-not-exist
Сервис ответил: HTTP 404
echo $?
1
```

Ссылка на коммит: …
