vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false
hairlong = false
capevis = true

-- Anim Blend: https://github.com/GrandpaScout/GSAnimBlend
-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")

local extras = require("JimmyExtras")
extras(animations.plant)

local batterUp = require("BatterUp")
anims(animations.plant)

function events.entity_init()
end

function events.tick() 
    --Fix long hair and collar clipping
    checkHair()
 

    --Fix z-fighting on model parts
    models.plant.root.Head.LeftEar.LeftEar:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Head.RightEar.RightEar:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Body.ClothFront.Cloth:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Body.ClothBack.Cloth:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Body.NotCape.CapeLeft:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Body.NotCape.CapeRight:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.plant.root.Body.NotCape.CapeBottom:setPrimaryRenderType("TRANSLUCENT_CULL")

    --Stop other animations if pose
    if pose then
    end  

    --Sow/Hide elytra
    if player:getItem(5).id ~= "minecraft:elytra" then
        models.plant.root.Body.Elytra:setVisible(false)
        if capevis then
            models.plant.root.Body.NotCape:setVisible(true)
        elseif hairlong then
            models.plant.root.Head.Hair.HairBack:setVisible(true)
        end
    else
        models.plant.root.Body.Elytra:setVisible(true)
        models.plant.root.Body.NotCape:setVisible(false)
        if hairlong then
            models.plant.root.Head.Hair.HairBack:setVisible(false)
        end
    end

    --Fix falling animation when crouching
    if player:getPose() == "CROUCHING" and animations.plant.jumpdown:isPlaying() then
        animations.plant.jumpdown:setPlaying(false)
        animations.plant.crouchjumpdown:setPlaying(true)
    end
end

function events.render(delta, context)
    updateEyes()
end


function events.item_render(item)
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)


--Toggles animation
function pings.posetoggle(state)
    pose = not pose
    animations.plant.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 

--Toggles Long Hair
function pings.hairtoggle(state)

    hairlong = not hairlong

    if hairlong then
        sounds:playSound("minecraft:block.vine.step", player:getPos())
        for i=1,5 do
            particles:newParticle("minecraft:composter", models.plant.root.Head.Hair.HairBack:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)), vec(0, 0, 0))
        end
    else
        sounds:playSound("minecraft:entity.sheep.shear", player:getPos())
        for i=1,5 do
            particles:newParticle("minecraft:crit", models.plant.root.Head.Hair.HairBack:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)), vec(0, 0, 0))
        end
    end

    models.plant.root.Head.Hair.HairBack:setVisible(state)
    models.plant.root.Body.Collar:setVisible(not state)
    models.plant.root.Body.NotCape:setVisible(not state)
    capevis = not state
end

local hairaction = mainPage:newAction()
    :title("Long Hair")
    :toggleTitle("hort Hair")
    :item("tall_grass")
    :toggleItem("tall_grass")
    :setOnToggle(pings.hairtoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    if hairlong then
        models.plant.root.Head.Hair.HairBack:setRot(-(headRot.x + 25),0,0)
    end

    if capevis then
        models.plant.root.Body.Collar:setRot((headRot.x + 10),0,0)
    end

end

function updateEyes()
    local headrot = vanilla_model.HEAD:getOriginRot()
    headrot.y = (headrot.y + 180) % 360 - 180

    local left_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local right_offset = math.map(headrot.y, 90, -90, -0.5, 0.5)
    local eye_vert = math.map(headrot.x, -90, 90, -0.5, 0.5)

    models.plant.root.Head.LeftEye:setPos(left_offset, eye_vert, 0)
    models.plant.root.Head.RightEye:setPos(right_offset, eye_vert, 0)
end