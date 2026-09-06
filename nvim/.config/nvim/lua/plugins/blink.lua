return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      ["<Tab>"] = { "accept", "fallback" },
      ["<Enter>"] = { "fallback" }, -- Remove accept from Enter
    },
  },
}
