-- ConveyorBelt.server.lua
-- Makes any Part named "ConveyorBelt" push the player sideways
-- HOW TO USE: Name any Part "ConveyorBelt" in Workspace
-- TIP: Rotate the part in Roblox Studio to change which direction it pushes

local RunService = game:GetService("RunService")

local function setupConveyorBelt(belt)
    belt.Anchored   = true
    belt.BrickColor = BrickColor.new("Medium stone grey")
    belt.Material   = Enum.Material.SmoothPlastic

    -- How fast the belt pushes — bigger = stronger push
    local BELT_SPEED = 30

    -- Track which characters are on the belt right now
    local onBelt = {}

    belt.Touched:Connect(function(hit)
        local hrp = hit.Parent:FindFirstChild("HumanoidRootPart")
        if hrp then
            onBelt[hrp] = true
        end
    end)

    belt.TouchEnded:Connect(function(hit)
        local hrp = hit.Parent:FindFirstChild("HumanoidRootPart")
        if hrp then
            onBelt[hrp] = nil
        end
    end)

    -- Every frame, push anyone standing on the belt forward (relative to belt direction)
    RunService.Heartbeat:Connect(function()
        for hrp, _ in pairs(onBelt) do
            -- Check the HumanoidRootPart still exists
            if not hrp or not hrp.Parent then
                onBelt[hrp] = nil
            else
                -- Push in the belt's forward direction
                local pushDirection = belt.CFrame.LookVector * BELT_SPEED
                hrp.AssemblyLinearVelocity = Vector3.new(
                    pushDirection.X,
                    hrp.AssemblyLinearVelocity.Y,
                    pushDirection.Z
                )
            end
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "ConveyorBelt" then
        setupConveyorBelt(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "ConveyorBelt" then
        setupConveyorBelt(obj)
    end
end)
