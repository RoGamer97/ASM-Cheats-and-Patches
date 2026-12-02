# Game: Mario Kart Wii
# Code: Fix Offroad Affecting Star After Cannon Bug

# NTSC-U 80575B94
# PAL 8057C3F8
# NTSC-J 8057BD78
# NTSC-K 8056A450

# Adds star bit check to "offroad immunity" bit
# check to ignore offroad for both

# Star has the offroad immunity bit set, but it is
# cleared when entering a cannon, causing it to be
# affected by offroad


andi. r11, r0, 0x80 # Offroad immunity
andis. r12, r0, 0x8000 # Star
or. r0, r11, r12