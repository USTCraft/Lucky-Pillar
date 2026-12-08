advancement revoke @s only yw-pillar:game/item/envelope
execute unless score #Game GameStatus matches 1 run return 0
execute unless entity @s[tag=ingame,tag=!out,gamemode=!spectator] run return 0
execute unless data storage yw-pillar:envelopes pending[0] run scoreboard players set #letterClock math 0
execute unless data storage yw-pillar:envelopes pending run data modify storage yw-pillar:envelopes pending set value []
scoreboard players operation #letterDue math = #letterClock math
scoreboard players add #letterDue math 200
execute store result storage yw-pillar:envelopes new.due int 1 run scoreboard players get #letterDue math
data modify storage yw-pillar:envelopes new.owner set from entity @s UUID
data modify storage yw-pillar:envelopes pending append from storage yw-pillar:envelopes new
tellraw @a ["",{"selector":"@s"},{"text":" 正在拆信，10 秒后揭晓。","color":"yellow"}]
execute at @s run playsound yw-pillar:meme.million_pound player @a ~ ~ ~ 1 1 1
