local RS=game:GetService('ReplicatedStorage'); local Jobs=require(RS.TruckLife.Jobs)
local ev=Instance.new('RemoteEvent',RS); ev.Name='CompleteJob'
ev.OnServerEvent:Connect(function(p,id) for _,j in ipairs(Jobs) do if j.id==id then p.leaderstats.Money.Value+=j.pay end end end)
