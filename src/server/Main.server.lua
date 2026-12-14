-- TRUCK LIFE USA server: data, dealership, spawn, jobs, weather
local Players=game:GetService("Players"); local DSS=game:GetService("DataStoreService"); local RS=game:GetService("ReplicatedStorage"); local Lighting=game:GetService("Lighting")
local Shared=RS:WaitForChild("TruckLife"); local Vehicles=require(Shared.Vehicles); local Custom=require(Shared.Customization); local Jobs=require(Shared.Jobs)
local store=DSS:GetDataStore("TruckLifeUSA_v1")
local function defaultData() return {money=50000,owned={"f150"},builds={},garage=1} end
Players.PlayerAdded:Connect(function(p)
 local ok,data=pcall(function() return store:GetAsync("player_"..p.UserId) end); data=(ok and data) or defaultData()
 local ls=Instance.new("Folder",p); ls.Name="leaderstats"; local m=Instance.new("IntValue",ls); m.Name="Money"; m.Value=data.money
 p:SetAttribute("DataLoaded",true)
end)
Players.PlayerRemoving:Connect(function(p) pcall(function() store:SetAsync("player_"..p.UserId,{money=p.leaderstats.Money.Value}) end) end)
-- Day/night cycle
task.spawn(function() while true do Lighting.ClockTime=(Lighting.ClockTime+0.02)%24; task.wait(2) end end)
print("TRUCK LIFE USA server online: "..#Vehicles.." vehicles, "..#Jobs.." jobs")
