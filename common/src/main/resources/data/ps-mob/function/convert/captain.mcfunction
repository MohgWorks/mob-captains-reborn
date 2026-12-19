# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
execute if score .should_glow ps-mob.config matches 1 run effect give @s glowing 1000000 0 true
tag @s add smithed.entity
tag @s add ps-mob.captain
scoreboard players reset .failure ps-mob
scoreboard players operation .cool_down ps-mob = .cool_down ps-mob.config
execute store result entity @s Health float 1 run attribute @s max_health get
execute if score .block_area ps-mob.config matches 1.. at @s summon marker run function ps-mob:block_area/add with storage ps:mob block_area
execute if score .exists_for ps-mob.config matches 1.. run function ps-mob:persistence/add with storage ps:mob persistence
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
