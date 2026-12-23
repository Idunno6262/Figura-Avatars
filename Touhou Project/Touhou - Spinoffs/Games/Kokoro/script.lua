vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemrender = true


function events.entity_init()
end

function events.tick() 

    if pose then
        animations.kokoro.fly:setPlaying(not pose)

        if player:getPose() == "CROUCHING" then
            models.kokoro.LeftLeg:setPos(0, 0, 5)
            models.kokoro.RightLeg:setPos(0, 0, 5)
        else
            models.kokoro.LeftLeg:setPos(0, 0, 0)
            models.kokoro.RightLeg:setPos(0, 0, 0)
        end
    end

    checkHair()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.kokoro.Body.Elytra:setVisible(false)
        models.kokoro.Head.Hair:setVisible(true)
    else
        models.kokoro.Body.Elytra:setVisible(true)
        models.kokoro.Head.Hair:setVisible(false)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id ~= "sword" then
            models.kokoro.ItemGlaive:setPos(-10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id ~= "sword" then
            models.kokoro.ItemGlaive:setPos(5,-10,-10)
        else
            models.kokoro.ItemGlaive:setPos(10,-10,-10)
        end
    else
        models.kokoro.ItemGlaive:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.kokoro.ItemGlaive --Change this if you want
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
    models.kokoro.Head.Mask:setVisible(not state)
    for i=1,5 do
        particles:newParticle("minecraft:soul_fire_flame", models.kokoro.Head.Mask:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end  
end

local hataction = mainPage:newAction()
    :title("Remove Mask")
    :toggleTitle("Show Mask")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 


--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.kokoro.pose:setPlaying(state)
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
    models.kokoro.ItemGlaive:setVisible(not state)
    itemrender = not state
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.kokoro.Head.Hair:setRot(-(headRot.x + 25),0,0)
end