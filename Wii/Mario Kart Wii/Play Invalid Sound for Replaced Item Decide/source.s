# Game: Mario Kart Wii
# Code: Play Invalid Sound on Replaced Item Decide
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8078F140
# PAL 8079814C
# NTSC-J 807977B8
# NTSC-K 8078650C

# r30 = isReplaced

# Invalid SFX revo index = 0xF3

# Multiply bool with 0x10, and add
# it with decide SFX revo index, 
# that way, if it's false, it's
# 0xE3, else it's 0xF3 

.set SOUND_ITEM_DECIDE, 0xE3

li r4, SOUND_ITEM_DECIDE # Original instruction
mulli r30, r30, 0x10
add r4, r4, r30
