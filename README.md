# Homebrew tap of yedoma-labs

```bash
brew install yedoma-labs/tap/tasmota-cli
brew install yedoma-labs/tap/sippiir
brew install yedoma-labs/tap/boldjoh
```

| Formula | Description | Systems |
| --- | --- | --- |
| [`tasmota-cli`](https://github.com/yedoma-labs/tasmota-cli) | Find Tasmota devices and calibrate their energy readings, also [for AI agents](https://github.com/yedoma-labs/tasmota-cli/blob/main/docs/mcp.md) | macOS 15+ (Apple Silicon, Intel), Linux (x64, arm64) |
| [`sippiir`](https://github.com/yedoma-labs/sippiir) | Find and clean up the disk space that development tools leave behind | macOS 15+ (Apple Silicon, Intel), Linux (x64, arm64) |
| [`boldjoh`](https://github.com/yedoma-labs/boldjoh) | Show which certificates, provisioning profiles and domains expire next | macOS 15+ (Apple Silicon, Intel), Linux (x64, arm64) |

Upgrade with `brew upgrade`.

## Updates

The `update` workflow moves the formulae to the latest releases once a day. To do it right away, run `gh workflow run update -R yedoma-labs/homebrew-tap`.

GitHub turns scheduled workflows off after 60 days without activity in a public repository; turn it on again in the Actions tab.

## Adding a tool

Add `Formula/<name>.rb` and a row to the table above. The workflow keeps a formula up to date without further changes if

- its `url` lines point at assets of a GitHub release,
- the asset names do not contain the version,
- each `url` is followed by its `sha256`.
