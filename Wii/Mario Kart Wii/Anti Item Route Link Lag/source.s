# Game: Mario Kart Wii
# Code: Anti Item Route Link Lag
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 80796734
# PAL 8079F740
# NTSC-J 8079EDAC
# NTSC-K 8078DB00

# Vanishes red shells and blue shells if their speed/velocity is
# extremely high, causing the game to be at 1FPS, due to
# bad item route links

# Overrides some float timer that when negative, vanishes
# the item. Also set speed/velocity back to zero because
# when the next item to use that object spawns, the speed
# starts at the previous before being set at the right speed


.set ITEMTYPE_RED_SHELL, 1
.set ITEMTYPE_BLUE_SHELL, 5


lfs f1, 0x48 (r29) # Original instruction

lwz r0, 4 (r29)
cmpwi r0, ITEMTYPE_RED_SHELL
beq isLagShell

cmpwi r0, ITEMTYPE_BLUE_SHELL
bne end

isLagShell:
lfs f2, 0x258 (r29)
lfs f0, 4 (r31)
fcmpo cr0, f2, f0
blt end

fsubs f1, f1, f1
stfs f1, 0x258 (r29)

lfs f1, 0x10 (r31)

end: