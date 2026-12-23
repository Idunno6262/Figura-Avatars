vanilla_model.PLAYER:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ARMOR:setVisible(false)

config:setName("Harpy_v1")

sing = false
secretunlocked = true
secretequiped = false
shake = false

currentcolor = 0
currentskin = 0
feathernum = 2
specialform = false
currentspform = 0

-- Anim Blend: https://github.com/GrandpaScout/GSAnimBlend
-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("Scripts/JimmyAnims")
local extras = require("Scripts/JimmyExtras")
extras(animations.model)
anims(animations.model)


function events.entity_init()
    pings.initializeModel()
end

function events.tick() 

    --Z-fighting fix
    models.model.root.LeftArm.LeftElbow.WingEffect:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.model.root.RightArm.RightElbow.WingEffect:setPrimaryRenderType("TRANSLUCENT_CULL")


    --Flap sound
    if host:isFlying() and not animations.model.flydown:isPlaying() and not client:isPaused() or animations.model.sprint:isPlaying() and not client:isPaused() then
        if world.getTime()%20 == 0 then
            sounds:playSound("entity.phantom.flap",player:getPos(), 5, 1, false)
        end
    end

    --Sing particles
    if sing then
        sounds:playSound("entity.parrot.ambient",player:getPos(), 1, math.random() + math.random(0.1, 1), false)

        for i=1,5 do
            particles:newParticle("minecraft:note", models.model.root.Head:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),-10),vec(math.random() + math.random(0, 1), 0, 0))
        end  

        sing = false
    end

    

    --Water splash when dry
    if animations.model.dry:isPlaying() then
        if not shake then
            sounds:playSound("minecraft:entity.wolf.shake", player:getPos())
            shake = true
        end
        particles:newParticle("minecraft:splash", models.model.root.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:splash", models.model.root.LeftArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:splash", models.model.root.RightArm:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
   
    else
        shake = false
    end
end

function events.render(delta, context)
    updateArmor()

    --Special form stuff
    --Have to do this in render cause it didn't work elsewhere
    if specialform then
        wingAnimation()
        if context=="FIRST_PERSON" then
            --Why does " context!="FIRST_PERSON" " not work??
            return
        else
            --Particles when flying
            if animations.model.flywalk:isPlaying() or animations.model.flywalkback:isPlaying() or animations.model.flydown:isPlaying() or animations.model.flyup:isPlaying() or animations.model.sprint:isPlaying() then
                updateparticles(currentspform)
            end
            --Particles for fire and elec forms
            if currentspform == 4 or currentspform == 1 then
                updateparticles(currentspform)
            end
        end
    else
        models.model.root.LeftArm.LeftElbow.WingEffect:setVisible(false)
        models.model.root.RightArm.RightElbow.WingEffect:setVisible(false)
    end
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()
local thirdPage = action_wheel:newPage()
local fourthPage = action_wheel:newPage()

action_wheel:setPage(mainPage)
--------------------------------------------------------------------
--First Page-- Feather Colors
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

--Swap to fourth page--
local toFourth = mainPage:newAction()
    :title("Special Colors")
    :item("diamond")
    :hoverColor(0, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(fourthPage)
end)

--Sing thing
function pings.singtoggle(state)
    sing = not sing
    animations.model.sing:setPlaying(true)
end

local singaction = mainPage:newAction()
    :title("Make Noise")
    :item("note_block")
    :onLeftClick(pings.singtoggle) 

--Feathers
function pings.featherPing(state)
    if feathernum < 4 then
        feathernum = feathernum + 1
    else
        feathernum = 0
    end

    pings.updatefeathers()
end

local featheraction = mainPage:newAction()
    :title("Head Feathers")
    :item("feather")
    :onLeftClick(pings.featherPing) 


--------------------------------------------------------------------
--Second Page-- Mostly Skin Colors
--------------------------------------------------------------------

--Swap to main page--
local toMain = secondPage:newAction()
    :title("Main")
    :item("item_frame")
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

--Changes Color to dark skin alt--
local darkcolor = secondPage:newAction()
    :title("Skin: 5")
    :item("dark_oak_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setHairTexture(5)
            secretequiped = false
        end
        setSkinTexture(5)
    end)

--Changes Color to tan skin alt--
local tancolor = secondPage:newAction()
    :title("Skin: 4")
    :item("spruce_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setHairTexture(4)
            secretequiped = false
        end
        setSkinTexture(4)
    end)


--Changes Color to sligh tan skin alt--
local slighttancolor = secondPage:newAction()
    :title("Skin: 3")
    :item("jungle_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setHairTexture(3)
            secretequiped = false
        end
        setSkinTexture(3)
    end)


--Changes Color to default light skin alt--
local lightcolor = secondPage:newAction()
    :title("Skin: 2")
    :item("oak_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setHairTexture(1)
            secretequiped = false
        end
        setSkinTexture(2)
    end)

--Changes Color to pale skin alt--
local palecolor = secondPage:newAction()
    :title("Skin: 1")
    :item("birch_planks")
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setHairTexture(2)
            secretequiped = false
        end
        setSkinTexture(1)
    end)



