# Game: Mario Kart Wii
# Code: Small Items If Shocked
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8079678C
# PAL 8079F798
# NTSC-J 8079EE04
# NTSC-K 8078DB58

# Sets the "Small Item" bit when throwing
# or dropping item while shocked

# Does not affect Thunder Cloud and items
# thrown by network players


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
		.set sInstance__Q24Kart7Manager, 0x809BD110
.elseif (region == 'p' || region == 'P')
		.set sInstance__Q24Kart7Manager, 0x809C18F8
.elseif (region == 'j' || region == 'J' )
		.set sInstance__Q24Kart7Manager, 0x809C0958
.elseif (region == 'k' || region == 'K' )
		.set sInstance__Q24Kart7Manager, 0x809AFF38
.else
    .err
.endif

.set ITEMSLOT_THUNDER_CLOUD, 0xE

.set KARTFLAGS_NET_RECV, 1 << 3 # 8

.set KARTSTATUSBIT_SHOCKED, 1 << 7 # 0x80

.set ITEMSTATUSBIT_SMALL, 1 << 10 # 0x400


lwz r12, 4 (r29)
cmpwi r12, ITEMSLOT_THUNDER_CLOUD
beq end

lis r12, sInstance__Q24Kart7Manager@ha
lwz r12, sInstance__Q24Kart7Manager@l (r12)
lwz r12, 0x20 (r12)
lbz r11, 0x6C (r29)
mulli r11, r11, 4
lwzx r12, r12, r11
lwz r12, 0 (r12)
lwz r11, 4 (r12)

lwz r12, 0x14 (r11)
andi. r12, r12, KARTFLAGS_NET_RECV
bne end

lwz r12, 0xC (r11)
andi. r12, r12, KARTSTATUSBIT_SHOCKED
beq end

ori r0, r0, ITEMSTATUSBIT_SMALL

end:
fcmpo cr0, f1, f0 # Original instruction