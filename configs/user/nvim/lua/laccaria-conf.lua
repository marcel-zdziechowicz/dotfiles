local allowed_origins = {
  ["ssh://git.laccaria.pl/Laccaria/laccaria-page"] = true,
  ["ssh://git.laccaria.pl/Laccaria/laccaria-page.git"] = true,
}

vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("LaccariaProjectConfig", {
    clear = true,
  }),
  once = true,
  callback = function()
    if vim.fn.executable("git") ~= 1 then
      return
    end

    local root = vim.fs.root(vim.fn.getcwd(), ".git")
    if not root then
      return
    end

    root = vim.uv.fs_realpath(root)
    if not root then
      return
    end

    local result = vim.system({
      "git",
      "-C",
      root,
      "config",
      "--local",
      "--get",
      "remote.origin.url",
    }, { text = true }):wait(1000)

    if result.code ~= 0 then
      return
    end

    local origin = vim.trim(result.stdout or "")
    if not allowed_origins[origin] then
      return
    end

    local path = root .. "/.nvim/init.lua"

		-- Do not execute configuration redirected through symlinks.
    if vim.uv.fs_realpath(path) ~= path then
      return
    end

		-- Demand trust from current file content.
    local source = vim.secure.read(path)
    if not source then
      return
    end

    local chunk, err = load(source, "@" .. path, "t")
    if chunk then
      local ok, execution_error = pcall(chunk)
      if ok then
        return
      end
      err = execution_error
    end

    vim.notify(
      "Error .nvim/init.lua:\n" .. tostring(err),
      vim.log.levels.ERROR
    )
  end,
})
