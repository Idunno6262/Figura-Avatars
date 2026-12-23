vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick() 
    if pose then
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.yuugi.Body.Elytra:setVisible(false)
    else
        models.yuugi.Body.Elytra:setVisible(true)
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

--Toggles color
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:instant_effect", models.yuugi.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
    end

    if color then
        models:setPrimaryTexture("Custom", textures["yuugi_alt"])
        models.yuugi.Skull:setPrimaryTexture("Custom", textures["yuugi"])
        models.yuugi.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    else
        models:setPrimaryTexture("Custom", textures["yuugi"])
        models.yuugi.Skull:setPrimaryTexture("Custom", textures["yuugi"])
        models.yuugi.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    end

end

--Changes Color to alt--
local coloraction = mainPage:newAction()
    :title("Touhou 11 Yuugi")
    :toggleTitle("Kimono Yuugi")
    :item("white_dye")
    :toggleItem("light_blue_dye")
    :setOnToggle(pings.colortoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    if headRot.x > -42 then
        models.yuugi.Head.Hair:setRot(-(headRot.x + 15),0,0)
    end

end