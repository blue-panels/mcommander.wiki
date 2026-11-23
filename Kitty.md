# M-Commander in kitty

[Русская версия](Kitty-ru)

How to set up [kitty](https://sw.kovidgoyal.net/kitty/) so that the M-Commander and terminal
clipboards behave as expected.

## Clipboard via OSC 52

By default, Ctrl+Insert in the built-in editor copies to M-Commander's **internal** clipboard,
and the text never reaches the system clipboard. kitty accepts text from programs through the
OSC 52 escape sequence (writing to the clipboard is allowed by default), so it is enough to turn
it on in M-Commander.

`~/.config/mc6/ini`:

```ini
clipboard_store=
clipboard_paste=
clipboard_osc52=true
```

Edit the file while mcommander is closed: it rewrites `ini` on exit.

OSC 52 also works over ssh: the text lands in the clipboard of the machine where kitty runs.

If OSC 52 is not an option (the terminal does not support it), you can copy through an external
program instead, locally only:

```ini
clipboard_store=xsel --clipboard --input
clipboard_paste=xsel --clipboard --output
```

### Checking that kitty accepts OSC 52

```sh
# bash
printf '\e]52;c;%s\a' "$(echo -n test | base64)"
# fish
printf '\e]52;c;%s\a' (echo -n test | base64)
```

Ctrl+Shift+V should now paste "test". If it does not, check that `echo $TERM` prints
`xterm-kitty` and that you are not inside tmux or screen, which do not pass OSC 52 through
without their own configuration.

## Two clipboards in X11: why Shift+Insert pastes "the wrong thing"

| Selection | What goes there | What pastes it in kitty by default |
|---|---|---|
| CLIPBOARD | Ctrl+C in applications, OSC 52, Ctrl+Shift+C | Ctrl+Shift+V |
| PRIMARY | any text selected with the mouse | Shift+Insert, middle mouse button |

M-Commander writes to CLIPBOARD over OSC 52, while Shift+Insert in kitty pastes from PRIMARY by
default, so it looks as if copying did not work. To make Shift+Insert paste from CLIPBOARD, add
this to `~/.config/kitty/kitty.conf`:

```conf
map shift+insert paste_from_clipboard
```

The middle mouse button still pastes the mouse selection.

## Selecting with the mouse

M-Commander captures the mouse, so hold **Shift** to select text with kitty itself. Ctrl+Shift+C
then copies the selection.

With `copy_on_select clipboard` in `kitty.conf`, a mouse selection goes straight to CLIPBOARD,
so Ctrl+V pastes it in any application without pressing Ctrl+Shift+C. On a touchpad, a double tap
selects a whole word.

## Sample `kitty.conf`

```conf
map ctrl+shift+c copy_to_clipboard
map shift+insert paste_from_clipboard

# A mouse selection goes straight to the system clipboard
copy_on_select clipboard

# New window size: 140 columns by 36 rows
remember_window_size no
initial_window_width 140c
initial_window_height 36c
```

- `remember_window_size no` is required: without it kitty opens new windows at the size of the
  last closed one and ignores `initial_window_*`.
- The `c` suffix means columns and rows; without it the size is in pixels.

Reload the configuration without restarting: Ctrl+Shift+F5.
