-- DataManager.server.lua
-- Saves and loads each player's Stage and Coins using Roblox's DataStore
-- Think of DataStore like a giant notebook in the cloud — Roblox keeps it safe forever!

-- ⚠️ IMPORTANT: DataStore only works in a PUBLISHED game.
-- To test in Studio: go to Home → Game Settings → Security → turn ON "Enable Studio Access to API Services"

local Players          = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

-- This is the "notebook" where we store player data
-- If you ever want to reset everyone's data, change "ObbyData_v1" to "ObbyData_v2"
local dataStore = DataStoreService:GetDataStore("ObbyData_v1")

-- How often (in seconds) we auto-save while the player is still in the game
local AUTO_SAVE_INTERVAL = 60

-- ── Load data when a player joins ────────────────────────
local function loadData(player)
    -- "pcall" means "protected call" — if something goes wrong it won't crash the whole game
    local success, data = pcall(function()
        return dataStore:GetAsync("player_" .. player.UserId)
    end)

    local savedStage = 1   -- default: start at stage 1
    local savedCoins = 0   -- default: start with 0 coins

    if success and data then
        -- Data found! Use their saved progress
        savedStage = data.stage or 1
        savedCoins = data.coins or 0
        print(player.Name .. "'s data loaded! Stage: " .. savedStage .. " Coins: " .. savedCoins)
    else
        -- Either first time playing, or a connection error
        if not success then
            warn("Could not load data for " .. player.Name .. ". Starting fresh.")
        else
            print(player.Name .. " is a new player! Starting from Stage 1.")
        end
    end

    -- Wait for leaderstats to be created by GameManager
    local leaderstats = player:WaitForChild("leaderstats", 10)
    if not leaderstats then return end  -- safety check

    local stageVal = leaderstats:WaitForChild("Stage", 10)
    local coinsVal = leaderstats:WaitForChild("Coins", 10)

    if stageVal then stageVal.Value = savedStage end
    if coinsVal then coinsVal.Value = savedCoins end
end

-- ── Save data for one player ──────────────────────────────
local function saveData(player)
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end  -- player has no data to save

    local stageVal = leaderstats:FindFirstChild("Stage")
    local coinsVal = leaderstats:FindFirstChild("Coins")
    if not stageVal or not coinsVal then return end

    -- Package the data into a table
    local dataToSave = {
        stage = stageVal.Value,
        coins = coinsVal.Value,
    }

    local success, errorMessage = pcall(function()
        dataStore:SetAsync("player_" .. player.UserId, dataToSave)
    end)

    if success then
        print("Saved " .. player.Name .. "'s data. Stage: " .. dataToSave.stage .. " Coins: " .. dataToSave.coins)
    else
        warn("Failed to save " .. player.Name .. "'s data! Error: " .. errorMessage)
    end
end

-- ── Auto-save loop for one player ────────────────────────
local function startAutoSave(player)
    task.spawn(function()
        while player and player.Parent do   -- keep looping as long as they're in the game
            task.wait(AUTO_SAVE_INTERVAL)
            if player and player.Parent then  -- check again after the wait
                print("Auto-saving " .. player.Name .. "'s data...")
                saveData(player)
            end
        end
    end)
end

-- ── Hook into player joining and leaving ─────────────────
Players.PlayerAdded:Connect(function(player)
    loadData(player)
    startAutoSave(player)
end)

Players.PlayerRemoving:Connect(function(player)
    saveData(player)  -- save one final time when they leave
end)

-- ── Save EVERYONE when the server shuts down ─────────────
-- (This catches the case where the whole server closes suddenly)
game:BindToClose(function()
    print("Server shutting down — saving all players...")
    for _, player in ipairs(Players:GetPlayers()) do
        saveData(player)
    end
    -- Wait a moment to make sure saves finish
    task.wait(2)
    print("All data saved. Goodbye!")
end)
