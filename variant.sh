# shellcheck shell=bash disable=SC2034 # read by scripts/cef-build.sh
# This branch builds a variant of CEF: CEF with the patches of patches/,
# applied to CEF's tree before CEF patches Chromium, published under the tag
# <version>-<VARIANT> beside main's releases. Sourced by scripts/cef-build.sh.

VARIANT=wayland-embed

# What the release says about the variant.
VARIANT_NOTES="With the open pull requests of chromiumembedded/cef#2804 (#4233, #4391, #4392, #4393), which embed windowed browsers in a Wayland application's own surfaces (CefSettings.wayland_display, cef_window_info_t.parent_wayland_surface and parent_xdg_surface, CefBrowserHost::SetWindowBounds), and CefBrowserHost::WasHidden and SetFocus for embedded browsers on Linux. An experiment, for brwsr; see patches/ for the exact diffs."

# CEF's patcher only warns when a patch to Chromium fails: the build checks
# here, once CEF has patched Chromium, that the variant's patch is in.
variant_check() { [[ -f "$SRC/ui/ozone/platform/wayland/wayland_embedder.h" ]]; }
