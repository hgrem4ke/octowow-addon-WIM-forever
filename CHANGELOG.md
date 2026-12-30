# Changelog

## 2026-12-31 — Version 3.20.3-octo2

### Fixed
- WIM now shows its tooltips on its own frame instead of the game's `GameTooltip`, so it no longer taints it. Fixes `SharedTooltipTemplates.lua:167: attempt to index local 'color' (a secret table value, while execution tainted by 'WIM')`.

## 2026-12-25 — Version 3.20.3-octo1 import

### Fixed
- Trailing space or dash left by the client on player names in whisper events (`Sources/Utilities/Format.lua`).

### Repository
- Added an English README describing how the addon works.
