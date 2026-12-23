vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ARMOR:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)


-- Variables
config:setName("Jiangshi")
color = "jiangshi"
hatvis = true
sleevevis = true

anim_playing = false


local extras = require("JimmyExtras")
extras(animations.model)

function events.entity_init()
    --logTable(textures:getTextures())
    loadConfig()

end

function events.tick()  
    updateParts()
    playIdleAnims()
end

function events.render(delta, context)
    --Shows first person arms
    --models.model.LeftArm2:setVisible(context=="FIRST_PERSON")
    --models.model.RightArm2:setVisible(context=="FIRST_PERSON")
end


function events.item_render(item)
end

-----------------------------------------------------------------------
------------------------   Action Wheel    ----------------------------
-----------------------------------------------------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page--
--------------------------------------------------------------------

--Sleeves
function pings.sleevetoggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    
    models.model.Root.LeftArm._leftsleeve:setVisible(not state)
    models.model.Root.RightArm._rightsleeve:setVisible(not state)

    models.model.Root.LeftArm.LeftElbow.LeftSleeve:setVisible(not state)
    models.model.Root.RightArm.RightElbow.RightSleeve:setVisible(not state)

    sleevevis = not state
    config:save("sleevevis", sleevevis)
end

local sleeveaction = mainPage:newAction()
    :title("Toggle Sleeves")
    :toggleTitle("Toggle Sleeves")
    :setTexture(textures["icons.icon_sleeve"])
    :setOnToggle(pings.sleevetoggle)

--Hat
function pings.hattoggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model.Root.Head.H_Override.Hat:setVisible(not state)
    hatvis = not state
    config:save("hatvis", hatvis)
end

local hataction = mainPage:newAction()
    :title("Toggle Hat")
    :toggleTitle("Toggle Hat")
    :setTexture(textures["icons.icon_hat"])
    :setOnToggle(pings.hattoggle)

function pings.anim1(state)
    animations:stopAll()
    animations.model.lie:setPriority(10)
    animations.model.lie:play()
    anim_playing = true
end

local anim1action = mainPage:newAction()
    :title("Anim: Play Dead")
    :setTexture(textures["icons.icon_anim"])
    :hoverColor(1, 1, 1)
    :setOnLeftClick(pings.anim1) 

