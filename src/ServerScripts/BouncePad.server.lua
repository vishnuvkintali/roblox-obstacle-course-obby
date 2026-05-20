-- BouncePad.server.lua
-- Makes any Part named "BouncePad" launch the player HIGH into the air
-- HOW TO USE: Name any Part "BouncePad" in Workspace

local function setupBouncePad(pad)
    pad.Anchored   = true
    pad.BrickColor = BrickColor.new("Bright yellow")
    pad.Material   = Enum.Material.Neon

    -- How high the player gets launched — bigger = higher
    local BOUNCE_FORCE = 120

    pad.Touched:Connect(function(hit)
        local character = hit.Parent
        local humanoid  = character:FindFirstChildWhichIsA("Humanoid")
        local hrp       = character:FindFirstChild("HumanoidRootPart")

        if humanoid and hrp then
            -- Launch the player upward by setting their vertical velocity
            hrp.AssemblyLinearVelocity = Vector3.new(
                hrp.AssemblyLinearVelocity.X,
                BOUNCE_FORCE,
                hrp.AssemblyLinearVelocity.Z
            )
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "BouncePad" then
        setupBouncePad(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "BouncePad" then
        setupBouncePad(obj)
    end
end)
