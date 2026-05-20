-- KillBrick.server.lua (Updated for Phase 3 — respects Shield)
-- Name any Part "KillBrick" — glows red and kills on touch
-- BUT if the player has a Shield, it destroys the shield instead of killing them!

local function setupKillBrick(part)
    part.BrickColor   = BrickColor.new("Bright red")
    part.Transparency = 0.3
    part.Material     = Enum.Material.Neon

    part.Touched:Connect(function(hit)
        local character = hit.Parent
        local humanoid  = character:FindFirstChildWhichIsA("Humanoid")
        if not humanoid then return end

        local shieldTag    = character:FindFirstChild("HasShield")
        local shieldBubble = character:FindFirstChild("ShieldBubble")

        if shieldTag then
            -- Player has a shield! Block the hit and destroy the shield
            shieldTag:Destroy()
            if shieldBubble then shieldBubble:Destroy() end
            print(character.Name .. "'s shield absorbed the hit!")
        else
            -- No shield — player dies
            humanoid.Health = 0
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "KillBrick" then setupKillBrick(obj) end
end
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "KillBrick" then setupKillBrick(obj) end
end)
