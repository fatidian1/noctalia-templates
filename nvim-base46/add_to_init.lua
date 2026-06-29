local signal = vim.uv.new_signal()
if signal ~= nil then
  vim.uv.signal_start(
    signal,
    "sigusr1",
    vim.schedule_wrap(function()
      if require("nvconfig").base46.theme == "noctalia" then
        package.loaded['themes.noctalia'] = nil
        require('themes.noctalia')
        require("base46").compile()
        require("base46").load_all_highlights()
      end
    end)
  )
end

