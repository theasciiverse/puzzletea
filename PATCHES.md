# Asciiverse changes

Upstream: github.com/FelineStateMachine/puzzletea (MIT), remote `upstream`,
branch `main` at `33947d6` (2026-05-28; v2.0.1 plus a documentation
commit). Our work is on the `asciiverse` branch. PuzzleTea is one title in
the catalog: its fifteen puzzles share the daily puzzle, the weekly ladder,
levels and stats, so it is not split per game.

## Changes

- **The Create screen fits the window** (`app/screen_create.go`): its key
  hint was one line of 105 columns, which pushed the panel past the right
  edge at 100 columns and below; it now wraps at its
  `•` separators to the panel's width (`wrapFooterHint`), in the drawing
  and in the mouse layout alike. The puzzle tree and the selection now sit
  side by side from 64 columns of content (upstream: 88), so the screen
  also fits in height: whole at 100x30 and from 80x28.

## Release

`.github/workflows/release.yml` replaces upstream's goreleaser workflow
(which publishes to upstream's Homebrew tap). On a `v<upstream>-av.<n>`
tag it builds static binaries for Linux (x86_64, aarch64), macOS and
Windows (x64 and, since v2.0.1-av.2, ARM64), the archives av installs, and .deb, .rpm, .apk and Arch packages
(`asciiverse/nfpm.yaml`). The preview is `asciiverse/record-preview.sh`.
