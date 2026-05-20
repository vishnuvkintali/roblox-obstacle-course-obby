-- LobbySetup.server.lua
-- Builds a nice lobby area where players spawn before the obby
-- There's a glowing green PLAY pad that teleports you to the start of the game

local Players = game:GetService("Players")

-- ── Build the lobby ───────────────────────────────────────
local lobby = Instance.new("Folder")
lobby.Name  = "Lobby"
lobby.Parent = workspace

-- Big flat floor
local floor       = Instance.new("Part")
floor.Name        = "LobbyFloor"
floor.Size        = Vector3.new(60, 2, 60)
floor.Position    = Vector3.new(-80, -1, 0)
floor.Anchored    = true
floor.BrickColor  = BrickColor.new("Bright green")
floor.Material    = Enum.Material.SmoothPlastic
floor.Parent      = lobby

-- Welcome sign above the floor
local sign        = Instance.new("Part")
sign.Name         = "WelcomeSign"
sign.Size         = Vector3.new(30, 8, 1)
sign.Position     = Vector3.new(-80, 12, -28)
sign.Anchored     = true
sign.BrickColor   = BrickColor.new("Dark blue")
sign.Material     = Enum.Material.SmoothPlastic
sign.Parent       = lobby

local signGui           = Instance.new("SurfaceGui")
signGui.Face            = Enum.NormalId.Front
signGui.Parent          = sign

local signTitle         = Instance.new("TextLabel")
signTitle.Size          = UDim2.new(1, 0, 0.55, 0)
signTitle.BackgroundTransparency = 1
signTitle.TextColor3    = Color3.fromRGB(255, 215, 0)
signTitle.TextScaled    = true
signTitle.Font          = Enum.Font.GothamBold
signTitle.Text          = "🏆 SUPER OBBY 🏆"
signTitle.Parent        = signGui

local signSub           = Instance.new("TextLabel")
signSub.Size            = UDim2.new(1, 0, 0.4, 0)
signSub.Position        = UDim2.new(0, 0, 0.55, 0)
signSub.BackgroundTransparency = 1
signSub.TextColor3      = Color3.fromRGB(200, 255, 200)
signSub.TextScaled      = true
signSub.Font            = Enum.Font.Gotham
signSub.Text            = "Step on the GREEN pad to start!"
signSub.Parent          = signGui

-- PLAY pad — glowing, with a label above it
local playPad           = Instance.new("Part")
playPad.Name            = "PlayPad"
playPad.Size            = Vector3.new(10, 1, 10)
playPad.Position        = Vector3.new(-80, 0.5, 0)
playPad.Anchored        = true
playPad.BrickColor      = BrickColor.new("Bright green")
playPad.Material        = Enum.Material.Neon
playPad.Parent          = lobby

local padBillboard      = Instance.new("BillboardGui")
padBillboard.Size       = UDim2.new(0, 160, 0, 60)
padBillboard.StudsOffset = Vector3.new(0, 4, 0)
padBillboard.Parent     = playPad

local padLabel          = Instance.new("TextLabel")
padLabel.Size           = UDim2.new(1, 0, 1, 0)
padLabel.BackgroundTransparency = 1
padLabel.TextColor3     = Color3.fromRGB(0, 255, 100)
padLabel.TextScaled     = true
padLabel.Font           = Enum.Font.GothamBold
padLabel.Text           = "▶  PLAY"
padLabel.Parent         = padBillboard

-- Teleport players who step on the PLAY pad to Checkpoint1
playPad.Touched:Connect(function(hit)
    local character = hit.Parent
    local player    = Players:GetPlayerFromCharacter(character)
    local hrp       = character:FindFirstChild("HumanoidRootPart")
    if not player or not hrp then return end

    -- Find Checkpoint1 and teleport there
    local checkpoint1 = workspace:FindFirstChild("Checkpoints") and
                        workspace.Checkpoints:FindFirstChild("Checkpoint1")

    if checkpoint1 then
        hrp.CFrame = checkpoint1.CFrame + Vector3.new(0, 5, 0)
        print(player.Name .. " started the obby!")
    end
end)

-- Decorative colored pillars around the lobby
local pillarColors = {
    "Bright red", "Bright blue", "Bright yellow",
    "Hot pink",   "Cyan",        "Purple"
}
local pillarPositions = {
    Vector3.new(-55, 5, -25), Vector3.new(-55, 5,  25),
    Vector3.new(-80, 5, -30), Vector3.new(-80, 5,  30),
    Vector3.new(-105,5, -25), Vector3.new(-105,5,  25),
}

for i, pos in ipairs(pillarPositions) do
    local pillar        = Instance.new("Part")
    pillar.Size         = Vector3.new(3, 10, 3)
    pillar.Position     = pos
    pillar.Anchored     = true
    pillar.BrickColor   = BrickColor.new(pillarColors[i])
    pillar.Material     = Enum.Material.Neon
    pillar.Parent       = lobby
end
