vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
end

function events.tick() 

    playidle()


    if pose then
        animations.nazrin.fly:setPlaying(not pose)
        animations.nazrin.sprint:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.nazrin.Body.Elytra:setVisible(false)
        models.nazrin.Body.Tail:setVisible(true)
    else
        models.nazrin.Body.Elytra:setVisible(true)
        models.nazrin.Body.Tail:setVisible(false)
    end
end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id ~= "sword" then
            models.nazrin.ItemRod:setPos(-10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id ~= "sword" then
            models.nazrin.ItemRod:setPos(5,-10,-10)
        else
            models.nazrin.ItemRod:setPos(10,-10,-10)
        end
    else
        models.nazrin.ItemRod:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.nazrin.ItemRod --Change this if you want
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


--Toggles the hat
function pings.hatToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.nazrin.Body.Tail.TailTip.Basket:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Tail Basket")
    :toggleTitle("Show Tail Basket")
    :item("minecart")
    :toggleItem("chest_minecart")
    :setOnToggle(pings.hatToggle) 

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
    models.nazrin.ItemRod:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------

--Plays random idle anim
function playidle()
    
    if not animations.nazrin.ratlook:isPlaying() then
        local rnd =  math.random(0, 500)

        if rnd > 0 and rnd < 10 then
            animations.nazrin.ratlook: setPlaying(true)
        end
    end

end
