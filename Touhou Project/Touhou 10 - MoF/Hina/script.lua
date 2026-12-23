vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
rot = 0


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.hina.fly:setPlaying(not pose)
        
        rot = rot + 10
        models.hina:setRot(0,rot,0)
    else 
        rot = 0
        models.hina:setRot(0,rot,0)
    end  

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.hina.Body.Elytra:setVisible(false)
    else
        models.hina.Body.Elytra:setVisible(true)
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

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.hina.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Spin")
    :toggleTitle("Stop Spinning")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 