--------------------------------------------------------------------
--Third Page-- Feather Colors
--------------------------------------------------------------------
--Swap to third page--
local toMain = thirdPage:newAction()
    :title("Main")
    :item("item_frame")
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

--Changes Color to white alt--
local whitecolor = thirdPage:newAction()
    :title("Feathers: Cloud White")
    :item("white_dye")
    :hoverColor(1, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(5)
            secretequiped = false
        end
        setHairTexture(5)
        
    end)

--Changes Color to black alt--
local blackcolor = thirdPage:newAction()
    :title("Feathers: Storm Black")
    :item("black_dye")
    :hoverColor(1, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(4)
            secretequiped = false
        end
        setHairTexture(4)
    end)

--Changes Color to blue alt--
local bluecolor = thirdPage:newAction()
    :title("Feathers: Terraria Cobalt")
    :item("blue_dye")
    :hoverColor(0, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(1)
            secretequiped = false
        end
        setHairTexture(2)
        
    end)

--Changes Color to light blue alt--
local bluecolor = thirdPage:newAction()
    :title("Feathers: Sky Blue")
    :item("light_blue_dye")
    :hoverColor(0, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(1)
            secretequiped = false
        end
        setHairTexture(11)
        
    end)

--Changes Color to default green alt--
local greencolor = thirdPage:newAction()
    :title("Feathers: Bravely Lime")
    :item("lime_dye")
    :hoverColor(0, 1, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(2)
            secretequiped = false
        end
        setHairTexture(1)
    end)

--Changes Color to Red alt--
local bluecolor = thirdPage:newAction()
    :title("Feathers: Sunset Crimson")
    :item("red_dye")
    :hoverColor(1, 0, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(5)
            secretequiped = false
        end
        setHairTexture(12)
        
    end)

--Changes Color to magenta alt--
local purplecolor = thirdPage:newAction()
    :title("Feathers: Aello Pink")
    :item("magenta_dye")
    :hoverColor(1, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(3)
            secretequiped = false
        end
        setHairTexture(3)
        
    end)
--------------------------------------------------------------------
--Fourth Page-- Special Feather Colors
--------------------------------------------------------------------

--Swap to main page--
local toMain = fourthPage:newAction()
    :title("Main")
    :item("item_frame")
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
end)

--Changes Color to rare alt--
local secretcolor = fourthPage:newAction()
    :title("MonMusu Papi")
    :item("light_blue_wool")
    :hoverColor(0, 1, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretunlocked then
            config:save("secret_unlocked", secretunlocked)
            setHairTexture(6)
            setSkinTexture(6)
        end
    end)


--Changes Color to ice alt--
local icecolor = fourthPage:newAction()
    :title("Feathers: Frost Bird")
    :item("ice")
    :hoverColor(0, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(1)
            secretequiped = false
        end
        setHairTexture(8)
    end)

--Changes Color to electric alt--
local eleccolor = fourthPage:newAction()
    :title("Feathers: Thunder Bird")
    :item("verdant_froglight")
    :hoverColor(0, 1, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(2)
            secretequiped = false
        end
        setHairTexture(10)
    end)

