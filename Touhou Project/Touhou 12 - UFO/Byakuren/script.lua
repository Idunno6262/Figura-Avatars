vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false


function events.entity_init()
    --Fix z-fighting on model parts
    models.byakuren.Body.Cape.cape:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.byakuren.Skull.cape:setPrimaryRenderType("TRANSLUCENT_CULL")
end

function events.tick() 
    checkHair()

    if pose then
        animations.byakuren.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.byakuren.Body.Elytra:setVisible(false)
        models.byakuren.Body.Cape:setVisible(true)
        models.byakuren.Head.Hair:setVisible(true)
    else
        models.byakuren.Body.Elytra:setVisible(true)
        models.byakuren.Body.Cape:setVisible(false)
        models.byakuren.Head.Hair:setVisible(false)
    end
end

function events.render(delta, context)
     if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:book" then
            models.byakuren.ItemScroll:setPos(10,-10,-10)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:book" then
            models.byakuren.ItemScroll:setPos(-10,-10,-10)
        else
            models.byakuren.ItemScroll:setPos(10,-10,-10)
        end
    else
         models.byakuren.ItemScroll:setPos(0,0,0)
    end
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("book") then
        return models.byakuren.ItemScroll --Change this if you want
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
    models.byakuren.Head.Hat:setVisible(state)
end

local hataction = mainPage:newAction()
    :title("Show Hat")
    :toggleTitle("Remove Hat")
    :item("leather_helmet")
    :toggleItem("barrier")
    :setOnToggle(pings.hatToggle) 

--Toggles color
function pings.colortoggle(state)
    color = not color

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    for i=1,5 do
        particles:newParticle("minecraft:instant_effect", models.byakuren.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0.5,0.0,1.0)
    end

    if color then
        models:setPrimaryTexture("Custom", textures["byakuren_alt"])
        models.byakuren.Head.Hat:setPrimaryTexture("Custom", textures["byak_extra"])
        models.byakuren.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        models.byakuren.ItemScroll.right:setPrimaryTexture("Custom", textures["scroll_e"])
        models.byakuren.ItemScroll.Middle.left:setPrimaryTexture("Custom", textures["scroll_e"])
    else
        models:setPrimaryTexture("Custom", textures["byakuren"])
        models.byakuren.Head.Hat:setPrimaryTexture("Custom", textures["byak_extra"])
        models.byakuren.Body.Elytra:setPrimaryTexture("Custom", textures["elytra"])
        models.byakuren.ItemScroll.right:setPrimaryTexture("Custom", textures["scroll_e"])
        models.byakuren.ItemScroll.Middle.left:setPrimaryTexture("Custom", textures["scroll_e"])
    end

end

--Changes Color to biker alt--
local coloraction = mainPage:newAction()
    :title("Biker Outfit")
    :toggleTitle("Normal Outfit")
    :item("black_dye")
    :toggleItem("white_dye")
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
    models.byakuren.ItemScroll:setVisible(not state)
end

local itemaction = secondPage:newAction()
:title("Hide custom item")
:toggleTitle("Show custom item")
:item("barrier")
:toggleItem("book")
:setOnToggle(pings.itemtoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.byakuren.Head.Hair:setRot(-(headRot.x + 25),0,0)
end