return {
  -- This creates a "fake" plugin that just adds your custom command
  {
    "terminal-split/terminal-split",
    dir = vim.fn.stdpath("config"), -- Point to your config directory
    config = function()
      -- Create the custom command
      vim.api.nvim_create_user_command("TermSplit", function()
        local current_dir = vim.fn.expand("%:p:h")
        vim.cmd("50vsplit")
        vim.cmd("terminal")
        -- Ensure terminal starts in the current file's directory
        vim.fn.chansend(vim.b.terminal_job_id, 'cd "' .. current_dir .. '"\n')
      end, { desc = "Open terminal in vertical split" })
      vim.keymap.set("n", "<leader>tt", function()
        local current_dir = vim.fn.expand("%:p:h")
        vim.cmd("50vsplit")
        vim.cmd("terminal")
        vim.fn.chansend(vim.b.terminal_job_id, 'cd "' .. current_dir .. '"\n')
      end, { desc = "Open terminal in vertical split" })
    end,
  },
}
