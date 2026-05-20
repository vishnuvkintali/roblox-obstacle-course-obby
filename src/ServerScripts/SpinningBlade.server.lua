-- SpinningBlade.server.lua
-- Makes any Part named "SpinningBlade" rotate and kill on touch
-- HOW TO USE: Name any Part "SpinningBlade" in Workspace

local RunService = game:GetService("RunService")

local function setupSpinningBlade(blade)
    blade.Anchored   = true
    blade.BrickColor = BrickColor.new("Dark grey")
    blade.Material   = Enum.Material.Metal

    -- Spin speed — bigger number = faster spin
    local SPIN_SPEED = 3

    -- Rotate every frame
    RunService.Heartbeat:Connect(function(deltaTime)
        blade.CFrame = blade.CFrame * CFrame.Angles(0, SPIN_SPEED * deltaTime, 0)
    end)

    -- Kill player on touch
    blade.Touched:Connect(function(hit)
        local humanoid = hit.Parent:FindFirstChildWhichIsA("Humanoid")
        if humanoid then
            humanoid.Health = 0
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "SpinningBlade" then
        setupSpinningBlade(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "SpinningBlade" then
        setupSpinningBlade(obj)
    end
end)