--Swap to second page
local toSecond = mainPage:newAction()
    :title("Skins")
    :setTexture(textures["icons.icon_skins"])
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)
--------------------------------------------------------------------
--Second Page--
--------------------------------------------------------------------
--Color 1
function pings.color1(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom",textures["jiangshi"])
    models.model:setSecondaryTexture("Custom",textures["jiangshi_e"])

    models.model.Skull:setPrimaryTexture("Custom",textures["jiangshi"])
    models.model.Skull:setSecondaryTexture("Custom",textures["jiangshi_e"])

    color = "jiangshi"
    config:save("color", color)
end

local coloraction1 = secondPage:newAction()
    :title("Haunted Purple")
    :setTexture(textures["icons.icon_color_1"])
    :hoverColor(0, 1, 1)
    :setOnLeftClick(pings.color1) 

--Color 2
function pings.color2(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom",textures["jiangshi_2"])
    models.model:setSecondaryTexture("Custom",textures["jiangshi_2_e"])

    models.model.Skull:setPrimaryTexture("Custom",textures["jiangshi_2"])
    models.model.Skull:setSecondaryTexture("Custom",textures["jiangshi_2_e"])

    color = "jiangshi_2"
    config:save("color", color)
end

local coloraction2 = secondPage:newAction()
    :title("Royal Red")
    :setTexture(textures["icons.icon_color_2"])
    :hoverColor(0, 1, 0)
    :setOnLeftClick(pings.color2) 

--Color 3
function pings.color3(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom",textures["jiangshi_3"])
    models.model:setSecondaryTexture("Custom",textures["jiangshi_3_e"])

    models.model.Skull:setPrimaryTexture("Custom",textures["jiangshi_3"])
    models.model.Skull:setSecondaryTexture("Custom",textures["jiangshi_3_e"])

    color = "jiangshi_3"
    config:save("color", color)
end

local coloraction3 = secondPage:newAction()
    :title("Cold Blue")
    :setTexture(textures["icons.icon_color_3"])
    :hoverColor(1, 0, 1)
    :setOnLeftClick(pings.color3) 

--Color 4
function pings.color4(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom",textures["jiangshi_4"])
    models.model:setSecondaryTexture("Custom",textures["jiangshi_4_e"])

    models.model.Skull:setPrimaryTexture("Custom",textures["jiangshi_4"])
    models.model.Skull:setSecondaryTexture("Custom",textures["jiangshi_4_e"])

    color = "jiangshi_4"
    config:save("color", color)
end

local coloraction4 = secondPage:newAction()
    :title("Chai Green")
    :setTexture(textures["icons.icon_color_4"])
    :hoverColor(1, 1, 0)
    :setOnLeftClick(pings.color4) 

--Color 5
function pings.color5(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom",textures["jiangshi_5"])
    models.model:setSecondaryTexture("Custom",textures["jiangshi_5_e"])

    models.model.Skull:setPrimaryTexture("Custom",textures["jiangshi_5"])
    models.model.Skull:setSecondaryTexture("Custom",textures["jiangshi_5_e"])

    color = "jiangshi_5"
    config:save("color", color)
end

local coloraction5 = secondPage:newAction()
    :title("Stalker Pink")
    :setTexture(textures["icons.icon_color_5"])
    :hoverColor(1, 0, 1)
    :setOnLeftClick(pings.color5) 

--Swap to main page
local toMain = secondPage:newAction()
    :title("Back")
    :setTexture(textures["icons.icon_back"])
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)
-----------------------------------------------------------------------
------------------------     Functions     ----------------------------
-----------------------------------------------------------------------

--Loads data
function loadConfig()
    --Save color
    if config:load("color") == nil then
        config:save("color", color)
    else
        color = config:load("color")
    end

    if color == "jiangshi" then
        pings.color1()
    elseif color == "jiangshi_2" then
        pings.color2()
    elseif color == "jiangshi_3" then
        pings.color3()
    elseif color == "jiangshi_4" then
        pings.color4()
    elseif color == "jiangshi_5" then
        pings.color5()
    end

    if config:load("sleevevis") == nil then
        config:save("sleevevis", sleevevis)
    else
        sleevevis = config:load("sleevevis")
    end

    if config:load("hatvis") == nil then
        config:save("hatvis", hatvis)
    else
        hatvis = config:load("hatvis")
    end

    sleeveaction:setToggled(not sleevevis)
    if not sleevevis then
        pings.sleevetoggle(true)
    end
    hataction:setToggled(not hatvis)
    if not hatvis then
        pings.hattoggle(true)
    end
end

--Checks head rotation to rotate hair accordingly to not clip through body
function updateParts()
    --Elytra visibility
    if player:getItem(5).id ~= "minecraft:elytra" then
        models.model.Root.Body.Elytra:setVisible(false)
        models.model.Root.Head.H_Override.Hair.Braid:setVisible(true)
    else
        models.model.Root.Body.Elytra:setVisible(true)
        models.model.Root.Head.H_Override.Hair.Braid:setVisible(false)
    end

    --Hair rotation
    local headRot = vanilla_model.HEAD:getOriginRot()

    local hairRot = models.model.Root.Head.H_Override.Hair.Braid:getRot()

    local strandLRot = models.model.Root.Head.H_Override.Hair.LeftHair:getRot()
    local strandRRot = models.model.Root.Head.H_Override.Hair.RightHair:getRot()
    
    if not anim_playing then
        models.model.Root.Head.H_Override.Hair.Braid:setRot(-(headRot.x + 10),hairRot.y,hairRot.z)

        models.model.Root.Head.H_Override.Hair.LeftHair:setRot(-(headRot.x),strandLRot.y,strandLRot.z)
        models.model.Root.Head.H_Override.Hair.RightHair:setRot(-(headRot.x),strandRRot.y,strandRRot.z)
    end
end

--Plays the idle animations randomly
function playIdleAnims()

    --stop anims
    local vel = player:getVelocity()

    if vel.x ~= 0 or vel.z ~= 0 or vel.y ~= 0 then
        animations.model.lie:stop()
        anim_playing = false
    end

    if anim_playing then
        animations.model.idle:stop()
    end
end