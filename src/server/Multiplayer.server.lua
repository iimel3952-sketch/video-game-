-- Multiplayer: convoys, truck meets, clubs, leaderboards, private/public servers (Roblox native)
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local convoy=Instance.new("RemoteEvent",RS); convoy.Name="Convoy"
local meet=Instance.new("RemoteEvent",RS); meet.Name="TruckMeet"
Players.PlayerAdded:Connect(function(p)
  local ls=p:WaitForChild("leaderstats")
  local wins=Instance.new("IntValue",ls); wins.Name="Wins"; wins.Value=0
  print(p.Name.." joined TRUCK LIFE USA multiplayer, server players:",#Players:GetPlayers())
end)
convoy.OnServerEvent:Connect(function(p,action) print(p.Name,"convoy",action) end)
meet.OnServerEvent:Connect(function(p) print(p.Name,"joined truck meet") end)
