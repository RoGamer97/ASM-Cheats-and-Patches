# Game: Mario Kart Wii
# Code: Anti Infinite Softlock Respawn
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Respawn at previous respawn point if counted OOB during respawn
# NTSC-U 8056EFE4
# PAL 80573E34
# NTSC-J 805737B4
# NTSC-K 80561E8C

# Makes kart respawn on the previous respawn point if it gets counted out of bounds 
# when landing from a respawn (softlocked).
# If the kart get softlocked on the first respawn point, it will flip to respawn at 127, 
# which is invalid and will cause the game to crash on purpose, so that when using
# "Invalid Respawn Anti Freeze", the kart respawns at the start point instead


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
     .set sInstance__8Raceinfo, 0x809B8F70
.elseif (region == 'P' || region == 'p')
     .set sInstance__8Raceinfo, 0x809BD730
.elseif (region == 'J' || region == 'j')
     .set sInstance__8Raceinfo, 0x809BC790
.elseif (region == 'K' || region == 'k')
     .set sInstance__8Raceinfo, 0x809ABD70
.else
    .err
.endif

.set KARTSTATUSBIT_LAKITU_HANG, 1 << 13 # 0x2000
.set KARTSTATUSBIT_LAKITU_DROP, 1 << 14 # 0x4000


lwz r4, 4 (r27)
lwz r5, 0 (r4)

lbz r5, 0x10 (r5)

lwz r4, 4 (r4)
lwz r4, 0xC (r4)
andi. r4, r4, (KARTSTATUSBIT_LAKITU_HANG | KARTSTATUSBIT_LAKITU_DROP)
beq end

lwz r4, sInstance__8Raceinfo@l (r3)
lwz r4, 0x10 (r4)
lwz r4, 4 (r4)
lwz r4, 0xC (r4)
mulli r5, r5, 4
lwzx r4, r4, r5
lbz r5, 0x21 (r4)
subi r5, r5, 1

andi. r5, r5, 0x7F
stb r5, 0x21 (r4)

end:
li r4, 0 # Original instruction



# Anti Freeze from Invalid Respawn
# NTSC-U 805144F0
# PAL 80518964
# NTSC-J 805182E4
# NTSC-K 80506984

# Replaces return for nullptr when respawn point is invalid (assert?) 
# with start point address to make kart respawn at start point 
# instead


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'E' || region == 'e') 
    .set sInstance__Q23KMP7Manager, 0x809B8F28
.elseif (region == 'P' || region == 'p') 
    .set sInstance__Q23KMP7Manager, 0x809BD6E8
.elseif (region == 'J' || region == 'j') 
    .set sInstance__Q23KMP7Manager, 0x809BC748
.elseif (region == 'K' || region == 'k') 
    .set sInstance__Q23KMP7Manager, 0x809BBD28
.else
    .abort
.endif


lis r3, sInstance__Q23KMP7Manager@ha
lwz r3, sInstance__Q23KMP7Manager@l (r3)
lwz r3, 8 (r3)
lwz r3, 0 (r3)
lwz r3, 0 (r3)