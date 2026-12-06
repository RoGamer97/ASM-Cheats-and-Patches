# Game: Mario Kart Wii
# Code: Fully Controllable Bullet Bill
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 807889B4
# PAL 
# NTSC-J 
# NTSC-K 

# EXPLANATION-TODO

.set region, 'E' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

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

.set ITEMSLOT_BULLET_BILL, 0xF

.set KARTSTATUSBIT_C_UPPERHALF_BULLET, 1 << 11 # 0x800 (Upper bit, full bit is checked as 0x8000000)


cmpwi r31, ITEMSLOT_BULLET_BILL
bne end

lwz r3, 0xC (r27)
lwz r3, 0 (r3)
lwz r4, 4 (r3)
lwz r4, 0xC (r4)
andis. r4, r4, KARTSTATUSBIT_C_UPPERHALF_BULLET
beq end

lwz r3, 0x28 (r3)
lis r12, CancelBullet__Q24Kart6KillerFv@h
ori r12, r12, CancelBullet__Q24Kart6KillerFv@l
mtctr r12
bctrl

li r29, 0

end:
cmpwi r29, 0