local Lighting=game:GetService('Lighting')
while true do local t=Lighting.ClockTime; Lighting.Brightness=(t>6 and t<19) and 2 or 0.6; task.wait(5) end
