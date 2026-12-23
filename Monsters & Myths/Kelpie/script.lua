vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ARMOR:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

-- Variables
config:setName("Kelpie")
particle_on = true
color = "kelpie"
eye_tracking = true

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

local extras = require("JimmyExtras")
extras(animations.model)


function events.entity_init()
    pings.initializeModel()
end

function events.tick() 
    updateParts()
    playIdleAnims()
end

function events.render(delta, context)
    --Shows first person arms
    models.model.LeftArm2:setVisible(context=="FIRST_PERSON")
    models.model.RightArm2:setVisible(context=="FIRST_PERSON")

    adjustFirstPersonItems(context)
end


function events.item_render(item)
    --Custom items
    if item.id:find("sword") then
        return models.model.Items.ItemSword
    elseif item.id:find("shovel") then
        return models.model.Items.ItemSpear
    elseif item.id:find("pickaxe") then
        return models.model.Items.ItemPickaxe
    elseif item.id:find("_axe") then
        return models.model.Items.ItemAxe
    elseif item.id:find("shield") then
        return models.model.Items.ItemShield
    elseif item.id:find("hoe") then
        return models.model.Items.ItemScythe
    end
end

-----------------------------------------------------------------------
------------------------   Action Wheel    ----------------------------
-----------------------------------------------------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page--
--------------------------------------------------------------------

--Animation 1
function pings.poseanim1(state)
    animations.model.anim_1: setPlaying(true)
end

local poseaction1 = mainPage:newAction()
    :title("Anim 1")
    :item("armor_stand")
    :hoverColor(0, 0, 1)
    :setOnLeftClick(pings.poseanim1) 

--Animation 2
function pings.poseanim2(state)
    sounds:playSound("minecraft:entity.horse.angry", player:getPos())
    animations.model.anim_2: setPlaying(true)
end

local poseaction2 = mainPage:newAction()
    :title("Anim 2")
    :item("armor_stand")
    :hoverColor(1, 0, 0)
    :setOnLeftClick(pings.poseanim2) 

--Toggles particles
function pings.parttoggle(state)
    sounds:playSound("minecraft:item.bucket.fill", player:getPos())
    particle_on = not particle_on
    config:save("particle_on", particle_on)
end

local particleaction = mainPage:newAction()
    :title("Toggle Particles")
    :item("water_bucket")
    :hoverColor(1, 1, 0)
    :setOnLeftClick(pings.parttoggle)

--Toggles eye motion
function pings.eyetoggle(state)
    eye_tracking = not eye_tracking
    config:save("eye_tracking", eye_tracking)
end

local eyeaction = mainPage:newAction()
    :title("Toggle Eye Tracking (if eyes are misplaced)")
    :item("ender_eye")
    :hoverColor(0, 1, 0)
    :setOnLeftClick(pings.eyetoggle) 

--Swap to second page
local toSecond = mainPage:newAction()
    :title("Skins")
    :item("leather_horse_armor")
    :hoverColor(0, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)

