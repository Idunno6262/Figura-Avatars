vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false

currentcolor = "black"
config:setName("Mothman")


-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.mothman)

local extras = require("JimmyExtras")
extras(animations.mothman)

function events.entity_init()
    --Save color
    if config:load("saved_color") == nil then
        pings.changeColor("black")
        config:save("saved_color", currentcolor)
    else
        currentcolor = config:load("saved_color")
        pings.changeColor(currentcolor)
    end
end

function events.tick() 
    if pose then
    end  

    --Flap sound
    if host:isFlying() and not animations.mothman.flydown:isPlaying() and not client:isPaused() then
        if world.getTime()%20 == 0 then
            sounds:playSound("entity.phantom.flap",player:getPos(), 5, 1, false)
        end
    end
end

function events.render(delta, context)
    models.mothman.LeftArm:setVisible(context=="FIRST_PERSON")
    models.mothman.RightArm:setVisible(context=="FIRST_PERSON")
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)

--Grey color
function pings.colorgrey(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman_radiance"])
    models:setSecondaryTexture("Custom", textures["mothman_radiance_e"])

    currentcolor = "radiance"
    config:save("saved_color", currentcolor)
end

--Changes Color to grey alt--
local greycoloraction = mainPage:newAction()
    :title("Radiance")
    :item("light_gray_dye")
    :onLeftClick(pings.colorgrey)

--White color
function pings.colorwhite(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman_white"])
    models:setSecondaryTexture("Custom", textures["mothman_white_e"])

    currentcolor = "white"
    config:save("saved_color", currentcolor)
end

--Changes Color to white alt--
local whitecoloraction = mainPage:newAction()
    :title("Satin")
    :item("white_dye")
    :onLeftClick(pings.colorwhite) 

--Lime color
function pings.colorlime(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman_green"])
    models:setSecondaryTexture("Custom", textures["mothman_white_e"])

    currentcolor = "green"
    config:save("saved_color", currentcolor)
end

--Changes Color to lime alt--
local limecoloraction = mainPage:newAction()
    :title("Luna")
    :item("lime_dye")
    :onLeftClick(pings.colorlime) 

--Orange color
function pings.colororange(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman_brown"])
    models:setSecondaryTexture("Custom", textures["mothman_white_e"])

    currentcolor = "brown"
    config:save("saved_color", currentcolor)
end

--Changes Color to orange alt--
local orangecoloraction = mainPage:newAction()
    :title("Atlas")
    :item("orange_dye")
    :onLeftClick(pings.colororange) 

--Pink color
function pings.colorpink(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman_pink"])
    models:setSecondaryTexture("Custom", textures["mothman_e"])

    currentcolor = "pink"
    config:save("saved_color", currentcolor)
end

--Changes Color to pink alt--
local pinkcoloraction = mainPage:newAction()
    :title("Mauve")
    :item("magenta_dye")
    :onLeftClick(pings.colorpink) 

--Black color
function pings.colorblack(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models:setPrimaryTexture("Custom", textures["mothman"])
    models:setSecondaryTexture("Custom", textures["mothman_e"])

    currentcolor = "black"
    config:save("saved_color", currentcolor)
end

--Changes Color to black alt--
local blackcoloraction = mainPage:newAction()
    :title("Classic")
    :item("black_dye")
    :onLeftClick(pings.colorblack) 


--Changes color when model is initialized to match the last saved color
function pings.changeColor(color)
    if color == "black" then
        models:setPrimaryTexture("Custom", textures["mothman"])
        models:setSecondaryTexture("Custom", textures["mothman_e"])
    elseif color == "pink" then
        models:setPrimaryTexture("Custom", textures["mothman_pink"])
        models:setSecondaryTexture("Custom", textures["mothman_e"])
    elseif color == "brown" then
        models:setPrimaryTexture("Custom", textures["mothman_brown"])
        models:setSecondaryTexture("Custom", textures["mothman_white_e"])
    elseif color == "white" then
        models:setPrimaryTexture("Custom", textures["mothman_white"])
        models:setSecondaryTexture("Custom", textures["mothman_white_e"])
    elseif color == "green" then
        models:setPrimaryTexture("Custom", textures["mothman_green"])
        models:setSecondaryTexture("Custom", textures["mothman_white_e"])
    elseif color == "radiance" then
        models:setPrimaryTexture("Custom", textures["mothman_radiance"])
        models:setSecondaryTexture("Custom", textures["mothman_radiance_e"])
    end
end