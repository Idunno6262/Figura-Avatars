vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
ringvis = true


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.kanako.fly:setPlaying(not pose)
    end  

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.kanako.Body.Elytra:setVisible(false)
        if ringvis then
            models.kanako.Body.BackRing:setVisible(true)
        end
    else
        models.kanako.Body.Elytra:setVisible(true)
        models.kanako.Body.BackRing:setVisible(false)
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
    sounds:playSound("minecraft:block.respawn_anchor.deplete", player:getPos())
    makeparticles()
    models.kanako.Body.BackRing:setVisible(not state)
    ringvis = not ringvis
end

local hataction = mainPage:newAction()
    :title("Remove Shimenawa")
    :toggleTitle("Show Shimenawa")
    :item("barrier")
    :toggleItem("structure_void")
    :setOnToggle(pings.hatToggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.kanako.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

------------------------ Functions ----------------------------

function makeparticles()
    particles:newParticle("minecraft:explosion", models.kanako.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    particles:newParticle("minecraft:flash", models.kanako.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
end