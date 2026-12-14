-- Apply paint/lift/bed/wheel changes to player's truck model parts
local RS=game:GetService('ReplicatedStorage'); local ev=Instance.new('RemoteEvent',RS); ev.Name='Customize'
ev.OnServerEvent:Connect(function(p,data) local truck=workspace:FindFirstChild(p.Name..'Truck'); if not truck then return end
 if data.paint then for _,part in ipairs(truck:GetDescendants()) do if part:IsA('BasePart') and part.Name~='Wheel' then part.Color=Color3.fromRGB(data.paint.r,data.paint.g,data.paint.b) end end end end)
