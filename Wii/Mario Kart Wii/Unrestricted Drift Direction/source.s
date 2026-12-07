# Game: Mario Kart Wii
# Code: Unrestricted Drift Direction

# Source for local player only

# NTSC-U 8057422C
# PAL 8057AA90
# NTSC-J 8057A410
# NTSC-K 80568AE8

# Overrides the loaded kart status
# bits with zero for local player
# kart, for drift button bit check,
# so that it skips code that locks
# drift direction


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r12, 0x14 (r3)
lwz r3, 4 (r3) # Original instruction
andi. r12, r12, KARTFLAGS_LOCAL_PLAYER
beq end

li r3, 0

end: