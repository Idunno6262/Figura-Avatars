vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)


pose = false
currentSize = "big"
currentSkin = "texture"
currentcolor = "blue"
harnessVis = true

config:setName("Ghast_Stuff")

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

local extras = require("JimmyExtras")
extras(animations.model)

function events.entity_init()
    --Save color
    if config:load("saved_color") == nil then
        pings.changeColor("blue")
        config:save("saved_color", currentcolor)
    else
        currentcolor = config:load("saved_color")
        pings.changeColor(currentcolor)
    end

    --Save color
    if config:load("saved_skin") == nil then
        pings.changeSkin("texture")
        config:save("saved_skin", currentSkin)
    else
        currentSkin = config:load("saved_skin")
        pings.changeSkin(currentSkin)
    end

    --Save harness
    if config:load("harness") == nil then
        config:save("harness", harnessVis)
    else
        harnessVis = config:load("harness")
    end

    if harnessVis == false then
        pings.toggleHarness(true)
    end
    
    --Save size
    if config:load("size") == nil then
        config:save("size", currentSize)
    else
        currentSize = config:load("size")
    end

    if currentSize == "small" then
        pings.toggleSize()
    end

    animations.model.tentacle_wave:setPlaying(true)

end

function events.tick() 
    --Fix long hair and collar clipping
    checkHair()

    
    if player:getItem(5).id ~= "minecraft:elytra" then
        models.model.root.Body.Elytra:setVisible(false)

        models.model.root.Head.Hair:setVisible(true)
        models.model.root.Body.Dress.Tentacle1:setVisible(true)
        models.model.root.Body.Dress.Tentacle2:setVisible(true)
        models.model.root.Body.Dress.Tentacle3:setVisible(true)
    else
        models.model.root.Body.Elytra:setVisible(true)

        models.model.root.Head.Hair:setVisible(false)
        models.model.root.Body.Dress.Tentacle1:setVisible(false)
        models.model.root.Body.Dress.Tentacle2:setVisible(false)
        models.model.root.Body.Dress.Tentacle3:setVisible(false)
    end
end

function events.render(delta, context)
    models.model.LeftArm2:setVisible(context=="FIRST_PERSON")
    models.model.RightArm2:setVisible(context=="FIRST_PERSON")
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
local secondPage = action_wheel:newPage()
local thirdPage = action_wheel:newPage()
local fourthPage = action_wheel:newPage()
local fifthPage = action_wheel:newPage()

action_wheel:setPage(mainPage)

------------------------ FIRST PAGE ----------------------------


--Swap to second page--
local toSecond = mainPage:newAction()
    :title("Colors 1")
    :item("white_candle")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(secondPage)
    end)

--Swap to third page--
local toThird = mainPage:newAction()
    :title("Colors 2")
    :item("red_candle")
    :hoverColor(1, 0, 0)
    :onLeftClick(function()
    action_wheel:setPage(thirdPage)
end)

--Swap to fourth page--
local toFourth = mainPage:newAction()
    :title("Colors 3")
    :item("blue_candle")
    :hoverColor(0, 0, 1)
    :onLeftClick(function()
    action_wheel:setPage(fourthPage)
end)

--Swap to fifth page--
local toFifth = mainPage:newAction()
    :title("Other")
    :item("armor_stand")
    :hoverColor(1, 1, 0)
    :onLeftClick(function()
    action_wheel:setPage(fifthPage)
end)
 

------------------------ SECOND PAGE ----------------------------
--Swap to main page--
local toMain = secondPage:newAction()
    :title("Main")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

local blackColor = secondPage:newAction()
    :title("Black")
    :item("black_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("black")
    end)

local grayColor = secondPage:newAction()
    :title("Gray")
    :item("gray_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("gray")
    end)

local lightGrayColor = secondPage:newAction()
    :title("Light Gray")
    :item("light_gray_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("light_gray")
    end)

local whiteColor = secondPage:newAction()
    :title("White")
    :item("white_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("white")
    end)

local brownColor = secondPage:newAction()
    :title("Brown")
    :item("brown_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("brown")
    end)

------------------------ THIRD PAGE ----------------------------
--Swap to main page--
local toMain = thirdPage:newAction()
    :title("Main")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

local redColor = thirdPage:newAction()
    :title("Red")
    :item("red_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("red")
    end)

local orangeColor = thirdPage:newAction()
    :title("Orange")
    :item("orange_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("orange")
    end)

local yellowColor = thirdPage:newAction()
    :title("Yellow")
    :item("yellow_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("yellow")
    end)

local limeColor = thirdPage:newAction()
    :title("Lime Green")
    :item("lime_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("lime")
    end)

local greenColor = thirdPage:newAction()
    :title("Green")
    :item("green_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("green")
    end)

------------------------ FOURTH PAGE ----------------------------
--Swap to main page--
local toMain = fourthPage:newAction()
    :title("Main")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

local cyanColor = fourthPage:newAction()
    :title("Cyan")
    :item("cyan_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("cyan")
    end)

local lighBlueColor = fourthPage:newAction()
    :title("Light Blue")
    :item("light_blue_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("light_blue")
    end)

local blueColor = fourthPage:newAction()
    :title("Blue")
    :item("blue_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("blue")
    end)

local purpleColor = fourthPage:newAction()
    :title("Purple")
    :item("purple_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("purple")
    end)

local magentaColor = fourthPage:newAction()
    :title("Magenta")
    :item("magenta_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("magenta")
    end)

local pinkColor = fourthPage:newAction()
    :title("Pink")
    :item("pink_dye")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeColor("pink")
    end)

------------------------ FIFTH PAGE ----------------------------
--Swap to main page--
local toMain = fifthPage:newAction()
    :title("Main")
    :item("item_frame")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    action_wheel:setPage(mainPage)
    end)

--Toggles armor
function pings.armortoggle(state)
    vanilla_model.ARMOR:setVisible(not state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
 end
 
 local sizeAction = fifthPage:newAction()
     :title("Armor Toggle")
     :toggleTitle("Armor Toggle")
     :item("diamond_chestplate")
     :toggleItem("diamond_chestplate")
     :setOnToggle(pings.armortoggle)  


--Toggles animation
function pings.sizetoggle(state)
    if currentSize == "small" then
        currentSize = "big"
    else
        currentSize = "small"
    end

    pings.toggleSize()

 end
 
 local sizeAction = fifthPage:newAction()
     :title("Ghastling Toggle")
     :toggleTitle("Ghastling Toggle")
     :item("snowball")
     :toggleItem("snowball")
     :setOnToggle(pings.sizetoggle)  

local skin2 = fifthPage:newAction()
    :title("Dry")
    :item("gray_concrete_powder")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeSkin("texture2")
    end)

local skin1 = fifthPage:newAction()
    :title("Moisturized")
    :item("white_concrete_powder")
    :hoverColor(1, 1, 1)
    :onLeftClick(function()
    pings.changeSkin("texture")
    end)


--Toggles harness
function pings.harnesstoggle(state)
    harnessVis = not harnessVis
    pings.toggleHarness()
 end
 
 local harnessaction = fifthPage:newAction()
     :title("Toggle Harness")
     :toggleTitle("Toggle Harness")
     :item("leather_helmet")
     :toggleItem("leather_helmet")
     :setOnToggle(pings.harnesstoggle) 
------------------------ Functions ----------------------------

--Toggles harness visibility
function pings.toggleHarness() 
    models.model.root.Head.Harness:setVisible(harnessVis)
    models.model.root.Body.Cloth:setVisible(harnessVis)
    sounds:playSound("minecraft:entity.horse.saddle", player:getPos())
    config:save("harness", harnessVis)
end

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    models.model.root.Head.Hair:setRot(-(headRot.x + 25),0,0)

end

--sets the color
function pings.changeColor(color)
    currentcolor = color
    i = tostring(color)
    file = "Harnesses.harness_" ..  i

    sounds:playSound("minecraft:item.glow_ink_sac.use", player:getPos())

    models.model.root.Head.Harness:setPrimaryTexture("Custom", textures[file])
    models.model.root.Body.Cloth:setPrimaryTexture("Custom", textures[file])

    config:save("saved_color", currentcolor)
end

--sets the color
function pings.changeSkin(skin)
    currentSkin = skin
    i = tostring(skin)
    file = "Skins." ..  i

    models.model.root:setPrimaryTexture("Custom", textures[file])
    models.model.LeftArm2:setPrimaryTexture("Custom", textures[file])
    models.model.RightArm2:setPrimaryTexture("Custom", textures[file])
    pings.changeColor(currentcolor)

    

    if skin == "texture" then
        sounds:playSound("minecraft:block.sponge.absorb", player:getPos())
        models.model.root.Body.Elytra:setPrimaryTexture("Custom", textures["Harnesses.elytra"])
    else
        sounds:playSound("minecraft:block.wet_sponge.dries", player:getPos())
        models.model.root.Body.Elytra:setPrimaryTexture("Custom", textures["Harnesses.elytra_dry"])
    end

    config:save("saved_skin", currentSkin)
end

--sets size
function pings.toggleSize()
    if currentSize == "small" then
        models.model:setScale(0.5,0.5,0.5)
        models.model.root.Head:setScale(2,2,2)
        renderer:setShadowRadius(0.25)
    else
        models.model:setScale(1,1,1)
        models.model.root.Head:setScale(1,1,1)
        renderer:setShadowRadius(0.5)
    end

    config:save("size", currentSize)
end