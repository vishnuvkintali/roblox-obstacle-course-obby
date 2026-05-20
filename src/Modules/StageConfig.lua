-- StageConfig.lua
-- This is a MODULE — think of it like a settings file you can open from any script
-- Instead of typing the same numbers in 10 different scripts, you store them HERE once

-- HOW OTHER SCRIPTS USE THIS:
--   local Config = require(game.ReplicatedStorage.Modules.StageConfig)
--   print(Config.TOTAL_STAGES)  --> prints 10

local StageConfig = {

    TOTAL_STAGES = 10,  -- how many stages your obby has

    -- Colors for each stage's checkpoints (feel free to change these!)
    CHECKPOINT_COLORS = {
        BrickColor.new("Bright green"),   -- Stage 1
        BrickColor.new("Bright blue"),    -- Stage 2
        BrickColor.new("Bright yellow"),  -- Stage 3
        BrickColor.new("Hot pink"),       -- Stage 4
        BrickColor.new("Cyan"),           -- Stage 5
        BrickColor.new("Lime green"),     -- Stage 6
        BrickColor.new("Bright orange"),  -- Stage 7
        BrickColor.new("Purple"),         -- Stage 8
        BrickColor.new("White"),          -- Stage 9
        BrickColor.new("Gold"),           -- Stage 10 (the final stage!)
    },

    -- Message shown when a player finishes the whole obby
    WIN_MESSAGE = "You finished the Obby! YOU ARE AWESOME!!!",

    -- How long (in seconds) to show the win message
    WIN_MESSAGE_DURATION = 5,
}

return StageConfig  -- this line "sends" the config table to whoever asked for it
