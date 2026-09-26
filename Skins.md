# Skins

M-Commander ships 51 skins in `misc/skins/`. A skin is picked in F9 -> Options ->
Appearance, or on the command line with `mcommander -S NAME`. User skins go to
`~/.local/share/mc6/skins/`; a file there with the same name as a shipped
skin overrides it.

Every shipped skin has colors for all screens, including the embedded
terminal (`[mcterm]`), the structured JSON/XML/YAML view in the viewer
(`[mctree]`) and the mcstruct plugin (`[mcstruct-tree]`, `[mcstruct-hex]`,
`[mcstruct-def]`).

The `-thin` variants use single-line frames, the `-defbg` variants keep the
terminal background instead of painting their own, and the `root` variants
use red highlights so a root session is easy to tell apart.

## 16 colors

| Skin | Description |
|---|---|
| default | Standard skin, gray on blue |
| mc46 | Look of mc 4.6 |
| featured | Enhanced standard skin |
| featured-plus | Enhanced standard skin with alternative directory and file select/mark colors |
| double-lines | Far-like skin with double-line frames |
| dark | Dark skin, gray on black |
| darkfar | Dark Far skin |
| nicedark | Nice and Dark, brown accents on black |
| gotar | GoTaR @PLD Linux, green and red accents on black |
| modarcon16 | MoDarCon16 (user) |
| modarcon16-thin | MoDarCon16 (user), thin frames |
| modarcon16-defbg | MoDarCon16-DefaultBG (user) |
| modarcon16-defbg-thin | MoDarCon16-DefaultBG (user), thin frames |
| modarcon16root | MoDarCon16root (root) |
| modarcon16root-thin | MoDarCon16root (root), thin frames |
| modarcon16root-defbg | MoDarCon16root-DefaultBG (root) |
| modarcon16root-defbg-thin | MoDarCon16root-DefaultBG (root), thin frames |

## 256 colors, dark

| Skin | Description |
|---|---|
| modarin256 | MoDarIn256 (user), moderate dark, independent of the 16 terminal colors |
| modarin256-thin | MoDarIn256 (user), thin frames |
| modarin256-defbg | MoDarIn256-DefaultBG (user) |
| modarin256-defbg-thin | MoDarIn256-DefaultBG (user), thin frames |
| modarin256root | MoDarIn256root (root) |
| modarin256root-thin | MoDarIn256root (root), thin frames |
| modarin256root-defbg | MoDarIn256root-DefaultBG (root) |
| modarin256root-defbg-thin | MoDarIn256root-DefaultBG (root), thin frames |
| xoria256 | Xoria256, gray tones with a purple selection |
| xoria256-thin | Xoria256, thin frames |
| xoria256root-thin | Xoria256 for root, thin frames |
| julia256 | Dark skin with calm colors and good contrast |
| julia256root | Dark skin with calm colors and good contrast (root) |
| yadt256 | Yet Another Dark Theme, black background |
| yadt256-defbg | Yet Another Dark Theme, default background |
| catppuccin256 | Catppuccin Mocha, soothing pastel theme |
| everforest256 | Everforest, green based warm and soft color scheme |
| gruvbox256 | Gruvbox Dark, retro groove color scheme |
| kanagawa256 | Kanagawa, inspired by "The Great Wave off Kanagawa" |
| matte-black256 | Matte Black, sleek minimalist black theme |
| nord256 | Nord, arctic north-bluish color palette |
| osaka-jade256 | Osaka Jade, dark theme with jade green accents |
| ristretto256 | Ristretto, warm coffee-inspired dark theme |
| rose-pine256 | Rose Pine, soho vibes with warm colors |

## 256 colors, light

| Skin | Description |
|---|---|
| sand256 | Sand, black text on a warm sand background |
| gray-green-purple256 | Gray background with green and purple accents |
| gray-orange-blue256 | Gray background with orange and blue accents |
| catppuccin-latte256 | Catppuccin Latte, light soothing pastel theme |

## True color

These need a terminal with 24-bit color support.

| Skin | Description |
|---|---|
| seasons-autumn16M | Four Seasons: Autumn, dark red-brown with gold |
| seasons-spring16M | Four Seasons: Spring, light green with pink |
| seasons-summer16M | Four Seasons: Summer, light yellow with cyan and magenta |
| seasons-winter16M | Four Seasons: Winter, light blue-gray |
