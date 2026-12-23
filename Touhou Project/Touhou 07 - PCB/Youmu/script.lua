vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
myonvis = false



function events.entity_init()
    
end

function events.tick() 
    if pose then
        animations.youmu.fly:setPlaying(not pose)
    end

    if myonvis then
        models.myon:setVisible(true)
    else
        models.myon:setVisible(false)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.youmu.Body.Elytra:setVisible(false)
    else
        models.youmu.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id ~= "sword" then
            models.youmu.ItemSword:setPos(-10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id ~= "sword" then
            models.youmu.ItemSword:setPos(5,-10,-10)
        else
            models.youmu.ItemSword:setPos(10,-10,-10)
        end
    else
        models.youmu.ItemSword:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.youmu.ItemSword --Change this if you want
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

--Toggles the myon
function pings.myonToggle(state)
    sounds:playSound("minecraft:block.respawn_anchor.charge", player:getPos())
    particles:newParticle("minecraft:flash", models.myon.Myon.Camera:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    for i=1,5 do
        particles:newParticle("minecraft:effect", models.myon.Myon.Camera:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end

    if not myonvis then
        animations.myon.grow:play()
    else
        animations.myon.shrink:play()
    end
    myonvis = state
end

local myonaction = mainPage:newAction()
    :title("Show Myon")
    :toggleTitle("Hide Myon")
    :item("white_stained_glass")
    :toggleItem("black_stained_glass")
    :setOnToggle(pings.myonToggle) 

--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.youmu.pose:setPlaying(state)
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
    models.youmu.ItemSword:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 