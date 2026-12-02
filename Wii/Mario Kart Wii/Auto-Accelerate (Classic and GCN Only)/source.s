# Game: Mario Kart Wii
# Code: Auto-Accelerate (Classic and GCN Only)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# GCN Controller
# NTSC-U 8051BE14
# PAL 80520288
# NTSC-J 8051FC08
# NTSC-K 8050E2AC

# Forces the A button bit to be set if in race, race has started and
# B is not being held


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

.set RACESTATE_RACE, 2

.set BUTTONBIT_A_GCN, 1 << 8 # 0x100
.set BUTTONBIT_B_GCN, 1 << 9 # 0x200


lhz r4, 0xA8 (r28) # Original instruction

lis r12, sInstance__8Raceinfo@ha
lwz r12, sInstance__8Raceinfo@l (r12)
cmpwi r12, 0
beq end

lwz r12, 0x28 (r12)
cmpwi r12, RACESTATE_RACE
bne end

andi. r6, r5, BUTTONBIT_B_GCN
bne end

ori r5, r5, BUTTONBIT_A_GCN

end:



# Classic Controller
# NTSC-U 8051B16C
# PAL 8051F5E0
# NTSC-J 8051EF60
# NTSC-K 8050D604

# Forces the A button bit to be set if in race, race has started,
# game is not paused (Classic has bug where A won't work) and
# B is not being held


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set sInstance__8Raceinfo, 0x809B8F70
    .set sInstance__10SectionMgr, 0x809BD508
.elseif (region == 'P' || region == 'p')
    .set sInstance__8Raceinfo, 0x809BD730
    .set sInstance__10SectionMgr, 0x809C1E38
.elseif (region == 'J' || region == 'j')
    .set sInstance__8Raceinfo, 0x809BC790
    .set sInstance__10SectionMgr, 0x809C0E98
.elseif (region == 'K' || region == 'k')
    .set sInstance__8Raceinfo, 0x809ABD70
    .set sInstance__10SectionMgr, 0x809B0478
.else
    .err # Invalid Region
.endif

.set RACESTATE_RACE, 2

.set BUTTONBIT_A_CLASSIC, 1 << 4 # 0x10
.set BUTTONBIT_B_CLASSIC, 1 << 6 # 0x40


lhz r4, 0x8F8 (r28) # Original instruction

lis r11, sInstance__8Raceinfo@ha
lwz r12, sInstance__8Raceinfo@l (r11)
cmpwi r12, 0
beq end

lwz r12, 0x28 (r12)
cmpwi r12, RACESTATE_RACE
bne end

lwz r12, sInstance__10SectionMgr@l (r11)
lwz r12, 0 (r12)
lbz r12, 0x389 (r12)
cmpwi r12, 0
bne end

andi. r7, r3, BUTTONBIT_B_CLASSIC
bne end

ori r3, r3, BUTTONBIT_A_CLASSIC

end:
