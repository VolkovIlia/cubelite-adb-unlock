# CubeLite ADB Unlock

Однокомандная разблокировка ADB по локальной сети для проектора **Everycom CubeLite Max** на HiSilicon Hi3751V560 (Android 12, стоковая прошивка с `com.xiaobaifile.tv.kls` и `/system/bin/runshell`), плюс минимальное окно подтверждения ADB для последующих подключений других компьютеров и включение штатного Google Cast.

Не требует USB, SSH производителя, root на компьютере и перепрошивки. Скрипт сам добавляет ADB-ключ этого компьютера в `/data/misc/adb/adb_keys`, перезапускает `adbd`, устанавливает минимальное окно подтверждения `systemui-adb-consent.apk` и включает штатный Google Cast (Chromecast built-in). Другие компьютеры после этого авторизуются через окно на экране проектора.

## Проверено на

- Everycom CubeLite Max / `Hi3751V560` / Android 12
- сборка `eng.eng_00.20260623.095907`, `persist.zvt.modelname=A12ZVTHI560CP_DPLS_518_B_Zeasn_128G_Everycom`
- ADB по TCP `5555` (до запуска — `unauthorized`)
- проверено после перезагрузки проектора (`adb reboot`): авторизация сохраняется без повторного запуска скрипта, а сам скрипт успешно работает после загрузки
- окно подтверждения ADB: новый ключ → окно с отпечатком → «Разрешить» → `device` и `uid=2000(shell)`; отказ → повторный запрос; ключ сохраняется после `adb reboot`
- Google Cast: `mediashell` включён как privileged `system_ext`, mDNS `_googlecast._tcp`, порты `8008`/`8009`, проверена трансляция видео и JPEG через Cast V2; повторный запуск при уже включённом Cast ничего не меняет

## Требования

- Компьютер и проектор в одной локальной сети.
- Python 3.8+ (только стандартная библиотека).
- Android platform-tools (`adb`) — для генерации/проверки ключа, установки окна подтверждения и дальнейшей работы. Скрипт ищет `adb` в `PATH` и стандартных путях SDK; можно указать `--adb /путь/к/adb`.
- `systemui-adb-consent.apk` рядом со скриптом (уже в репозитории; можно указать другой путь через `--consent-apk`).
- Для Google Cast: установленный `com.google.android.apps.mediashell` (Chromecast built-in из Play Store). Если его нет, шаг Google Cast пропускается; если Cast уже работает, скрипт ничего не меняет и не перезагружает проектор.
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
--consent-apk PATH  APK окна подтверждения (по умолчанию рядом со скриптом)
```

Успешный запуск заканчивается:

```text
RESULT=OK
[+] root script reported success; adb_keys installed and adbd restarted
[+] ADB VERIFIED:
    connected to 192.168.50.85:5555
    192.168.50.85:5555     device product:Hi3751V560_DMOB model:HiDPTAndroid_Hi3751V350 device:Hi3751V560
    uid=2000(shell) ... context=u:r:shell:s0
