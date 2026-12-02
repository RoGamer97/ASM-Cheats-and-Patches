# Game: Mario Kart Wii
# Code: Fix Explosion Camera Bug for No Invincibility Frames (No Hit Delay)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8056313C
# PAL 805674BC
# NTSC-J 80566E3C
# NTSC-K 80555514

# Calls function to clear explosion camera
# on damage clear to avoid explosion camera
# from stayingwhen getting hit by explosions 
# multiple times with No Invincibility Frames/Hit Delay code


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set KartCamera__clearExplosionCam, 0x8058A668
.elseif (region == 'P' || region == 'p')
    .set KartCamera__clearExplosionCam , 0x80590E8C
.elseif (region == 'J' || region == 'j')
    .set KartCamera__clearExplosionCam , 0x8059080C
.elseif (region == 'K' || region == 'k')
    .set KartCamera__clearExplosionCam , 0x8057EEE4
.else
    .err
.endif

mr r3, r31
lis r12, KartCamera__clearExplosionCam@h 
ori r12, r12, KartCamera__clearExplosionCam@l
mtctr r12
bctrl

end:
li r3, -1 # Original instruction