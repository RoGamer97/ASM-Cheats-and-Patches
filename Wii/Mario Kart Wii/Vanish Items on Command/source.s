# Game: Mario Kart Wii
# Code: Vanish Items on Command
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8079688C
# PAL 8079F898
# NTSC-J 8079EF04
# NTSC-K 8078DC58

# Makes an array of button combinations for
# each controller and vanishes every item
# in play, except for Thunder Cloud


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used. E for NTSC-U, P for PAL, J for NTSC-K and K for NTSC-K

.if (region == 'e' || region == 'E')
        .set sInstance__Q25Input7Manager, 0x809B8F4C
		.set DisappearDueToExcess__Q24Item3ObjFb, 0x8079DC08
.elseif (region == 'p' || region == 'P')
      .set sInstance__Q25Input7Manager , 0x809BD70C
	  .set DisappearDueToExcess__Q24Item3ObjFb, 0x807A6C14
.elseif (region == 'j' || region == 'J' )
        .set sInstance__Q25Input7Manager, 0x809BC76C
		.set DisappearDueToExcess__Q24Item3ObjFb, 0x807A6280
.elseif (region == 'k' || region == 'K' )
        .set sInstance__Q25Input7Manager, 0x809ABD4C
		.set DisappearDueToExcess__Q24Item3ObjFb, 0x80794FD4
.else
    .err
.endif

.set CONTROLLER_NUNCHUK, 1
.set CONTROLLER_CLASSIC, 2
.set CONTROLLER_GCN, 3

.set BUTTONBIT_A_WIIMOTE, 1 << 11 		  # 0x800
.set BUTTONBIT_MINUS_WIIMOTE, 1 << 12     # 0x1000
.set BUTTONBIT_C_NUNCHUK, 1 << 14         # 0x4000
.set BUTTONBIT_DPAD_DOWN_NUNCHUK, 1 << 2  # 4
.set BUTTONBIT_Y_CLASSIC, 1 << 5          # 0x20
.set BUTTONBIT_ZL_CLASSIC, 1 << 7         # 0x80
.set BUTTONBIT_Z_GCN, 1 << 4              # 0x10
.set BUTTONBIT_Y_GCN, 1 << 11             # 0x800

.set ITEMTYPE_THUNDER_CLOUD, 0xE


bl buttonHold

.hword BUTTONBIT_A_WIIMOTE | BUTTONBIT_MINUS_WIIMOTE
.hword BUTTONBIT_C_NUNCHUK | BUTTONBIT_DPAD_DOWN_NUNCHUK
.hword BUTTONBIT_ZL_CLASSIC | BUTTONBIT_Y_CLASSIC
.hword BUTTONBIT_Y_GCN | BUTTONBIT_Z_GCN

buttonHold:
mflr r5

lis r4, sInstance__Q25Input7Manager@ha
lwz r4, sInstance__Q25Input7Manager@l (r4)

lwz r0, 0xCC (r4)
mulli r0, r0, 2
lhzx r6, r5, r0

lwz r5, 0x60 (r4)

and r0, r5, r6
cmpw r6, r0
bne end

lwz r4, 0x94 (r4)
andc r4, r5, r4
and. r0, r6, r4
beq end

lwz r4, 4 (r29)
cmpwi r4, ITEMTYPE_THUNDER_CLOUD
beq end

mr r31, r3

mr r3, r29
li r4, 1
lis r12, DisappearDueToExcess__Q24Item3ObjFb@h 
ori r12, r12, DisappearDueToExcess__Q24Item3ObjFb@l 
mtctr r12
bctrl

mr r3, r31

end:
lwz r0, 0x34 (sp)