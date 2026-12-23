vanilla_model.PLAYER:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ARMOR:setVisible(false)

--Ued for saving color and stuff

config:setName("Harpy")

currentColor = 1
currentSkin = 3

-- Anim Blend: https://github.com/GrandpaScout/GSAnimBlend
-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("Scripts.JimmyAnims")
local extras = require("Scripts.JimmyExtras")
anims(animations.harpy)
extras(animations.harpy)

function events.entity_init()
    pings.initializeModel()
end

function events.tick() 
    --Flap sound
    if host:isFlying() and not animations.harpy.flydown:isPlaying() and not client:isPaused() or animations.harpy.sprint:isPlaying() and not client:isPaused() then
        if world.getTime()%20 == 0 then
            sounds:playSound("entity.phantom.flap",player:getPos(), 5, 1, false)
        end
    end
end

function events.render(delta, context)
    updateEyes()

    --Pumpkin stuff
    if player:getItem(6).id ~= "minecraft:carved_pumpkin" then
        models.harpy.root.Head.OverrideHead.Pumpkin:setVisible(false)
    else
        models.harpy.root.Head.OverrideHead.Pumpkin:setVisible(true)
    end
end


function events.item_render(item)
end

--------------------------------------------------------------------
------------------------  Action Wheel  ----------------------------
--------------------------------------------------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()
local thirdPage = action_wheel:newPage()
local fourthPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page-- Main stuff
--------------------------------------------------------------------
--Swap to third page--
local toThird = mainPage:newAction()
    :title("Feather Colors")
    :item("red_dye")
    :hoverColor(1, 0, 0)
    :onLeftClick(function()
    action_wheel:setPage(thirdPage)
end)

--Swap to second page--
local toSecond = mainPage:newAction()
    :title("Skin Tones")
    :item("leather")
    :hoverColor(1, 1, 0)
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)

--------------------------------------------------------------------
--Second Page-- skin colors
--------------------------------------------------------------------
--Changes Color to dark skin alt--
local darkcolor = secondPage:newAction()
    :title("Skin 4")
    :item("dark_oak_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setSkinColor(4)
    end)

--Changes Color to tan skin alt--
local tancolor = secondPage:newAction()
    :title("Skin 3")
    :item("spruce_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setSkinColor(3)
    end)

--Changes Color to peach skin alt--
local peachcolor = secondPage:newAction()
    :title("Skin 2")
    :item("jungle_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setSkinColor(2)
    end)

--Changes Color to pale skin alt--
local palecolor = secondPage:newAction()
    :title("Skin 1")
    :item("birch_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setSkinColor(1)
    end)

--Swap to first page--
local toFirst = secondPage:newAction()
    :title("Main Page")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

--------------------------------------------------------------------
--Third Page-- feather colors
--------------------------------------------------------------------
--Changes Color to brown alt--
local browncolor = thirdPage:newAction()
    :title("Common Brown")
    :item("brown_dye")
    :hoverColor(1, 1, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(1)
    end)

--Changes Color to red alt--
local redcolor = thirdPage:newAction()
    :title("Sunset Crimson")
    :item("red_dye")
    :hoverColor(1, 0, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(2)
    end)

--Changes Color to green alt--
local redcolor = thirdPage:newAction()
    :title("Mint Green")
    :item("lime_dye")
    :hoverColor(0, 1, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(3)
    end)

--Changes Color to light blue alt--
local lbluecolor = thirdPage:newAction()
    :title("Sky Blue")
    :item("light_blue_dye")
    :hoverColor(0, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(4)
    end)

--Changes Color to blue alt--
local bluecolor = thirdPage:newAction()
    :title("Terraria Cobalt")
    :item("blue_dye")
    :hoverColor(0, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(5)
    end)

--Changes Color to purple alt--
local purplecolor = thirdPage:newAction()
    :title("Dusk Violet")
    :item("purple_dye")
    :hoverColor(1, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(6)
    end)

