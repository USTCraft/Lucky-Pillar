scoreboard players remove #Timer EventDura.Sec 1
execute if score #Timer EventDura.Sec matches 1.. run function yw-pillar:game/event/6_rain/run
execute if score #Timer EventDura.Sec matches 0 run kill @e[tag=event.6_rain]
