# Aim toward the nearest side of the one-block pillar. A corner occludes a different fraction of the blast.
execute if entity @s[y_rotation=-45..45] rotated 0 0 run return run function yw-pillar:game/event/24_nuclear/summon
execute if entity @s[y_rotation=45..135] rotated 90 0 run return run function yw-pillar:game/event/24_nuclear/summon
execute if entity @s[y_rotation=-135..-45] rotated -90 0 run return run function yw-pillar:game/event/24_nuclear/summon
execute rotated 180 0 run function yw-pillar:game/event/24_nuclear/summon
