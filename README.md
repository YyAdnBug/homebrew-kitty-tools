# homebrew-kitty-tools

[Kitty Tools](https://github.com/YyAdnBug/kitty-tools) macOS 版的 Homebrew Cask（Apple 芯片和 Intel 都能装，macOS 15 起）。

```bash
brew install --cask yyadnbug/kitty-tools/kitty-tools
```

- App 没有公证，第一次打开会被系统拦下：到「系统设置 › 隐私与安全」里点「仍要打开」。
- 之后在 App 里更新，或运行 `brew upgrade --cask kitty-tools`。
- 已经手动装过的，加 `--adopt` 交给 Homebrew 管，不用重装。
- `brew uninstall --zap` 不删 `~/Library/Application Support/com.yy.kitty-tools.native`（剪贴板历史、便签和备份）。

每次正式版发布后，由 kitty-tools 仓库 `macos` 分支的 `macos/publish-homebrew.sh` 更新版本和 SHA256。

## English

Homebrew Cask for the macOS version of [Kitty Tools](https://github.com/YyAdnBug/kitty-tools) (Apple silicon and Intel, macOS 15 or later).

```bash
brew install --cask yyadnbug/kitty-tools/kitty-tools
```

- The app isn’t notarized, so macOS blocks it the first time you open it. Go to System Settings › Privacy & Security and click “Open Anyway”.
- After that, update it from the app or run `brew upgrade --cask kitty-tools`.
- Already installed it by hand? Add `--adopt` to let Homebrew manage it without reinstalling.
- `brew uninstall --zap` keeps `~/Library/Application Support/com.yy.kitty-tools.native` (clipboard history, notes and backups).

After each release, `macos/publish-homebrew.sh` on the `macos` branch of the kitty-tools repository updates the version and SHA256.
