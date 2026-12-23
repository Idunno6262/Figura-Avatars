vanilla_model.PLAYER:setVisible(false)
vanilla_model.CHESTPLATE:setVisible(false)
vanilla_model.LEGGINGS:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)


function events.entity_init()
end

function events.tick()

    --particles:newParticle("minecraft:snowflake", player:getPos())

    local jumping = player:getVelocity().y > 0.01
    local crouching = player:getPose() == "CROUCHING"
    -- This is the same line of code from the previous example
    local walking = player:getVelocity().xz:length() > .01
    -- walking == true when moving, and walking == false when still (or going directly up/down as we excluded the y axis)
    local sprinting = player:isSprinting()
    -- If you want to find more player functions, check out the Player Global page

    -- Now we're going to use a lot of logic to figure out when animations should/shouldn't play
    animations.ninji.idle:setPlaying(not walking and not crouching)
    -- You're idle when not walking and not crouching
    animations.ninji.walk:setPlaying(walking and not crouching and not sprinting)
    -- You're walking when... walking and not crouching, but you want to make sure you're not sprinting either
    animations.ninji.sprint:setPlaying(sprinting and not crouching)
    -- You probably can catch my drift by now
    animations.ninji.crouch:setPlaying(crouching and not crouching)

    animations.ninji.jump:setPlaying(jumping)
    
    renderer:renderRightArm(false)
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

function events.skull_render(delta, blockstate)
end