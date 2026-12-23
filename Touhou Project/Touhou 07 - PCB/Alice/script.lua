vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
dollvis = false


function events.entity_init()
end

function events.tick() 
    if pose then
        animations.alice.fly:setPlaying(not pose)
        animations.alice.sprint:setPlaying(not pose)
    end

    if dollvis then
        models.doll:setVisible(true)
    else
        models.doll:setVisible(false)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.alice.Body.Elytra:setVisible(false)
    else
        models.alice.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("book") then
        return models.alice.ItemBook --Change this if you want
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


--Toggles fly animation
function pings.flytoggle(state)
    pose = not pose
    animations.alice.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Flying Pose")
    :toggleTitle("Disable Flying Pose")
    :item("feather")
    :toggleItem("barrier")
    :setOnToggle(pings.flytoggle) 

--Toggles the doll
function pings.dollToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    particles:newParticle("minecraft:instant_effect", models.doll:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
  
    dollvis = state
end

local dollaction = mainPage:newAction()
    :title("Show Doll")
    :toggleTitle("Hide Doll")
    :item("totem_of_undying")
    :toggleItem("barrier")
    :setOnToggle(pings.dollToggle) 


--Toggles color
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:instant_effect", models.alice.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
    end

    if color then
        models.alice:setPrimaryTexture("Custom", textures["alice_pc98"])
        models.doll:setPrimaryTexture("Custom", textures["doll_alt"])
        models.alice.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    else
        models.alice:setPrimaryTexture("Custom", textures["alice"])
        models.doll:setPrimaryTexture("Custom", textures["doll"])
        models.alice.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
    end

end

--Changes Color to pc98 alt--
local coloraction = mainPage:newAction()
    :title("PC-98 Alice")
    :toggleTitle("Windows Alice")
    :item("blue_dye")
    :toggleItem("light_blue_dye")
    :setOnToggle(pings.colortoggle) 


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
    models.alice.ItemBook:setVisible(not state)
end

local itemaction = secondPage:newAction()
    :title("Hide custom item")
    :toggleTitle("Show custom item")
    :item("book")
    :toggleItem("enchanted_book")
    :setOnToggle(pings.itemtoggle) 