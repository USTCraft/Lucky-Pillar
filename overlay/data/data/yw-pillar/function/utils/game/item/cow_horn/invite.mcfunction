data modify storage yw-pillar:cow_horn recipient.uuid set from entity @s UUID
data modify storage yw-pillar:cow_horn new.waiting append from storage yw-pillar:cow_horn recipient
scoreboard players enable @s CowReply
$tellraw @s [{"text":"5 秒内点击回应可获得牛刷怪蛋："},{"text":"回应牛来","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger CowReply set $(id)"}}]
