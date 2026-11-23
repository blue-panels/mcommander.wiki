# M-Commander в kitty

[English version](Kitty)

Как настроить [kitty](https://sw.kovidgoyal.net/kitty/), чтобы буфер обмена M-Commander и
терминала работал как ожидается.

## Буфер обмена через OSC 52

По умолчанию Ctrl+Insert во встроенном редакторе копирует во **внутренний** буфер M-Commander,
и в системный буфер текст не попадает. Kitty умеет принимать текст от программ через
escape-последовательность OSC 52 (запись в буфер разрешена по умолчанию), поэтому достаточно
включить её в M-Commander.

`~/.config/mc6/ini`:

```ini
clipboard_store=
clipboard_paste=
clipboard_osc52=true
```

Правьте файл, когда mcommander закрыт: при выходе он перезаписывает `ini`.

OSC 52 работает и по ssh: текст попадает в буфер того компьютера, где запущен kitty.

Если OSC 52 не подходит (терминал его не поддерживает), можно копировать внешней программой,
только локально:

```ini
clipboard_store=xsel --clipboard --input
clipboard_paste=xsel --clipboard --output
```

### Проверка, что kitty принимает OSC 52

```sh
# bash
printf '\e]52;c;%s\a' "$(echo -n проверка | base64)"
# fish
printf '\e]52;c;%s\a' (echo -n проверка | base64)
```

После этого Ctrl+Shift+V должен вставить «проверка». Если нет, проверьте, что `echo $TERM`
выводит `xterm-kitty` и что вы не внутри tmux или screen, которые не пропускают OSC 52 без
своей настройки.

## Два буфера в X11: почему Shift+Insert вставляет «не то»

| Буфер | Что туда попадает | Чем вставляет kitty по умолчанию |
|---|---|---|
| CLIPBOARD | Ctrl+C в программах, OSC 52, Ctrl+Shift+C | Ctrl+Shift+V |
| PRIMARY | просто выделенный мышью текст | Shift+Insert, средняя кнопка мыши |

M-Commander по OSC 52 пишет в CLIPBOARD, а Shift+Insert в kitty по умолчанию вставляет из
PRIMARY. Поэтому кажется, что копирование не сработало. Чтобы Shift+Insert вставлял из
CLIPBOARD, добавьте в `~/.config/kitty/kitty.conf`:

```conf
map shift+insert paste_from_clipboard
```

Средняя кнопка мыши по-прежнему вставляет выделенный текст.

## Выделение мышью

M-Commander перехватывает мышь, поэтому, чтобы выделить текст средствами kitty, держите **Shift**.
Затем Ctrl+Shift+C копирует выделение.

С `copy_on_select clipboard` в `kitty.conf` выделение мышью сразу попадает в CLIPBOARD, и Ctrl+V
вставляет его в любой программе без Ctrl+Shift+C. На тачпаде слово целиком выделяется двойным тапом.

## Пример `kitty.conf`

```conf
map ctrl+shift+c copy_to_clipboard
map shift+insert paste_from_clipboard

# Выделение мышью сразу попадает в системный буфер
copy_on_select clipboard

# Размер нового окна: 140 символов на 36 строк
remember_window_size no
initial_window_width 140c
initial_window_height 36c
```

- `remember_window_size no` обязателен: без него kitty открывает окно размером с последнее
  закрытое, и `initial_window_*` игнорируются.
- Суффикс `c` означает символы и строки, без него размер в пикселях.

Перечитать настройки без перезапуска: Ctrl+Shift+F5.
