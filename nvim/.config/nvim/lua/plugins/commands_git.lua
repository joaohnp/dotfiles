-- ~/.config/nvim/lua/plugins/commands_git.lua
return {
  "GitConfig/GitConfig", -- ou qualquer plugin dummy, já que este é só configuração
  lazy = false,
  config = function()
    vim.api.nvim_create_user_command("BranchFromDev", function(opts)
      local branch_name = opts.fargs[1]
      if not branch_name or branch_name == "" then
        vim.notify("Erro: Nome da branch não fornecido. Uso: :BranchFromDev <nome>", vim.log.levels.ERROR)
        return
      end

      local function run_cmd(cmd)
        vim.notify("Executando: " .. cmd, vim.log.levels.INFO)
        local output = vim.fn.systemlist(cmd .. " 2>&1")
        if vim.v.shell_error ~= 0 then
          vim.notify("ERRO ao executar o comando: " .. cmd, vim.log.levels.ERROR)
          for _, line in ipairs(output) do
            vim.notify(line, vim.log.levels.ERROR)
          end
          return false
        end
        return true
      end

      -- Executa os comandos git em sequência
      if not run_cmd("git fetch") then
        return
      end
      if not run_cmd("git checkout develop") then
        return
      end
      if not run_cmd("git pull origin develop") then
        return
      end
      if not run_cmd("git checkout -b " .. branch_name) then
        return
      end

      vim.notify("✅ Pronto! Nova branch criada: " .. branch_name, vim.log.levels.INFO)
    end, {
      nargs = 1,
      desc = "Cria uma nova branch a partir de develop: BranchFromDev <nome-da-branch>",
      complete = function()
        -- Autocompletar customizado para branches existentes (opcional)
        local branches = vim.fn.systemlist("git branch -r --format='%(refname:short)' 2>/dev/null")
        return vim.tbl_filter(function(branch)
          return branch ~= "" and not branch:match("HEAD")
        end, branches)
      end,
    })
  end,
}
