vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)

pose = false
mouth_vis = false
coat_vis = true

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.cardiegon)

-- PhysBone: https://github.com/ChloeSpacedOut/figura-physbone-api
local physBone = require('physBoneAPI')

local extras = require("JimmyExtras")
extras(animations.cardiegon)

function events.entity_init()

end

function events.tick()
    checkHair()

    if mouth_vis then
        models.cardiegon.root.Head.Mouth:setVisible(true)
    else
        models.cardiegon.root.Head.Mouth:setVisible(false)
    end

    if pose then
    end  
end

function events.render(delta, context)
    updateEyes()
    playidle()

    if player:getItem(4).id:find("leggings") then
        models.cardiegon.root.Body.Hips.Skirt:setVisible(false)
    else
        models.cardiegon.root.Body.Hips.Skirt:setVisible(true)
    end

    if player:getItem(5).id:find("chestplate") then
        models.cardiegon.root.Body.Cardigan:setVisible(false)
    else
        if coat_vis then
            models.cardiegon.root.Body.Cardigan:setVisible(true)
        end
    end 
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)

 --Toggles coat
function pings.coattoggle(state)
    sounds:playSound("minecraft:item.armor.equip_leather", player:getPos())
    
    coat_vis = not state
    models.cardiegon.root.Body.Cardigan:setVisible(not state)
    models.cardiegon.root.LeftArm.sleeve:setVisible(not state)
    models.cardiegon.root.LeftArm.LeftElbow.sleeve:setVisible(not state)
    models.cardiegon.root.RightArm.sleeve:setVisible(not state)
    models.cardiegon.root.RightArm.RightElbow.sleeve:setVisible(not state)
end

local coataction = mainPage:newAction()
    :title("Hide coat")
    :toggleTitle("Show coat")
    :item("leather_chestplate")
    :toggleItem("golden_chestplate")
    :setOnToggle(pings.coattoggle) 

 ------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()
    local rightRot = models.cardiegon.root.Head.Hair.RightHair:getRot()
    local leftRot = models.cardiegon.root.Head.Hair.LeftHair:getRot()
    local strandLRot = models.cardiegon.root.Head.Hair.LeftStrand:getRot()
    local strandRRot = models.cardiegon.root.Head.Hair.RightStrand:getRot()

    models.cardiegon.root.Head.Hair.RightHair:setRot(-(headRot.x + 25),rightRot.y,rightRot.z)
    models.cardiegon.root.Head.Hair.LeftHair:setRot(-(headRot.x + 25),leftRot.y,leftRot.z)

    models.cardiegon.root.Head.Hair.RightStrand:setRot(-(headRot.x),strandRRot.y,strandRRot.z)
    models.cardiegon.root.Head.Hair.LeftStrand:setRot(-(headRot.x),strandLRot.y,strandLRot.z)
end

function updateEyes()
    local headrot = vanilla_model.HEAD:getOriginRot()
    headrot.y = (headrot.y + 180) % 360 - 180

    local left_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local right_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local eye_vert = math.map(headrot.x, -90, 90, -0.5, 0.5)

    models.cardiegon.root.Head.Eyes.LeftPupil:setPos(left_offset, eye_vert, 0)
    models.cardiegon.root.Head.Eyes.RightPupil:setPos(right_offset, eye_vert, 0)
end

--Plays random idle anim
function playidle()
    local rnd =  math.random(0, 100)

    if rnd == 1 then
        animations.cardiegon.blink: setPlaying(true)
    end
end