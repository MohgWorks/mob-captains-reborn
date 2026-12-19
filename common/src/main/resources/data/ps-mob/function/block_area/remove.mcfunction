# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
execute store result score .gametime ps-mob run time query gametime
execute as @e[tag=ps-mob.block_area, type=marker] if score @s ps-mob.block_area <= .gametime ps-mob run kill @s
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
