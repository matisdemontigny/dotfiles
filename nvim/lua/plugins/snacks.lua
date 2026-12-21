return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    dashboard = {
			width = 60,
			sections = {
				{ section = "keys", padding = 2, gap = 1 },
				{ section = "startup" }
			}
		},
  }
}
