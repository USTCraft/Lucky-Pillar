execute as @a[tag=ingame,tag=!out,gamemode=!spectator,scores={CowReply=1..}] run function yw-pillar:utils/game/item/cow_horn/submit
scoreboard players reset @a[scores={CowReply=..-1}] CowReply
scoreboard players enable @a[tag=ingame,tag=!out,gamemode=!spectator] CowReply
scoreboard players add #cowClock math 1
function yw-pillar:utils/game/item/cow_horn/check_due
