# Game: Mario Kart Wii
# Code: Fix Gliding/Flying When Respawning on a Mushroom Bounce
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8057B45C
# PAL 80581CC0
# NTSC-J 80581640
# NTSC-K 8056FD18

# Checks if both mushroom bounce and lakitu drop bits
# are applied at the same time and overrides the loaded
# kart status bits with zero for lakitu drop check, for
# branch to skip lakitu drop physics on mushroom bounce,
# to avoid gliding bug

.set KARTSTATUSBIT_C_MUSHROOM_BOUNCE, 1 << 6 # 0x40
.set KARTSTATUSBIT_C_LAKITU_DROP, 1 << 14	   # 0x4000


andi. r0, r6, (KARTSTATUSBIT_C_MUSHROOM_BOUNCE | KARTSTATUSBIT_C_LAKITU_DROP) 
cmpwi r0, (KARTSTATUSBIT_C_MUSHROOM_BOUNCE | KARTSTATUSBIT_C_LAKITU_DROP)
beq end

li r6, 0

end:
rlwinm. r0, r6, 0,17,17 # Original instruction