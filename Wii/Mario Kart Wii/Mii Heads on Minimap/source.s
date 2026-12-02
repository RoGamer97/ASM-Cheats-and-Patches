# Game: Mario Kart Wii
# Code: Mii Heads on Minimap
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 807E18B4
# PAL  807EB160
# NTSC-J 807EA7CC
# NTSC-K 807D9520

# Overrides the loaded character ID on
# minimap icon setup function with Mii
# for every player type except CPUs,
# to replace icon with Mii


.set PLAYERTYPE_CPU, 1

.set CHARACTER_MII_S_A_MALE, 0x18

lwz r4, 0x38 (r3)

lwz r3, 0x34 (r3) # Original instruction

cmpwi r4, PLAYERTYPE_CPU
beq end

li r3, CHARACTER_MII_S_A_MALE

end: