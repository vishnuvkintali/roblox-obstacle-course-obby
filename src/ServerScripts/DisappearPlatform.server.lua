-- DisappearPlatform.server.lua
-- Makes any Part named "DisappearPlatform" blink on and off on a timer
-- You have to time your jump perfectly to cross it!
-- HOW TO USE: Name any Part "DisappearPlatform" in Workspace

local function setupDisappearPlatform(platform)
    platform.Anchored = true
    platform.BrickColor = BrickColor.new("Cyan")

    -- How long it stays VISIBLE (seconds)
    local TIME_VISIBLE = 2
    -- How long it stays INVISIBLE (seconds)
    local TIME_HIDDEN  = 1.5

    task.spawn(function()
        while true do
            -- VISIBLE phase
            platform.Transparency = 0
            platform.CanCollide   = true
            task.wait(TIME_VISIBLE)

            -- Warn the player it's about to disappear (flicker)
            for _ = 1, 3 do
                platform.Transparency = 0.6
                task.wait(0.1)
                platform.Transparency = 0
                task.wait(0.1)
            end

            -- INVISIBLE phase
            platform.Transparency = 1
            platform.CanCollide   = false
            task.wait(TIME_HIDDEN)
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "DisappearPlatform" then
        setupDisappearPlatform(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "DisappearPlatform" then
        setupDisappearPlatform(obj)
    end
end)
