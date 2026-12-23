vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemrender = true
particle = false



function events.entity_init()
end

function events.tick() 
    if pose then
        animations.shion.fly:setPlaying(not pose)
    end

    if particle then
        particles:newParticle("minecraft:soul_fire_flame", models.shion.LeftArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:soul_fire_flame", models.shion.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
   end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.shion.Body.Elytra:setVisible(false)
        models.shion.Head.Hair:setVisible(true)
    else
        models.shion.Body.Elytra:setVisible(true)
        models.shion.Head.Hair:setVisible(false)
    end

    checkHair()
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
    animations.shion.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

--Toggles particles
function pings.parttoggle(state)
    particle = not particle
end

local flyposeaction = mainPage:newAction()
    :title("Enable Particles")
    :toggleTitle("Disable Particles")
    :item("soul_torch")
    :toggleItem("lever")
    :setOnToggle(pings.parttoggle) 



------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.shion.Head.Hair:setRot(-(headRot.x + 25),0,0)
end