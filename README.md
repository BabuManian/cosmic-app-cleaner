# App Cleaner

Choose which apps show in the app menu of the COSMIC desktop (or any desktop
that follows the freedesktop.org menu spec). **Nothing is uninstalled.**

- Lists every app in the menu: system packages, Flatpaks and your own launchers.
- Tick an app to hide it. App Cleaner writes a small override file in
  `~/.local/share/applications` with `NoDisplay=true`.
- Untick it later to show it again; apps you hid open already ticked.
- The app stays installed and still opens files as before.

## Install

Needs `python3` and `zenity`.

```sh
git clone https://github.com/BabuManian/cosmic-app-cleaner
cd cosmic-app-cleaner
./install.sh
```

Then open **App Cleaner** from the app menu.

## Uninstall

Untick everything you hid first, then:

```sh
rm ~/.local/bin/app-cleaner ~/.local/share/applications/app-cleaner.desktop
```
