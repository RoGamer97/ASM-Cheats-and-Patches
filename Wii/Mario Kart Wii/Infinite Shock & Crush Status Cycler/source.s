# Game: Mario Kart Wii
# Code: Infinite Shock/Crush Status Cycler
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8058DF38
# PAL 8059475C
# NTSC-J 805940DC
# NTSC-K 805827B4

# Makes an array of buttons combinations fo each
# controller, if pressing the combination, 
# cycle through 3 different states:
# Shocked, Squished Normal

# Sets shock or crush timer to infinite, sets status bit
# and calls function to change the kart scale when pressing
# the combination

# Cycling through modes clears the previous mode's timer to
# end the previous state


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x80589BD0
    .set KartScale__startThunder, 0x805AE530
    .set KartScale__startPress, 0x805AE5DC
.elseif (region == 'P' || region == 'p')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x805903F4
    .set KartScale__startThunder, 0x8056AFB4
	.set KartScale__startPress, 0x8056B060
.elseif (region == 'J' || region == 'j')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8058FD74
    .set KartScale__startThunder, 0x8056A934
	.set KartScale__startPress, 0x8056A9E0
.elseif (region == 'K' || region == 'k')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8057E44C
    .set KartScale__startThunder, 0x8055900C
	.set KartScale__startPress, 0x805590B8
.else
    .err
.endif

.set BUTTONBIT_B_WIIMOTE, 1 << 10    # 0x400
.set BUTTONBIT_ZL_CLASSIC, 1 << 7    # 0x80
.set BUTTONBIT_Y_GCN, 1 << 11        # 0x800
.set BUTTONBIT_R_GCN, 1 << 5         # 0x20
.set BUTTONBIT_MINUS, 1 << 12        # 0x1000

.set KARTSTATUSBIT_C_SHOCKED, 1 << 7   # 0x80
.set KARTSTATUSBIT_C_SQUISHED, 1 << 16 # 0x10000

.set KARTTIMEROFFSET_SHOCKED, 0x18C
.set KARTTIMEROFFSET_SQUISHED, 0x192

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


mr r31, r3 # Original instruction

lwz r12, 0x14 (r3)
andi. r12, r12, KARTFLAGS_LOCAL_PLAYER
beq end

mr r3, r29
lis r12, GetControllerHolder__Q24Kart4LinkCFv@h
ori r12, r12, GetControllerHolder__Q24Kart4LinkCFv@l
mtctr r12
bctrl

bl controllerButtons

.hword BUTTONBIT_B_WIIMOTE | BUTTONBIT_MINUS
.hword BUTTONBIT_B_WIIMOTE | BUTTONBIT_MINUS
.hword BUTTONBIT_ZL_CLASSIC | BUTTONBIT_MINUS
.hword BUTTONBIT_Y_GCN | BUTTONBIT_R_GCN

controllerButtons:
mflr r4

lwz r12, 0xC8 (r3)
mulli r12, r12, 2
lhzx r4, r4, r12

lwz r12, 0x2C (r3)
and r5, r12, r4
cmpw r4, r5
bne end

lwz r11, 0x44 (r3)
andc r5, r12, r11
and. r12, r4, r5
beq end

lwz r4, 0 (r29)
lwz r4, 0x28 (r4)

lbz r12, 0xBF (r31)
addi r12, r12, 1
cmpwi r12, 3
blt storeMode

li r12, 0

storeMode:
stb r12, 0xBF (r31)

li r0, 0
sth r0, 0x18C (r4)
sth r0, 0x192 (r4)

cmpwi r12, 0
beq end

bl offsetsBitsFuncs

.hword KARTTIMEROFFSET_SHOCKED
.hword KARTTIMEROFFSET_SQUISHED
.long KARTSTATUSBIT_C_SHOCKED
.long KARTSTATUSBIT_C_SQUISHED
.long KartScale__startThunder
.long KartScale__startPress

offsetsBitsFuncs:
mflr r5

subi r12, r12, 1

mulli r6, r12, 2
lhax r6, r5, r6

mulli r12, r12, 4

li r0, 0x7FFF
sthx r0, r4, r6

addi r6, r5, 4
lwzx r6, r6, r12
lwz r0, 0xC (r31)
or r0, r0, r6
stw r0, 0xC (r31)

lwz r3, 0x260 (r4)
li r4, 0
addi r5, r5, 0xC
lwzx r12, r5, r12
mtctr r12
bctrl

end:
mr r3, r31 # Original instruction