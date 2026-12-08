# Called in the lobby with a fixed objective and storage field from before_game.
$execute unless score @s $(objective) matches 1..101 run tellraw @s "时间必须在 1 至 101 秒之间。"
$execute if score @s $(objective) matches 1..101 run data modify storage yw-pillar:settings time_input set from storage yw-pillar:settings time
$execute if score @s $(objective) matches 1..101 store result storage yw-pillar:settings time_input.$(field) int 1 run scoreboard players get @s $(objective)
$execute if score @s $(objective) matches 1..101 run function yw-pillar:settings/time with storage yw-pillar:settings time_input
data remove storage yw-pillar:settings time_input
$scoreboard players set @s $(objective) 0