--Changes Color to fire alt--
local firecolor = fourthPage:newAction()
    :title("Feathers: Flame Phoenix")
    :item("magma_block")
    :hoverColor(1, 0, 0)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(4)
            secretequiped = false
        end
        setHairTexture(7)
    end)

--Changes Color to earth alt--
local earthcolor = fourthPage:newAction()
    :title("Feathers: Crystal Roc")
    :item("amethyst_block")
    :hoverColor(1, 0, 1)
    -- the onLeftClick function just sets the Action's leftClick field
    :onLeftClick(function()
        if secretequiped then
            setSkinTexture(3)
            secretequiped = false
        end
        setHairTexture(9)
    end)

--------------------------------------------------------------------
--Functions--
--------------------------------------------------------------------

--Gets a random color when using the model
function pings.getHarpyColor()
    secretequiped = false
    color = math.random(0, 100)
    if color <= 30 then
        setHairTexture(1)
        setSkinTexture(2) -- 30% Default Harpy
        feathernum = 2
    elseif color > 30 and color <= 40 then
        setHairTexture(2)
        setSkinTexture(1) -- 10% Terraria Harpy
        feathernum = 0
    elseif color > 40 and color <= 60 then
        setHairTexture(3)
        setSkinTexture(3) -- 20% Aello Harpy
        feathernum = 2
    elseif color > 60 and color <= 80 then
        setHairTexture(4)
        setSkinTexture(4) -- 20% Black Harpy
        feathernum = 3
    elseif color > 80 and color <= 95 then
        setHairTexture(5)
        setSkinTexture(5) -- 15% White Harpy
        feathernum = 1
    else
        models:setPrimaryTexture("Custom", textures["Colors.harpy6"]) -- 5% Papi
        sounds:playSound("minecraft:entity.player.levelup", player:getPos())
        secretunlocked = true
        config:save("secret_unlocked", secretunlocked)
        secretequiped = true
    end
end

