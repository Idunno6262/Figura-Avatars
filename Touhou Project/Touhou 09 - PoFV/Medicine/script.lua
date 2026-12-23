vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
dollvis = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.medicine.fly:setPlaying(not pose)
    end

    if dollvis then
        models.doll:setVisible(true)
    else
        models.doll:setVisible(false)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.medicine.Body.Elytra:setVisible(false)
    else
        models.medicine.Body.Elytra:setVisible(true)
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

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.medicine.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

--Toggles the doll
function pings.dollToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    particles:newParticle("minecraft:instant_effect", models.doll:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
  
    dollvis = state
end

local dollaction = mainPage:newAction()
    :title("Show Doll")
    :toggleTitle("Hide Doll")
    :item("totem_of_undying")
    :toggleItem("barrier")
    :setOnToggle(pings.dollToggle) 