[*] installing ADB consent UI: systemui-adb-consent.apk
[+] ADB consent UI ready: com.android.systemui 12-cubelite-consent-3
[*] checking Google Cast (Chromecast built-in)...
[+] Google Cast enabled: com.google.android.apps.mediashell is privileged and ports 8008/8009 are open
[+] DONE
```

При первом включении Google Cast скрипт перезагружает проектор и ждёт возвращения ADB; при повторном запуске на уже настроенном проекторе выводится `[+] Google Cast already enabled (ports 8008/8009 open); skipping` без изменений и перезагрузки.

После этого:

```bash
adb connect 192.168.50.85:5555
adb devices -l
adb -s 192.168.50.85:5555 shell id
```

Ключ сохраняется в `/data/misc/adb/adb_keys`, поэтому авторизация переживает перезапуск `adbd` и перезагрузку проектора. Скрипт **перезаписывает** `/data/misc/adb/adb_keys` ключом текущего компьютера; он нужен только для первого компьютера (или восстановления доступа). Окно подтверждения для остальных компьютеров скрипт устанавливает автоматически — см. раздел ниже.

## Окно подтверждения ADB для других компьютеров

Скрипт сам устанавливает/обновляет `systemui-adb-consent.apk` после успешной разблокировки; отдельно ставить APK не нужно. Ручная команда нужна только для восстановления или диагностики:

```bash
adb -s 192.168.50.85:5555 install -r systemui-adb-consent.apk
```

Проверить установку:

```bash
adb -s 192.168.50.85:5555 shell dumpsys package com.android.systemui | grep -E 'versionName|versionCode'
# versionCode=32, versionName=12-cubelite-consent-3
```

Новый компьютер подключается без скрипта и без root на проекторе:

1. На новом компьютере: `adb connect 192.168.50.85:5555`.
2. На экране проектора появляется окно «Разрешить отладку по ADB?» с отпечатком ключа. Сверьте отпечаток и нажмите «Разрешить» (пультом/Enter или касанием; кнопка активируется через 1,6 с). «Отклонить» или Back отклоняют запрос; без ответа окно закроется через 60 с.
3. `adb connect` может сразу вернуть `failed to authenticate to 192.168.50.85:5555` — это нормально, пока подтверждение не нажато. После нажатия «Разрешить» повторите `adb connect`: окно остаётся на экране до ответа или таймаута.
4. Проверка: `adb devices -l` показывает `device`, `adb -s 192.168.50.85:5555 shell id` возвращает `uid=2000(shell)`.

Разрешённый ключ добавляет системный `AdbDebuggingManager` в `/data/misc/adb/adb_keys` и в свой keystore, поэтому авторизация сохраняется после `adb reboot` без повторного показа окна. «Отклонить»/Back/таймаут отправляют отказ и не оставляют менеджер ADB в зависшем состоянии — следующий новый ключ снова вызовет окно.

Пакет ставится в `/data/app` (системный раздел не меняется), исходник лежит в `systemui-adb-consent/`. APK подписан сертификатом `CN=CubeLite SystemUI`, SHA-256 `0E:6A:E5:11:D3:5E:D0:65:2E:AA:AF:89:34:0B:4F:53:23:62:5D:C9:DC:FB:56:46:13:10:5C:C5:6F:67:A0:AB`. Удалить окно: `adb -s 192.168.50.85:5555 uninstall com.android.systemui`.

## Google Cast (Chromecast built-in)

Скрипт включает штатный Google Cast автоматически и идемпотентно:

- если порты `8008`/`8009` уже слушают (Cast включён), шаг пропускается без изменений файлов и без перезагрузки;
- если установленный из Play Store `com.google.android.apps.mediashell` не privileged и `CastReceiverService` падает с `Missing MODIFY_AUDIO_ROUTING or QUERY_AUDIO_STATE permissions`, скрипт копирует APK и native-библиотеки в `/data/misc/mediashell-priv`, регистрирует пакет как privileged в `/system/system_ext/priv-app/MediaShell` с allowlist `/system/etc/permissions/privapp-permissions-mediashell.xml` и перезагружает проектор;
- если пакет уже privileged, но Cast не слушает, скрипт перезапускает проектор без переписывания системных файлов;
- если `mediashell` отсутствует, шаг пропускается с предупреждением;
- уже существующий системный Cast-пакет, не являющийся privileged, не перезаписывается, чтобы не создать конфликт.

После включения работают Cast V2 (`8009`), HTTP/DIAL/eureka (`8008`), mDNS `_googlecast._tcp` и Default Media Receiver; проверена трансляция видео H.264/AAC и JPEG-картинки с ноутбука. С телефона: Google Home / «Трансляция экрана» / Cast в приложении → выбрать `HiDPTAndroid Hi3751V560`. На несертифицированном устройстве возможны сообщения `CastAuth feature is disabled on this 3p device` или «Недоверенное устройство» — это ограничение сертификации Google Cast, локальный приёмник при этом работает.

## Как это работает

1. **`/wx_intent` xbfile** (`com.xiaobaifile.tv.kls`, TCP `58888`) — push-демон xbfile позволяет запускать не-экспортируемые компоненты собственного пакета:
   - `FTPServerService` (TCP `2121`, любой алфавитно-цифровой логин/пароль, chroot `/storage/emulated/0`);
   - `DownloadService` (`com.xiaobaifile.tv.business.download.DownloadService`).
2. **Shell-инъекция в `DownloadService`**: `down_path` передаётся в `download/d.k()` → `business/download/b.a(path)` → `sh -c "chmod 775 <path>"`. Символ `;` в `down_path` выполняет произвольную команду от UID xbfile (`u0_a27`). В `down_path` нельзя добавлять `/`, поэтому путь к скрипту собирается через `$(pwd)`.
3. **Root через `runshell`**: стоковый init-сервис `/system/bin/runshell` (`user root`, `u:r:system_server:s0`) читает свойства:
   - `vendor.zvt.patch_zvt_config_sh` — команда;
   - `vendor.zvt.runshell_config_flag` — флаг запуска.
   
   xbfile может менять `vendor.zvt.*`; после установки флага в `1` команда выполняется от root. Root-скрипт копирует публичный ADB-ключ в `/data/misc/adb/adb_keys`, выставляет `system:shell`, `0640`, возвращает SELinux-контекст `adb_keys_file` и перезапускает `adbd` (`kill -9 $(pidof adbd)`).
4. **Окно подтверждения (`systemui-adb-consent.apk`)** — в прошивке нет штатного SystemUI, поэтому при новом ADB-ключе `AdbDebuggingManager` запускает `.usb.UsbDebuggingActivity` из установленного data-пакета `com.android.systemui`. Скрипт ставит этот APK по ADB сразу после проверки ключа. Прямой вызов скрытого `IAdbManager.allowDebugging` из непривилегированного приложения заблокирован hidden API; кнопки диалога через root-сервис `runshell` выполняют от UID 0 `service call adb 1 i32 1 s16 "$key"` (разрешить и сохранить) или `service call adb 2` (отклонить). `AdbDebuggingManager` сам обновляет `/data/misc/adb/adb_keys`/keystore и отвечает `adbd`. Окно не закрывается при обрыве `adb connect` (`finishOnCloseSystemDialogs=false`) и при уничтожении Activity отправляет отказ, чтобы очистить ожидающий запрос.
5. **Google Cast** — `com.google.android.apps.mediashell` из Play Store на этой прошивке оказывается обычным data-приложением: его `CastReceiverService` вызывает `AudioManager.getDeviceVolumeBehavior`, получает `SecurityException` без `MODIFY_AUDIO_ROUTING` и аварийно завершается. Root-скрипт через `runshell` переносит оригинальный APK и `lib/` в `/data/misc/mediashell-priv`, делает symlink'и в `/system/system_ext/priv-app/MediaShell`, формирует `privapp-permissions` для всех запрошенных privileged-разрешений и перезагружает проектор. Перед любыми изменениями скрипт проверяет порты `8008`/`8009`: если Cast уже работает, ничего не трогает.

## Ограничения и предупреждения

- Только для собственного устройства. Не выставляйте порты xbfile (`58888`, `2121`) и ADB (`5555`) в интернет.
- Используются отладочные механизмы вендорской прошивки; на другой версии прошивки или после исправления уязвимостей скрипт может не сработать.
- Временные файлы (`/storage/emulated/0/k`, `root.sh`, `unlock.sh`, `cubelite_unlock.log`) удаляются после успеха; при ошибке остаются для диагностики.
- `systemui-adb-consent.apk` рассчитан на эту прошивку с работающим `runshell` (запускается при загрузке). Без root-доступа кнопка «Разрешить» покажет «Служба ADB не приняла ответ». После `adb uninstall com.android.systemui` окно подтверждения исчезнет.
- Включение Google Cast копирует ~190 МБ (`base.apk` + native-библиотеки `mediashell`) в `/data/misc/mediashell-priv` и создаёт symlink'и в `/system/system_ext/priv-app/MediaShell`; первое включение требует одной перезагрузки. Если Cast уже включён, скрипт не меняет систему и не перезагружает проектор. Облачная аутентификация Cast на несертифицированных устройствах может оставаться недоступной (`CastAuth ... 3p device`).
- Никаких гарантий; используйте на свой риск. Лицензия: MIT (см. `LICENSE`).
