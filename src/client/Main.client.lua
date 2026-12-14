-- Client UI: main menu buttons (Play, Garage, Dealership, Customization, Jobs, Modes, Map, Settings)
local player=game.Players.LocalPlayer; local gui=Instance.new("ScreenGui",player.PlayerGui); gui.Name="TruckLifeUI"
local title=Instance.new("TextLabel",gui); title.Size=UDim2.new(0,420,0,60); title.Position=UDim2.new(0,20,0,20); title.Text="TRUCK LIFE USA"; title.TextScaled=true; title.BackgroundTransparency=1; title.TextColor3=Color3.new(1,1,1)
local menus={"Play","Garage","Dealership","Customization","Engine Builder","Wheel & Tire","Bed Builder","Paint Studio","Trailer Builder","Jobs","Game Modes","Map","Settings"}
for i,name in ipairs(menus) do local b=Instance.new("TextButton",gui); b.Size=UDim2.new(0,220,0,44); b.Position=UDim2.new(0,20,0,90+i*50); b.Text=name; b.BackgroundColor3=Color3.fromRGB(20,20,25); b.TextColor3=Color3.new(1,1,1)
 b.MouseButton1Click:Connect(function() print("Menu:",name) end) end
