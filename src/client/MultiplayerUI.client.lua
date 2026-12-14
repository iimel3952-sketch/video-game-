-- Multiplayer UI: players online, convoy, truck meet buttons
local Players=game:GetService("Players")
print("Players online:",#Players:GetPlayers())
Players.PlayerAdded:Connect(function(p) print(p.Name.." joined") end)
