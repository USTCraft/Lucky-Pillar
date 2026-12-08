execute unless entity @s[tag=event.31_brake] run return 0
attribute @s movement_speed modifier remove yw-pillar:event.inversion_brake
tag @s remove event.31_brake
tag @s remove event.31_release
