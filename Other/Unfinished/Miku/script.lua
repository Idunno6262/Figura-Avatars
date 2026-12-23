vanilla_model.PLAYER:setVisible(false)

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

local extras = require("JimmyExtras")
extras(animations.model)

local batterUp = require("BatterUp")
anims(animations.model)

-- Toon Shader: https://github.com/ChloeSpacedOut/figura-toon-shader/tree/main
require("toonShader")

function events.entity_init()
    --setToonShader(models.model.root,0.2,vec(0,0,0),false,true,false,false)
end

function events.tick() 
    checkHair()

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
    local caperot =  vanilla_model.FAKE_CAPE:getOriginRot()

    models.model.root.Head.LeftHair:setRot(caperot)
    models.model.root.Head.RightHair:setRot(caperot)
    
    models.model.root.Head.LeftHair:setRot(-(headRot.x + 10  - caperot.x),caperot.y,caperot.z)
    models.model.root.Head.RightHair:setRot(-(headRot.x + 10  - caperot.x),caperot.y,caperot.z)


end