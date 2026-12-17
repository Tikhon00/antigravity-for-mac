# Antigravity for Mac

Сценарии для запуска Google Antigravity CLI и приложения на macOS через локальный прокси AgyConnect с выходом через Xray. Поддерживаются Apple Silicon и Intel. Проверки с реальной моделью проводились на Apple Silicon.

## Установка через агента

Передай агенту ссылку на этот репозиторий и напиши:

> Установи мне обход Antigravity для Mac из этого репозитория, следуй AGENTS.md и проверь ответ Gemini в CLI.

Для самостоятельной установки скачай репозиторий, открой его папку в Терминале и выполни:

```bash
bash install.sh
~/.local/bin/antigravity-mac setup
```

Установщик скачивает AgyConnect 2.3.5 и сверяет SHA-256 с закреплённым значением. Команда `setup` устанавливает Xray через встроенный загрузчик AgyConnect, проверяет до 24 публичных узлов и выбирает маршрут. Обычно проверка занимает примерно минуту. Нужен доступ к GitHub и источнику узлов.

Установи нужные клиенты Google с [официальной страницы Antigravity](https://antigravity.google/download). Для CLI доступны [официальный установщик и инструкция](https://antigravity.google/docs/getting-started/?tab=cli). При первом входе используй свой аккаунт Google и заверши авторизацию в браузере.

## Запуск

**CLI с Gemini**

```bash
~/.local/bin/antigravity-mac cli --model gemini-4-neon-low
```

**Приложение или IDE**

Закрой открытое окно Antigravity через **⌘Q**, затем запусти:

```bash
~/.local/bin/antigravity-mac ide
```

Для отдельной сборки IDE передай её путь:

```bash
~/.local/bin/antigravity-mac ide '/Applications/Antigravity IDE.app'
```

**Проверка реальным запросом**

```bash
~/.local/bin/antigravity-mac cli --model gemini-4-neon-low \
  --mode plan --sandbox --print-timeout 35s -p 'Reply exactly AGY_OK. Do not use tools.'
```

Успех — ответ `AGY_OK` от Gemini. Открытое окно или вывод списка моделей сами по себе доступ к Gemini не подтверждают.

## Совместная работа с VPN

Оставь свой VPN включённым. Маршрут AgyConnect применяется к CLI или приложению, запущенному командами выше, и к их дочерним процессам, которые учитывают переменные прокси. Подключение к узлу Xray идёт по текущему маршруту macOS. При смене VPN или если узел перестал отвечать, снова прогони проверку пула:

```bash
~/.local/bin/antigravity-mac status
~/.local/bin/antigravity-mac setup fast
```

Если Google снова отвечает HTTP 400 по региону, попробуй повторить подбор через `setup top100`. Доступность публичных узлов меняется. При занятом порте можно указать `AGMAC_PORT=45493` и использовать это значение для всех последующих команд этой установки.

## Остановка и данные

Закрой приложение через **⌘Q** и выполни `~/.local/bin/antigravity-mac stop`, чтобы остановить прокси и Xray. Для обычного подключения запускай оригинальный Antigravity из Apps или вызывай `agy` напрямую. Установка не меняет системный прокси, PATH, оригинальный клиент или настройки VPN, не создаёт ярлык и не включает автозапуск.

AgyConnect локально расшифровывает трафик выбранных API Google. Он может видеть отправленные промпты, код и заголовки авторизации. Эти сценарии выключают запись тел HTTP-запросов AgyConnect и проверяют этот режим перед запуском. Сертификат передаётся только запущенному клиенту. Локальное состояние хранится в `~/Library/Application Support/Antigravity for Mac`. Для удаления после остановки перемести эту папку и файл `~/.local/bin/antigravity-mac` в Корзину.

Проект независим от Google. Логика прокси и подбора узлов находится в [AgyConnect](https://github.com/javadSharifi/AgyConnect/tree/v2.3.5), движок туннеля — [Xray-core](https://github.com/XTLS/Xray-core). Репозиторий содержит установщик и команды запуска.
