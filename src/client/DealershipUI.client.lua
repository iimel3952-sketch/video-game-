-- Dealership list UI placeholder wired to BuyVehicle remote
local RS=game:GetService('ReplicatedStorage'); local Vehicles=require(RS:WaitForChild('TruckLife').Vehicles)
for _,v in ipairs(Vehicles) do print(v.model, v.price, v.hp..'HP') end
