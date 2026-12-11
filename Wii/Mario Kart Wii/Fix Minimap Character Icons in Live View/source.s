# Game: Mario Kart Wii
# Code: Fix Minimap Character Icons in Live View
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# Load correct shadow outline side for Live View player
# Line by B_Squo
# NTSC-U 807E20DC
# PAL 807EB988
# NTSC-J 807EAFF4 
# NTSC-K 807D9D48
# Replace 'lwz r3, 0x1BC (r28)' (wrong left side shadow outline offset) with 'lwz r3, 0x1C0 (r28)'
# (right side shadow outline offset). The game accidentally loads the left side offset for both
# sides instead of loading one for left and one for right



# Prioritize character icon of player you're spectating (By default, it prioritizes all icons, causing overlaps)
# NTSC-U 807E1B94
# PAL 807EB440
# NTSC-J 807EAAAC
# NTSC-K 807D9800

# Overrides the loaded player type with local player
# for player you're watching in Live View, for minimap
# overlay priority check to only prioritize watched
# player


.set region, '' #Fill in E, P, J, or K within the quotes for your region when Compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set GetPlayerId__12CtrlRaceBaseCFv, 0x807E2F4C
.elseif (region == 'p' || region == 'P')
        .set GetPlayerId__12CtrlRaceBaseCFv, 0x807EC7F8
.elseif (region == 'j' || region == 'J' )
        .set GetPlayerId__12CtrlRaceBaseCFv, 0x807EBE64
.elseif (region == 'k' || region == 'K' )
        .set GetPlayerId__12CtrlRaceBaseCFv, 0x807DABB8
.else
    .err
.endif

.set GAMETYPE_LIVE_VIEW, 6

.set PLAYERTYPE_LOCAL, 0
.set PLAYERTYPE_CPU, 1


lwz r0, 0x38 (r3) # Original instruction

lwz r12, 0xB74 (r6)
cmpwi r12, GAMETYPE_LIVE_VIEW
bne end

mr r3, r28
lis r12, GetPlayerId__12CtrlRaceBaseCFv@h
ori r12, r12, GetPlayerId__12CtrlRaceBaseCFv@l
mtctr r12
bctrl

li r0, PLAYERTYPE_CPU

lwz r0, 0x1B4 (r28)
cmpw r0, r3
bne end

li r0, PLAYERTYPE_LOCAL

end:



# Use regular searchlight color (By default, other players use the color from the BRLYT layout instead of StaticR.rel)
# NTSC-U 807E16CC
# PAL 807EAF78
# NTSC-J 807EA5E4
# NTSC-K 807D9338

# Overrides the loaded player "screen
# ID" or some sort with player 0, if
# in Live View, to use player 0
# searchlight color


.set region, '' #Fill in E, P, J, or K within the quotes for your region when Compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set ptr_raceData, 0x809B8F68
.elseif (region == 'p' || region == 'P')
        .set ptr_raceData, 0x809BD728
.elseif (region == 'j' || region == 'J' )
        .set ptr_raceData, 0x809BC788
.elseif (region == 'k' || region == 'K' )
        .set ptr_raceData, 0x809ABD68
.else
    .err
.endif

.set GAMETYPE_LIVE_VIEW, 6


lis r12, ptr_raceData@ha
lwz r12, ptr_raceData@l (r12)
lwz r12, 0xB74 (r12)
cmpwi r12, GAMETYPE_LIVE_VIEW
bne end

li r3, 0

end:
extsb. r28, r3 # Original instruction