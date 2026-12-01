# Game: Mario Kart Wii
# Code: Kart Grow Loop
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# Does float calculations with ints which usually is bad, but works for this

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

lwz r0, 8 (r4) # Original instruction

lwz r12, 0x14 (r4)
andi. r12, r12, KARTFLAGS_LOCAL_PLAYER
beq end
 
lhz r12, 0x160 (r3)
addi r12, r12, 8
cmpwi r12, 0x4040
blt end

li r12, 0x3F00

end:
sth r12, 0x160 (r3)
