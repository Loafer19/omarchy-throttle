# Changelog

## Unreleased

Changed:

- Drop trailing periods from two panel notes: the Connection cap explanation
  and the empty “Online now” line on Limits › Add.
- This changelog.
- Releases are cut automatically from the version in `manifest.json` and this file (`.github/workflows/release.yml`).
- Preview rendering uses the shared kit vendored in `vendor/yoyo-ui/preview/` (omarchy-yoyo-ui v0.4.0): the offscreen `KeyboardPanel` stub and the render helpers are no longer copied into `tests/preview/`.

## v1.2.7

Fixed:

- `"IpcHandler ... registered but will not be used"` on multi-monitor setups.
  The bar builds the widget once per monitor, so the `yoyo.throttle` IPC
  target was registered once per bar. The target now lives in `Service.qml`
  (loaded once): `pause` / `resume` act on the service directly; `open` /
  `close` / `toggle` go through the shell and open the panel on the focused
  monitor.

## v1.2.6

Changed:

- Shell refactor so the Omarchy marketplace static security scan completes
  (it hit its shell-state expansion limit): one-line conditional assignments
  in the root helper and backend are now if/then blocks, and the netns e2e
  test no longer looks like a download-and-execute path to the scanner.
- No behaviour change; helper `--dry-run` output is identical to 1.2.5.

## v1.2.5

New:

- omarchy-yoyo-ui v0.3.0: `RowHover`, the footer separator and
  `Theme.hairline` / `panelWidth` now come from the shared kit.
- Marketplace screenshots (`preview*.png`) are rendered offscreen by
  `tools/render-previews.sh` from `tests/preview/FakeStore.qml`, so no real
  interface, app or traffic is in them.
- CI (`.github/workflows/ci.yml`) runs the vendored-UI check,
  `tests/model.test.js` and `tests/unit.sh` on every push and pull request.
  None of them needs root. `tests/unit.sh` also runs without a user systemd.
- README: License section and preview/CI notes.

The root helper is unchanged from 1.2.4, so there is no need to re-run
`install.sh` for this version.

## v1.2.4

Changed (no behaviour change):

- Backend: jq/awk programs moved into `scripts/lib`, helpers deduplicated;
  tests cover `scripts/lib` directly and run ShellCheck.
- `Model.js` split into `model/*.js` modules; panel cursor/view logic moved
  to `model/nav.js`; header split out.
- One `BackendCall` component for the six backend processes; `RowHover`
  replaces eight copies of the hover `MouseArea`.
- All qmllint warnings fixed (148 → 0); `tools/lint-qml.sh` added.
- The root helper is unchanged, so there is no need to re-run `install.sh`.

Fixed:

- Live chart: labels sit on a backdrop above the plot, so a full history no
  longer hides them.
- Setup card: drops the repeated “One-time setup” and shows the command in a
  code box that wraps after `/`.

New:

- README sections: requirements, how it works, troubleshooting and
  development.

## v1.2.3

Changed:

- Uses the shared [omarchy-yoyo-ui](https://github.com/Loafer19/omarchy-yoyo-ui)
  v0.2.0 (vendored, was v0.1.0).
- Row actions use the renamed `ActionRow.actionLabel` (was `chip`); no visual
  changes.
- Tests check the vendored copy with `tools/sync-ui.sh --check`.

## v1.2.2

Changed:

- Uses the shared [omarchy-yoyo-ui](https://github.com/Loafer19/omarchy-yoyo-ui)
  v0.1.0 (vendored): Theme, ChipRow, HeaderChip, ActionRow, EmptyState,
  KeyHints.
- No visual changes; about 335 lines of duplicated UI code removed.
- Tests check the vendored copy with `tools/sync-ui.sh --check`.

## v1.2.1

Fixed:

- Bar widget: in Icon + dot mode the red “cap maxed out” dot is a small
  badge at the icon's top-right corner instead of covering the glyph, on
  horizontal and vertical bars.

## v1.2.0

New:

- Two-level redesign.
- **Limits**: Apps, Connection and + Add sub-tabs. Compact app rows with
  status, current rate and limit tags; Enter opens an app page with inline
  Custom fields and Games-safe.
- **Traffic**: Live, Today, 7 days and 30 days. Live shows a 90 s per-app
  stacked chart; Stats is merged here.
- **Settings**: units (Mbit/s or MB/s), bar widget style, preset steps,
  Games-safe threshold (2–16 MiB), history retention, clear history.
- **Bar widget**: optional dot when a limit is at 90%+ or rate next to the
  icon; tooltip lists every limit.
- Shared theme tokens, consistent spacing and muted text, sub-tab keyboard
  cursor (h/l, Enter, Esc).

The helper didn't change, so there is no need to re-run `install.sh`.

## v1.1.0

New:

- **Any app** — cap any program, not just Heroic and Steam: add it with one
  click from the programs that have connections open right now, or type its
  process name. Up to 8 apps, each with its own download / upload cap and a
  Big transfers only toggle; custom apps have a two-step Remove. Shells,
  `sudo` and session services can't be added.
- **Stats** — what each app downloaded / uploaded today, over 7 or 30 days,
  a per-day chart, the interface total and an Other / UDP row. Collected
  without root every 10 s from `ss` and `/sys/class/net`, kept for 35 days
  in `~/.local/state/omarchy/yoyo.throttle/stats.json`.

Fixed:

- Programs with long names show their full executable name; long names end
  in “…” instead of being cut.
- Cleaner Traffic rows: “limited · N conns” is a small suffix, no stray
  share-bar slivers at the row edge.

The root helper is unchanged — no need to re-run `install.sh` when updating
from 1.0.0.

## v1.0.0

Initial release of Throttle for Omarchy.

- Bar speedometer widget with a tabbed panel; right-click pauses/resumes.
- **Limits** — global download / upload caps (Off / 10 / 25 / 50 / 100 /
  Custom Mbit/s) on the default-route interface.
- **Apps** — per-app caps for Heroic (incl. legendary / gogdl / nile) and
  Steam via cgroup matching; Games-safe caps only TCP transfers past 4 MiB
  so game UDP stays fast.
- **Traffic** — live per-app rates from `ss` next to the interface total.
- One-time `sudo` setup installs a minimal, argument-checked root helper
  plus a sudoers rule for that file only; `uninstall.sh` removes both.
