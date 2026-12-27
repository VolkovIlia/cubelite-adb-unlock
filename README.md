# CubeLite ADB Unlock

Однокомандная разблокировка ADB по локальной сети для проектора **Everycom CubeLite Max** на HiSilicon Hi3751V560 (Android 12, стоковая прошивка с `com.xiaobaifile.tv.kls` и `/system/bin/runshell`).

Не требует USB, SSH производителя, root на компьютере и перепрошивки. Скрипт сам добавляет ADB-ключ этого компьютера в `/data/misc/adb/adb_keys` и перезапускает `adbd`.

## Проверено на

- Everycom CubeLite Max / `Hi3751V560` / Android 12
- сборка `eng.eng_00.20260623.095907`, `persist.zvt.modelname=A12ZVTHI560CP_DPLS_518_B_Zeasn_128G_Everycom`
- ADB по TCP `5555` (до запуска — `unauthorized`)
- проверено после перезагрузки проектора (`adb reboot`): авторизация сохраняется без повторного запуска скрипта, а сам скрипт успешно работает после загрузки

## Требования

- Компьютер и проектор в одной локальной сети.
- Python 3.8+ (только стандартная библиотека).
- Android platform-tools (`adb`) — для генерации/проверки ключа и дальнейшей работы. Скрипт ищет `adb` в `PATH` и стандартных путях SDK; можно указать `--adb /путь/к/adb`.
- На компьютере нет существующего ADB-ключа? Скрипт создаст его через `adb keygen ~/.android/adbkey`, если файл `~/.android/adbkey.pub` отсутствует.
- Если на компьютере включён firewall, разрешите входящий TCP на локальный HTTP-порт скрипта (по умолчанию случайный свободный; можно задать `--http-port`).

## Использование

```bash
chmod +x cubelite_adb_unlock.py
./cubelite_adb_unlock.py --host 192.168.50.85 --adb "$HOME/Android/Sdk/platform-tools/adb"
```

Или:

```bash
python3 cubelite_adb_unlock.py --host 192.168.50.85 --adb ~/Android/Sdk/platform-tools/adb
```

Полезные опции:

```text
--host IP          IP проектора (по умолчанию 192.168.50.85)
--key PATH         ADB public key (по умолчанию ~/.android/adbkey.pub)
--local-ip IP      IP компьютера, доступный проектору (определяется автоматически)
--http-port PORT   локальный HTTP-порт (0 = случайный свободный)
--wx-port PORT     порт /wx_intent xbfile (58888)
--ftp-port PORT    порт SwiFTP xbfile (2121)
--adb-port PORT    порт adbd (5555)
--adb PATH         путь к adb
```

Успешный запуск заканчивается:

```text
RESULT=OK
[+] root script reported success; adb_keys installed and adbd restarted
[+] ADB VERIFIED:
    connected to 192.168.50.85:5555
    192.168.50.85:5555     device product:Hi3751V560_DMOB model:HiDPTAndroid_Hi3751V350 device:Hi3751V560
    uid=2000(shell) ... context=u:r:shell:s0
[+] DONE
```

После этого:

```bash
adb connect 192.168.50.85:5555
adb devices -l
adb -s 192.168.50.85:5555 shell id
```

Ключ сохраняется в `/data/misc/adb/adb_keys`, поэтому авторизация переживает перезапуск `adbd` и перезагрузку проектора. Скрипт **перезаписывает** `/data/misc/adb/adb_keys` ключом текущего компьютера; чтобы авторизовать ещё один компьютер, запустите скрипт с него.

## Как это работает

1. **`/wx_intent` xbfile** (`com.xiaobaifile.tv.kls`, TCP `58888`) — push-демон xbfile позволяет запускать не-экспортируемые компоненты собственного пакета:
   - `FTPServerService` (TCP `2121`, любой алфавитно-цифровой логин/пароль, chroot `/storage/emulated/0`);
   - `DownloadService` (`com.xiaobaifile.tv.business.download.DownloadService`).
2. **Shell-инъекция в `DownloadService`**: `down_path` передаётся в `download/d.k()` → `business/download/b.a(path)` → `sh -c "chmod 775 <path>"`. Символ `;` в `down_path` выполняет произвольную команду от UID xbfile (`u0_a27`). В `down_path` нельзя добавлять `/`, поэтому путь к скрипту собирается через `$(pwd)`.
3. **Root через `runshell`**: стоковый init-сервис `/system/bin/runshell` (`user root`, `u:r:system_server:s0`) читает свойства:
   - `vendor.zvt.patch_zvt_config_sh` — команда;
   - `vendor.zvt.runshell_config_flag` — флаг запуска.
   
   xbfile может менять `vendor.zvt.*`; после установки флага в `1` команда выполняется от root. Root-скрипт копирует публичный ADB-ключ в `/data/misc/adb/adb_keys`, выставляет `system:shell`, `0640`, возвращает SELinux-контекст `adb_keys_file` и перезапускает `adbd` (`kill -9 $(pidof adbd)`).

## Ограничения и предупреждения

- Только для собственного устройства. Не выставляйте порты xbfile (`58888`, `2121`) и ADB (`5555`) в интернет.
- Используются отладочные механизмы вендорской прошивки; на другой версии прошивки или после исправления уязвимостей скрипт может не сработать.
- Временные файлы (`/storage/emulated/0/k`, `root.sh`, `unlock.sh`, `cubelite_unlock.log`) удаляются после успеха; при ошибке остаются для диагностики.
- Никаких гарантий; используйте на свой риск. Лицензия: MIT (см. `LICENSE`).
