-- Garage tiers and saved builds via DataStore handled in Main; garage spawn pads
local pads={} for i=1,8 do local p=Instance.new('Part',workspace); p.Name='GaragePad'..i; p.Size=Vector3.new(14,1,24); p.Position=Vector3.new(i*20,0,-100); p.Anchored=true; pads[i]=p end
