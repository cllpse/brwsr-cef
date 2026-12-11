# shellcheck shell=bash disable=SC2034 # read by scripts/cef-build.sh
# This branch builds a variant of CEF: CEF with the patches of patches/,
# applied to CEF's tree before CEF patches Chromium, published under the tag
# <version>-<VARIANT> beside main's releases. Sourced by scripts/cef-build.sh.

# The builds the spike compared had names of their own (wayland-embed,
# -rgbx, -opaque, -buflog); this one is what brwsr ships with.
VARIANT=embedded

# What the release says about the variant.
VARIANT_NOTES="With the open pull requests of chromiumembedded/cef#2804 (#4233, #4391, #4392, #4393), which embed windowed browsers in a Wayland application's own surfaces (CefSettings.wayland_display, cef_window_info_t.parent_wayland_surface and parent_xdg_surface, CefBrowserHost::SetWindowBounds), and what brwsr adds for embedded browsers on Linux: CefBrowserHost::WasHidden and SetFocus, subsurfaces under the application's own, and SetWindowlessFrameRate with each frame's damage reported, and opaque frames in RGBX_8888 with --brwsr-opaque-rgbx. What brwsr runs on; see patches/ for the exact diffs."

# CEF's patcher only warns when a patch to Chromium fails: the build checks
# here, once CEF has patched Chromium, that the variant's patch is in.
variant_check() {
  grep -qs SetEmbeddedWindowFrameCallback "$SRC/ui/ozone/platform/wayland/wayland_embedder.h" &&
    grep -qs wl_subsurface_place_above "$SRC/ui/ozone/platform/wayland/host/wayland_embedded_window.cc" &&
    grep -qs brwsr-opaque-rgbx "$SRC/ui/ozone/platform/wayland/host/wayland_screen.cc" &&
    grep -qs brwsr-opaque-rgbx "$SRC/ui/ozone/platform/wayland/host/wayland_embedded_window.cc" &&
    grep -qs brwsr-opaque-rgbx "$SRC/ui/ozone/platform/wayland/host/wayland_window.cc" &&
    grep -qs "other_surface == surface" "$SRC/ui/ozone/platform/wayland/host/wayland_window_manager.cc"
}
