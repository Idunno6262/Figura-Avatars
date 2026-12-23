vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
bag = true


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.nitori.fly:setPlaying(not pose)
    end  

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.nitori.Body.Elytra:setVisible(false)
        if bag then
            models.nitori.Body.Bag:setVisible(true)
        end
    else
        models.nitori.Body.Elytra:setVisible(true)
         models.nitori.Body.Bag:setVisible(false)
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
    models.nitori.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hat")
    :toggleTitle("Show Hat")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 

--Toggles the bag
function pings.bagToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.nitori.Body.Bag:setVisible(not state)
    models.nitori.Body.Straps:setVisible(not state)
    bag = not bag
end

local hataction = mainPage:newAction()
    :title("Remove Bag")
    :toggleTitle("Show Bag")
    :item("chest")
    :toggleItem("ender_chest")
    :setOnToggle(pings.bagToggle) 