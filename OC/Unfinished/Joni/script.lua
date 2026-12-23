vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.joni)

local extras = require("JimmyExtras")
extras(animations.joni)

local batterUp = require("BatterUp")
anims(animations.joni)

-- Toon Shader: https://github.com/ChloeSpacedOut/figura-toon-shader/tree/main
require("toonShader")

function events.entity_init()
    --setToonShader(models.joni.Root,0.5,vec(0,0,0),false,true,false,false)
    models.joni:setScale(0.5,0.5,0.5)
    models.joni:setPos(0,10,0)
    renderer:setShadowRadius(0.25)
    animations.joni.gemglow:setPlaying(true)
end

function events.tick() 
    if pose then
    end  

    setGlow()

    if animations.joni.walk:isPlaying() or animations.joni.sprint:isPlaying() then
        particles:newParticle("minecraft:firework", models.joni.Root.Body.Gem:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)), vec(0, 0, 0))
    end

    models.joni.Root.Body.LeftWings:setPrimaryRenderType("TRANSLUCENT_CULL")
    models.joni.Root.Body.RightWings:setPrimaryRenderType("TRANSLUCENT_CULL")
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
    animations.joni.pose:setPlaying(state)
end

local flyposeaction = mainPage:newAction()
    :title("Enable Pose")
    :toggleTitle("Disable Pose")
    :item("armor_stand")
    :toggleItem("barrier")
    :setOnToggle(pings.posetoggle) 


function setGlow()
    if world.getLightLevel(player:getPos()) < 7 then
        models.joni.Root.Body.Camera:setVisible(true)
    else
        models.joni.Root.Body.Camera:setVisible(false)
    end
end