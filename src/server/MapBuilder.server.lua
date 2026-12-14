-- Builds Texas-inspired areas from parts: Stockyards, Downtown, Speedway, ranches, mud park, drag strip, dealership, shops
local areas={"Fort Worth Stockyards","Downtown Fort Worth","Sundance Square","Texas Motor Speedway","Truck Dealership","Diesel Shop","Tire Shop","Paint Shop","Trailer Dealership","Mega Garage","Drag Strip","Mud Park","Ranch","Farm","Truck Stop","Gas Station","Boat Ramp","Warehouse","Auction"}
local folder=Instance.new("Folder",workspace); folder.Name="TruckLifeMap"
for i,name in ipairs(areas) do local p=Instance.new("Part",folder); p.Name=name; p.Size=Vector3.new(120,1,120); p.Position=Vector3.new((i%5)*180,0,math.floor(i/5)*180); p.Anchored=true; p.Color=Color3.fromRGB(60,60,65)
 local sign=Instance.new("Part",folder); sign.Size=Vector3.new(30,10,1); sign.Position=p.Position+Vector3.new(0,8,-55); sign.Anchored=true end
-- Highways
for i=0,4 do local road=Instance.new("Part",folder); road.Size=Vector3.new(900,0.5,24); road.Position=Vector3.new(360,0.3,i*180); road.Anchored=true; road.Color=Color3.fromRGB(30,30,30) end
