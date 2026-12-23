vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
gapVisible = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.yukari.fly:setPlaying(not pose)
    end

    if not gapVisible and not animations.yukari.gapend:isPlaying() then
        models.yukari.Body.Gap: setVisible(false)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.yukari.Body.Elytra:setVisible(false)
        models.yukari.Head.Hair:setVisible(true)
    else
        models.yukari.Body.Elytra:setVisible(true)
        models.yukari.Head.Hair:setVisible(false)
    end

    checkHair()
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("shield") then
        return models.yukari.ItemUmbrella --Change this if you want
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
    models.yukari.Head.Hat:setVisible(not state)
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
    animations.yukari.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 


--Toggles gap animation
function pings.gaptoggle(state)
    gapVisible = not gapVisible

    sounds:playSound("minecraft:block.respawn_anchor.charge", player:getPos())
    
    if not gapVisible then
        animations.yukari.gapend:play(state)

        if animations.yukari.gapend:isStopped() then
            models.yukari.Body.Gap: setVisible(false)
        end
    elseif gapVisible then 
        models.yukari.Body.Gap: setVisible(true)
        animations.yukari.gap:play(state)
    end
end

local gapaction = mainPage:newAction()
    :title("Open Gap")
    :toggleTitle("Close Gap")
    :item("ender_eye")
    :toggleItem("heart_of_the_sea")
    :setOnToggle(pings.gaptoggle) 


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
    models.yukari.ItemUmbrella:setVisible(not state)
end

local itemaction = secondPage:newAction()
:title("Hide custom item")
:toggleTitle("Show custom item")
:item("barrier")
:toggleItem("shield")
:setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.yukari.Head.Hair:setRot(-(headRot.x + 25),0,0)

end