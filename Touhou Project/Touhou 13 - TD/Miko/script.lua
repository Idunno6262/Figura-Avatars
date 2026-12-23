vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
capevis = true

function events.entity_init()
    models.miko.Body.Cape.cape_extra1:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.miko.Body.Cape.cape_extra2:setPrimaryRenderType("TRANSLUCENT_CULL")
end

function events.tick() 
    if pose then
        animations.miko.fly:setPlaying(not pose)
    end

    if player:getItem(5).id ~= "minecraft:elytra" then
        models.miko.Body.Elytra:setVisible(false)
    else
        models.miko.Body.Elytra:setVisible(true)
    end
end

function events.render(delta, context)
    checkHair()
end

function events.skull_render(delta, blockstate, item, entity, context)
end

function events.item_render(item)
    if item.id:find("sword") then
        return models.miko.ItemSword --Change this if you want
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
    models.miko.Head.Hphones:setVisible(not state)
end

local hataction = mainPage:newAction()
    :title("Remove Headphones")
    :toggleTitle("Show Headphones")
    :item("barrier")
    :toggleItem("leather_helmet")
    :setOnToggle(pings.hatToggle) 

--Toggles the cape
function pings.capeToggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.miko.Body.Cape:setVisible(not state)
    models.miko.Body.Collar:setVisible(not state)
    capevis = not state
end

local capeaction = mainPage:newAction()
    :title("Remove Cape")
    :toggleTitle("Show Cape")
    :item("barrier")
    :toggleItem("leather_chestplate")
    :setOnToggle(pings.capeToggle) 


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
    models.miko.ItemSword:setVisible(not state)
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

    if capevis then
        models.miko.Body.Collar:setRot((headRot.x + 10),0,0)
    end

end