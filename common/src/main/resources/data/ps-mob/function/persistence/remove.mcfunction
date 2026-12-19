# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
execute store result score .gametime ps-mob run time query gametime
execute as @e[tag=ps-mob.captain, type=#ps-mob:captains] if score @s ps-mob.persistence <= .gametime ps-mob run function ps-mob:persistence/remove2
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
