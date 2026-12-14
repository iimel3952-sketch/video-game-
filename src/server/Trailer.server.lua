-- Trailer spawn + hitch: weld trailer to truck bed
local M={} function M.attach(truck,trailer) local w=Instance.new('WeldConstraint',trailer); w.Part0=truck:FindFirstChild('Bed'); w.Part1=trailer:FindFirstChild('Hitch') end return M
