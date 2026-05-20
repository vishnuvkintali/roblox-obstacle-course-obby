-- CheckpointHandler.server.lua
-- This script handles CHECKPOINTS — safe spots the player respawns at if they fall

-- HOW TO USE:
-- In Roblox Studio, name your checkpoint parts like: "Checkpoint1", "Checkpoint2", etc.
-- Put them all inside a Folder named "Checkpoints" inside Workspace

local checkpointsFolder = workspace:WaitForChild("Checkpoints")
local Players = game:GetService("Players")

-- Loop through every checkpoint in the folder
for i, checkpoint in ipairs(checkpointsFolder:GetChildren()) do

    -- When a player TOUCHES a checkpoint...
    checkpoint.Touched:Connect(function(hit)

        -- Figure out which player touched it
        local character = hit.Parent
        local player = Players:GetPlayerFromCharacter(character)

        if player then
            local leaderstats = player:FindFirstChild("leaderstats")
            local stage = leaderstats and leaderstats:FindFirstChild("Stage")

            -- Get the checkpoint number from its name (e.g. "Checkpoint3" → 3)
            local checkpointNumber = tonumber(checkpoint.Name:match("%d+"))

            -- Only update stage if this checkpoint is FURTHER than where they are now
            if stage and checkpointNumber and checkpointNumber > stage.Value then
                stage.Value = checkpointNumber
                print(player.Name .. " reached Stage " .. checkpointNumber .. "!")

                -- Move their spawn point to this checkpoint
                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                if humanoidRootPart then
                    humanoidRootPart.CFrame = checkpoint.CFrame + Vector3.new(0, 5, 0)
                end
            end
        end
    end)
end
