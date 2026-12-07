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


.set KARTSTATUSBIT_8_OFFROAD_IMMUNITY, 1 << 7 # 0x80
.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15 # 0x8000 (Upper bit, full bit is checked as 0x80000000)


andi. r11, r0, KARTSTATUSBIT_8_OFFROAD_IMMUNITY # Replicate original instruction
andis. r12, r0, KARTSTATUSBIT_8_UPPERHALF_STAR
or. r0, r11, r12