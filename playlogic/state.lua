local utils = require "playlogic.utils"

local M = utils.new_class({
    params = {},
    update_proc = function() end,
})

function M:link_param(param)
  if not self.params then
    self.params = {}
  end
  table.insert(self.params, param)
end

function M:on_update(proc)
  self.update_proc = proc
end

return M
