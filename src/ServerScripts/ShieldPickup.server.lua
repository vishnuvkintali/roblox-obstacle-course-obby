-- ShieldPickup.server.lua
-- Name any Part "ShieldPickup" — gives player a bubble shield that blocks ONE kill brick hit
-- The shield glows purple and floats. After collecting it a purple sphere appears around the player.

local RunService = game:GetService("RunService")
local Players    = game:GetService("Players")

local function setupShieldPickup(pickup)
    pickup.Anchored    = true
    pickup.BrickColor  = BrickColor.new("Purple")
    pickup.Material    = Enum.Material.Neon
    pickup.Shape       = Enum.PartType.Ball
    pickup.Size        = Vector3.new(3, 3, 3)
    pickup.CanCollide  = false

    local originalPos = pickup.Position
    local collected   = false

    -- Float up and down
    RunService.Heartbeat:Connect(function()
        if not collected then
            pickup.CFrame = CFrame.new(
                originalPos + Vector3.new(0, math.sin(tick() * 2) * 0.5, 0)
            )
        end
    end)

    pickup.Touched:Connect(function(hit)
        if collected then return end
        local character = hit.Parent
        local player    = Players:GetPlayerFromCharacter(character)
        if not player then return end

        -- Don't give a second shield if they already have one
        if character:FindFirstChild("HasShield") then return end

        collected = true
        pickup.Transparency = 1

        -- Add shield tag to character
        local shieldTag      = Instance.new("BoolValue")
        shieldTag.Name       = "HasShield"
        shieldTag.Parent     = character

        -- Add a glowing purple bubble around the player so they can SEE their shield
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bubble           = Instance.new("Part")
            bubble.Name            = "ShieldBubble"
            bubble.Shape           = Enum.PartType.Ball
            bubble.Size            = Vector3.new(6, 6, 6)
            bubble.BrickColor      = BrickColor.new("Purple")
            bubble.Material        = Enum.Material.Neon
            bubble.Transparency    = 0.6
            bubble.CanCollide      = false
            bubble.Anchored        = false
            bubble.Parent          = character

            local weld             = Instance.new("WeldConstraint")
            weld.Part0             = hrp
            weld.Part1             = bubble
            weld.Parent            = bubble
        end

        print(player.Name .. " picked up a SHIELD!")

        -- Respawn pickup after 15 seconds
        task.wait(15)
        pickup.Transparency = 0
        collected = false
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "ShieldPickup" then setupShieldPickup(obj) end
end
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "ShieldPickup" then setupShieldPickup(obj) end
end)
