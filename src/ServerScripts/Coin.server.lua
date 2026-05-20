-- Coin.server.lua
-- Name any Part "Coin" — player collects it and gets +1 coin on the leaderboard
-- The coin spins, glows gold, and disappears when grabbed then comes back after 10 seconds

local RunService = game:GetService("RunService")
local Players    = game:GetService("Players")

local function setupCoin(coin)
    coin.Anchored      = true
    coin.BrickColor    = BrickColor.new("Bright yellow")
    coin.Material      = Enum.Material.Neon
    coin.Shape         = Enum.PartType.Cylinder
    coin.Size          = Vector3.new(0.3, 2, 2)
    coin.CanCollide    = false  -- player walks through it (touch still works)

    local originalPosition = coin.Position
    local collected        = false

    -- Spin the coin forever
    RunService.Heartbeat:Connect(function(dt)
        if not collected then
            coin.CFrame = CFrame.new(originalPosition)
                * CFrame.Angles(0, tick() * 2, math.rad(90))
        end
    end)

    -- Collect on touch
    coin.Touched:Connect(function(hit)
        if collected then return end
        local character = hit.Parent
        local player    = Players:GetPlayerFromCharacter(character)
        if not player then return end

        local leaderstats = player:FindFirstChild("leaderstats")
        local coins       = leaderstats and leaderstats:FindFirstChild("Coins")
        if coins then
            coins.Value = coins.Value + 1
            print(player.Name .. " collected a coin! Total: " .. coins.Value)
        end

        -- Hide the coin
        collected          = true
        coin.Transparency  = 1
        coin.CanCollide    = false

        -- Bring it back after 10 seconds
        task.wait(10)
        coin.Transparency = 0
        collected         = false
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "Coin" then setupCoin(obj) end
end
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "Coin" then setupCoin(obj) end
end)
