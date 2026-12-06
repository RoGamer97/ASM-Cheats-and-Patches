# Game: Mario Kart Wii
# Code: Toyota Moving Forward (No Damage Lock)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Source for local player only


# Prevent storing damage bit
# NTSC-U 805635E0
# PAL 80567960
# NTSC-J 805672E0
# NTSC-K 805559B8

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r6, 0x14 (r5)
andi. r6, r6, KARTFLAGS_LOCAL_PLAYER
bne skip

stw r4, 8 (r5) # Original instruction

skip:



# Prevent speed loss
# NTSC-U 80563664
# PAL 805679E4
# NTSC-J 80567364
# NTSC-K 80555A3C

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r4, 0 (r21)
lwz r4, 4 (r4)
lwz r4, 0x14 (r4)
andi. r4, r4, KARTFLAGS_LOCAL_PLAYER
bne skip

stfs f31, 0x20 (r3)

skip:



# Prevent canceling some kart status (boost, standstill miniturbo etc)
# NTSC-U 8056361C
# PAL 8056799C
# NTSC-J 8056731C
# NTSC-K 805559F4

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r4, 0 (r3)
lwz r4, 4 (r4)
lwz r4, 0x14 (r4)
andi. r4, r4, KARTFLAGS_LOCAL_PLAYER
beqctrl # Replicate original instruction (but conditional for EQ)



# Read damage type ID instead of damage bit for character damage animation
# NTSC-U 807BCCC4
# PAL 807CB724
# NTSC-J 807CAD90
# NTSC-K 807B9AE4

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTSTATUSBIT_8_DAMAGE, 1 << 0

.set DAMAGETYPE_NONE, -1


lwz r0, 8 (r4) # Original instruction

lwz r5, 0x14 (r4)
andi. r5, r5, KARTFLAGS_LOCAL_PLAYER
beq end

lwz r5, 0 (r30)
lwz r5, 0x2C (r5)
lwz r5, 0x1C (r5)
cmpwi r5, DAMAGETYPE_NONE
beq end

ori r0, r0, KARTSTATUSBIT_8_DAMAGE

end:



# Read damage type ID instead of damage bit for minimap character damage animation
# NTSC-U 807E1AE0
# PAL 807EB38C
# NTSC-J 807EA9F8
# NTSC-K 807D974C

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTSTATUSBIT_8_DAMAGE, 1 << 0

.set DAMAGETYPE_NONE, -1


lwz r0, 8 (r3) # Original instruction

lwz r3, 0x14 (r3)
andi. r3, r3, KARTFLAGS_LOCAL_PLAYER
beq end

lwz r3, 0x1C8 (r31)
lwz r3, 0 (r3)
lwz r3, 0x2C (r3)
lwz r3, 0x1C (r3)
cmpwi r3, DAMAGETYPE_NONE
beq end

ori r0, r0, KARTSTATUSBIT_8_DAMAGE

end: