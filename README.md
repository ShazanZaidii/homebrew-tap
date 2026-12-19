# Homebrew tap

[AirBridge](https://github.com/ShazanZaidii/AirBridge) for the Mac:

```
brew tap shazanzaidii/tap && brew trust shazanzaidii/tap && brew install --cask airbridge
```

Homebrew 7 installs from a tap only once you've tapped it and said you trust it; both are one-time.

AirBridge updates itself. To remove it and everything it keeps:

```
brew uninstall --zap airbridge
```
