vanilla_model.PLAYER:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.CAPE:setVisible(false)

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

-- PhysBone: https://github.com/ChloeSpacedOut/figura-physbone-api
local physBone = require('physBoneAPI')

local extras = require("JimmyExtras")
extras(animations.model)

local batterUp = require("BatterUp")
anims(animations.model)

function events.entity_init()
    
    physBone.physBoneLeftMiddle:setMass(1)
    physBone.physBoneRightMiddle:setMass(1)
    physBone.physBoneLeftMiddle:setGravity(-0.5)
    physBone.physBoneRightMiddle:setGravity(-0.5)
    physBone.physBoneLeftMiddle:setNodeRadius(2)
    physBone.physBoneRightMiddle:setNodeRadius(2)

    physBone.physBoneLeft:setMass(1)
    physBone.physBoneRight:setMass(1)
    physBone.physBoneLeft:setGravity(-1)
    physBone.physBoneRight:setGravity(-1)
    physBone.physBoneLeft:setNodeRadius(2)
    physBone.physBoneRight:setNodeRadius(2)

    physBone.physBoneHair:setNodeRadius(0)
    physBone.physBoneHair:setNodeDensity(2)
end

function events.tick() 
    --checkHair()

    if pose then
    end  
end

function events.render(delta, context)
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

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    --Hair clipping stuff
    models.model.root.Head.Hair:setRot(-(headRot.x + 10),0,0)
end