vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.ARMOR:setVisible(false)

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

-- Gaze: https://github.com/Bitslayn/Gaze
local gaze = require("Gaze")
local mainGaze = gaze:newGaze()

mainGaze:newAnim(animations.model.LookHorizontal, animations.model.LookVertical)

local extras = require("JimmyExtras")
extras(animations.model)

local batterUp = require("BatterUp")
anims(animations.model)

local _health = -1

function events.entity_init()
    models.model:setScale(1.5,1.5,1.5)

    models.model.Root.Body.LeftParrotPivot:setScale(0.75)
    models.model.Root.Body.RightParrotPivot:setScale(0.75)
    models.model.Root.Body.LeftArm.LeftElbow.LeftItemPivot:setScale(0.75)
    models.model.Root.Body.RightArm.RightElbow.RightItemPivot:setScale(0.75)
end

function events.tick() 

    local health = player:getHealth()
    if health < _health then
        sounds:playSound("Kremling_SFX_1",player:getPos(),1, 0.7, false)
    end
    _health = health
    
    if pose then
    end  

    if player:getItem(5).id ~= "minecraft:elytra" then
        --models.model.Root.Body.Elytra:setVisible(false)
    else
       -- models.model.Root.Body.Elytra:setVisible(true)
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
action_wheel:setPage(mainPage)


--Toggles animation
function pings.posetoggle(state)
    pose = not pose
    animations.model.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

------------------------     Functions    ----------------------------

function pings.hurtPing(state)
    if player:getNbt().HurtTime > 1 then
        hurt = true
     else
        hurt = false
    end
end