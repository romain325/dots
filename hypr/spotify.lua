hl.config({
  decoration = {
    blur = {
      enabled = true,
      size = 8,
      passes = 2,
      new_optimizations = true,
    },
  },
})
hl.window_rule({
  match = {
    class = "spotify",
  },
  opacity = 0.7,
})