--Changes Color to pink alt--
local pinkcolor = thirdPage:newAction()
    :title("Candy Pink")
    :item("pink_dye")
    :hoverColor(1, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(7)
    end)

--Swap to first page--
local toFirst = thirdPage:newAction()
    :title("Main Page")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

--Changes Color to white alt--
local whitecolor = thirdPage:newAction()
    :title("Cloud White")
    :item("white_dye")
    :hoverColor(1, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(8)
    end)

--Changes Color to black alt--
local blackcolor = thirdPage:newAction()
    :title("Storm Black")
    :item("black_dye")
    :hoverColor(1, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(9)
    end)


--Changes Color to Papi alt--
local blackcolor = thirdPage:newAction()
    :title("Papi (Monster Musume)")
    :item("diamond")
    :hoverColor(0, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        pings.setFeatherColor(10)
    end)

--------------------------------------------------------------------
------------------------    Functions   ----------------------------
--------------------------------------------------------------------

function pings.initializeModel()
    --Save color
    if config:load("currentColor") == nil then
        currentColor = 1
        config:save("currentColor", currentColor)
    else
        currentColor = config:load("currentColor")
        pings.setFeatherColor(currentColor)
    end

    --Save skin
    if config:load("currentSkin") == nil then
        currentSkin = 3
        config:save("currentSkin", currentSkin)
    else
        currentSkin = config:load("currentSkin")
        pings.setSkinColor(currentSkin)
    end
end

--Sets the feather color
function pings.setFeatherColor(index)

    local i = "brown"

    if index == 1 then
        i = "brown"
    elseif index == 2 then
        i = "red"
    elseif index == 3 then
        i = "green"
    elseif index == 4 then
        i = "lightblue"
    elseif index == 5 then
        i = "blue"
    elseif index == 6 then
        i = "purple"
    elseif index == 7 then
        i = "pink"
    elseif index == 8 then
        i = "white"
    elseif index == 9 then
        i = "black"
    elseif index == 10 then
        i = "papi"
    end

    local file = "Textures.Feather.feather_" ..  i

    currentColor = index

    config:save("currentColor", currentColor)

    sounds:playSound("minecraft:block.wool.place", player:getPos())
    --Head parts
    models.harpy.root.Head.OverrideHead._hair_head:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead._hair_head_layer:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead._hair_back:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead.Ahoge._hair_ahoge:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead.LeftHair._hair_feather:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead.RightHair._hair_feather:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead.LeftEye._hair_pupil:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead.RightEye._hair_pupil:setPrimaryTexture("Custom", textures[file])

    --Arm parts Left
    models.harpy.root.LeftArm._hair_bicep:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftArm._hair_feathers:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftArm.LeftElbow._hair_arm:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftArm.LeftElbow._hair_wing:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftArm.LeftElbow._hair_finger:setPrimaryTexture("Custom", textures[file])
    --Arm parts Right
    models.harpy.root.RightArm._hair_bicep:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightArm._hair_feathers:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightArm.RightElbow._hair_arm:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightArm.RightElbow._hair_wing:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightArm.RightElbow._hair_finger:setPrimaryTexture("Custom", textures[file])

    --Body parts
    models.harpy.root.Body._hair_chest:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body._hair_hips:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body._hair_hips_layer:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body.Breasts._hair_breasts:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body.Tail:setPrimaryTexture("Custom", textures[file])

    --Leg parts Left
    models.harpy.root.LeftLeg._hair_left_thigh_layer:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftLeg._hair_left_shin:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftLeg.LeftKnee._hair_left_foot:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftLeg.LeftKnee._hair_left_back_claw:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.LeftLeg.LeftKnee._hair_left_talons:setPrimaryTexture("Custom", textures[file])
    --Leg parts Right
    models.harpy.root.RightLeg._hair_right_thigh_layer:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightLeg._hair_right_shin:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightLeg.RightKnee._hair_right_foot:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightLeg.RightKnee._hair_right_back_claw:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.RightLeg.RightKnee._hair_right_talons:setPrimaryTexture("Custom", textures[file])

    models.harpy.Skull:setPrimaryTexture("Custom", textures[file])
