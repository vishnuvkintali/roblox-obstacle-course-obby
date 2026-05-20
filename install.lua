-- ============================================================
-- OBBY GAME INSTALLER
-- HOW TO USE:
--   1. Open Roblox Studio → New → Baseplate
--   2. Go to View → Command Bar (at the bottom of the screen)
--   3. Copy ALL of this file
--   4. Paste it into the Command Bar and press ENTER
--   5. Your whole game gets built automatically!
-- ============================================================

local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer       = game:GetService("StarterPlayer")
local ReplicatedStorage   = game:GetService("ReplicatedStorage")
local Workspace           = game:GetService("Workspace")

print("Installing Obby Game... please wait!")

-- ── Helper: create a script inside a parent ──────────────────
local function makeScript(name, scriptType, parent, source)
    local s = Instance.new(scriptType)
    s.Name   = name
    s.Source = source
    s.Parent = parent
    print("  Created: " .. name)
    return s
end

-- ── Helper: create a folder ──────────────────────────────────
local function makeFolder(name, parent)
    local f = Instance.new("Folder")
    f.Name   = name
    f.Parent = parent
    return f
end

-- ════════════════════════════════════════════════════════════
-- 1. MODULES  →  ReplicatedStorage/Modules
-- ════════════════════════════════════════════════════════════
local modulesFolder = makeFolder("Modules", ReplicatedStorage)

makeScript("StageConfig", "ModuleScript", modulesFolder, [[
local StageConfig = {
    TOTAL_STAGES = 10,
    CHECKPOINT_COLORS = {
        BrickColor.new("Bright green"),
        BrickColor.new("Bright blue"),
        BrickColor.new("Bright yellow"),
        BrickColor.new("Hot pink"),
        BrickColor.new("Cyan"),
        BrickColor.new("Lime green"),
        BrickColor.new("Bright orange"),
        BrickColor.new("Purple"),
        BrickColor.new("White"),
        BrickColor.new("Gold"),
    },
    WIN_MESSAGE          = "You finished the Obby! YOU ARE AWESOME!!!",
    WIN_MESSAGE_DURATION = 5,
}
return StageConfig
]])

-- ════════════════════════════════════════════════════════════
-- 2. SERVER SCRIPTS  →  ServerScriptService
-- ════════════════════════════════════════════════════════════
makeScript("GameManager", "Script", ServerScriptService, [[
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    print(player.Name .. " has joined the game! Welcome!")
    local leaderstats  = Instance.new("Folder")
    leaderstats.Name   = "leaderstats"
    leaderstats.Parent = player

    local stage        = Instance.new("IntValue")
    stage.Name         = "Stage"
    stage.Value        = 1
    stage.Parent       = leaderstats
end)

Players.PlayerRemoving:Connect(function(player)
    print(player.Name .. " has left the game. Bye!")
end)
]])

makeScript("CheckpointHandler", "Script", ServerScriptService, [[
local checkpointsFolder = workspace:WaitForChild("Checkpoints")
local Players           = game:GetService("Players")

for _, checkpoint in ipairs(checkpointsFolder:GetChildren()) do
    checkpoint.Touched:Connect(function(hit)
        local character = hit.Parent
        local player    = Players:GetPlayerFromCharacter(character)
        if not player then return end

        local leaderstats       = player:FindFirstChild("leaderstats")
        local stage             = leaderstats and leaderstats:FindFirstChild("Stage")
        local checkpointNumber  = tonumber(checkpoint.Name:match("%d+"))

        if stage and checkpointNumber and checkpointNumber > stage.Value then
            stage.Value = checkpointNumber
            print(player.Name .. " reached Stage " .. checkpointNumber .. "!")
            local hrp = character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = checkpoint.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end)
end
]])

