vanilla_model.PLAYER:setVisible(false)
vanilla_model.ARMOR:setVisible(false)

models.model:setPrimaryRenderType("CUTOUT_EMISSIVE_SOLID")

pose = false

-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")
anims(animations.model)

local outline = require("quickoutline")

local head_outline = outline.createOutline(models.model.root.Body.Body, 0.05, vec(0,0.235294117647,0.078431372549), true)
local head_outline = outline.createOutline(models.model.root.LeftArm.Arm, 0.1, vec(0,0.235294117647,0.078431372549), true)
local head_outline = outline.createOutline(models.model.root.RightArm.Arm, 0.1, vec(0,0.235294117647,0.078431372549), true)
local head_outline = outline.createOutline(models.model.root.Body.Horn.Horn, 0.1, vec(0.48627450980392156,0.03137254901960784,0), true)

function events.entity_init()
end

function events.tick() 

    renderer:renderRightArm(false)

    vel = player:getVelocity().y
    if vel > 0 then
        models.model.root.Body.Body:setVisible(false)
        models.model.root.Body.Body_Jump:setVisible(true)
    elseif vel == 0 then
        models.model.root.Body.Body:setVisible(true)
        models.model.root.Body.Body_Jump:setVisible(false)
    end

    if player:getNbt().HurtTime > 1 then
        models.model.root.Body.Body:setVisible(false)
        models.model.root.Body.Body_Hurt:setVisible(true)
    else
        models.model.root.Body.Body:setVisible(true)
        models.model.root.Body.Body_Hurt:setVisible(false)
    end
end

function events.render(delta, context)
    if context == "FIRST_PERSON" then
        renderer:setCameraPos(0, -0.5, 0)
        renderer:setEyeOffset(0,-0.5,0)
    else
        renderer:setCameraPos(0, 0, 0)
        renderer:setEyeOffset(0,0,0)
    end
end


function events.item_render(item)
    if item.id:find("trident") then
        return models.model.ItemStar --Change this if you want
    end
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