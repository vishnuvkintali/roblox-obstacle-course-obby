-- ShrinkPlatform.server.lua
-- Makes any Part named "ShrinkPlatform" shrink and disappear when stepped on
-- It resets after a few seconds so the next player can try
-- HOW TO USE: Name any Part "ShrinkPlatform" in Workspace

local function setupShrinkPlatform(platform)
    platform.Anchored  = true
    platform.BrickColor = BrickColor.new("Bright orange")

    local originalSize  = platform.Size
    local originalColor = platform.BrickColor
    local isShrinking   = false

    platform.Touched:Connect(function(hit)
        -- Only trigger once — ignore if already shrinking
        if isShrinking then return end
        local humanoid = hit.Parent:FindFirstChildWhichIsA("Humanoid")
        if not humanoid then return end

        isShrinking = true

        -- Shrink slowly over 1.5 seconds
        local steps    = 30
        local waitTime = 1.5 / steps

        for i = 1, steps do
            local t = i / steps  -- goes from 0 to 1
            platform.Size = originalSize * (1 - t)
            platform.Transparency = t
            task.wait(waitTime)
        end

        -- Make it invisible and non-collidable (player falls through)
        platform.CanCollide   = false
        platform.Transparency = 1

        -- Wait 3 seconds then reset it
        task.wait(3)

        platform.Size         = originalSize
        platform.Transparency = 0
        platform.CanCollide   = true
        platform.BrickColor   = originalColor
        isShrinking = false
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "ShrinkPlatform" then
        setupShrinkPlatform(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "ShrinkPlatform" then
        setupShrinkPlatform(obj)
    end
end)
