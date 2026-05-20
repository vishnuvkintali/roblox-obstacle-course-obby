-- MovingPlatform.server.lua
-- This makes a platform MOVE back and forth — like a classic obby challenge!

-- HOW TO USE:
-- 1. In Roblox Studio, create a Part and name it anything you like
-- 2. Insert a Script inside that part
-- 3. Paste this code in

local platform = script.Parent  -- the part this script lives in

-- Settings you can change! (like volume knobs for the movement)
local MOVE_DISTANCE = 20   -- how far it travels (in studs — Roblox's unit of length)
local MOVE_SPEED    = 2    -- how fast it moves (seconds to complete one trip)
local DIRECTION     = "X"  -- which direction: "X" = left/right, "Z" = forward/back, "Y" = up/down

-- Remember where the platform started
local startPosition = platform.Position

-- Make the platform an "Anchor" so it doesn't fall from gravity
platform.Anchored = true

-- This is the animation loop — it runs forever
while true do
    -- Move to the END position smoothly
    local endPos = startPosition + Vector3.new(
        DIRECTION == "X" and MOVE_DISTANCE or 0,
        DIRECTION == "Y" and MOVE_DISTANCE or 0,
        DIRECTION == "Z" and MOVE_DISTANCE or 0
    )

    local steps = 100  -- how many tiny steps to break the movement into
    for i = 1, steps do
        local t = i / steps  -- t goes from 0.0 to 1.0
        platform.CFrame = CFrame.new(startPosition:Lerp(endPos, t))
        task.wait(MOVE_SPEED / steps)
    end

    -- Move BACK to the start position smoothly
    for i = 1, steps do
        local t = i / steps
        platform.CFrame = CFrame.new(endPos:Lerp(startPosition, t))
        task.wait(MOVE_SPEED / steps)
    end
end
