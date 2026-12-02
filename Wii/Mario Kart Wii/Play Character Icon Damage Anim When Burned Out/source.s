# Game: Mario Kart Wii
# Code: Play Character Icon Damage Anim When Burned Out
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 807E1AE0
# PAL 807EB38C
# NTSC-J 807EA9F8
# NTSC-K 807D974C

# ORRs the damage bit with loaded 
# kart status bits on minimap calc
# function if kart is burn out, to
# play the damage animation


lwz r0, 8 (r3) # Original instruction

andis. r12, r0, 4
beq end

ori r0, r0, 1

end:
