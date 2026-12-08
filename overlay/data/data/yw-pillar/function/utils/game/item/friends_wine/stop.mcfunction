scoreboard players reset @s WineLeft
execute if score #wineBeat math matches 0..9 run return 0
attribute @s scale modifier remove yw-pillar:event.friends_wine
scoreboard players reset @s WinePhase
stopsound @s record yw-pillar:meme.friends_wine
execute if score #Game GameStatus matches 1 if score @s Music matches 1..4 at @s run function yw-pillar:utils/music/play_selected
