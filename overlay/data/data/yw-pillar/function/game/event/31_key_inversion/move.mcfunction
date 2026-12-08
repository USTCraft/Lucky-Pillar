# Width 0.6 and standing height 1.8 are multiplied by the live scale attribute.
# The standing envelope is conservative for poses with a smaller hitbox.
execute store result storage yw-pillar:inversion step.radius double 0.0001 run attribute @s scale get 3000
execute store result storage yw-pillar:inversion step.height double 0.0001 run attribute @s scale get 18000
data modify storage yw-pillar:inversion step.x set from entity @s Pos[0]
data modify storage yw-pillar:inversion step.z set from entity @s Pos[2]
execute positioned ^ ^ ^0.5 summon minecraft:marker run function yw-pillar:game/event/31_key_inversion/probe
function yw-pillar:game/event/31_key_inversion/apply with storage yw-pillar:inversion step
data remove storage yw-pillar:inversion step
# At a wall, suppress forward input so the client cannot walk away in the opposite direction.
execute if score #invMoved math matches 0 if entity @s[nbt={OnGround:1b}] run return run function yw-pillar:game/event/31_key_inversion/brake
execute if entity @s[tag=event.31_brake] run function yw-pillar:game/event/31_key_inversion/release
