local M = {}

-- Default configuration
local config = {
  mode = "float", -- "float" or "buffer"
  cmd = "arduino-tui", -- default command (should be in PATH)
  float_opts = {
    width = 0.8,
    height = 0.8,
    border = "rounded",
    title = " Arduino TUI ",
  },
}

-- Setup function for user configuration
function M.setup(opts)
  if opts then
    config = vim.tbl_deep_extend("force", config, opts)
  end
  
  -- Create user command
  vim.api.nvim_create_user_command("ArduinoTui", function()
    M.open()
  end, {})
end

-- Helper to create a centered floating window
local function create_floating_window()
  local stats = vim.api.nvim_list_uis()[1]
  local width = math.floor(stats.width * config.float_opts.width)
  local height = math.floor(stats.height * config.float_opts.height)
  local col = math.floor((stats.width - width) / 2)
  local row = math.floor((stats.height - height) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = col,
    row = row,
    style = "minimal",
    border = config.float_opts.border,
    title = config.float_opts.title,
    title_pos = "center",
  })

  return buf, win
end

-- Helper to create a dedicated buffer
local function create_buffer_window()
  vim.cmd("enew")
  local buf = vim.api.nvim_get_current_buf()
  local win = vim.api.nvim_get_current_win()
  
  -- Set some buffer options for a better TUI experience
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].swapfile = false
  vim.bo[buf].bufhidden = "wipe"
  
  return buf, win
end

-- Core function to open the TUI
function M.open()
  local buf, win
  
  if config.mode == "float" then
    buf, win = create_floating_window()
  else
    buf, win = create_buffer_window()
  end

  -- Start terminal
  local cmd = config.cmd
  
  -- Handle relative paths by checking current working directory
  if vim.fn.executable(cmd) == 0 then
    local expanded_cmd = vim.fn.fnamemodify(cmd, ":p")
    if vim.fn.executable(expanded_cmd) == 1 then
        cmd = expanded_cmd
    else
        vim.api.nvim_err_writeln("Arduino TUI binary not found: " .. cmd)
        return
    end
  end

  vim.fn.termopen(cmd, {
    on_exit = function(_, exit_code, _)
      if vim.api.nvim_win_is_valid(win) then
        if config.mode == "float" then
          vim.api.nvim_win_close(win, true)
        end
      end
      if exit_code ~= 0 then
        vim.api.nvim_err_writeln("Arduino TUI exited with code: " .. exit_code)
      end
    end
  })

  -- Enter insert mode automatically for the TUI
  vim.cmd("startinsert")
end

return M
