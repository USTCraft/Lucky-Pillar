execute if score @s EventSetting matches 1 run scoreboard players set #event1 DisabledEvent 0
execute if score @s EventSetting matches 1 run tellraw @s {"text":"已启用 · 夜晚降临","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -1 run scoreboard players set #event1 DisabledEvent 1
execute if score @s EventSetting matches -1 run tellraw @s {"text":"已禁用 · 夜晚降临","color":"red","bold":true}
execute if score @s EventSetting matches 2 run scoreboard players set #event2 DisabledEvent 0
execute if score @s EventSetting matches 2 run tellraw @s {"text":"已启用 · 铁砧下落","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -2 run scoreboard players set #event2 DisabledEvent 1
execute if score @s EventSetting matches -2 run tellraw @s {"text":"已禁用 · 铁砧下落","color":"red","bold":true}
execute if score @s EventSetting matches 3 run scoreboard players set #event3 DisabledEvent 0
execute if score @s EventSetting matches 3 run tellraw @s {"text":"已启用 · 龙袭","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -3 run scoreboard players set #event3 DisabledEvent 1
execute if score @s EventSetting matches -3 run tellraw @s {"text":"已禁用 · 龙袭","color":"red","bold":true}
execute if score @s EventSetting matches 4 run scoreboard players set #event4 DisabledEvent 0
execute if score @s EventSetting matches 4 run tellraw @s {"text":"已启用 · 凋灵","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -4 run scoreboard players set #event4 DisabledEvent 1
execute if score @s EventSetting matches -4 run tellraw @s {"text":"已禁用 · 凋灵","color":"red","bold":true}
execute if score @s EventSetting matches 5 run scoreboard players set #event5 DisabledEvent 0
execute if score @s EventSetting matches 5 run tellraw @s {"text":"已启用 · FLY","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -5 run scoreboard players set #event5 DisabledEvent 1
execute if score @s EventSetting matches -5 run tellraw @s {"text":"已禁用 · FLY","color":"red","bold":true}
execute if score @s EventSetting matches 6 run scoreboard players set #event6 DisabledEvent 0
execute if score @s EventSetting matches 6 run tellraw @s {"text":"已启用 · 箭雨","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -6 run scoreboard players set #event6 DisabledEvent 1
execute if score @s EventSetting matches -6 run tellraw @s {"text":"已禁用 · 箭雨","color":"red","bold":true}
execute if score @s EventSetting matches 7 run scoreboard players set #event7 DisabledEvent 0
execute if score @s EventSetting matches 7 run tellraw @s {"text":"已启用 · 踏空","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -7 run scoreboard players set #event7 DisabledEvent 1
execute if score @s EventSetting matches -7 run tellraw @s {"text":"已禁用 · 踏空","color":"red","bold":true}
execute if score @s EventSetting matches 8 run scoreboard players set #event8 DisabledEvent 0
execute if score @s EventSetting matches 8 run tellraw @s {"text":"已启用 · 自转","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -8 run scoreboard players set #event8 DisabledEvent 1
execute if score @s EventSetting matches -8 run tellraw @s {"text":"已禁用 · 自转","color":"red","bold":true}
execute if score @s EventSetting matches 9 run scoreboard players set #event9 DisabledEvent 0
execute if score @s EventSetting matches 9 run tellraw @s {"text":"已启用 · 雷击","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -9 run scoreboard players set #event9 DisabledEvent 1
execute if score @s EventSetting matches -9 run tellraw @s {"text":"已禁用 · 雷击","color":"red","bold":true}
execute if score @s EventSetting matches 10 run scoreboard players set #event10 DisabledEvent 0
execute if score @s EventSetting matches 10 run tellraw @s {"text":"已启用 · 你好,世界","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -10 run scoreboard players set #event10 DisabledEvent 1
execute if score @s EventSetting matches -10 run tellraw @s {"text":"已禁用 · 你好,世界","color":"red","bold":true}
execute if score @s EventSetting matches 11 run scoreboard players set #event11 DisabledEvent 0
execute if score @s EventSetting matches 11 run tellraw @s {"text":"已启用 · 「不死」","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -11 run scoreboard players set #event11 DisabledEvent 1
execute if score @s EventSetting matches -11 run tellraw @s {"text":"已禁用 · 「不死」","color":"red","bold":true}
execute if score @s EventSetting matches 12 run scoreboard players set #event12 DisabledEvent 0
execute if score @s EventSetting matches 12 run tellraw @s {"text":"已启用 · 断腿","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -12 run scoreboard players set #event12 DisabledEvent 1
execute if score @s EventSetting matches -12 run tellraw @s {"text":"已禁用 · 断腿","color":"red","bold":true}
execute if score @s EventSetting matches 13 run scoreboard players set #event13 DisabledEvent 0
execute if score @s EventSetting matches 13 run tellraw @s {"text":"已启用 · 一击必杀","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -13 run scoreboard players set #event13 DisabledEvent 1
execute if score @s EventSetting matches -13 run tellraw @s {"text":"已禁用 · 一击必杀","color":"red","bold":true}
execute if score @s EventSetting matches 14 run scoreboard players set #event14 DisabledEvent 0
execute if score @s EventSetting matches 14 run tellraw @s {"text":"已启用 · CREEPER","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -14 run scoreboard players set #event14 DisabledEvent 1
execute if score @s EventSetting matches -14 run tellraw @s {"text":"已禁用 · CREEPER","color":"red","bold":true}
execute if score @s EventSetting matches 15 run scoreboard players set #event15 DisabledEvent 0
execute if score @s EventSetting matches 15 run tellraw @s {"text":"已启用 · 摸摸","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -15 run scoreboard players set #event15 DisabledEvent 1
execute if score @s EventSetting matches -15 run tellraw @s {"text":"已禁用 · 摸摸","color":"red","bold":true}
execute if score @s EventSetting matches 16 run scoreboard players set #event16 DisabledEvent 0
execute if score @s EventSetting matches 16 run tellraw @s {"text":"已启用 · 背包交换","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -16 run scoreboard players set #event16 DisabledEvent 1
execute if score @s EventSetting matches -16 run tellraw @s {"text":"已禁用 · 背包交换","color":"red","bold":true}
execute if score @s EventSetting matches 17 run scoreboard players set #event17 DisabledEvent 0
execute if score @s EventSetting matches 17 run tellraw @s {"text":"已启用 · 国王游戏","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -17 run scoreboard players set #event17 DisabledEvent 1
execute if score @s EventSetting matches -17 run tellraw @s {"text":"已禁用 · 国王游戏","color":"red","bold":true}
execute if score @s EventSetting matches 18 run scoreboard players set #event18 DisabledEvent 0
execute if score @s EventSetting matches 18 run tellraw @s {"text":"已启用 · 幸运玩偶","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -18 run scoreboard players set #event18 DisabledEvent 1
execute if score @s EventSetting matches -18 run tellraw @s {"text":"已禁用 · 幸运玩偶","color":"red","bold":true}
execute if score @s EventSetting matches 19 run scoreboard players set #event19 DisabledEvent 0
execute if score @s EventSetting matches 19 run tellraw @s {"text":"已启用 · 饿啊饿啊","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -19 run scoreboard players set #event19 DisabledEvent 1
execute if score @s EventSetting matches -19 run tellraw @s {"text":"已禁用 · 饿啊饿啊","color":"red","bold":true}
execute if score @s EventSetting matches 20 run scoreboard players set #event20 DisabledEvent 0
execute if score @s EventSetting matches 20 run tellraw @s {"text":"已启用 · 黑","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -20 run scoreboard players set #event20 DisabledEvent 1
execute if score @s EventSetting matches -20 run tellraw @s {"text":"已禁用 · 黑","color":"red","bold":true}
execute if score @s EventSetting matches 21 run scoreboard players set #event21 DisabledEvent 0
execute if score @s EventSetting matches 21 run tellraw @s {"text":"已启用 · Speed","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -21 run scoreboard players set #event21 DisabledEvent 1
execute if score @s EventSetting matches -21 run tellraw @s {"text":"已禁用 · Speed","color":"red","bold":true}
execute if score @s EventSetting matches 22 run scoreboard players set #event22 DisabledEvent 0
execute if score @s EventSetting matches 22 run tellraw @s {"text":"已启用 · 迷你化","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -22 run scoreboard players set #event22 DisabledEvent 1
execute if score @s EventSetting matches -22 run tellraw @s {"text":"已禁用 · 迷你化","color":"red","bold":true}
execute if score @s EventSetting matches 23 run scoreboard players set #event23 DisabledEvent 0
execute if score @s EventSetting matches 23 run tellraw @s {"text":"已启用 · 巨大化","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -23 run scoreboard players set #event23 DisabledEvent 1
execute if score @s EventSetting matches -23 run tellraw @s {"text":"已禁用 · 巨大化","color":"red","bold":true}
execute if score @s EventSetting matches 24 run scoreboard players set #event24 DisabledEvent 0
execute if score @s EventSetting matches 24 run tellraw @s {"text":"已启用 · 核电","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -24 run scoreboard players set #event24 DisabledEvent 1
execute if score @s EventSetting matches -24 run tellraw @s {"text":"已禁用 · 核电","color":"red","bold":true}
execute if score @s EventSetting matches 25 run scoreboard players set #event25 DisabledEvent 0
execute if score @s EventSetting matches 25 run tellraw @s {"text":"已启用 · 雨天","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -25 run scoreboard players set #event25 DisabledEvent 1
execute if score @s EventSetting matches -25 run tellraw @s {"text":"已禁用 · 雨天","color":"red","bold":true}
execute if score @s EventSetting matches 26 run scoreboard players set #event26 DisabledEvent 0
execute if score @s EventSetting matches 26 run tellraw @s {"text":"已启用 · 贪吃的史莱姆","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -26 run scoreboard players set #event26 DisabledEvent 1
execute if score @s EventSetting matches -26 run tellraw @s {"text":"已禁用 · 贪吃的史莱姆","color":"red","bold":true}
execute if score @s EventSetting matches 27 run scoreboard players set #event27 DisabledEvent 0
execute if score @s EventSetting matches 27 run tellraw @s {"text":"已启用 · 位置交换","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -27 run scoreboard players set #event27 DisabledEvent 1
execute if score @s EventSetting matches -27 run tellraw @s {"text":"已禁用 · 位置交换","color":"red","bold":true}
execute if score @s EventSetting matches 28 run scoreboard players set #event28 DisabledEvent 0
execute if score @s EventSetting matches 28 run tellraw @s {"text":"已启用 · 岩浆上升","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -28 run scoreboard players set #event28 DisabledEvent 1
execute if score @s EventSetting matches -28 run tellraw @s {"text":"已禁用 · 岩浆上升","color":"red","bold":true}
execute if score @s EventSetting matches 29 run scoreboard players set #event29 DisabledEvent 0
execute if score @s EventSetting matches 29 run tellraw @s {"text":"已启用 · 看我看我","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -29 run scoreboard players set #event29 DisabledEvent 1
execute if score @s EventSetting matches -29 run tellraw @s {"text":"已禁用 · 看我看我","color":"red","bold":true}
execute if score @s EventSetting matches 30 run scoreboard players set #event30 DisabledEvent 0
execute if score @s EventSetting matches 30 run tellraw @s {"text":"已启用 · 我火了","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -30 run scoreboard players set #event30 DisabledEvent 1
execute if score @s EventSetting matches -30 run tellraw @s {"text":"已禁用 · 我火了","color":"red","bold":true}
execute if score @s EventSetting matches 31 run scoreboard players set #event31 DisabledEvent 0
execute if score @s EventSetting matches 31 run tellraw @s {"text":"已启用 · 键位反转","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -31 run scoreboard players set #event31 DisabledEvent 1
execute if score @s EventSetting matches -31 run tellraw @s {"text":"已禁用 · 键位反转","color":"red","bold":true}
execute if score @s EventSetting matches 32 run scoreboard players set #event32 DisabledEvent 0
execute if score @s EventSetting matches 32 run tellraw @s {"text":"已启用 · 邦友の酒","color":"green","shadow_color":-11832829,"bold":true}
execute if score @s EventSetting matches -32 run scoreboard players set #event32 DisabledEvent 1
execute if score @s EventSetting matches -32 run tellraw @s {"text":"已禁用 · 邦友の酒","color":"red","bold":true}
scoreboard players set @s EventSetting 0
dialog show @s yw-pillar:settings/events
