vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false

trueform = false

function events.entity_init()
end

function events.tick() 
    if trueform then
        checkHair()
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.kasen.Body.Elytra:setVisible(false)
        if trueform then
            models.kasen.Head.Hair:setVisible(true)
        end
    else
        models.kasen.Body.Elytra:setVisible(true)
        models.kasen.Head.Hair:setVisible(false)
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

--Toggles form
function pings.formtoggle(state)
    trueform = state

    models.kasen.Head.Buns:setVisible(not state)
    models.kasen.Head.Horns:setVisible(state)
    models.kasen.Head.Hair:setVisible(state)

    models.kasen.RightArm.RightArm:setVisible(not state)
    models.kasen.RightArm.RightArmTrue:setVisible( state)
    models.kasen.RightArm.Cuff:setVisible( state)
    models.kasen.RightArm.RightAChain:setVisible( state)

    makeSmokeParticles()
end

local formaction = mainPage:newAction()
    :title("Change Form")
    :toggleTitle("Change Form")
    :item("rose_bush")
    :toggleItem("rose_bush")
    :setOnToggle(pings.formtoggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.kasen.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 


------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    if not pose then
        models.kasen.Head.Hair:setRot(-(headRot.x + 25),0,0)
    end
end

--Makes smoke particles
function makeSmokeParticles()
    for i=1,5 do
        sounds:playSound("minecraft:entity.zombie_villager.cure",player:getPos())
        particles:newParticle("minecraft:spit", models.kasen.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:poof", models.kasen.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:explosion", models.kasen.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:flash", models.kasen.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end  
end