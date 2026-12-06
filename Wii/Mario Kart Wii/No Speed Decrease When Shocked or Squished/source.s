# Game: Mario Kart Wii
# Code: No Speed Decrease When Shocked or Squished
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# Source for local player only 

# NTSC-U 80575570
# PAL 8057BDD4
# NTSC-J 8057B754
# NTSC-K 80569E2C

# Overrides f27 (some speed multiplier)
# with 1.0 if local player kart, to
# have no speed decrease when shocked
# or squished

# Placed right after parts of the function
# that decrease speed when shocked or squished


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r12, 0x14 (r4)
andi. r12, r12, KARTFLAGS_LOCAL_PLAYER
beq end

lfs f27, 0x90 (r30)

end:
lwz r12, 0xC (r29) # Original instruction