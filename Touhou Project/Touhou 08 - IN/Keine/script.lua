vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)


pose = false
form = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.keine.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.keine.Body.Elytra:setVisible(false)
        if form then
            models.keine.Body.Tail:setVisible(true)
        end
    else
        models.keine.Body.Elytra:setVisible(true)
        models.keine.Body.Tail:setVisible(false)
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

--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.keine.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hat")
    :toggleTitle("Show Hat")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.keine.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

local color = false

--Toggles pose animation
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:entity.zombie_villager.cure", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:explosion", models.keine.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
    end

    if color then
        models.keine.Body.Tail:setVisible(true)
        models:setPrimaryTexture("Custom", textures["keine_alt"])
        models.keine.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        form = true
    else
        models.keine.Body.Tail:setVisible(false)
        models:setPrimaryTexture("Custom", textures["keine"])
        models.keine.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        form = false
    end

end

--Changes to Beast alt--
local blackcolor = mainPage:newAction()
    :title("Form Toggle")
    :item("green_dye")
    :toggleItem("blue_dye")
    :hoverColor(255, 255, 255)
    :setOnToggle(pings.colortoggle) 