--------------------------------------------------------------------
--Second Page--
--------------------------------------------------------------------
--Color Dead Coral
function pings.color2(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom", textures["kelpie_2"])
    models.model:setSecondaryTexture("Custom", textures["kelpie_2_e"])

    color = "kelpie_2"
    config:save("color", color)
end

local coloraction2 = secondPage:newAction()
    :title("Color: Dead Coral")
    :item("dead_tube_coral")
    :hoverColor(1, 1, 0)
    :setOnLeftClick(pings.color2) 

--Color Coral
function pings.color4(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom", textures["kelpie_4"])
    models.model:setSecondaryTexture("Custom", textures["kelpie_4_e"])
    
    color = "kelpie_4"
    config:save("color", color)
end

local coloraction4 = secondPage:newAction()
    :title("Color: Coral")
    :item("horn_coral")
    :hoverColor(1, 0, 1)
    :setOnLeftClick(pings.color4) 

--Color Deep sea
function pings.color3(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom", textures["kelpie_3"])
    models.model:setSecondaryTexture("Custom", textures["kelpie_3_e"])
    
    color = "kelpie_3"
    config:save("color", color)
end

local coloraction3 = secondPage:newAction()
    :title("Color: Deep Sea")
    :item("prismarine_shard")
    :hoverColor(0, 1, 1)
    :setOnLeftClick(pings.color3) 

--Color Dry Kelp
function pings.color5(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom", textures["kelpie_5"])
    models.model:setSecondaryTexture("Custom", textures["kelpie_5_e"])
    
    color = "kelpie_5"
    config:save("color", color)
end

local coloraction5 = secondPage:newAction()
    :title("Color: Dried Kelp")
    :item("dried_kelp")
    :hoverColor(0, 1, 0)
    :setOnLeftClick(pings.color5) 

--Color Kelp
function pings.color1(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model:setPrimaryTexture("Custom", textures["kelpie"])
    models.model:setSecondaryTexture("Custom", textures["kelpie_e"])

    color = "kelpie"
    config:save("color", color)
end

local coloraction1 = secondPage:newAction()
    :title("Color: Kelp")
    :item("kelp")
    :hoverColor(1, 0, 0)
    :setOnLeftClick(pings.color1) 

--Swap to main page
local toMain = secondPage:newAction()
    :title("Main Page")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

-----------------------------------------------------------------------
------------------------     Functions     ----------------------------
-----------------------------------------------------------------------

function pings.initializeModel()
    --Sets kelp flowing animation
    animations.model.kelp_flow: setPlaying(true)

    --Make shadow bigger
    renderer:setShadowRadius(0.67)

    --Save particle_on
    if config:load("particle_on") == nil then
        config:save("particle_on", particle_on)
    else
        particle_on = config:load("particle_on")
    end
    --Save color
    if config:load("color") == nil then
        config:save("color", color)
    else
        color = config:load("color")
    end
    --Save particle_on
    if config:load("eye_tracking") == nil then
        config:save("eye_tracking", eye_tracking)
    else
        eye_tracking = config:load("eye_tracking")
    end

    --set texture
    if color == "kelpie" then
        pings.color1()
    elseif color == "kelpie_2" then
        pings.color2()
    elseif color == "kelpie_3" then
        pings.color3()
    elseif color == "kelpie_4" then
        pings.color4()
    elseif color == "kelpie_5" then
        pings.color5()
    end
end

--Checks head rotation to rotate hair accordingly to not clip through body, and moves eyes
function updateParts()
    --Hair rotation
    local headRot = vanilla_model.HEAD:getOriginRot()

    local hairRot = models.model.Root.Head.AnimOverride.Hair.HairBack:getRot()

    local strandLRot = models.model.Root.Head.AnimOverride.Hair.LeftHair:getRot()
    local strandRRot = models.model.Root.Head.AnimOverride.Hair.RightHair:getRot()

    local sideLRot = models.model.Root.Head.AnimOverride.Hair.LeftSideHair:getRot()
    local sideRRot = models.model.Root.Head.AnimOverride.Hair.RightSideHair:getRot()
    

    models.model.Root.Head.AnimOverride.Hair.HairBack:setRot(-(headRot.x + 25),hairRot.y,hairRot.z)

    models.model.Root.Head.AnimOverride.Hair.LeftHair:setRot(-(headRot.x),strandLRot.y,strandLRot.z)
    models.model.Root.Head.AnimOverride.Hair.RightHair:setRot(-(headRot.x),strandRRot.y,strandRRot.z)

    models.model.Root.Head.AnimOverride.Hair.LeftSideHair:setRot(-(headRot.x),sideLRot.y,sideLRot.z)
    models.model.Root.Head.AnimOverride.Hair.RightSideHair:setRot(-(headRot.x),sideRRot.y,sideRRot.z)

    --Eyes placement
    local left_offset = math.map(headRot.y, 90, -90, -0.5, 0.5)
    local right_offset = math.map(headRot.y, 90, -90, -0.5, 0.5)
    local eye_vert = math.map(headRot.x, -90, 90, -0.5, 0.5)

    if eye_tracking then
        models.model.Root.Head.AnimOverride.LeftEye:setPos(left_offset, eye_vert, 0)
        models.model.Root.Head.AnimOverride.RightEye:setPos(right_offset, eye_vert, 0)
    else
        models.model.Root.Head.AnimOverride.LeftEye:setPos(0, 0, 0)
        models.model.Root.Head.AnimOverride.RightEye:setPos(0, 0, 0)
    end

    --Elytra visibility
    if player:getItem(5).id ~= "minecraft:elytra" then
        models.model.Root.Body.Elytra:setVisible(false)
        models.model.Root.Body.Waist.Tail:setVisible(true)
        models.model.Root.Head.AnimOverride.Hair.HairBack:setVisible(true)
    else
        models.model.Root.Body.Elytra:setVisible(true)
        models.model.Root.Body.Waist.Tail:setVisible(false)
        models.model.Root.Head.AnimOverride.Hair.HairBack:setVisible(false)
    end

    --Shield rotation based on which hand is holding it (doesn't work for both hands at the same time tho)
    if player:isLeftHanded() and player:getHeldItem(false).id == "minecraft:shield" then --left hand, no offhand
        models.model.Items.ItemShield:setRot(0,-270,0)
    elseif player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:shield" then --left hand, offhand
        models.model.Items.ItemShield:setRot(0,-90,0)
    elseif player:getHeldItem(true).id == "minecraft:shield" then  --right hand, offhand
        models.model.Items.ItemShield:setRot(0,-270,0)
    else
        models.model.Items.ItemShield:setRot(0,-90,0)
    end

end

--Plays the idle animations randomly
function playIdleAnims()
    local rnd =  math.random(0, 100)

    if rnd == 1 then --Blink
        animations.model.blink: setPlaying(true)
    elseif rnd == 2 then --Ear flick
        animations.model.ear_flick: setPlaying(true)
    elseif rnd > 75 then --Emit particles
        if particle_on then
            particles:newParticle("minecraft:rain", models.model.Root.Head.AnimOverride.Hair.HairBack.HairBackLeft:partToWorldMatrix():apply(math.random(-5, 5),0,math.random(-5, 5)),0, 0, 0)
            particles:newParticle("minecraft:rain", models.model.Root.Head.AnimOverride.Hair.HairBack.HairBackRight:partToWorldMatrix():apply(math.random(-5, 5),0,math.random(-5, 5)),0, 0, 0)
            particles:newParticle("minecraft:rain", models.model.Root.Body.Waist.Tail.TailMiddle:partToWorldMatrix():apply(math.random(-5, 5),0,math.random(-5, 5)),0, 0, 0)
        end
    end
end

--Adjusts the item position in first person so that they don't take up too much space
function adjustFirstPersonItems(context)
    --Adjust sword position in first person
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:sword" then
            models.model.Items.ItemSword:setPos(0,-15,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:sword" then
            models.model.Items.ItemSword:setPos(0,-15,0)
        else
            models.model.Items.ItemSword:setPos(0,-15,0)
        end
      else
        models.model.Items.ItemSword:setPos(0,0,0)
    end

    --Adjust spear (shovel) position in first person
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:shovel" then
            models.model.Items.ItemSpear:setPos(0,-15,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:shovel" then
            models.model.Items.ItemSpear:setPos(0,-15,0)
        else
            models.model.Items.ItemSpear:setPos(0,-15,0)
        end
      else
        models.model.Items.ItemSpear:setPos(0,0,0)
    end

    --Adjust pickaxe position in first person
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:pickaxe" then
            models.model.Items.ItemPickaxe:setPos(0,-5,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:pickaxe" then
            models.model.Items.ItemPickaxe:setPos(0,-5,0)
        else
            models.model.Items.ItemPickaxe:setPos(0,-5,0)
        end
      else
        models.model.Items.ItemPickaxe:setPos(0,0,0)
    end

    --Adjust axe position in first person
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:axe" then
            models.model.Items.ItemAxe:setPos(0,-10,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:axe" then
            models.model.Items.ItemAxe:setPos(0,-10,0)
        else
            models.model.Items.ItemAxe:setPos(0,-10,0)
        end
      else
        models.model.Items.ItemAxe:setPos(0,0,0)
    end

    --Adjust scythe (hoe) position in first person
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:hoe" then
            models.model.Items.ItemScythe:setPos(0,-10,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:hoe" then
            models.model.Items.ItemScythe:setPos(0,-10,0)
        else
            models.model.Items.ItemScythe:setPos(0,-10,0)
        end
      else
        models.model.Items.ItemScythe:setPos(0,0,0)
    end
end


-----------------------------------------------------------------------
------------------------     Katt Armor    ----------------------------
-----------------------------------------------------------------------

-- KattAmror: https://github.com/KitCat962/Figura-KattArmor
local kattArmor = require("KattArmor")()
kattArmor.Armor.Helmet
-- the `addParts` function is not strict with the number of ModelParts provided. Add or remove parts as desired.
    :addParts(
        models.model.Root.Head.AnimOverride.helmet,
        models.model.Root.Head.AnimOverride.helmet_wing_left,
        models.model.Root.Head.AnimOverride.helmet_wing_right,
        models.model.Root.Head.AnimOverride.helmet_plane_1,
        models.model.Root.Head.AnimOverride.helmet_plane_2,
        models.model.Root.Head.AnimOverride.helmet_plane_3,
        models.model.Root.Head.AnimOverride.helmet_horn
    )
kattArmor.Armor.Chestplate
    :addParts(
        models.model.Root.Body.chestplate,
        models.model.Root.Body.Breast.chestplate,
        models.model.Root.Body.RightArm.chestplate,
        models.model.Root.Body.LeftArm.chestplate,
        models.model.Root.Body.RightArm.chestplate_wing,
        models.model.Root.Body.LeftArm.chestplate_wing
    )
kattArmor.Armor.Leggings
    :addParts(
        models.model.Root.Body.Waist.Dress.DressLeft.leggings,
        models.model.Root.Body.Waist.Dress.DressRight.leggings
    )
kattArmor.Armor.Boots
    :addParts(
        models.model.Root.Body.Waist.RightLeg.RightKnee.boot,
        models.model.Root.Body.Waist.LeftLeg.LeftKnee.boot
    )

--Just used the same texture for all cuz lazy :3
kattArmor.Materials.leather:setTexture(textures["armor"])
kattArmor.Materials.iron:setTexture(textures["armor"])
kattArmor.Materials.chainmail:setTexture(textures["armor"])
kattArmor.Materials.golden:setTexture(textures["armor"])
kattArmor.Materials.diamond:setTexture(textures["armor"])
kattArmor.Materials.netherite:setTexture(textures["armor"])
kattArmor.Materials.turtle:setTexture(textures["armor"])

kattArmor.Armor.Leggings:setLayer(1)

