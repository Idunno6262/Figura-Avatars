vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemrender = true
cameraVisible = true



function events.entity_init()
end

function events.tick() 
    if pose then
        animations.sumireko.fly:setPlaying(not pose)
    end

    showCamera()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.sumireko.Body.Elytra:setVisible(false)
        models.sumireko.Body.Cape:setVisible(true)
    else
        models.sumireko.Body.Elytra:setVisible(true)
         models.sumireko.Body.Cape:setVisible(false)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("spyglass") then
        return models.sumireko.ItemPhone --Change this if you want
    end
end


------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page--
--------------------------------------------------------------------

--Swap to second page--
local toSecond = mainPage:newAction()
    :title("Change To Second Page")
    :item("glow_item_frame")
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)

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
    models.sumireko.Head.Hat:setVisible(not state)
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
    animations.sumireko.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

--------------------------------------------------------------------
--Second Page--
--------------------------------------------------------------------
--Swap to main page--
local toMain = secondPage:newAction()
    :title("Change To Main Page")
    :item("item_frame")
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

--Toggles custom item
function pings.itemtoggle(state)
    models.sumireko.ItemPhone:setVisible(not state)
    cameraVisible = not state
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("barrier")
    :toggleItem("spyglass")
    :setOnToggle(pings.itemtoggle) 


--------------------------------------------------------------------
--Functions--
--------------------------------------------------------------------

--Shows camera spyglass
function showCamera()
    if player:getActiveItem():getUseAction() == "SPYGLASS" and cameraVisible then

        if player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:spyglass" then        --Check if left handed or spyglass in offhand
            if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:spyglass" then   --Check if left handed and spyglass in offhamd
                models.sumireko.RightArm.HoldCameraRight:setVisible(true)
            else
                models.sumireko.LeftArm.HoldCameraLeft:setVisible(true)
            end
        else
            models.sumireko.RightArm.HoldCameraRight:setVisible(true)
        end

        if host:isFlying() or pose then    --Check if flying or flying pose is on
            
            --Set arm rotation for spyglass animation
            models.sumireko.RightArm:setRot(0, models.sumireko.Head:getRot().y + 180, 190)
            models.sumireko.LeftArm:setRot(0, models.sumireko.Head:getRot().y + 180, 170)
        end
    else
        --Set everything back
        models.sumireko.RightArm.HoldCameraRight:setVisible(false)
        models.sumireko.LeftArm.HoldCameraLeft:setVisible(false)
        models.sumireko.RightArm:setRot(0, 0, 0)
        models.sumireko.LeftArm:setRot(0, 0, 0)
    end
end