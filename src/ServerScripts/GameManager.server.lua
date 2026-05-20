-- GameManager.server.lua (Phase 5 — creates leaderstats folders only, DataManager loads saved values)
-- Think of this script as building the SHELVES, and DataManager puts the books on them

local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    print(player.Name .. " joined!")

    -- Create the leaderstats folder and value slots
    -- DataManager will fill in the real saved numbers shortly after
    local leaderstats  = Instance.new("Folder")
    leaderstats.Name   = "leaderstats"
    leaderstats.Parent = player

    local stage        = Instance.new("IntValue")
    stage.Name         = "Stage"
    stage.Value        = 1   -- DataManager will overwrite this with the saved value
    stage.Parent       = leaderstats

    local coins        = Instance.new("IntValue")
    coins.Name         = "Coins"
    coins.Value        = 0   -- DataManager will overwrite this with the saved value
    coins.Parent       = leaderstats
end)

Players.PlayerRemoving:Connect(function(player)
    print(player.Name .. " left. Their progress has been saved!")
end)
