vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
itemrender = true
unzanvis = false


-- Toon Shader: https://github.com/ChloeSpacedOut/figura-toon-shader/tree/main
require("toonShader")

function events.entity_init()
    animations.unzan.grow:play()
    setToonShader(models.unzan.Head.Poof1,0.5,vec(0,0,0),false,true,false,false)
    setToonShader(models.unzan.Head.Poof2,0.5,vec(0,0,0),false,true,false,false)
end

function events.tick() 

    
    if unzanvis then
        models.unzan:setVisible(true)
        particles:newParticle("minecraft:cloud", models.unzan.Head.Poof1:partToWorldMatrix():apply(math.random(-10, 10),math.random(0, 5),math.random(-10, 10)),0, 0, 0)
        particles:newParticle("minecraft:cloud", models.unzan.Head.Poof2:partToWorldMatrix():apply(math.random(-10, 10),math.random(0, 5),math.random(-10, 10)),0, 0, 0)
    else
        models.unzan:setVisible(false)
    end


    if player:isSwingingArm() and player:getSwingArm() == "MAIN_HAND" and itemrender then
        models.ichirin.ItemRing.Effect:setVisible(true) 
    else
        models.ichirin.ItemRing.Effect:setVisible(false) 
    end

    if pose then
        animations.ichirin.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.ichirin.Body.Elytra:setVisible(false)
    else
        models.ichirin.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.ichirin.ItemRing --Change this if you want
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


--Toggles the unzan
function pings.unzanToggle(state)
    sounds:playSound("minecraft:block.respawn_anchor.charge", player:getPos())
    particles:newParticle("minecraft:flash", models.unzan.Head:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    for i=1,5 do
        particles:newParticle("minecraft:effect", models.unzan.Head:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    end

    unzanvis = state
end

local unzanaction = mainPage:newAction()
    :title("Show Unzan")
    :toggleTitle("Hide Unzan")
    :item("pink_stained_glass")
    :toggleItem("black_stained_glass")
    :setOnToggle(pings.unzanToggle) 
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
    models.ichirin.ItemRing:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------
