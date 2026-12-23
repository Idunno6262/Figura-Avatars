vanilla_model.CAPE:setVisible(false)


-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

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

--Changes Color to green alt--
local greencolor = mainPage:newAction()
    :title("Color: Green")
    :item("green_dye")
    :hoverColor(0, 255, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        models:setPrimaryTexture("Custom", textures["texture_green"])
    end)

--Changes Color to white alt--
local whitecolor = mainPage:newAction()
    :title("Color: White")
    :item("white_dye")
    :hoverColor(255, 255, 255)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        models:setPrimaryTexture("Custom", textures["texture_white"])
    end)


--Changes Color to black alt--
local blackcolor = mainPage:newAction()
    :title("Color: Black")
    :item("black_dye")
    :hoverColor(1, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        models:setPrimaryTexture("Custom", textures["texture_black"])
    end)


--Changes Color to orange alt--
local orangecolor = mainPage:newAction()
    :title("Color: Orange")
    :item("orange_dye")
    :hoverColor(255, 165, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        models:setPrimaryTexture("Custom", textures["texture_orange"])
    end)