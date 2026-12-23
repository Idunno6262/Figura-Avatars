vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.etna)

local extras = require("JimmyExtras")
extras(animations.etna)

function events.entity_init()
end

function events.tick() 
end

function events.render(delta, context)
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)