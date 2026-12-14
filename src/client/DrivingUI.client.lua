-- Speedometer / RPM / gear HUD
local player=game.Players.LocalPlayer; local gui=Instance.new("ScreenGui",player.PlayerGui)
local label=Instance.new("TextLabel",gui); label.Size=UDim2.new(0,260,0,60); label.Position=UDim2.new(1,-280,1,-80); label.BackgroundTransparency=0.4; label.TextColor3=Color3.new(1,1,1); label.TextScaled=true
game:GetService("RunService").RenderStepped:Connect(function()
 local hum=player.Character and player.Character:FindFirstChildOfClass("Humanoid"); local seat=hum and hum.SeatPart
 if seat and seat:IsA("VehicleSeat") then label.Text=math.floor(seat.Velocity.Magnitude*2.2).." MPH" else label.Text="" end end)
