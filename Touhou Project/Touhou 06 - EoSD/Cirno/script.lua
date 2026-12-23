vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)


models.cirno:setSecondaryRenderType("EYES")

pose = false

function events.entity_init()
end

function events.tick()   
    if pose then
        animations.cirno.fly:setPlaying(not pose)

        if player:getPose() == "CROUCHING" then
            models.cirno.LeftArm:setPos(0, -2, 0)
            models.cirno.RightArm:setPos(0, -2, 0)
        else
            models.cirno.LeftArm:setPos(0, 0, 0)
            models.cirno.RightArm:setPos(0, 0, 0)
        end
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.cirno.Body.Elytra:setVisible(false)
        models.cirno.Body.Wings:setVisible(true)
    else
        models.cirno.Body.Elytra:setVisible(true)
        models.cirno.Body.Wings:setVisible(false)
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
    animations.cirno.pose:setPlaying(state) 
end

local poseaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

--Toggles color
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:snowflake", models.cirno.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0,0,0)
    end

    if color then
        models:setPrimaryTexture("Custom", textures["cirno_tan"])
        models.cirno.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    else
        models:setPrimaryTexture("Custom", textures["cirno"])
        models.cirno.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    end

end

--Changes Color to tanned alt--
local coloraction = mainPage:newAction()
    :title("Tan Cirno")
    :toggleTitle("Regular Cirno")
    :item("sunflower")
    :toggleItem("ice")
    :setOnToggle(pings.colortoggle) 