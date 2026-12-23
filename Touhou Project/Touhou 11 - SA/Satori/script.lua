vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
catform = false


function events.entity_init()
end

function events.tick() 
    checkEye()

    if pose then
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.satori.Body.Elytra:setVisible(false)
        models.satori.Body.Eye.LeftString:setVisible(true)
        models.satori.Body.Eye.RightString:setVisible(true)
    else
        models.satori.Body.Elytra:setVisible(true)
        models.satori.Body.Eye.LeftString:setVisible(false)
        models.satori.Body.Eye.RightString:setVisible(false)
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
    animations.satori.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 


------------------------ Functions ----------------------------
--Checks head rotation and rotates hair accordingly to not clip through body
function checkEye()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    if not pose then
        models.satori.Body.Eye:setRot(headRot)
        models.satori.Body.Eye.BottomString:setRot(-(headRot.x),0,0)
    end
end