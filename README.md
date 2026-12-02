# Mornigo for macOS

Homebrew distribution of the Mornigo SD card import client.

## Install

```sh
brew install fgrzelak/mornigo/mornigo
mornigo login
mornigo watch
```

An existing Mornigo account is required. Complete the required consents and set
your CPAP device clock in the web application's Profile before importing.
Mornigo uses its production service; no API URLs or keys need to be configured.
The CLI does not create an account.

Homebrew installs Node 24 automatically. Initial testing was on Apple silicon;
Intel and clean-Mac acceptance are still pending for this preview release.

## Background imports

Watch detects inserted cards, including one already connected, and imports
eligible data into the signed-in account. It runs in the background after
Terminal closes and starts again when you log in to macOS.

```sh
mornigo status
mornigo stop
```

Stop disables startup at login. Run watch to enable it again. If a session expires,
run login; it resumes a previously enabled watcher after successful sign-in.
macOS may ask for access to Keychain or removable volumes. Do not use sudo.

## Notifications

```sh
mornigo notify-test
```

Notifications cover actual transfers, import results and errors requiring action.
Empty/no-new-night scans remain quiet. Delivery depends on macOS notification
settings and Focus; the sender and icon are controlled by macOS.

## Terminal output and diagnostics

Terminal commands show readable results and next steps. Errors and interactive
prompts use stderr; successful results use stdout. Colors are only used in a
terminal and respect NO_COLOR. Background service events stay in JSON format.

For scripts or diagnostics, request structured events explicitly:

```sh
mornigo --json status
mornigo --json --version
```

## Updates

```sh
mornigo stop
brew update
brew upgrade mornigo
mornigo watch
```

Updates preserve the saved session and private import state. Re-login is only
needed if the saved session is no longer valid. Automatic updates are not enabled.

## Data handling

Mornigo reads card files without creating, changing or deleting them. macOS itself
may write metadata to a writable volume. Imports go to the signed-in Mornigo
account over HTTPS. Passwords are not saved; session tokens are kept in macOS
Keychain. Other private state is stored in the user's Application Support folder.

## Remove

```sh
mornigo stop
mornigo logout
brew uninstall mornigo
```

Uninstall preserves private import history and configuration. It does not delete
your account, imported nights or SD card files.

## Distribution and support

This repository contains the Homebrew formula and usage instructions. Versioned
client bundles, checksums and third-party notices are attached to releases.
Formulae pin the download version and SHA-256 checksum.

When reporting a problem, include the app version and safe event codes. Do not
attach SD files, passwords, session tokens or private account state.

[Mornigo](https://mornigo.com)
