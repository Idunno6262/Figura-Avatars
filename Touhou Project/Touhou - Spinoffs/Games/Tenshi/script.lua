vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemrender = true
playedPart = false


function events.entity_init()
end

function events.tick() 
    checkstone()

    if player:isSwingingArm() and player:getSwingArm() == "MAIN_HAND" and itemrender then
        models.tenshi.ItemSword.Effect:setVisible(true) 
    else
        models.tenshi.ItemSword.Effect:setVisible(false) 
    end
    checkHair()

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.tenshi.Body.Elytra:setVisible(false)
        models.tenshi.Head.Hair:setVisible(true)
    else
        models.tenshi.Body.Elytra:setVisible(true)
        models.tenshi.Head.Hair:setVisible(false)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id ~= "sword" then
            models.tenshi.ItemSword:setPos(-10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id ~= "sword" then
            models.tenshi.ItemSword:setPos(5,-10,-10)
        else
            models.tenshi.ItemSword:setPos(10,-10,-10)
        end
    else
        models.tenshi.ItemSword:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.tenshi.ItemSword --Change this if you want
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
    models.tenshi.Head.Hat:setVisible(not state)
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
    animations.tenshi.pose:setPlaying(state)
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
    itemrender = not item_render
    models.tenshi.ItemSword:setVisible(not state)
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
    models.tenshi.Head.Hair:setRot(-(headRot.x + 25),0,0)
end

function checkstone()
    if pose then
        animations.tenshi.fly:setPlaying(not pose)
        if not playedPart then
            sounds:playSound("minecraft:block.respawn_anchor.deplete", player:getPos())
            makeparticles()
            playedPart = true
        end
        models.tenshi.KeyStone:setVisible(true)
    elseif animations.tenshi.fly:isPlaying() or animations.tenshi.flydown:isPlaying() or animations.tenshi.flywalk:isPlaying() or animations.tenshi.flyup:isPlaying() then
        if not playedPart then
            sounds:playSound("minecraft:block.respawn_anchor.deplete", player:getPos())
            makeparticles()
            playedPart = true
        end
        models.tenshi.KeyStone:setVisible(true)
    else
        playedPart = false
        models.tenshi.KeyStone:setVisible(false)
    end
end

function makeparticles()
    particles:newParticle("minecraft:cloud", models.tenshi.LeftLeg:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    particles:newParticle("minecraft:explosion", models.tenshi.LeftLeg:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    particles:newParticle("minecraft:flash", models.tenshi.LeftLeg:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
end