return {
  "sphamba/smear-cursor.nvim",
  -- pinned: main is broken as of Sep 2026, see issue #179
  commit = "507b9ed5a133bf8c19d30aef8f8ee8512d0ca6bf",
  event = "VeryLazy",
  opts = {
    stiffness = 0.8,
    trailing_stiffness = 0.5,
    distance_stop_animating = 0.5,
  },
}
