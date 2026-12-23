vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.patchouli.fly:setPlaying(not pose)

        if player:isLeftHanded() then
            models.patchouli.LeftArm.LeftItemPivot:setPos(15,0,0)
            models.patchouli.LeftArm.LeftItemPivot:setRot(0,0,90)
            models.patchouli.RightArm.RightItemPivot:setRot(0,0,0)
            models.patchouli.RightArm.RightItemPivot:setPos(14,0,0)
        end
    else
        models.patchouli.LeftArm.LeftItemPivot:setPos(0,0,0)
        models.patchouli.LeftArm.LeftItemPivot:setRot(0,0,0)
        models.patchouli.RightArm.RightItemPivot:setRot(0,0,0)
        models.patchouli.RightArm.RightItemPivot:setPos(0,0,0)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.patchouli.Body.Elytra:setVisible(false)
    else
        models.patchouli.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("book") then
        return models.patchouli.ItemBook --Change this if you want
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
    models.patchouli.Head.Hat:setVisible(not state)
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
    animations.patchouli.pose:setPlaying(state)
    for i=1,5 do
        particles:newParticle("minecraft:instant_effect", models.patchouli.LeftArm.LeftItemPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0,0,0)
        particles:newParticle("minecraft:instant_effect", models.patchouli.RightArm.RightItemPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0,0,0)
 
    end
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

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
    models.patchouli.ItemBook:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("book")
    :toggleItem("enchanted_book")
    :setOnToggle(pings.itemtoggle) 