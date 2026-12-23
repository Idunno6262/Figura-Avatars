vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

models.utsuho.Body.Wings.Cape.Front:setPrimaryRenderType("END_GATEWAY")
models.utsuho:setSecondaryRenderType("EYES")

pose = false


function events.entity_init()
end

function events.tick() 
    if pose then
        models.utsuho.Head.Spark:setVisible(true)
        animations.utsuho.fly:setPlaying(not pose)
    else
        models.utsuho.Head.Spark:setVisible(false)
    end

    checkHair()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.utsuho.Body.Elytra:setVisible(false)
        models.utsuho.Body.Wings.LeftWing2:setVisible(true)
        models.utsuho.Body.Wings.RightWing2:setVisible(true)
        models.utsuho.Head.Hair:setVisible(true)
    else
        models.utsuho.Body.Elytra:setVisible(true)
        models.utsuho.Body.Wings.LeftWing2:setVisible(false)
        models.utsuho.Body.Wings.RightWing2:setVisible(false)
        models.utsuho.Head.Hair:setVisible(false)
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


--Toggles the cannon
function pings.cannonToggle(state)
    sounds:playSound("minecraft:block.anvil.place", player:getPos())
    models.utsuho.RightArm.Cannon:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Cannon")
    :toggleTitle("Show Cannon")
    :item("barrier")
    :toggleItem("spyglass")
    :setOnToggle(pings.cannonToggle) 


--Toggles pose animation
function pings.posetoggle(state)
    pose = not pose
    animations.utsuho.pose:setPlaying(state)
end

local poseaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 



------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    if not pose then
        models.utsuho.Head.Hair:setRot(-(headRot.x + 25),0,0)
    end
end