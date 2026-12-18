# close-empty-window

Tern plugin: when the last tab of a window closes (for example with Ctrl+D),
the window closes instead of staying open and empty. Other windows are left
alone, and programs keep running in Tern's session daemon.

Tern has no close-window call for plugins, so this asks the compositor to
close the focused window. It needs Hyprland (0.5x+ Lua dispatch syntax,
`hl.dsp.window.close`) and only acts when the focused window's class is
`so.stencil.tern`.

Caveat: it closes whichever Tern window has focus. If another window's last
tab is closed by a script while you are focused in a different Tern window,
that focused window closes.

## Install

```sh
tern plugin install github.com/vulturetone/tern-close-empty-window
```
