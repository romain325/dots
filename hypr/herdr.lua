-- herdr-app draws an opaque surface on Linux; fade the whole window so the blurred wallpaper shows
hl.window_rule({
  match = {
    class = "herdr-app",
  },
  opacity = "0.93 0.85", -- active inactive
})
