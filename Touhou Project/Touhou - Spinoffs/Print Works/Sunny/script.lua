vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick()   
    if pose then
        animations.sunny.fly:setPlaying(not pose)

        if player:getPose() == "CROUCHING" then
            models.sunny.LeftArm:setPos(0, -2, 0)
            models.sunny.RightArm:setPos(0, -2, 0)
        else
            models.sunny.LeftArm:setPos(0, 0, 0)
            models.sunny.RightArm:setPos(0, 0, 0)
        end
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.sunny.Body.Elytra:setVisible(false)
        models.sunny.Body.Wings:setVisible(true)
    else
        models.sunny.Body.Elytra:setVisible(true)
         models.sunny.Body.Wings:setVisible(false)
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

--Toggles pose animation
function pings.posetoggle(state)
    pose = not pose
    animations.sunny.pose:setPlaying(state) 
end

local poseaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 