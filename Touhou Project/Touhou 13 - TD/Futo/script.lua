vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.futo.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.futo.Body.Elytra:setVisible(false)
    else
        models.futo.Body.Elytra:setVisible(true)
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

--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.futo.Head.Hat:setVisible(not state)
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
    
    animations.futo.pose:setPlaying(state)

    models.futo.LeftArm.LeftArm:setVisible(not state)
    models.futo.LeftArm.Sleeve:setVisible(not state)
    models.futo.LeftArm.Strap:setVisible(not state)
    models.futo.LeftArm.Sleeve_alt:setVisible(state)
    models.futo.LeftArm.LeftArm_alt:setVisible(state)
    models.futo.LeftArm.Strap_alt:setVisible(state)

    models.futo.RightArm.RightArm:setVisible(not state)
    models.futo.RightArm.Sleeve:setVisible(not state)
    models.futo.RightArm.Strap:setVisible(not state)
    models.futo.RightArm.Sleeve_alt:setVisible(state)
    models.futo.RightArm.RightArm_alt:setVisible(state)
    models.futo.RightArm.Strap_alt:setVisible(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 




