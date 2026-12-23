vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemvis = true


function events.entity_init()
end

function events.tick() 

    playidle()

    if pose then
        animations.nue.fly:setPlaying(not pose)
        animations.nue.walk:setPlaying(not pose)
        animations.nue.sprint:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.nue.Body.Elytra:setVisible(false)
        models.nue.Body.LeftWings:setVisible(true)
        models.nue.Body.RightWings:setVisible(true)
    else
        models.nue.Body.Elytra:setVisible(true)
        models.nue.Body.LeftWings:setVisible(false)
        models.nue.Body.RightWings:setVisible(false)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:trident" then
            models.nue.ItemSpear:setPos(10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:trident" then
            models.nue.ItemSpear:setPos(-10,-10,-10)
        else
            models.nue.ItemSpear:setPos(10,-10,-10)
        end
    else
         models.nue.ItemSpear:setPos(0,0,0)
    end

end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("trident") then
        return models.nue.ItemSpear --Change this if you want
    end
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()
action_wheel:setPage(mainPage)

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

--Toggles pose animation
function pings.posetoggle(state)
    pose = not pose
    animations.nue.pose:setPlaying(state)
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
    models.nue.ItemSpear:setVisible(not state)
    models.nue.Trident:setVisible(not state)
    itemvis = not itemvis
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("stick")
    :toggleItem("trident")
    :setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------

--Plays random idle anim
function playidle()
    
    if not animations.nue.snaketongue:isPlaying() then
        local rnd =  math.random(0, 500)

        if rnd > 0 and rnd < 10 then
            animations.nue.snaketongue: setPlaying(true)
        end
    end

end
