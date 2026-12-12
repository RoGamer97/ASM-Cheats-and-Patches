# Game: Mario Kart Wii
# Code: Minimap Character Icon Rotates with Kart Direction
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


### Everyone: Force local player icon to every player
# NTSC-U 807E1CA4
# PAL 807EB550
# NTSC-J 807EABBC
# NTSC-K 807D9910
# Replace 'lwz r0, 0x38 (r3)' with 'li r0, 0' (Force other players to use the local player's minimap icon so searchlight is calculated for everyone's icons)



### Everyone
# NTSC-U 807E1E30
# PAL 807EB6DC
# NTSC-J 807EAD48
# NTSC-K 807D9A9C

# Loads searchlight rotation and stores to
# character icon and shadow

# The local player character icon code is running
# for every player at this point (to calculate
# searchlight rotation), so their icon will
# be opaque, have searchlight etc.
# To fix this, check if player type is local and if
# not, branch to non-local players part of the code
# to remove searchlight, have transparent icon etc


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809bc788
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
.else
        .err
.endif

.set PLAYERTYPE_LOCAL, 0


stfs f0, 0x34 (sp) # Original instruction

lis r5, sInstance__8Racedata@ha

lwz r12, 0x1C4 (r28)
lfs f1, 0x40 (r12)

lwz r12, 0x1B8 (r28)
stfs f1, 0x40 (r12)
lwz r12, 0x1BC (r28)
stfs f1, 0x40 (r12)
lwz r12, 0x1C0 (r28)
stfs f1, 0x40 (r12)

lbz r12, 0x1B4 (r28)
lwz r11, sInstance__8Racedata@l (r5)
mulli r12, r12, 0xF0
add r11, r11, r12

lwz r11, 0x38 (r11)
cmpwi r11, PLAYERTYPE_LOCAL
beq end

cmpwi r29, 0
mflr r12
addi r12, r12, 0xA4
mtlr r12
beqlr

end:



# Local players only
# NTSC-U 807E2010
# PAL 807EB8BC
# NTSC-J 807EAF28
# NTSC-K 807D9C7C

# Loads searchlight rotation and stores to
# character icon and shadow

# Reset rotation back to 0.0 if searchlight
# is not visible, to fix an issue where
# when switching players in Live VIew,
# the icon of the player you were spectating
# gets stuck at specific rotation - setting
# it to 0.0 restores it


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809bc788
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
.else
        .err
.endif

fsubs f0, f0, f0

lwz r31, 0x1C4 (r28)
lbz r0, 0xBB (r31)
cmpwi r0, 0
beq storeCharacterRotation

lfs f0, 0x40 (r31)

storeCharacterRotation:
lwz r31, 0x1B8 (r28)
stfs f0, 0x40 (r31)
lwz r31, 0x1BC (r28)
stfs f0, 0x40 (r31)
lwz r31, 0x1C0 (r28)
stfs f0, 0x40 (r31)

li r31, 0 # Original instruction