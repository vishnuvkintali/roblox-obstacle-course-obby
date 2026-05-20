-- WinScreen.client.lua
-- Shows a big YOU WIN screen with falling confetti when the player reaches Stage 50

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local player     = Players.LocalPlayer
local ls         = player:WaitForChild("leaderstats")
local stage      = ls:WaitForChild("Stage")

local TOTAL_STAGES  = 50
local alreadyShown  = false

-- Confetti colors — lots of fun bright colors!
local CONFETTI_COLORS = {
    Color3.fromRGB(255, 80,  80),   -- red
    Color3.fromRGB(80,  200, 80),   -- green
    Color3.fromRGB(80,  80,  255),  -- blue
    Color3.fromRGB(255, 220, 0),    -- yellow
    Color3.fromRGB(255, 100, 200),  -- pink
    Color3.fromRGB(0,   220, 220),  -- cyan
    Color3.fromRGB(200, 100, 255),  -- purple
    Color3.fromRGB(255, 160, 0),    -- orange
}

local function spawnConfetti(screenGui)
    -- Spawn 80 confetti pieces that fall from the top
    for i = 1, 80 do
        task.spawn(function()
            task.wait(math.random() * 3)  -- stagger the start times

            local piece = Instance.new("Frame")
            piece.Size  = UDim2.new(0, math.random(8, 20), 0, math.random(8, 20))
            piece.Position = UDim2.new(math.random(), 0, -0.05, 0)  -- random X, starts above screen
            piece.BackgroundColor3 = CONFETTI_COLORS[math.random(#CONFETTI_COLORS)]
            piece.BorderSizePixel = 0
            piece.Rotation = math.random(0, 360)
            piece.Parent = screenGui

            local fallSpeed   = math.random(200, 500)  -- pixels per second
            local spinSpeed   = math.random(-180, 180) -- degrees per second
            local driftSpeed  = math.random(-30, 30)   -- horizontal drift

            local startTime = tick()

            local connection
            connection = RunService.Heartbeat:Connect(function(dt)
                if not piece or not piece.Parent then
                    connection:Disconnect()
                    return
                end

                -- Move down and drift sideways
                piece.Position = UDim2.new(
                    piece.Position.X.Scale + driftSpeed * dt / 1000,
                    0,
                    piece.Position.Y.Scale + fallSpeed * dt / 1000,
                    0
                )
                piece.Rotation = piece.Rotation + spinSpeed * dt

                -- Remove when it falls off the bottom of the screen
                if piece.Position.Y.Scale > 1.1 then
                    piece:Destroy()
                    connection:Disconnect()
                end
            end)
        end)
    end
end

local function showWinScreen()
    if alreadyShown then return end
    alreadyShown = true

    -- Dark overlay
    local gui = Instance.new("ScreenGui")
    gui.Name          = "WinScreen"
    gui.ResetOnSpawn  = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent        = player.PlayerGui

    local overlay = Instance.new("Frame")
    overlay.Size  = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.3
    overlay.BorderSizePixel = 0
    overlay.Parent = gui

    -- Big WIN box in the center
    local box = Instance.new("Frame")
    box.Size     = UDim2.new(0, 500, 0, 300)
    box.Position = UDim2.new(0.5, -250, 0.5, -150)
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    box.BorderSizePixel  = 0
    box.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 20)
    corner.Parent = box

    -- YOU WIN title
    local title = Instance.new("TextLabel")
    title.Size     = UDim2.new(1, 0, 0.4, 0)
    title.Position = UDim2.new(0, 0, 0.05, 0)
    title.BackgroundTransparency = 1
    title.TextColor3 = Color3.fromRGB(255, 215, 0)
    title.TextScaled = true
    title.Font   = Enum.Font.GothamBold
    title.Text   = "🏆 YOU WIN! 🏆"
    title.Parent = box

    -- Subtitle
    local subtitle = Instance.new("TextLabel")
    subtitle.Size     = UDim2.new(0.9, 0, 0.25, 0)
    subtitle.Position = UDim2.new(0.05, 0, 0.42, 0)
    subtitle.BackgroundTransparency = 1
    subtitle.TextColor3 = Color3.fromRGB(200, 255, 200)
    subtitle.TextScaled = true
    subtitle.Font   = Enum.Font.Gotham
    subtitle.Text   = "You finished all 50 stages!\nYOU ARE AWESOME!!!"
    subtitle.Parent = box

    -- Coins summary
    local coinsSummary = Instance.new("TextLabel")
    coinsSummary.Size     = UDim2.new(0.9, 0, 0.2, 0)
    coinsSummary.Position = UDim2.new(0.05, 0, 0.72, 0)
    coinsSummary.BackgroundTransparency = 1
    coinsSummary.TextColor3 = Color3.fromRGB(255, 215, 0)
    coinsSummary.TextScaled = true
    coinsSummary.Font   = Enum.Font.GothamBold
    coinsSummary.Text   = "🪙 Coins collected: " .. ls:WaitForChild("Coins").Value
    coinsSummary.Parent = box

    -- Launch confetti!
    spawnConfetti(gui)
end

-- Watch for stage reaching the final stage
stage.Changed:Connect(function(v)
    if v >= TOTAL_STAGES then
        showWinScreen()
    end
end)

-- Also check immediately in case they already finished
if stage.Value >= TOTAL_STAGES then
    showWinScreen()
end
