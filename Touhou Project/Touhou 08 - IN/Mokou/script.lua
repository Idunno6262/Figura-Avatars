vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
models:setSecondaryRenderType("Eyes")

fire = false
pose = false
wings = false


function events.entity_init()
end

function events.tick() 

    if wings then
        wingAnimtion()
    end

    if pose then
        animations.mokou.fly:setPlaying(not pose)
    end

    checkHair()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.mokou.Body.Elytra:setVisible(false)
        models.mokou.Head.Hair:setVisible(true)
    else
        models.mokou.Body.Elytra:setVisible(true)
        models.mokou.Head.Hair:setVisible(false)
    end

    if fire then
        makeFireParticles()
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

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.mokou.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

function pings.firetoggle(state)
    fire = not fire
    sounds:playSound("minecraft:block.fire.extinguish", player:getPos())
end

local fireaction = mainPage:newAction()
    :title("Flame patricles")
    :item("fire_charge")
    :onLeftClick(pings.firetoggle) 


function pings.wingstoggle(state)
    wings = not wings
    sounds:playSound("minecraft:item.firecharge.use", player:getPos())
    particles:newParticle("minecraft:explosion", models.mokou.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
  
    models.mokou.Body.LeftWing:setVisible(wings)
    models.mokou.Body.RightWing:setVisible(wings)
end

local wingsaction = mainPage:newAction()
    :title("Show Wings")
    :toggleTitle("Hide Wings")
    :item("elytra")
    :toggleItem("barrier")
    :setOnToggle(pings.wingstoggle) 




------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.mokou.Head.Hair:setRot(-(headRot.x + 25),0,0)
end

--Makes fire particles
function makeFireParticles()
    for i=1,5 do
        particles:newParticle("minecraft:flame", models.mokou.LeftArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:flame", models.mokou.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end  

    fire = false
end

--Animates wings
function wingAnimtion()
    local time = world.getTime()
    models.mokou.Body.LeftWing.Front:setUV(math.floor(time/2)/6,0)
    models.mokou.Body.LeftWing.Back:setUV(math.floor(time/2)/6,0)
    models.mokou.Body.RightWing.Front:setUV(math.floor(time/2)/6,0)
    models.mokou.Body.RightWing.Back:setUV(math.floor(time/2)/6,0)

    particles:newParticle("minecraft:flame", models.mokou.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(2, 10)),0, 0, 0)
end