vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false

function events.entity_init()
end

function events.tick()   
    if pose then
        animations.lily.fly:setPlaying(not pose)
    end

    if animations.lily.fly:isPlaying() then
        particles:newParticle("minecraft:cherry_leaves", models.lily.Body.Skirt:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.lily.Body.Elytra:setVisible(false)
        models.lily.Body.Wings:setVisible(true)
    else
        models.lily.Body.Elytra:setVisible(true)
         models.lily.Body.Wings:setVisible(false)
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

--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.lily.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hat")
    :toggleTitle("Show Hat")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 

--Toggles pose animation
function pings.posetoggle(state)
    pose = not pose
    animations.lily.pose:setPlaying(state) 
end

local poseaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

local color = false

--Toggles pose animation
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:instant_effect", models.lily.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
    end

    if color then
        models:setPrimaryTexture("Custom", textures["lily_black"])
        models.lily.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    else
        models:setPrimaryTexture("Custom", textures["lily"])
        models.lily.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    end

end

--Changes Color to black alt--
local blackcolor = mainPage:newAction()
    :title("Color Toggle")
    :item("black_dye")
    :toggleItem("white_dye")
    :hoverColor(255, 255, 255)
    :setOnToggle(pings.colortoggle) 
