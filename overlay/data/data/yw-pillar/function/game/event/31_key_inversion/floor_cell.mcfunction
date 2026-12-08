# Permit standing on common partial-height surfaces while treating their sides as solid.
execute if score #invFeet math matches 500.. if block ~ ~ ~ #minecraft:slabs[type=bottom] run return 0
execute if score #invFeet math matches 62.. if block ~ ~ ~ #minecraft:wool_carpets run return 0
execute if score #invFeet math matches 937.. if block ~ ~ ~ farmland run return 0
execute if score #invFeet math matches 937.. if block ~ ~ ~ dirt_path run return 0
execute if score #invFeet math matches 875.. if block ~ ~ ~ soul_sand run return 0
return 1
