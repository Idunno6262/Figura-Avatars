vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
models.mizuchi:setSecondaryRenderType("EYES")

pose = false
particle = true
chain = true


function events.entity_init()
end

function events.tick() 

    if particle then
        particles:newParticle("minecraft:soul_fire_flame", models.mizuchi.LeftLeg.LeftKnee:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:soul_fire_flame", models.mizuchi.RightLeg.RightKnee:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end

    models.mizuchi.LeftLeg.LeftKnee.GhostLeg:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.mizuchi.RightLeg.RightKnee.GhostLeg:setPrimaryRenderType("TRANSLUCENT_CULL")

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.mizuchi.Body.Elytra:setVisible(false)
        if chain then
            models.mizuchi.Body.NeckChain:setVisible(true)
        end
    else
        models.mizuchi.Body.Elytra:setVisible(true)
         models.mizuchi.Body.NeckChain:setVisible(false)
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
    sounds:playSound("minecraft:block.chain.break", player:getPos())
    models.mizuchi.Body.NeckChain:setVisible(not state)
    models.mizuchi.Body.Cuff:setVisible(not state)
    chain = not chain
end

local hataction = mainPage:newAction()
    :title("Remove Cuff")
    :toggleTitle("Show Cuff")
    :item("barrier")
    :toggleItem("chain")
    :setOnToggle(pings.hatToggle) 

--Toggles particles
function pings.parttoggle(state)
    particle = not particle
end

local flyposeaction = mainPage:newAction()
    :title("Disable Particles")
    :toggleTitle("Enable Particles")
    :item("lever")
    :toggleItem("soul_torch")
    :setOnToggle(pings.parttoggle) 