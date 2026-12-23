vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
wings = false
cameraVisible = true


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.aya.fly:setPlaying(not pose)
    end

    showCamera()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.aya.Body.Elytra:setVisible(false)
        if wings then
            models.aya.Body.Wings:setVisible(true)
        end
    else
        models.aya.Body.Elytra:setVisible(true)
        models.aya.Body.Wings:setVisible(false)
    end

end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id ~= "sword" then
            models.aya.ItemFan:setPos(-10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id ~= "sword" then
            models.aya.ItemFan:setPos(5,-10,-10)
        else
            models.aya.ItemFan:setPos(10,-10,-10)
        end
    else
        models.aya.ItemFan:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.aya.ItemFan --Change this if you want
    end

    if item.id:find("spyglass") then
        return models.aya.ItemCamera --Change this if you want
    end
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)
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
    models.aya.Head.Hat:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Hat")
    :toggleTitle("Show Hat")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 

--Toggles the wings
function pings.wingToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.aya.Body.Wings:setVisible(state)
    wings = not wings
end

local wingaction = mainPage:newAction()
    :title("Show Wings")
    :toggleTitle("Hide Wings")
    :item("elytra")
    :toggleItem("elytra")
    :setOnToggle(pings.wingToggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.aya.pose:setPlaying(state)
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
    models.aya.ItemFan:setVisible(not state)
    models.aya.ItemCamera:setVisible(not state)
    cameraVisible = not state
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

--------------------------------------------------------------------
--Functions--
--------------------------------------------------------------------

--Shows camera spyglass
function showCamera()
    if player:getActiveItem():getUseAction() == "SPYGLASS" and cameraVisible then

        if player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:spyglass" then        --Check if left handed or spyglass in offhand
            if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:spyglass" then   --Check if left handed and spyglass in offhamd
                models.aya.RightArm.HoldCameraRight:setVisible(true)
            else
                models.aya.LeftArm.HoldCameraLeft:setVisible(true)
            end
        else
            models.aya.RightArm.HoldCameraRight:setVisible(true)
        end

        if host:isFlying() or pose then    --Check if flying or flying pose is on
            
            --Set arm rotation for spyglass animation
            models.aya.RightArm:setRot(0, models.aya.Head:getRot().y + 180, 190)
            models.aya.LeftArm:setRot(0, models.aya.Head:getRot().y + 180, 170)
        end
    else
        --Set everything back
        models.aya.RightArm.HoldCameraRight:setVisible(false)
        models.aya.LeftArm.HoldCameraLeft:setVisible(false)
        models.aya.RightArm:setRot(0, 0, 0)
        models.aya.LeftArm:setRot(0, 0, 0)
    end
end