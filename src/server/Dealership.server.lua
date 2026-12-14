-- Buy vehicle: server checks money, adds owned
local RS=game:GetService('ReplicatedStorage'); local Vehicles=require(RS.TruckLife.Vehicles)
local ev=Instance.new('RemoteEvent',RS); ev.Name='BuyVehicle'
ev.OnServerEvent:Connect(function(p,id) for _,v in ipairs(Vehicles) do if v.id==id and p.leaderstats.Money.Value>=v.price then p.leaderstats.Money.Value-=v.price; p:SetAttribute('Truck',id) end end end)
