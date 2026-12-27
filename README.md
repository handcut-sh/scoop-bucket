# Handcut Scoop Bucket

[Scoop](https://scoop.sh) manifests for [Handcut](https://github.com/handcut-sh) apps on Windows.

## Install

```powershell
scoop bucket add handcut https://github.com/handcut-sh/scoop-bucket
scoop install handcut/shinku
scoop install handcut/tenon
```

## Available apps

| App | Description |
|---|---|
| [**Shinku**](https://github.com/handcut-sh/shinku) | Fast, native disk usage analyzer & cleaner that highlights replaceable caches, builds, and AI models in red |
| [**Tenon**](https://github.com/handcut-sh/tenon) | Fast, GPU-accelerated Git client with instant live refresh, native-speed WSL repos, and worktrees |

A workflow checks the apps' releases every two hours and updates the versions here. To do it by hand, run `./update.sh`.

## License

[MIT](LICENSE)
