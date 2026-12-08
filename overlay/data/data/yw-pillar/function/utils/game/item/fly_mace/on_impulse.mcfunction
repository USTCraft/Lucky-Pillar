execute unless entity @s[tag=fly_mace.pending_sound] run return 0
tag @s remove fly_mace.pending_sound
execute at @s run playsound yw-pillar:meme.chinese_can_fly player @a ~ ~ ~ 1 1
