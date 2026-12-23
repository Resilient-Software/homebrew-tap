# Resilient Software Homebrew tap

Installs [Gigahog](https://gigahog.com), a disk space analyzer for macOS with a free command line. It needs macOS 14 Sonoma or later on Apple silicon.

```sh
brew install --cask resilient-software/tap/gigahog
```

Use the full name. Homebrew then trusts this one cask; the short name `gigahog` fails until you run `brew trust`.

Open Gigahog once. It links the `gigahog` command into Homebrew's `bin` directory. The [CLI page](https://gigahog.com/cli/) lists the commands.

## Updates

Gigahog updates itself with signed releases. You can turn that off in Settings and use `brew upgrade` instead.

## Uninstall

If you turned on background watching, turn it off first. The agent runs from its own copy and keeps going after the app is removed:

```sh
/Applications/Gigahog.app/Contents/Helpers/gigahog agent uninstall
brew uninstall --cask gigahog
```

To remove its saved scans, history and settings as well, use `brew uninstall --zap --cask gigahog`. This also deletes the licence key stored on this Mac, so keep your licence email.
