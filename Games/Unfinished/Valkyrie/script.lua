vanilla_model.PLAYER:setVisible(false)
vanilla_model.CAPE:setVisible(false)
vanilla_model.ELYTRA:setVisible(false)

local shake = false
local land = false
-- Anim Blend: https://github.com/GrandpaScout/GSAnimBlend
-- Jimmy Anims: https://github.com/JimmyHelp/JimmyAnims
local anims = require("JimmyAnims")

local extras = require("JimmyExtras")
extras(animations.model)

local batterUp = require("BatterUp")
anims(animations.model)

function events.entity_init()
end

function events.tick() 
    checkHair()

    playidle()

    fixModelParts()

    --Flap sound
    if host:isFlying() and not animations.model.flydown:isPlaying() and not client:isPaused() or animations.model.sprint:isPlaying() and not client:isPaused() then
        if world.getTime()%20 == 0 then
            sounds:playSound("entity.phantom.flap",player:getPos(), 5, 1, false)
        end
    end

end

function events.render(delta, context)
    if context:find("FIRST") then
        if player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:sword" then
            models.model.ItemLance:setPos(0,-10,0)
        elseif player:isLeftHanded() or player:getHeldItem(true).id == "minecraft:sword" then
            models.model.ItemLance:setPos(0,-10,0)
        else
            models.model.ItemLance:setPos(0,-10,0)
        end
      else
        models.model.ItemLance:setPos(0,0,0)
      end
end


function events.item_render(item)
    if item.id:find("sword") then
        return models.model.ItemLance
    end

    if item.id:find("shield") then
        return models.model.ItemShield
    end
end

------------------------ Action Wheel ----------------------------
local mainPage = action_wheel:newPage()
action_wheel:setPage(mainPage)

--Toggles custom item
function pings.itemtoggle(state)
    models.model.ItemLance:setVisible(not state)
    models.model.ItemShield:setVisible(not state)
end

local itemaction = mainPage:newAction()
    :title("Hide custom items")
    :toggleTitle("Show custom items")
    :item("wooden_sword")
    :toggleItem("diamond_sword")
    :setOnToggle(pings.itemtoggle) 

--Toggles animation
function pings.posetoggle(state)
    animations.model.pose:setPlaying(state)
end

local poseaction = mainPage:newAction()
    :title("Pose")
    :item("armor_stand")
    :onLeftClick(pings.posetoggle) 

------------------------ Functions ----------------------------

--Checks head rotation and rotates hair accordingly to not clip through body
function checkHair()
    local headRot = vanilla_model.HEAD:getOriginRot()

    models.model.root.Head.Hair:setRot(-(headRot.x + 25),0,0)

end

--Plays random idle anim
function playidle()
    
    --Water splash when dry
    if animations.model.dry:isPlaying() then
        if not shake then
            sounds:playSound("minecraft:entity.wolf.shake", player:getPos())
            shake = true
        end
        particles:newParticle("minecraft:splash", models.model.root.Body:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:splash", models.model.root.Body.LeftWing:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:splash", models.model.root.Body.RightWing:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
   
    else
        shake = false
    end

    --Sound and effect when landing
    if animations.model.land:isPlaying() then
        if not land then
            sounds:playSound("minecraft:block.metal.fall", player:getPos())
            sounds:playSound("minecraft:entity.player.big_fall", player:getPos())
            land = true
        end
        particles:newParticle("minecraft:poof", models.model.root.LeftLeg.LeftBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:poof", models.model.root.RightLeg.RightBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:spit", models.model.root.LeftLeg.LeftBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:spit", models.model.root.RightLeg.RightBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:white_smoke", models.model.root.LeftLeg.LeftBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        particles:newParticle("minecraft:white_smoke", models.model.root.RightLeg.RightBootPivot:partToWorldMatrix():apply(math.random(-5, 5),math.random(-5, 5),math.random(-5, 5)),0, 0, 0)
        
    else
        land = false
    end

    if animations.model.idle:isPlaying() or animations.model.crouch:isPlaying() then
        if not animations.model.wingadjust:isPlaying() and not animations.model.look:isPlaying() and not animations.model.pose:isPlaying() then
            local rnd =  math.random(0, 1000)

            if rnd > 0 and rnd < 10 then
                animations.model.wingadjust: setPlaying(true)
            elseif rnd > 10 and rnd < 15 and not animations.model.masklift:isPlaying() then
                animations.model.look: setPlaying(true)
            elseif rnd > 100 and rnd < 103 and not animations.model.look:isPlaying() and not animations.model.crouch:isPlaying() then
                animations.model.masklift: setPlaying(true)
            end
        end
    end
end

--Fixes model part problems
function fixModelParts()

    if player:isLeftHanded() and player:getHeldItem(false).id == "minecraft:shield" then --left hand, no offhand
        models.model.ItemShield:setRot(0,-270,0)
    elseif player:isLeftHanded() and player:getHeldItem(true).id == "minecraft:shield" then --left hand, offhand
        models.model.ItemShield:setRot(0,-90,0)
    elseif player:getHeldItem(true).id == "minecraft:shield" then  --right hand, offhand
        models.model.ItemShield:setRot(0,-270,0)
    else
        models.model.ItemShield:setRot(0,-90,0)
    end
end