makeScript("KillBrick", "Script", ServerScriptService, [[
-- Attach this script INSIDE any part you want to be deadly.
-- This server script tags all parts named "KillBrick" in the whole game.
local Players = game:GetService("Players")

local function setupKillBrick(part)
    part.BrickColor     = BrickColor.new("Bright red")
    part.Transparency   = 0.3
    part.Material       = Enum.Material.Neon
    part.Touched:Connect(function(hit)
        local character = hit.Parent
        local humanoid  = character:FindFirstChildWhichIsA("Humanoid")
        if humanoid then
            humanoid.Health = 0
        end
    end)
end

-- Find all existing kill bricks
for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "KillBrick" then
        setupKillBrick(obj)
    end
end

-- Also catch any kill bricks added later
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "KillBrick" then
        setupKillBrick(obj)
    end
end)
]])

makeScript("MovingPlatform", "Script", ServerScriptService, [[
-- Tags all parts named "MovingPlatform" in the game and makes them move.
local MOVE_DISTANCE = 20
local MOVE_SPEED    = 2

local function setupMovingPlatform(platform)
    platform.Anchored     = true
    local startPosition   = platform.Position
    local endPos          = startPosition + Vector3.new(MOVE_DISTANCE, 0, 0)
    local steps           = 100

    task.spawn(function()
        while true do
            for i = 1, steps do
                platform.CFrame = CFrame.new(startPosition:Lerp(endPos, i / steps))
                task.wait(MOVE_SPEED / steps)
            end
            for i = 1, steps do
                platform.CFrame = CFrame.new(endPos:Lerp(startPosition, i / steps))
                task.wait(MOVE_SPEED / steps)
            end
        end
    end)
end

for _, obj in ipairs(workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name == "MovingPlatform" then
        setupMovingPlatform(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") and obj.Name == "MovingPlatform" then
        setupMovingPlatform(obj)
    end
end)
]])

-- ════════════════════════════════════════════════════════════
-- 3. LOCAL SCRIPT  →  StarterPlayer/StarterPlayerScripts
-- ════════════════════════════════════════════════════════════
makeScript("PlayerGui", "LocalScript", StarterPlayer.StarterPlayerScripts, [[
local Players  = game:GetService("Players")
local player   = Players.LocalPlayer
local leaderstats = player:WaitForChild("leaderstats")
local stage       = leaderstats:WaitForChild("Stage")

local screenGui            = Instance.new("ScreenGui")
screenGui.Name             = "StageDisplay"
screenGui.ResetOnSpawn     = false
screenGui.Parent           = player.PlayerGui

local label                = Instance.new("TextLabel")
label.Size                 = UDim2.new(0, 200, 0, 50)
label.Position             = UDim2.new(0.5, -100, 0, 20)
label.BackgroundColor3     = Color3.fromRGB(0, 0, 0)
label.BackgroundTransparency = 0.5
label.TextColor3           = Color3.fromRGB(255, 255, 255)
label.TextScaled           = true
label.Font                 = Enum.Font.GothamBold
label.Text                 = "Stage: " .. stage.Value
label.Parent               = screenGui

stage.Changed:Connect(function(newValue)
    label.Text = "Stage: " .. newValue
end)
]])

-- ════════════════════════════════════════════════════════════
-- 4. CHECKPOINTS FOLDER  →  Workspace
--    Creates 3 starter checkpoints so you can test right away
-- ════════════════════════════════════════════════════════════
local checkpointsFolder = makeFolder("Checkpoints", Workspace)

for i = 1, 3 do
    local cp               = Instance.new("Part")
    cp.Name                = "Checkpoint" .. i
    cp.Size                = Vector3.new(10, 1, 10)
    cp.Position            = Vector3.new((i - 1) * 30, 0.5, 0)  -- spread them out
    cp.Anchored            = true
    cp.BrickColor          = BrickColor.new("Bright green")
    cp.Parent              = checkpointsFolder
    print("  Created: Checkpoint" .. i)
end

-- ════════════════════════════════════════════════════════════
print("")
print("✅ Obby Game installed successfully!")
print("   Press PLAY to test your game.")
print("   Name any Part 'KillBrick' to make it deadly.")
print("   Name any Part 'MovingPlatform' to make it move.")
print("   Add more Parts named Checkpoint4, Checkpoint5... to expand!")
