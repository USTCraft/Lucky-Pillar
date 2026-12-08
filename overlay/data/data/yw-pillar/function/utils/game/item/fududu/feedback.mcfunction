execute unless entity @a[tag=fududu.wearer,limit=1] run return 0
execute unless entity @s[tag=fududu.wearer] at @s run function yw-pillar:utils/game/item/fududu/cue
execute as @a[tag=fududu.wearer] at @s run function yw-pillar:utils/game/item/fududu/cue