--Sets the feather color
function setHairTexture(index)
    i = tostring(index)
    file = "Colors.harpy" ..  i
    specialform = false
    currentspform = 0

    if index == 1 then
        file = "Colors.harpy"
    elseif index == 6 then
        secretequiped = true
    --Fire
    elseif index == 7 then
        specialform = true
        currentspform = 1
        file = "Colors.harpy_fire"
        sounds:playSound("minecraft:item.firecharge.use", player:getPos())
        models.model.root.LeftArm.LeftElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_fire"])
        models.model.root.RightArm.RightElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_fire"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_fire_e"])
        models.model.root.RightArm.RightElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_fire_e"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setVisible(true)
        models.model.root.RightArm.RightElbow.WingEffect:setVisible(true)
    --Ice
    elseif index == 8 then
        specialform = true
        currentspform = 2
        file = "Colors.harpy_ice"
        sounds:playSound("minecraft:block.glass.break", player:getPos())
        models.model.root.LeftArm.LeftElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_ice"])
        models.model.root.RightArm.RightElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_ice"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_ice_e"])
        models.model.root.RightArm.RightElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_ice_e"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setVisible(true)
        models.model.root.RightArm.RightElbow.WingEffect:setVisible(true)
    --Earth
    elseif index == 9 then
        specialform = true
        currentspform = 3
        file = "Colors.harpy_earth"
        sounds:playSound("minecraft:block.basalt.place", player:getPos())
        models.model.root.LeftArm.LeftElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_earth"])
        models.model.root.RightArm.RightElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_earth"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_earth_e"])
        models.model.root.RightArm.RightElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_earth_e"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setVisible(true)
        models.model.root.RightArm.RightElbow.WingEffect:setVisible(true)
    --Earth
    elseif index == 10 then
        specialform = true
        currentspform = 4
        file = "Colors.harpy_elec"
        sounds:playSound("minecraft:entity.lightning_bolt.thunder", player:getPos())
        models.model.root.LeftArm.LeftElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_elec"])
        models.model.root.RightArm.RightElbow.WingEffect:setPrimaryTexture("Custom", textures["WingEffects.effect_elec"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_elec_e"])
        models.model.root.RightArm.RightElbow.WingEffect:setSecondaryTexture("Custom", textures["WingEffects.effect_elec_e"])

        models.model.root.LeftArm.LeftElbow.WingEffect:setVisible(true)
        models.model.root.RightArm.RightElbow.WingEffect:setVisible(true)
    end
    
    currentcolor = index
    --Save color
    config:save("saved_color", currentcolor)

    sounds:playSound("minecraft:block.wool.place", player:getPos())
    models.model.root.Head.HeadHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.HatLayer:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.BackHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.Ahoge:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.Hair:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.HairSideL:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.HairSideR:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.Feathers:setPrimaryTexture("Custom", textures[file])

    models.model.root.Body.HipsHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Fluff:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Tail:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Bobs.BoobFluff:setPrimaryTexture("Custom", textures[file])

    models.model.root.LeftArm.BicepHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.LeftArm.Wing:setPrimaryTexture("Custom", textures[file])
    models.model.root.LeftArm.LeftElbow:setPrimaryTexture("Custom", textures[file])

    models.model.root.RightArm.BicepHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.RightArm.Wing:setPrimaryTexture("Custom", textures[file])
    models.model.root.RightArm.RightElbow:setPrimaryTexture("Custom", textures[file])

    models.model.root.LeftLeg.ThighHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.LeftLeg.Fluff:setPrimaryTexture("Custom", textures[file])

    models.model.root.RightLeg.ThighHair:setPrimaryTexture("Custom", textures[file])
    models.model.root.RightLeg.Fluff:setPrimaryTexture("Custom", textures[file])

end

--Sets the skin color
function setSkinTexture(index)

    i = tostring(index)
    file = "Skins.skin" ..  i

    if index == 6 then
        file = "Colors.harpy6"
        secretequiped = true
    end

    currentskin = index
    config:save("saved_skin", currentskin)

    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    models.model.root.Head.HeadSkin:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.LeftEar:setPrimaryTexture("Custom", textures[file])
    models.model.root.Head.RightEar:setPrimaryTexture("Custom", textures[file])

    models.model.root.Body.HipsSkin:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Chest:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Waist:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Bobs.Boobs:setPrimaryTexture("Custom", textures[file])

    models.model.root.LeftArm.BicepSkin:setPrimaryTexture("Custom", textures[file])

    models.model.root.RightArm.BicepSkin:setPrimaryTexture("Custom", textures[file])

    models.model.root.LeftLeg.ThighSkin:setPrimaryTexture("Custom", textures[file])
    models.model.root.LeftLeg.LeftKnee:setPrimaryTexture("Custom", textures[file])

    models.model.root.RightLeg.ThighSkin:setPrimaryTexture("Custom", textures[file])
    models.model.root.RightLeg.RightKnee:setPrimaryTexture("Custom", textures[file])
end

--Updates the amount of head feathers
function pings.updatefeathers()

    if feathernum == 0 then
        sounds:playSound("minecraft:entity.snow_golem.shear", player:getPos())
        models.model.root.Head.Feathers.FrontFeather : setVisible(false)
        models.model.root.Head.Feathers.BackFeather : setVisible(false)
        models.model.root.Head.Feathers.LeftFeather : setVisible(false)
        models.model.root.Head.Feathers.RightFeather : setVisible(false)
    elseif feathernum == 1 then
        sounds:playSound("minecraft:block.vine.step", player:getPos())
        models.model.root.Head.Feathers.FrontFeather : setVisible(true)
        models.model.root.Head.Feathers.BackFeather : setVisible(false)
        models.model.root.Head.Feathers.LeftFeather : setVisible(false)
        models.model.root.Head.Feathers.RightFeather : setVisible(false)
    elseif feathernum == 2 then
        sounds:playSound("minecraft:block.vine.step", player:getPos())
        models.model.root.Head.Feathers.FrontFeather : setVisible(true)
        models.model.root.Head.Feathers.BackFeather : setVisible(true)
        models.model.root.Head.Feathers.LeftFeather : setVisible(false)
        models.model.root.Head.Feathers.RightFeather : setVisible(false)
    elseif feathernum == 3 then
        sounds:playSound("minecraft:block.vine.step", player:getPos())
        models.model.root.Head.Feathers.FrontFeather : setVisible(true)
        models.model.root.Head.Feathers.BackFeather : setVisible(false)
        models.model.root.Head.Feathers.LeftFeather : setVisible(true)
        models.model.root.Head.Feathers.RightFeather : setVisible(true)
    elseif feathernum == 4 then
        sounds:playSound("minecraft:block.vine.step", player:getPos())
        models.model.root.Head.Feathers.FrontFeather : setVisible(true)
        models.model.root.Head.Feathers.BackFeather : setVisible(true)
        models.model.root.Head.Feathers.LeftFeather : setVisible(true)
        models.model.root.Head.Feathers.RightFeather : setVisible(true)
    end

    config:save("saved_feathers", feathernum)

end

--Animates wing texture
function wingAnimation()
    local time = world.getTime()
    models.model.root.LeftArm.LeftElbow.WingEffect:setUV(math.floor(time/2)/6,0)
    models.model.root.RightArm.RightElbow.WingEffect:setUV(math.floor(time/2)/6,0)
end

function updateparticles(formnum)
    local part = "minecraft:soul_fire_flame"
    if formnum == 1 then
        part = "minecraft:flame"
    elseif formnum == 2 then
        part = "minecraft:snowflake"
    elseif formnum == 3 then
        part = "minecraft:witch"
    elseif formnum == 4 then
        part = "minecraft:electric_spark"
    else
        return
    end

    particles:newParticle(part, models.model.root.LeftArm.LeftElbow.WingEffect:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
    particles:newParticle(part, models.model.root.RightArm.RightElbow.WingEffect:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
end

--Set the armor stuff
--Probably a better way of doing this
--Could've probably used KattArmor lol
function updateArmor()
    --Elytra stuff
    if player:getItem(5).id ~= "minecraft:elytra" then
        models.model.root.LeftArm.LeftElbow.Elytra:setVisible(false)
        models.model.root.RightArm.RightElbow.Elytra:setVisible(false)
    else
        models.model.root.LeftArm.LeftElbow.Elytra:setVisible(true)
        models.model.root.RightArm.RightElbow.Elytra:setVisible(true)
    end

    --Pumpkin stuff
    if player:getItem(6).id ~= "minecraft:carved_pumpkin" then
        models.model.root.Head.Pumpkin:setVisible(false)
    else
        models.model.root.Head.Pumpkin:setVisible(true)
    end


    --Helmet
    if player:getItem(6).id == "minecraft:leather_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

    elseif player:getItem(6).id == "minecraft:chainmail_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

    elseif player:getItem(6).id == "minecraft:iron_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

    elseif player:getItem(6).id == "minecraft:golden_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

    elseif player:getItem(6).id == "minecraft:diamond_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

    elseif player:getItem(6).id == "minecraft:netherite_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

    elseif player:getItem(6).id == "minecraft:copper_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

    elseif player:getItem(6).id == "minecraft:turtle_helmet" then
        models.model.root.Head.Helmet:setVisible(true)
        models.model.root.Head.Helmet:setPrimaryTexture("Custom", textures["Armor.turtle"])

    else
        models.model.root.Head.Helmet:setVisible(false)
    end

    --Chestplate
    if player:getItem(5).id == "minecraft:leather_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_leather"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_leather"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_leather"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

    elseif player:getItem(5).id == "minecraft:chainmail_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        
        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

    elseif player:getItem(5).id == "minecraft:iron_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_iron"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_iron"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_iron"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

    elseif player:getItem(5).id == "minecraft:golden_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_gold"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_gold"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_gold"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

    elseif player:getItem(5).id == "minecraft:diamond_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        
    elseif player:getItem(5).id == "minecraft:netherite_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

    elseif player:getItem(5).id == "minecraft:copper_chestplate" then
        models.model.root.LeftArm.Armor:setVisible(true)
        models.model.root.LeftArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_copper"])
        models.model.root.RightArm.Armor:setVisible(true)
        models.model.root.RightArm.Armor:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

        models.model.root.LeftArm.LeftElbow.armor:setVisible(true)
        models.model.root.LeftArm.LeftElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_copper"])
        models.model.root.RightArm.RightElbow.armor:setVisible(true)
        models.model.root.RightArm.RightElbow.armor:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

        models.model.root.Body.Chestplate:setVisible(true)
        models.model.root.Body.Chestplate:setPrimaryTexture("Custom", textures["Armor.armor_copper"])
        models.model.root.Body.Bobs.chestplate:setVisible(true)
        models.model.root.Body.Bobs.chestplate:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

    else
        models.model.root.LeftArm.Armor:setVisible(false)
        models.model.root.RightArm.Armor:setVisible(false)

        models.model.root.LeftArm.LeftElbow.armor:setVisible(false)
        models.model.root.RightArm.RightElbow.armor:setVisible(false)

        models.model.root.Body.Chestplate:setVisible(false)
        models.model.root.Body.Bobs.chestplate:setVisible(false)
    end

    --Pants
    if player:getItem(4).id == "minecraft:leather_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

    elseif player:getItem(4).id == "minecraft:chainmail_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

    elseif player:getItem(4).id == "minecraft:iron_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

    elseif player:getItem(4).id == "minecraft:golden_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

    elseif player:getItem(4).id == "minecraft:diamond_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

    elseif player:getItem(4).id == "minecraft:netherite_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

    elseif player:getItem(4).id == "minecraft:copper_leggings" then
        models.model.root.Body.Belt:setVisible(true)
        models.model.root.Body.Belt:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

    else
        models.model.root.Body.Belt:setVisible(false)
    end

    --Boots
    if player:getItem(3).id == "minecraft:leather_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_leather"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_leather"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_leather"])

    elseif player:getItem(3).id == "minecraft:chainmail_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_chain"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_chain"])

    elseif player:getItem(3).id == "minecraft:iron_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_iron"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_iron"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_iron"])

    elseif player:getItem(3).id == "minecraft:golden_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_gold"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_gold"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_gold"])

    elseif player:getItem(3).id == "minecraft:diamond_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_diamond"])

    elseif player:getItem(3).id == "minecraft:netherite_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_netherite"])

    elseif player:getItem(3).id == "minecraft:copper_boots" then
        models.model.root.LeftLeg.LeftBoot:setVisible(true)
        models.model.root.LeftLeg.LeftBoot:setPrimaryTexture("Custom", textures["Armor.armor_copper"])
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(true)
        models.model.root.LeftLeg.LeftKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

        models.model.root.RightLeg.RightBoot:setVisible(true)
        models.model.root.RightLeg.RightBoot:setPrimaryTexture("Custom", textures["Armor.armor_copper"])
        models.model.root.RightLeg.RightKnee.boot:setVisible(true)
        models.model.root.RightLeg.RightKnee.boot:setPrimaryTexture("Custom", textures["Armor.armor_copper"])

    else
        models.model.root.LeftLeg.LeftBoot:setVisible(false)
        models.model.root.RightLeg.RightBoot:setVisible(false)
        models.model.root.LeftLeg.LeftKnee.boot:setVisible(false)
        models.model.root.RightLeg.RightKnee.boot:setVisible(false)
    end
end

function pings.initializeModel()
    --Save color
    if config:load("saved_color") == nil then
        pings.getHarpyColor()
        config:save("saved_color", currentcolor)
    else
        currentcolor = config:load("saved_color")
        setHairTexture(currentcolor)
    end

    --Save skin
    if config:load("saved_skin") == nil then
        config:save("saved_skin", currentskin)
    else
        currentskin = config:load("saved_skin")
        setSkinTexture(currentskin)
    end

    --Save feather number
    if config:load("saved_feathers") == nil then
        pings.updatefeathers()
        config:save("saved_feathers", feathernum)
    else
        feathernum = config:load("saved_feathers")
        pings.updatefeathers()
    end

    --Save secret color
    if config:load("secret_unlocked") == nil then
        config:save("secret_unlocked", secretunlocked)
    else
        secret_unlocked = config:load("secret_unlocked")
    end
end