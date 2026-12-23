vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
    local version = tonumber(client:getVersion():sub(1, -3))
    --print(version)
    if version >= 1.21 then
        models.rumia.Body.Camera.Orb:setPrimaryRenderType("EMISSIVE")
    elseif version <= 1.20 then
        models.rumia.Body.Camera.Orb:setPrimaryRenderType("TRANSLUCENT")
    end
    animations.rumia.darkness:setPlaying(true)
end

function events.tick()   
    if pose then
        animations.rumia.fly:setPlaying(not pose)

        if player:getPose() == "CROUCHING" then
            models.rumia.LeftArm:setPos(0, -2, 0)
            models.rumia.RightArm:setPos(0, -2, 0)
        else
            models.rumia.LeftArm:setPos(0, 0, 0)
            models.rumia.RightArm:setPos(0, 0, 0)
        end
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.rumia.Body.Elytra:setVisible(false)
    else
        models.rumia.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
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

--Toggles her T-Pose thing animation
function pings.posetoggle(state)
    animations.rumia.pose:setPlaying(state)
    pose = not pose
end

local poseaction = mainPage:newAction()
    :title("Enable T-Pose")
    :toggleTitle("Disable T-Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

--Toggles her darkness orb thing
function pings.orbtoggle(state)
    sounds:playSound("minecraft:block.respawn_anchor.charge", player:getPos())
    models.rumia.Body.Camera:setVisible(state)
end

local darkaction = mainPage:newAction()
    :title("Show Darkness")
    :toggleTitle("Hide Darkness")
    :item("ender_eye")
    :toggleItem("heart_of_the_sea")
    :setOnToggle(pings.orbtoggle) 
