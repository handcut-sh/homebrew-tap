# Handcut Homebrew Tap

Homebrew casks for [Handcut](https://github.com/handcut-sh) apps on macOS.

## Install

```sh
brew install --cask handcut-sh/tap/shinku
brew install --cask handcut-sh/tap/tenon
```

Or tap first:

```sh
brew tap handcut-sh/tap
brew install --cask shinku tenon
```

## Available apps

| App | Description |
|---|---|
| [**Shinku**](https://github.com/handcut-sh/shinku) | Fast, native disk usage analyzer & cleaner that highlights replaceable caches, builds, and AI models in red |
| [**Tenon**](https://github.com/handcut-sh/tenon) | Fast, GPU-accelerated Git client with instant live refresh, worktrees, and rich previews |

A workflow checks the apps' releases every two hours and updates the versions here. To do it by hand, run `./update.sh`.

## License

[MIT](LICENSE)
