vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
tail = true

function events.entity_init()
    models.mamizou.Head.LeftEar.ear:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.mamizou.Head.RightEar.ear:setPrimaryRenderType("TRANSLUCENT_CULL")
end

function events.tick() 
    if pose then
        animations.mamizou.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.mamizou.Body.Elytra:setVisible(false)
        if tail then
            models.mamizou.Body.Tail:setVisible(true)
        end
    else
        models.mamizou.Body.Elytra:setVisible(true)
        models.mamizou.Body.Tail:setVisible(false)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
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

--Toggles the ears
function pings.earToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.mamizou.Head.LeftEar:setVisible(not state)
    models.mamizou.Head.RightEar:setVisible(not state)
    models.mamizou.Body.Tail:setVisible(not state)
    tail = not tail
end

local earaction = mainPage:newAction()
    :title("Hide Animal Parts")
    :toggleTitle("Show Animal Parts")
    :item("villager_spawn_egg")
    :toggleItem("fox_spawn_egg")
    :setOnToggle(pings.earToggle) 

--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.mamizou.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Leaf")
    :toggleTitle("Show Leaf")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 





