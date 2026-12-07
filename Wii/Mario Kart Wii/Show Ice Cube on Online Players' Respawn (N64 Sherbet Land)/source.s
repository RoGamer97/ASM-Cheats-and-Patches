# Game: Mario Kart Wii
# Code: Show Ice Cube on Online Players' Respawn (N64 Sherbet Land)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8069115C
# PAL 806955E4
# NTSC-J 80694C50
# NTSC-K 8068398C

# Sets ice visible bool to true for network players
# that sent Lakitu drag flag

# Skips the code if not network player

# If player disconnects while frozen, break their
# ice (avoid ice staying on place they DC'd)

# Ice automatically breaks when network player
# sends the "landed from Lakitu drop" flag


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
		.set sInstance__Q24Kart7Manager, 0x809BD110
		.set KartIce__break, 0x806AE4DC
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
		.set sInstance__Q24Kart7Manager, 0x809C18F8
		.set KartIce__break, 0x806B2964
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
		.set sInstance__Q24Kart7Manager, 0x809C0958
		.set KartIce__break, 0x806B1FD0
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
		.set sInstance__Q24Kart7Manager, 0x809AFF38
		.set KartIce__break, 0x806A0D0C
.else
    .err
.endif

.set COURSE_N64_SHERBET_LAND, 0x1B

.set KARTFLAGS_NET_RECV, 1 << 3		 # 8
.set KARTFLAGS_DISCONNECTED, 1 << 12 # 0x1000

.set KARTSTATUSNETBIT_LAKITU_DRAG, 1 << 10 # 0x400


lis r12, sInstance__8Racedata@ha
lwz r11, sInstance__8Racedata@l (r12)
lwz r11, 0xB68 (r11)
cmpwi r11, COURSE_N64_SHERBET_LAND
bne end

lwz r12, 0x118 (r31)
lwz r11, 0 (r12)
lwz r11, 4 (r11)
lwz r11, 0x14 (r11)
andi. r10, r11, KARTFLAGS_NET_RECV
beq end

andi. r11, r11, KARTFLAGS_DISCONNECTED
beq isJugemHang

lbz r0, 0x7B (r31)
cmpwi r0, 0
beq end

mr r3, r31
lis r12, KartIce__break@h
ori r12, r12, KartIce__break@l
mtctr r12
bctrl
b end

isJugemHang:
lwz r12, 0x50 (r12)
lwz r12, 0xC4 (r12)
andi. r12, r12, KARTSTATUSNETBIT_LAKITU_DRAG
beq end

li r0, 1
stb r0, 0x7B (r31)

end:
stb r0, 0x69 (r31) # Original instruction