data modify storage yw-pillar:draw pool set value [33,34,35,36]
execute unless score #event1 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 1
execute unless score #event2 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 2
execute unless score #event3 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 3
execute unless score #event4 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 4
execute unless score #event5 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 5
execute unless score #event6 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 6
execute unless score #event7 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 7
execute unless score #event8 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 8
execute unless score #event9 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 9
execute unless score #event10 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 10
execute unless score #event11 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 11
execute unless score #event12 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 12
execute unless score #event13 DisabledEvent matches 1 unless score #Game RuleID matches 4 run data modify storage yw-pillar:draw pool append value 13
execute unless score #event14 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 14
execute unless score #event15 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 15
execute unless score #event16 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 16
execute unless score #event17 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 17
execute unless score #event18 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 18
execute unless score #event19 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 19
execute unless score #event20 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 20
execute unless score #event21 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 21
execute unless score #event22 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 22
execute unless score #event23 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 23
execute unless score #event24 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 24
execute unless score #event25 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 25
execute unless score #event26 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 26
execute unless score #event27 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 27
execute unless score #event28 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 28
execute unless score #event29 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 29
execute unless score #event30 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 30
execute unless score #event31 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 31
execute unless score #event32 DisabledEvent matches 1 run data modify storage yw-pillar:draw pool append value 32
execute store result score #max math run data get storage yw-pillar:draw pool
scoreboard players remove #max math 1
execute store result storage yw-pillar:draw max int 1 run scoreboard players get #max math
function yw-pillar:game/event/random_index with storage yw-pillar:draw
function yw-pillar:game/event/read_index with storage yw-pillar:draw
