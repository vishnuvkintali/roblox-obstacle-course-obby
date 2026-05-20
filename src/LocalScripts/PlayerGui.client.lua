-- PlayerGui.client.lua (Phase 4 — Timer + World Name + Power-up display)

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local player     = Players.LocalPlayer
local ls         = player:WaitForChild("leaderstats")
local stage      = ls:WaitForChild("Stage")
local coins      = ls:WaitForChild("Coins")

-- ── World name lookup ─────────────────────────────────────
local WORLDS = {
    { minStage =  1, maxStage = 10, name = "World 1 — Green Meadows" },
    { minStage = 11, maxStage = 20, name = "World 2 — Ice Cavern"    },
    { minStage = 21, maxStage = 30, name = "World 3 — Lava Zone"     },
    { minStage = 31, maxStage = 40, name = "World 4 — Sky Kingdom"   },
    { minStage = 41, maxStage = 50, name = "World 5 — Space Station" },
}

local function getWorldName(s)
    for _, w in ipairs(WORLDS) do
        if s >= w.minStage and s <= w.maxStage then return w.name end
    end
    return "Lobby"
end

-- ── Build the screen ──────────────────────────────────────
local gui = Instance.new("ScreenGui")
gui.Name = "HUD" ; gui.ResetOnSpawn = false ; gui.Parent = player.PlayerGui

local function makeLabel(size, pos, textColor, bgAlpha)
    local l = Instance.new("TextLabel")
    l.Size = size ; l.Position = pos
    l.BackgroundColor3 = Color3.fromRGB(0,0,0)
    l.BackgroundTransparency = bgAlpha or 0.5
    l.TextColor3 = textColor
    l.TextScaled = true ; l.Font = Enum.Font.GothamBold
    l.Parent = gui
    return l
end

-- Stage (top center)
local stageLabel = makeLabel(
    UDim2.new(0,220,0,44),
    UDim2.new(0.5,-110,0,10),
    Color3.fromRGB(255,255,255)
)

-- World name (just below stage)
local worldLabel = makeLabel(
    UDim2.new(0,280,0,30),
    UDim2.new(0.5,-140,0,58),
    Color3.fromRGB(180,230,255), 0.6
)
worldLabel.Font = Enum.Font.Gotham

-- Coins (top right)
local coinsLabel = makeLabel(
    UDim2.new(0,150,0,44),
    UDim2.new(1,-165,0,10),
    Color3.fromRGB(255,215,0)
)

-- Timer (top left)
local timerLabel = makeLabel(
    UDim2.new(0,150,0,44),
    UDim2.new(0,15,0,10),
    Color3.fromRGB(200,255,200)
)

-- Power-up (bottom center)
local powerLabel = makeLabel(
    UDim2.new(0,280,0,50),
    UDim2.new(0.5,-140,1,-80),
    Color3.fromRGB(255,255,255)
)
powerLabel.Visible = false

-- ── Initial values ────────────────────────────────────────
stageLabel.Text = "Stage: " .. stage.Value .. " / 50"
worldLabel.Text = getWorldName(stage.Value)
coinsLabel.Text = "🪙 " .. coins.Value
timerLabel.Text = "⏱ 00:00"

stage.Changed:Connect(function(v)
    stageLabel.Text = "Stage: " .. v .. " / 50"
    worldLabel.Text = getWorldName(v)
end)
coins.Changed:Connect(function(v) coinsLabel.Text = "🪙 " .. v end)

-- ── Timer (counts up from when you join) ─────────────────
local startTime = tick()
RunService.Heartbeat:Connect(function()
    local elapsed = math.floor(tick() - startTime)
    local minutes = math.floor(elapsed / 60)
    local seconds = elapsed % 60
    timerLabel.Text = string.format("⏱ %02d:%02d", minutes, seconds)

    -- Power-up display
    local char = player.Character
    if not char then powerLabel.Visible = false ; return end

    if char:FindFirstChild("SpeedBoostActive") then
        powerLabel.Text = "⚡ SPEED BOOST!" ; powerLabel.TextColor3 = Color3.fromRGB(0,255,0)
        powerLabel.Visible = true
    elseif char:FindFirstChild("JumpBoostActive") then
        powerLabel.Text = "🦘 JUMP BOOST!" ; powerLabel.TextColor3 = Color3.fromRGB(0,150,255)
        powerLabel.Visible = true
    elseif char:FindFirstChild("HasShield") then
        powerLabel.Text = "🛡 SHIELD ON!" ; powerLabel.TextColor3 = Color3.fromRGB(180,0,255)
        powerLabel.Visible = true
    else
        powerLabel.Visible = false
    end
end)
