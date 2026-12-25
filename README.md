# scbang/homebrew-tap

| Formula | What it is |
|---|---|
| [wifi-throttle](https://github.com/scbang/wifi-throttle) | Menu bar app that limits Wi-Fi speed per network |
| [runcat-gpu-metrics](https://github.com/scbang/runcat-gpu-metrics) | Apple Silicon GPU metrics for RunCat Neo |

## wifi-throttle

```sh
brew install scbang/tap/wifi-throttle
wifi-throttle setup
```

Run `wifi-throttle setup` again after every upgrade. Before `brew uninstall wifi-throttle`, run `wifi-throttle remove`.

## runcat-gpu-metrics

```sh
brew install scbang/tap/runcat-gpu-metrics
runcat-gpu-metrics --once
```

In RunCat Neo, add `~/.runcat/gpu.json` as a Custom Metrics source, then run `brew services start runcat-gpu-metrics`.

The formulae follow new releases automatically, once a day.
