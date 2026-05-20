-- JumpPad.server.lua
-- Name any Part "JumpPad" — player jumps WAY higher for 5 seconds when they touch it!

local Players           = game:GetService("Players")
local DEFAULT_JUMPPOWER = 50   -- normal Roblox jump power
local BOOST_JUMPPOWER   = 120  -- boosted jump power
local BOOST_DURATION    = 5    -- seconds the boost lasts

local function setupJumpPad(pad)
    pad.Anchored   = true
    pad.BrickColor = BrickColor.new("Bright blue")
    pad.Material   = Enum.Material.Neon

    local billboard       = Instance.new("BillboardGui")
    billboard.Size        = UDim2.new(0, 80, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Parent      = pad

    local label           = Instance.new("TextLabel")
    label.Size            = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3      = Color3.fromRGB(0, 150, 255)
    label.TextScaled      = true
    label.Font            = Enum.Font.GothamBold
    label.Text            = "🦘 JUMP!"
    label.Parent          = billboard

    pad.Touched:Connect(function(hit)
        local character = hit.Parent
        local player    = Players:GetPlayerFromCharacter(character)
        local humanoid  = character:FindFirstChildWhichIsA("Humanoid")
        if not humanoid or not player then return end

        if character:FindFirstChild("JumpBoostActive") then return end

        local tag    = Instance.new("BoolValue")
        tag.Name     = "JumpBoostActive"
        tag.Parent   = character

        humanoid.JumpPower = BOOST_JUMPPOWER
        print(player.Name .. " got a jump boost!")

        task.wait(BOOST_DURATION)

        if humanoid and humanoid.Parent then
            humanoid.JumpPower = DEFAULT_JUMPPOWER
        end
        tag:Destroy()
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "JumpPad" then setupJumpPad(obj) end
end
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "JumpPad" then setupJumpPad(obj) end
end)
