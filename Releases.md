# Releases

Release numbering: own `vMAJOR.MINOR.PATCH` line starting at v6.0.1,
independent of upstream GNU Midnight Commander versions. MINOR is
bumped for feature releases, PATCH for fix-only releases. Each release
page notes the upstream version the fork is based on.

Notes are generated with `maint/release_notes.sh`, grouped by area
(mcedit, mcview, Panel, VFS, Core, Plugins) and by type (Features,
Fixes). Refactorings, CI and build changes go to the Internal section.

Browsing PRs by label:
[Feature](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3AFeature),
[Bug fix](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3A%22Bug+fix%22),
[Plugin](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3APlugin),
[mcedit](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3Amcedit),
[mcview](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3Amcview),
[panel](https://github.com/ilia-maslakov/mcdev/pulls?q=is%3Apr+label%3Apanel)

## Release list

- [v6.0.1](Release-v6.0.1) - 2026-07-19 - first tagged release: panel plugin framework and 12 plugins, mcview filter/terminal/tree modes, mcedit undo history and column blocks, FAR-style panel view modes
