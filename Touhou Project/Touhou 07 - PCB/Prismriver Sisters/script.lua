vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false

function events.entity_init()
end

function events.tick() 
    if pose then
        animations.prismrivers.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.prismrivers.Body.Elytra:setVisible(false)
    else
        models.prismrivers.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then  --Change this if you want
        return models.prismrivers.ItemViolin
    end

    if item.id:find("goat_horn") then  --Change this if you want
        return models.prismrivers.ItemTrumpet
    end
    
    if item.id:find("shield") then  --Change this if you want
        return models.prismrivers.ItemKeyboard
    end

end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page--
--------------------------------------------------------------------

--Swap to second page--
local toSecond = mainPage:newAction()
    :title("Change To Second Page")
    :item("glow_item_frame")
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)


--Gives the player the player head
--REQUIRES ENABLING CHAT MESSAGES IN FIGURA SETTINGS
function pings.getfumo(state)
    name = player:getName()
    --print(name)
    sounds:playSound("fumo",player:getPos())
    
    local version = tonumber(client:getVersion():sub(1, -3))
    --print(version)
    if version >= 1.21 then
        host:sendChatCommand("give @s minecraft:player_head[profile={name:".. name .."}]")
    elseif version <= 1.20 then
        host:sendChatCommand("give @s minecraft:player_head{SkullOwner:".. name .."}")
    end
end

local playsoundaction = mainPage:newAction()
    :title("Get Fumo")
    :item("minecraft:player_head")
    :onLeftClick(pings.getfumo)

--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.prismrivers.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hat")
    :toggleTitle("Show Hat")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 


--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    vanilla_model.ELYTRA:setVisible(not state) --I couldn't fix the elytra position so I just hid it :/
    animations.prismrivers.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 


--Changes Color to Lunasa alt--
local redcolor = mainPage:newAction()
    :title("Lunasa")
    :item("black_dye")

    :onLeftClick(function()
        sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
        for i=1,5 do
            particles:newParticle("minecraft:instant_effect", models.prismrivers.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
        end
        models:setPrimaryTexture("Custom", textures["prismrivers_lunasa"])
        models.prismrivers.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        setInstrumentTextures()
    end)

--Changes Color to Merlin alt--
local pinkcolo = mainPage:newAction()
    :title("Merlin")
    :item("white_dye")

    :onLeftClick(function()
        sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
        for i=1,5 do
            particles:newParticle("minecraft:instant_effect", models.prismrivers.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
        end
        models:setPrimaryTexture("Custom", textures["prismrivers_merlin"])
        models.prismrivers.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        setInstrumentTextures()
    end)

--Changes Color to Lyrica alt--
local redcolor = mainPage:newAction()
    :title("Lyrica")
    :item("red_dye")

    :onLeftClick(function()
        sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
        for i=1,5 do
            particles:newParticle("minecraft:instant_effect", models.prismrivers.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
        end
        models:setPrimaryTexture("Custom", textures["prismrivers_lyrica"])
        models.prismrivers.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        setInstrumentTextures()
    end)

--------------------------------------------------------------------
--Second Page--
--------------------------------------------------------------------
--Swap to main page--
local toMain = secondPage:newAction()
    :title("Change To Main Page")
    :item("item_frame")
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

--Toggles custom item
function pings.itemtoggle(state)
    models.prismrivers.ItemKeyboard:setVisible(not state)
    models.prismrivers.ItemTrumpet:setVisible(not state)
    models.prismrivers.ItemViolin:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom items")
    :toggleTitle("Show custom items")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

function setInstrumentTextures()
    models.prismrivers.ItemKeyboard:setPrimaryTexture("Custom", textures["instruments"])
    models.prismrivers.ItemTrumpet:setPrimaryTexture("Custom", textures["instruments"])
    models.prismrivers.ItemViolin:setPrimaryTexture("Custom", textures["instruments"])
end