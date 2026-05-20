-- SpeedPad.server.lua
-- Name any Part "SpeedPad" — player runs super fast for 5 seconds when they touch it!

local Players        = game:GetService("Players")
local DEFAULT_SPEED  = 16   -- normal Roblox walk speed
local BOOST_SPEED    = 50   -- boosted walk speed
local BOOST_DURATION = 5    -- seconds the boost lasts

local function setupSpeedPad(pad)
    pad.Anchored   = true
    pad.BrickColor = BrickColor.new("Lime green")
    pad.Material   = Enum.Material.Neon

    -- Add an arrow/label so players know what it does
    local billboard      = Instance.new("BillboardGui")
    billboard.Size       = UDim2.new(0, 80, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Parent     = pad

    local label          = Instance.new("TextLabel")
    label.Size           = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3     = Color3.fromRGB(0, 255, 0)
    label.TextScaled     = true
    label.Font           = Enum.Font.GothamBold
    label.Text           = "⚡ SPEED!"
    label.Parent         = billboard

    pad.Touched:Connect(function(hit)
        local character = hit.Parent
        local player    = Players:GetPlayerFromCharacter(character)
        local humanoid  = character:FindFirstChildWhichIsA("Humanoid")
        if not humanoid or not player then return end

        -- Don't stack boosts
        if character:FindFirstChild("SpeedBoostActive") then return end

        local tag        = Instance.new("BoolValue")
        tag.Name         = "SpeedBoostActive"
        tag.Parent       = character

        humanoid.WalkSpeed = BOOST_SPEED
        print(player.Name .. " got a speed boost!")

        task.wait(BOOST_DURATION)

        -- Only reset if the character still exists
        if humanoid and humanoid.Parent then
            humanoid.WalkSpeed = DEFAULT_SPEED
        end
        tag:Destroy()
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "SpeedPad" then setupSpeedPad(obj) end
end
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "SpeedPad" then setupSpeedPad(obj) end
end)
