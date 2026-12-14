-- Spawns a drivable truck model from parts; customization changes color, lift, wheel/tire size, bed length
local M={}
function M.spawn(build,vehicle,position)
 local model=Instance.new("Model"); model.Name=vehicle.model
 local body=Instance.new("Part",model); body.Name="Body"; body.Size=Vector3.new(7,3,18); body.Position=position+Vector3.new(0,3+(build.lift or 0)*0.2,0); body.Color=Color3.fromRGB(build.paint.r,build.paint.g,build.paint.b)
 local cab=Instance.new("Part",model); cab.Name="Cab"; cab.Size=Vector3.new(6.5,3,7); cab.Position=body.Position+Vector3.new(0,2.5,3); cab.Color=body.Color
 local bedLen=build.bed=="Long" and 9 or build.bed=="Short" and 5 or 7
 local bed=Instance.new("Part",model); bed.Name="Bed"; bed.Size=Vector3.new(7,1.5,bedLen); bed.Position=body.Position+Vector3.new(0,1,-6); bed.Color=body.Color
 local seat=Instance.new("VehicleSeat",model); seat.Position=cab.Position; seat.MaxSpeed=60+(vehicle.hp/10); seat.Torque=vehicle.torque
 for _,off in ipairs({Vector3.new(-3.5,1,6),Vector3.new(3.5,1,6),Vector3.new(-3.5,1,-6),Vector3.new(3.5,1,-6)}) do
  local w=Instance.new("Part",model); w.Name="Wheel"; w.Shape=Enum.PartType.Cylinder; local s=(build.tireSize or 35)/12; w.Size=Vector3.new(2,s,s); w.Position=position+off; w.Color=Color3.fromRGB(15,15,15) end
 model.Parent=workspace; return model
end
return M
