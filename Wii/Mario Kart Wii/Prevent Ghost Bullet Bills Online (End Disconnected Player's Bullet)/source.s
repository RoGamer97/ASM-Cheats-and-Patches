# Game: Mario Kart Wii
# Code: Prevent Ghost Bullet Bills Online (End Disconnected Player's Bullet)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8057AB6C
# PAL 805813D0
# NTSC-J 80580D50
# NTSC-K 8056F428

# Ends the Bullet for a player that disconnected while in one

.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set CancelBullet__Q24Kart6KillerFv, 0x805B1100
.elseif (region == 'P' || region == 'p')
    .set CancelBullet__Q24Kart6KillerFv , 0x8059C118
.elseif (region == 'J' || region == 'j')
    .set CancelBullet__Q24Kart6KillerFv , 0x8059BA98
.elseif (region == 'K' || region == 'k')
    .set CancelBullet__Q24Kart6KillerFv , 0x8058A170
.else
    .err
.endif

.set KARTSTATUSBIT_UPPERHALF_BULLET, 1 << 11 # 0x800 (Upper bit, full bit is checked as 0x8000000)


lwz r3, 0 (r3) # Original instruction

stwu sp, -0x80(sp)
stmw r3, 0x8(sp)

lwz r4, 0xC (r3)
andis. r4, r4, KARTSTATUSBIT_UPPERHALF_BULLET
beq end

mflr r30
lwz r3, 0x60 (r31)
lis r12, CancelBullet__Q24Kart6KillerFv@h
ori r12, r12, CancelBullet__Q24Kart6KillerFv@l
mtctr r12
bctrl

mtlr r30

end:
lmw r3, 0x8(sp)
addi sp, sp, 0x80