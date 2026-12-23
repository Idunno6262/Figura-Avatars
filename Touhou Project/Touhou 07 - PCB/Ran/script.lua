vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.ran.fly:setPlaying(not pose)
    end

    models.ran.Head.Hat.LeftEar.ear:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.ran.Head.Hat.RightEar.ear:setPrimaryRenderType("TRANSLUCENT_CULL")

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.ran.Body.Elytra:setVisible(false)
        models.ran.Body.Tail1:setVisible(true)
        models.ran.Body.Tail2:setVisible(true)
        models.ran.Body.Tail3:setVisible(true)
        models.ran.Body.Tail4:setVisible(true)
        models.ran.Body.Tail5:setVisible(true)
        models.ran.Body.Tail6:setVisible(true)
        models.ran.Body.Tail7:setVisible(true)
        models.ran.Body.Tail8:setVisible(true)
        models.ran.Body.Tail9:setVisible(true)
    else
        models.ran.Body.Elytra:setVisible(true)
        models.ran.Body.Tail1:setVisible(false)
        models.ran.Body.Tail2:setVisible(false)
        models.ran.Body.Tail3:setVisible(false)
        models.ran.Body.Tail4:setVisible(false)
        models.ran.Body.Tail5:setVisible(false)
        models.ran.Body.Tail6:setVisible(false)
        models.ran.Body.Tail7:setVisible(false)
        models.ran.Body.Tail8:setVisible(false)
        models.ran.Body.Tail9:setVisible(false)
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
action_wheel:setPage(mainPage)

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
    models.ran.Head.Hat.Hat:setVisible(not state)
    models.ran.Head.Hat.Frills:setVisible(not state)
    models.ran.Head.Hat.LeftEar.LeftEar:setVisible(not state)
    models.ran.Head.Hat.LeftEar.PoofThing:setVisible(not state)
    models.ran.Head.Hat.RightEar.RightEar:setVisible(not state)
    models.ran.Head.Hat.RightEar.PoofThing:setVisible( not state)

    models.ran.Head.Hat.LeftEar.ear:setVisible(state)
    models.ran.Head.Hat.RightEar.ear:setVisible(state)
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
    
    animations.ran.pose:setPlaying(state)

    models.ran.LeftArm.LeftArm:setVisible(not state)
    models.ran.LeftArm.Sleeve:setVisible(not state)
    models.ran.LeftArm.Sleeve_alt:setVisible(state)
    models.ran.LeftArm.LeftArm_alt:setVisible(state)

    models.ran.RightArm.RightArm:setVisible(not state)
    models.ran.RightArm.Sleeve:setVisible(not state)
    models.ran.RightArm.Sleeve_alt:setVisible(state)
    models.ran.RightArm.RightArm_alt:setVisible(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 
