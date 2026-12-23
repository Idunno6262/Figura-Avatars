vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemvis = true


function events.entity_init()
    animations.shou.glow:setPlaying(true)
end

function events.tick() 
    if pose then
        animations.shou.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.shou.Body.Elytra:setVisible(false)
    else
        models.shou.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:trident" then
            models.shou.ItemSpear:setPos(10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:trident" then
            models.shou.ItemSpear:setPos(-10,-10,-10)
        else
            models.shou.ItemSpear:setPos(10,-10,-10)
        end
    else
         models.shou.ItemSpear:setPos(0,0,0)
    end

end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("trident") then
        return models.shou.ItemSpear --Change this if you want
    end
    if item.id:find("lantern") then
        return models.shou.ItemLantern --Change this if you want
    end
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()
action_wheel:setPage(mainPage)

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
    models.shou.Body.Scarf:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hagoromo")
    :toggleTitle("Show Hagoromo")
    :item("black_banner")
    :toggleItem("white_banner")
    :setOnToggle(pings.hatToggle) 

--Toggles pose animation
function pings.posetoggle(state)
    pose = not pose
    animations.shou.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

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
    models.shou.ItemSpear:setVisible(not state)
    models.shou.Trident:setVisible(not state)
    models.shou.ItemLantern:setVisible(not state)
    itemvis = not itemvis
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("stick")
    :toggleItem("trident")
    :setOnToggle(pings.itemtoggle) 