vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.ARMOR:setVisible(false)

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

local extras = require("JimmyExtras")
extras(animations.model)

local batterUp = require("BatterUp")
anims(animations.model)

function events.entity_init()
    renderer:setShadowRadius(0.25)
end

function events.tick() 
    if pose then
    end  

    checkHair()

    --Fix z-fighting on model parts
    models.model.root.Body.LeftWing:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.model.root.Body.RightWing:setPrimaryRenderType("TRANSLUCENT_CULL")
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

    models.model.root.Head.Hair:setRot(-(headRot.x + 25),0,0)

end