# Game: Mario Kart Wii
# Code: Anti Freeze from Invalid MSPT
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 805146FC
# PAL 80518B70
# NTSC-J 805184F0
# NTSC-K 80506B90

# Replaces return for nullptr when MSPT is invalid (assert?) 
# with start point address to make kart go to start point 
# instead


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'E' || region == 'e') # RMCE
    .set sInstance__Q23KMP7Manager, 0x809B8F28
.elseif (region == 'P' || region == 'p') # RMCP
    .set sInstance__Q23KMP7Manager, 0x809BD6E8
.elseif (region == 'J' || region == 'j') # RMCJ
    .set sInstance__Q23KMP7Manager, 0x809BC748
.elseif (region == 'K' || region == 'k') # RMCK
    .set sInstance__Q23KMP7Manager, 0x809BBD28
.else
    .abort
.endif


lis r3, sInstance__Q23KMP7Manager@ha
lwz r3, sInstance__Q23KMP7Manager@l (r3)
lwz r3, 8 (r3)
lwz r3, 0 (r3)
lwz r3, 0 (r3)