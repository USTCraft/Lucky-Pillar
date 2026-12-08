tag @s remove event.31_release
execute if entity @s[tag=event.31_brake] run return 0
attribute @s movement_speed modifier add yw-pillar:event.inversion_brake -1 add_multiplied_total
tag @s add event.31_brake
