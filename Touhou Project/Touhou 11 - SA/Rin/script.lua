vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
catform = false


function events.entity_init()
end

function events.tick() 

    models.rin.Head.LeftEar.Ear:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.rin.Head.RightEar.Ear:setPrimaryRenderType("TRANSLUCENT_CULL")

    models.rin.Skull.LeftEar2:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.rin.Skull.RightEar2:setPrimaryRenderType("TRANSLUCENT_CULL")

    if pose then
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.rin.Body.Elytra:setVisible(false)
        models.rin.Body.Tails:setVisible(true)
    else
        models.rin.Body.Elytra:setVisible(true)
        models.rin.Body.Tails:setVisible(false)
    end

    if catform then
        models.cat:setVisible(true)
        vanilla_model.ARMOR:setVisible(false)
        vanilla_model.HELD_ITEMS:setVisible(false)
        models.rin:setVisible(false)
    elseif not catform then
        models.cat:setVisible(false)
        vanilla_model.ARMOR:setVisible(true)
        vanilla_model.HELD_ITEMS:setVisible(true)
        models.rin:setVisible(true)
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

    --Toggles the form
function pings.catToggle(state)
    sounds:playSound("minecraft:entity.cat.ambient", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:squid_ink", models.cat:partToWorldMatrix():apply(math.random(-5, 5),math.random(0, 10),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:squid_ink", models.rin.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-10, 0),math.random(-5, 5)),0, 0, 0)
    end
    catform = state
end

local cataction = mainPage:newAction()
    :title("Change Form")
    :toggleTitle("Change Form")
    :item("cat_spawn_egg")
    :toggleItem("villager_spawn_egg")
    :setOnToggle(pings.catToggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.rin.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 


------------------------ Functions ----------------------------