end

--Sets the skin color
function pings.setSkinColor(index)
    local i = tostring(index)
    local file = "Textures.Skin.skin_" ..  i

    currentSkin = index

    config:save("currentSkin", currentSkin)

    sounds:playSound("minecraft:block.wool.place", player:getPos())
    --Head parts
    models.harpy.root.Head.OverrideHead._skin_head:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Head.OverrideHead._skin_eye_back:setPrimaryTexture("Custom", textures[file])

    --Arm parts Left
    models.harpy.root.LeftArm._skin_bicep:setPrimaryTexture("Custom", textures[file])
    --Arm parts Right
    models.harpy.root.RightArm._skin_bicep:setPrimaryTexture("Custom", textures[file])

    --Body parts
    models.harpy.root.Body._skin_chest:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body._skin_waist:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body._skin_hips:setPrimaryTexture("Custom", textures[file])
    models.harpy.root.Body.Breasts._skin_breasts:setPrimaryTexture("Custom", textures[file])

    --Leg parts Left
    models.harpy.root.LeftLeg._skin_left_thigh:setPrimaryTexture("Custom", textures[file])
    --Leg parts Right
    models.harpy.root.RightLeg._skin_right_thigh:setPrimaryTexture("Custom", textures[file])
end

--Updates eye position
function updateEyes()
    local headrot = vanilla_model.HEAD:getOriginRot()
    headrot.y = (headrot.y + 180) % 360 - 180

    local left_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local right_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local eye_vert = math.map(headrot.x, -90, 90, -0.69, 0.69)

    models.harpy.root.Head.OverrideHead.LeftEye:setPos(left_offset, eye_vert, 0)
    models.harpy.root.Head.OverrideHead.RightEye:setPos(right_offset, eye_vert, 0)
end


-- KattAmror: https://github.com/KitCat962/Figura-KattArmor
local kattArmor = require("Scripts/KattArmor")()
kattArmor.Armor.Helmet
-- the `addParts` function is not strict with the number of ModelParts provided. Add or remove parts as desired.
    :addParts(
        models.harpy.root.Head.OverrideHead._armor,
        models.harpy.root.Head.OverrideHead.HelmetBack
    )
kattArmor.Armor.Chestplate
    :addParts(
        models.harpy.root.Body._armor,
        models.harpy.root.Body.Breasts._armor,
        models.harpy.root.RightArm._armor,
        models.harpy.root.RightArm.RightElbow._armor,
        models.harpy.root.LeftArm._armor,
        models.harpy.root.LeftArm.LeftElbow._armor
    )
kattArmor.Armor.Leggings
    :addParts(
        models.harpy.root.Body._armor_belt,
        models.harpy.root.Body.Cloth,
        models.harpy.root.Body.Cloth._armor
    )
kattArmor.Armor.Boots
    :addParts(
        models.harpy.root.RightLeg.RightKnee._armor,
        models.harpy.root.RightLeg._armor,
        models.harpy.root.LeftLeg.LeftKnee._armor,
        models.harpy.root.LeftLeg._armor
    )

kattArmor.Materials.leather:setTexture(textures["Armor.armor_leather"])
kattArmor.Materials.iron:setTexture(textures["Armor.armor_iron"])
kattArmor.Materials.chainmail:setTexture(textures["Armor.armor_chain"])
kattArmor.Materials.golden:setTexture(textures["Armor.armor_gold"])
kattArmor.Materials.diamond:setTexture(textures["Armor.armor_diamond"])
kattArmor.Materials.netherite:setTexture(textures["Armor.armor_netherite"])
kattArmor.Materials.turtle:setTexture(textures["Armor.turtle"])

kattArmor.Armor.Leggings:setLayer(1)

