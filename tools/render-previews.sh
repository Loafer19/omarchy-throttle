#!/usr/bin/env bash
# Render the marketplace/README previews offscreen with made-up data:
#   tools/render-previews.sh [OUT_DIR]      (default: the repo root)
# Runs the real Panel.qml and BarWidget.qml in Quickshell (QT_QPA_PLATFORM=offscreen) against
# tests/preview/FakeStore.qml, a made-up store, so nothing from this machine
# (interfaces, apps, traffic) ends up in the images. Needs qs and the
# Omarchy shell (Commons, Ui); skips cleanly without them. Colors follow the
# active Omarchy theme.
# tmp, cfg and out are shared with vendor/yoyo-ui/preview/lib.sh.
# shellcheck disable=SC2034,SC2154
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
out=$(mkdir -p "${1:-$root}" && cd "${1:-$root}" && pwd)
# Skip checks, the config dir (Omarchy's Commons and Ui, the KeyboardPanel stub,
# a copy of this plugin) and the offscreen qs run come from the vendored
# yoyo-ui preview kit (vendor/yoyo-ui/preview/lib.sh); the images are ours.
# shellcheck source=/dev/null
source "$root/vendor/yoyo-ui/preview/lib.sh"
yoyo_preview_init throttle
trap 'rm -rf "$tmp"' EXIT
yoyo_preview_stage "$root"
cp "$root/tests/preview/shell.qml" "$cfg/shell.qml"
cp "$root/tests/preview/bar.qml" "$cfg/bar.qml"

render() { yoyo_preview_render "$@"; }
render preview.png shell.qml PREVIEW_TAB=limits PREVIEW_SUB=apps
render preview-detail.png shell.qml PREVIEW_TAB=limits PREVIEW_SUB=apps PREVIEW_DETAIL=heroic
render preview-live.png shell.qml PREVIEW_TAB=traffic PREVIEW_SUB=live
render preview-stats.png shell.qml PREVIEW_TAB=traffic PREVIEW_SUB=week
render preview-settings.png shell.qml PREVIEW_TAB=settings
render preview-bar.png bar.qml
