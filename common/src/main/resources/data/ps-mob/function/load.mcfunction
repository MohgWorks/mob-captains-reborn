# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
scoreboard objectives add ps-mob dummy
scoreboard objectives add ps-mob.config dummy [{text: "M", color: "white"}, {text: "o", color: "#FF0000"}, {text: "b C", color: "white"}, {text: "a", color: "#FF0000"}, {text: "ptains ", color: "white"}, {text: "Config", color: "gold"}]
scoreboard objectives add ps-mob.block_area dummy
scoreboard objectives add ps-mob.persistence dummy
execute unless score .cool_down ps-mob.config = .cool_down ps-mob.config run scoreboard players set .cool_down ps-mob.config 60
execute unless score .spawn_chance ps-mob.config = .spawn_chance ps-mob.config run scoreboard players set .spawn_chance ps-mob.config 10
execute unless score .notify_on_spawn ps-mob.config = .notify_on_spawn ps-mob.config run scoreboard players set .notify_on_spawn ps-mob.config 2
execute unless score .notify_with_sound ps-mob.config = .notify_with_sound ps-mob.config run scoreboard players set .notify_with_sound ps-mob.config 1
execute unless score .should_glow ps-mob.config = .should_glow ps-mob.config run scoreboard players set .should_glow ps-mob.config 0
execute unless score .beam_on_spawn ps-mob.config = .beam_on_spawn ps-mob.config run scoreboard players set .beam_on_spawn ps-mob.config 1
execute unless score .block_area ps-mob.config = .block_area ps-mob.config run scoreboard players set .block_area ps-mob.config 12000
execute unless score .exists_for ps-mob.config = .exists_for ps-mob.config run scoreboard players set .exists_for ps-mob.config 6000
execute unless score .weight_common ps-mob.config = .weight_common ps-mob.config run scoreboard players set .weight_common ps-mob.config 50
execute unless score .weight_uncommon ps-mob.config = .weight_uncommon ps-mob.config run scoreboard players set .weight_uncommon ps-mob.config 30
execute unless score .weight_rare ps-mob.config = .weight_rare ps-mob.config run scoreboard players set .weight_rare ps-mob.config 9
execute unless score .weight_legendary ps-mob.config = .weight_legendary ps-mob.config run scoreboard players set .weight_legendary ps-mob.config 2
team add ps-mob.common
team modify ps-mob.common color gray
team add ps-mob.uncommon
team modify ps-mob.uncommon color green
team add ps-mob.rare
team modify ps-mob.rare color dark_purple
team add ps-mob.legendary
team modify ps-mob.legendary color gold
scoreboard players operation .weight_max ps-mob = .weight_common ps-mob.config
scoreboard players operation .weight_max ps-mob += .weight_uncommon ps-mob.config
scoreboard players operation .weight_max ps-mob += .weight_rare ps-mob.config
scoreboard players operation .weight_max ps-mob += .weight_legendary ps-mob.config
execute store result storage ps:mob random.max int 1 run scoreboard players get .weight_max ps-mob
execute store result storage ps:mob block_area.time int 1 run scoreboard players get .block_area ps-mob.config
execute store result storage ps:mob persistence.time int 1 run scoreboard players get .exists_for ps-mob.config
schedule function ps-mob:particles/tick_2t 2 replace
schedule function ps-mob:register/tick_1s 1s replace
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
