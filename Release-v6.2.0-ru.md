# M-Commander v6.2.0 (2026-11-15)

[English version](https://github.com/blue-panels/mcommander/wiki/Release-v6.2.0)

### Основные изменения

Новый панельный плагин **duplicates** ищет копии файлов. Команда Command > Find duplicates... ищет в каталоге, а по желанию и в каталоге другой панели, файлы с одинаковым размером, именем или содержимым. Файлы сравниваются сначала по размеру, потом по хэшу первых и последних 4 КиБ, потом по хэшу всего файла, а хэши сохраняются для следующего поиска. Режим "похожее содержимое" собирает в группы и картинки, которые выглядят одинаково, и тексты, отличающиеся только концами строк и пробелами. Другая панель может быть эталонным каталогом, файлы которого никогда не перемещаются и не удаляются. Поиск идёт в фоне: кнопка "Show found" открывает панель с уже найденными группами, а меню дисков возвращает к ней. ([#463](https://github.com/blue-panels/mcommander/pull/463))

![Поиск дубликатов: похожие картинки в группах, картинка в quick view, F8 спрашивает, прежде чем группа потеряет последнюю копию](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/duplicates.gif)

Панельные плагины дотянулись до баз данных и GitHub. Плагин **postgres** показывает серверы PostgreSQL и выводит строки запроса таблицей; плагин **gh** показывает pull request-ы и issue GitHub; плагины **mongo** и **sqlite** по F3 показывают таблицей коллекцию, таблицу, view или страницу строк. Модули панельных плагинов открываются только при первом использовании и больше не замедляют запуск. ([#434](https://github.com/blue-panels/mcommander/pull/434), [#435](https://github.com/blue-panels/mcommander/pull/435), [#438](https://github.com/blue-panels/mcommander/pull/438), [#440](https://github.com/blue-panels/mcommander/pull/440), [#441](https://github.com/blue-panels/mcommander/pull/441), [#443](https://github.com/blue-panels/mcommander/pull/443), [#444](https://github.com/blue-panels/mcommander/pull/444), [#462](https://github.com/blue-panels/mcommander/pull/462))

![База SQLite как панель: таблицы, view и схема по F3](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/sqlite-tables.gif)

![Панель GitHub: влитые pull request-ы репозитория, один из них в quick view](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/github-panel.gif)

Панели и встроенный терминал понимают полный **протокол клавиатуры kitty**. Работают сочетания вроде Ctrl с цифрой, строка клавиш меняется вслед за зажатым модификатором, а программы внутри mcterm тоже получают этот протокол. Поддерживается и режим ввода Win32 из Windows Terminal. ([#346](https://github.com/blue-panels/mcommander/pull/346), [#383](https://github.com/blue-panels/mcommander/pull/383), [#398](https://github.com/blue-panels/mcommander/pull/398), [#399](https://github.com/blue-panels/mcommander/pull/399), [#401](https://github.com/blue-panels/mcommander/pull/401))

Просмотр различий умеет сливать три файла. Сравнение идёт кодом xdiff из git внутри программы, без запуска diff; можно выбрать базу слияния, видно, какой файл активен и в какую сторону копируется изменение. Git-панель показывает конфликты слияния и открывает это слияние по Shift-F3. ([#413](https://github.com/blue-panels/mcommander/pull/413), [#415](https://github.com/blue-panels/mcommander/pull/415), [#421](https://github.com/blue-panels/mcommander/pull/421), [#422](https://github.com/blue-panels/mcommander/pull/422))

![Файл в конфликте в git-панели: слияние в просмотре различий и добавление в индекс](https://raw.githubusercontent.com/wiki/blue-panels/mcommander/assets/merge.gif)

Включаемый по желанию **режим Far** даёт панелям клавиши Far Manager, в том числе быстрый поиск по Alt с буквой. ([#403](https://github.com/blue-panels/mcommander/pull/403), [#437](https://github.com/blue-panels/mcommander/pull/437))

---

## Возможности

### Панельные плагины

* **Поиск дубликатов файлов.** Плагин duplicates позволяет искать похожие изображения (JPEG и PNG, по перцептивному хэшу) и тексты. ([#463](https://github.com/blue-panels/mcommander/pull/463))

* **PostgreSQL.** Новый панельный плагин: серверы, базы, схемы и таблицы. Alt-F3 открывает консоль запросов к базе (bluerig или psql), а F3 на таблице показывает её SQL и первые строки таблицей. ([#438](https://github.com/blue-panels/mcommander/pull/438), [#444](https://github.com/blue-panels/mcommander/pull/444))

* **GitHub.** Плагин gh показывает pull request-ы и issue репозитория. ([#434](https://github.com/blue-panels/mcommander/pull/434))

* **MongoDB.** Alt-F3 открывает консоль запросов к базе (bluerig или mongosh), а F3 на коллекции показывает документы таблицей. ([#435](https://github.com/blue-panels/mcommander/pull/435), [#440](https://github.com/blue-panels/mcommander/pull/440), [#443](https://github.com/blue-panels/mcommander/pull/443))

* **SQLite.** F3 показывает таблицу, view или страницу строк таблицей. ([#441](https://github.com/blue-panels/mcommander/pull/441))

* **Git-панель.** Панель запускает редактор bluerig для своего окна Git, показывает конфликты слияния и сливает их по Shift-F3. ([#407](https://github.com/blue-panels/mcommander/pull/407), [#421](https://github.com/blue-panels/mcommander/pull/421))

* **Изменения ветки.** Git-панель показывает все изменения ветки в папке diff в начале списка коммитов, а quick view показывает описание коммита. ([#425](https://github.com/blue-panels/mcommander/pull/425))

* **Списки доступа (ACL).** Редактор ACL для POSIX и Windows, из меню Attributes. ([#409](https://github.com/blue-panels/mcommander/pull/409))

* **sftp и shell-link.** sftp берёт ключи по умолчанию и поддерживает вход keyboard-interactive; shell-link сообщает об ошибках записи и удаления на удалённой стороне. ([#411](https://github.com/blue-panels/mcommander/pull/411), [#412](https://github.com/blue-panels/mcommander/pull/412))

* **Ленивая загрузка плагинов.** Панельные плагины загружаются при первом обращении, что позволяет снизить потребление памяти и ресурсов. ([#462](https://github.com/blue-panels/mcommander/pull/462))

* **Внешний редактор.** Утилиту bluerig можно запускать из панельных плагинов для работы с git, MongoDB и PostgreSQL. ([#467](https://github.com/blue-panels/mcommander/pull/467))

* **Перекодировка.** Alt-e перекодирует имена в панели плагина, как в локальной. ([#442](https://github.com/blue-panels/mcommander/pull/442))

### Встроенный терминал (mcterm)

* **Протокол клавиатуры kitty.** Полный протокол в панелях и для программ в mcterm, Ctrl с цифрой. ([#346](https://github.com/blue-panels/mcommander/pull/346), [#383](https://github.com/blue-panels/mcommander/pull/383), [#398](https://github.com/blue-panels/mcommander/pull/398), [#399](https://github.com/blue-panels/mcommander/pull/399))

* **Строка клавиш с модификаторами.** Пока зажат Shift, Ctrl или Alt, нижняя строка клавиш показывает команды F-клавиш с этим модификатором. Нужен терминал с протоколом клавиатуры kitty; включается опцией `keybar_modifiers` в файле настроек. ([#398](https://github.com/blue-panels/mcommander/pull/398))

* **Широкие символы и атрибуты.** Широкие символы занимают две клетки, показывается больше атрибутов SGR. ([#354](https://github.com/blue-panels/mcommander/pull/354))

* **Буфер обмена программ.** Текст OSC 52 от программы в mcterm попадает в буфер обмена. ([#378](https://github.com/blue-panels/mcommander/pull/378))

* **Сеансы.** mc может пережить закрытие терминала или обрыв соединения: с плагином session следующий запуск mc возвращается в тот же сеанс. Плагин включается в Manage plugins. ([#423](https://github.com/blue-panels/mcommander/pull/423))

### Редактор

* **Bracketed paste.** Вставка приходит одним блоком и отменяется за один шаг. ([#397](https://github.com/blue-panels/mcommander/pull/397))

* **Выбор файла.** Новый диалог выбора файла. ([#419](https://github.com/blue-panels/mcommander/pull/419))

* **Редактор.** Теперь Ctrl-A в редакторе выделяет весь текст. ([#416](https://github.com/blue-panels/mcommander/pull/416))

### Подсветка синтаксиса

* **Вложенные синтаксисы.** Один синтаксис можно вложить в другой: скрипты и стили в HTML подсвечиваются как JavaScript и CSS, а блоки кода в markdown по правилам указанного языка. Наборы правил можно накладывать слоями, как в шаблонах Smarty или Jinja2. ([#404](https://github.com/blue-panels/mcommander/pull/404))

* **Новые синтаксисы.** Подсветка Jinja2, Mermaid, Smarty и сообщений коммитов git. Код awk, python и SQL внутри shell-скриптов подсвечивается по правилам своего языка. ([#405](https://github.com/blue-panels/mcommander/pull/405))

### Просмотр

* **Быстрый поиск в просмотрщике.** Поиск обычной строки или hex в больших файлах работает в разы быстрее. ([#458](https://github.com/blue-panels/mcommander/pull/458))

### Просмотр различий

* **Слияние трёх файлов.** Просмотр различий сливает три файла, показывая выбранную базу, активный файл и направление копирования; сравнение идёт кодом xdiff из git. ([#413](https://github.com/blue-panels/mcommander/pull/413), [#415](https://github.com/blue-panels/mcommander/pull/415), [#422](https://github.com/blue-panels/mcommander/pull/422))

* Программа сравнения файлов переименована в `mcdiff6` из-за конфликта имён. ([#343](https://github.com/blue-panels/mcommander/pull/343))

* Сравнение файлов теперь вызывается по Ctrl-X f, раньше было Ctrl-X Ctrl-d. ([#416](https://github.com/blue-panels/mcommander/pull/416))

### Интерфейс и ядро

* **Опциональный режим Far.** Режим с клавишами Far Manager и его быстрым поиском по Alt с буквой. Включаются отдельными опциями. ([#403](https://github.com/blue-panels/mcommander/pull/403), [#437](https://github.com/blue-panels/mcommander/pull/437))

* **Windows Terminal.** Читаются клавиши режима ввода Win32. ([#401](https://github.com/blue-panels/mcommander/pull/401))

* **Виджеты.** Списки и таблицы рисуют полосы прокрутки так, как задаёт скин, меню выше экрана прокручивается, у флажков строки таблицы есть курсор. ([#408](https://github.com/blue-panels/mcommander/pull/408), [#432](https://github.com/blue-panels/mcommander/pull/432), [#436](https://github.com/blue-panels/mcommander/pull/436))

* **Буфер обмена терминала.** Копирование идёт в буфер обмена терминала через OSC 52. ([#430](https://github.com/blue-panels/mcommander/pull/430))

* **Картинки.** Картинки sixel рисуются заново после обновления экрана. ([#384](https://github.com/blue-panels/mcommander/pull/384))

* **Меню пользователя.** У пунктов могут быть условия, а у меню есть файл для правки руками. ([#388](https://github.com/blue-panels/mcommander/pull/388))

---

## Исправления

### Редактор

* Переход ctags больше не роняет редактор: подсветка читала уже освобождённое окно. ([#466](https://github.com/blue-panels/mcommander/pull/466))
* Исправлены ошибки памяти, найденные valgrind, среди них чтение символа за концом блока буфера. ([#469](https://github.com/blue-panels/mcommander/pull/469))
* Отмена и повтор берут символ UTF-8 целиком. ([#406](https://github.com/blue-panels/mcommander/pull/406))
* Редактор при запуске сразу показывает текст, а не только заголовок и кнопки до первого нажатия клавиши. ([#445](https://github.com/blue-panels/mcommander/pull/445))
* Окно редактора за краем экрана больше не грузит процессор, а "Press any key to continue" ждёт настоящего нажатия. ([#447](https://github.com/blue-panels/mcommander/pull/447))
* ctags больше не теряет буферы указателей при поиске тегов. ([#459](https://github.com/blue-panels/mcommander/pull/459))

### Просмотр и quick view

* Показывает файл сразу после перевода в режим Quick view, а не после движения курсора. ([#464](https://github.com/blue-panels/mcommander/pull/464))
* F3 и quick view показывают картинки не только для локальных файлов, но и в панелях плагинов. ([#465](https://github.com/blue-panels/mcommander/pull/465))
* Устранено двойное скачивание файла при просмотре (F3 и quick view) в панельных плагинах. ([#439](https://github.com/blue-panels/mcommander/pull/439))
* Источник получает свой режим отображения обратно после просмотра, а байты в hex показываются на отдельной строке. ([#400](https://github.com/blue-panels/mcommander/pull/400), [#424](https://github.com/blue-panels/mcommander/pull/424))
* Markdown не рвёт строки таблиц, держит длинные строки кода внутри рамки и показывает обычный текст как текст. ([#380](https://github.com/blue-panels/mcommander/pull/380), [#381](https://github.com/blue-panels/mcommander/pull/381), [#446](https://github.com/blue-panels/mcommander/pull/446))

### Встроенный терминал (mcterm)

* mcterm отвечает на DSR, запускает bash со своим файлом настроек, передаёт вставку в shell одним блоком и ждёт эха только после целого символа UTF-8. ([#342](https://github.com/blue-panels/mcommander/pull/342), [#356](https://github.com/blue-panels/mcommander/pull/356), [#379](https://github.com/blue-panels/mcommander/pull/379), [#382](https://github.com/blue-panels/mcommander/pull/382))
* Home, End и Shift-Tab доходят до shell и программ как в xterm, а клавиши прокрутки и пометки работают со встроенным терминалом. ([#390](https://github.com/blue-panels/mcommander/pull/390), [#391](https://github.com/blue-panels/mcommander/pull/391), [#393](https://github.com/blue-panels/mcommander/pull/393))
* После Enter не мелькает перенос строки, строки APC, PM и SOS пропускаются, правый prompt не читается как набранный текст, а mc выходит, когда завершается shell за панелями. ([#387](https://github.com/blue-panels/mcommander/pull/387), [#394](https://github.com/blue-panels/mcommander/pull/394), [#431](https://github.com/blue-panels/mcommander/pull/431), [#456](https://github.com/blue-panels/mcommander/pull/456))

### Панельные плагины

* mongo: последний bucket сохраняет последний документ своего диапазона. ([#448](https://github.com/blue-panels/mcommander/pull/448), [#450](https://github.com/blue-panels/mcommander/pull/450))
* arcmc: архивы с сотнями тысяч файлов открываются в разы быстрее. ([#451](https://github.com/blue-panels/mcommander/pull/451))
* F7 создаёт каталог внутри соединения ftp или sftp, а shell-link создаёт недостающие родительские каталоги. ([#452](https://github.com/blue-panels/mcommander/pull/452), [#453](https://github.com/blue-panels/mcommander/pull/453))
* Исправлено падение при Enter на файле в git-панели с quick view в другой панели. ([#427](https://github.com/blue-panels/mcommander/pull/427))

### Интерфейс и ядро

* Поворот колеса мыши больше не считается нажатием кнопки. ([#433](https://github.com/blue-panels/mcommander/pull/433))
* Внешний редактор или просмотр сохраняет alternate screen. ([#428](https://github.com/blue-panels/mcommander/pull/428))
* Режим ввода Win32 предпочитается протоколу kitty, а вставка, пришедшая его клавишами, читается. ([#402](https://github.com/blue-panels/mcommander/pull/402), [#426](https://github.com/blue-panels/mcommander/pull/426))
* Сравнение без учёта регистра работает для кириллицы, даже если в файле есть неверный байт UTF-8. ([#420](https://github.com/blue-panels/mcommander/pull/420))
* Программа, запущенная из меню пользователя без shell панели, получает клавиатуру, а после её завершения режим в панелях восстанавливается корректно. ([#410](https://github.com/blue-panels/mcommander/pull/410))
* В заголовке окна терминала видно, какая команда работает во встроенном терминале. ([#396](https://github.com/blue-panels/mcommander/pull/396))
