# Game: Mario Kart Wii
# Code: Online Pause Menu (Quit Online Races/Battles)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# Allow pausing online
# NTSC-U 80834D3C
# PAL 808567CC
# NTSC-J 80855E38
# NTSC-K 80844B8C
# Replace 'li r3, 1' with 'li r3, 0' to allow pausing online,
# replacing the "is pause disabled" bool with false for online



# Create VS pause menu and quit confirmation screen for every online section (Branch to hook) 
# NTSC-U 805FDE88 805FDEDC 805FDF30 805FDFB4 805FE038 805FE098 805FE0F8 805FE164 805FE1D0 805FE23C 805FE2A8 805FE314 805FE380 805FE3EC 805FE458
# PAL 8062ED3C 8062ED90 8062EDE4 8062EE68 8062EEEC 8062EF4C 8062EFAC 8062F018 8062F084 8062F0F0 8062F15C 8062F1C8 8062F234 8062F2A0 8062F30C
# NTSC-J 8062E488 8062E4DC 8062E530 8062E5B4 8062E638 8062E698 8062E6F8 8062E764 8062E7D0 8062E83C 8062E8A8 8062E914 8062E980 8062E9EC 8062EA58
# NTSC-K 8061D134 8061D188 8061D1DC 8061D260 8061D2E4 8061D344 8061D3A4 8061D410 8061D47C 8061D4E8 8061D554 8061D5C0 8061D62C 8061D698 8061D704
# Branches all online sections to the hook below, to create it for every section



# Create VS pause menu and Quit confirmation screen pages for every online section
# All other modes (2P VS, 1-2P Battle, 1-2P Live View etc etc) will jump to here with branch 
# (15 first lines of the Gecko code branch to this address)
# NTSC-U 805FDE10
# PAL 8062ECC4
# NTSC-J 8062E410
# NTSC-K 8061D0BC

# Creates the VS pause menu and quit confirmation pages
# for every online race and battle section


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
    .set CreateAndInitPage__7SectionF6PageId, 0x805F1E54
.elseif (region == 'p' || region == 'P')
    .set CreateAndInitPage__7SectionF6PageId, 0x80622D08
.elseif (region == 'j' || region == 'J' )
    .set CreateAndInitPage__7SectionF6PageId, 0x80622454
.elseif (region == 'k' || region == 'K' )
    .set CreateAndInitPage__7SectionF6PageId, 0x80611100
.else
    .err
.endif

.set PAGE_VS_RACE_PAUSE_MENU, 0x18
.set PAGE_QUIT_CONFIRMATION, 0x2C

mr r3, r31
li r4, PAGE_VS_RACE_PAUSE_MENU
lis r12, CreateAndInitPage__7SectionF6PageId@h
ori r12, r12, CreateAndInitPage__7SectionF6PageId@l
mtctr r12
bctrl

mr r3, r31
li r4, PAGE_QUIT_CONFIRMATION
lis r12, CreateAndInitPage__7SectionF6PageId@h
ori r12, r12, CreateAndInitPage__7SectionF6PageId@l
mtctr r12
bctrl

mr r3, r31 # Original instruction



# Replace invalid pause ID with VS pause ID for correct pause menu and avoid returning due to invalid ID 
# Covers all modes in one 
# NTSC-U 80834F54
# PAL 808569E4
# NTSC-J 80856050
# NTSC-K 80844DA4

# Replaces invalid pause page ID with 
# VS pause menu page ID for online


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
.else
    .err
.endif

.set PAGE_VS_RACE_PAUSE_MENU, 0x18

.set GAMEMODE_PRIVATE_VS, 7
.set GAMEMODE_PUBLIC_VS, 8
.set GAMEMODE_PUBLIC_BATTLE, 9
.set GAMEMODE_PRIVATE_BATTLE, 0xA

lis r12, sInstance__8Racedata@ha
lwz r12, sInstance__8Racedata@l (r12)
lwz r12, 0xB70 (r12)
cmpwi r12, GAMEMODE_PRIVATE_VS
blt end

cmpwi r12, GAMEMODE_PRIVATE_BATTLE
bgt end

li r3, PAGE_VS_RACE_PAUSE_MENU

end:
cmpwi r3, -1 # Original instruction



# Avoid closing connection when clicking "Quit" (Both quits from before and after Quit Confirmation)
# NTSC-U 80838820
# PAL 8085A2B0
# NTSC-J 8085991C
# NTSC-K 80848670

# When you click Quit, the game calls a function to close the connection
# causing you to disconnect and having to reconnect.

# So if you click Quit, you'd go to Quit Confirmation but you were already
# disconnected, so this has to be avoided.

# This hook makes it so the "Quit" button skips the disconnection. 
# It also skips it when clicking "Quit" on Quit Confirmation so you 
# don't disconnect and are forced to reconnect


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
    	.set sInstance__Q25RKNet10Controller, 0x809BD918
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
    	.set sInstance__Q25RKNet10Controller, 0x809C20D8
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
		.set sInstance__Q25RKNet10Controller, 0x809C1138
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
    	.set sInstance__Q25RKNet10Controller, 0x809B0718
.else
    .err
.endif

.set GAMEMODE_PRIVATE_VS, 7
.set GAMEMODE_PUBLIC_VS, 8
.set GAMEMODE_PUBLIC_BATTLE, 9
.set GAMEMODE_PRIVATE_BATTLE, 0xA

lis r31, sInstance__8Racedata@ha
lwz r31, sInstance__8Racedata@l (r31)
lwz r31, 0xB70 (r31)
cmpwi r31, GAMEMODE_PRIVATE_VS
blt end

cmpwi r31, GAMEMODE_PRIVATE_BATTLE
bgt end

lis r31, sInstance__Q25RKNet10Controller@ha
lwz r31, sInstance__Q25RKNet10Controller@l (r31)

li r0, 0
stb r0, 0x38E (r3)
stb r0, 0x2755 (r31)

end:
lwz r31, 0xB8 (r3) # Original instruction



# Redirect going back to main menu from online pause to online menu and force disconnecting from match
# NTSC-U 808389CC
# PAL 8085A45C
# NTSC-J 80859AC8
# NTSC-K 8084881C

# Redirect pause quit from main menu to online menu
# if playing online. Skips code if not playing online
# Loads the 2P online menu if in 2P mode (2 local players)

# Also force disconnecting from match


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
    .set ResetRH1andROOM__Q25RKNet10ControllerFv, 0x80652410
    .set sInstance__Q25RKNet10Controller, 0x809BD918
	.set sInstance__10SectionMgr, 0x809BD508
.elseif (region == 'p' || region == 'P')
    .set ResetRH1andROOM__Q25RKNet10ControllerFv, 0x80656898
    .set sInstance__Q25RKNet10Controller, 0x809C20D8
	.set sInstance__10SectionMgr, 0x809C1E38
.elseif (region == 'j' || region == 'J' )
    .set ResetRH1andROOM__Q25RKNet10ControllerFv, 0x80655F04
    .set sInstance__Q25RKNet10Controller, 0x809C1138
	.set sInstance__10SectionMgr, 0x809C0E98
.elseif (region == 'k' || region == 'K' )
    .set ResetRH1andROOM__Q25RKNet10ControllerFv, 0x80644BB0
    .set sInstance__Q25RKNet10Controller, 0x809B0718
	.set sInstance__10SectionMgr, 0x809B0478
.else
    .err
.endif

.set SECTION_MAIN_MENU_FROM_MENU, 0x41
.set SECTION_P1_WIFI, 0x55
.set SECTION_P2_WIFI, 0x5B


li r4, SECTION_MAIN_MENU_FROM_MENU # Original instruction

lis r5, sInstance__Q25RKNet10Controller@ha
lwz r5, sInstance__Q25RKNet10Controller@l (r5)
lwz r0, 0x28 (r5)
cmpwi r0, 0
beq end

mr r3, r5
lis r12, ResetRH1andROOM__Q25RKNet10ControllerFv@h
ori r12, r12, ResetRH1andROOM__Q25RKNet10ControllerFv@l
mtctr r12
bctrl

mr r3, r28
lwz r12, 0 (r28)

li r4, SECTION_P1_WIFI

lis r5, sInstance__10SectionMgr@ha
lwz r5, sInstance__10SectionMgr@l (r5)
lwz r5, 0x98 (r5)
lwz r5, 0x124 (r5)
cmpwi r5, 2
bne end

li r4, SECTION_P2_WIFI

end:



# Close Pause Menu on Result Screen
# NTSC-U 80838428
# PAL 80859EB8
# NTSC-J 80859524
# NTSC-K 80848278

# Forces clousing the pause menu when going to
# the result screen after the race ends, if
# playing online


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
		.set sInstance__8Raceinfo, 0x809B8F70
		.set RequestUnpause__12RacePauseMgrFv, 0x80838608
.elseif (region == 'p' || region == 'P')
		.set sInstance__8Raceinfo, 0x809BD730
        .set sInstance__8Racedata, 0x809BD728
		.set RequestUnpause__12RacePauseMgrFv, 0x80860100
.elseif (region == 'j' || region == 'J')
		.set sInstance__8Raceinfo, 0x809BC790
        .set sInstance__8Racedata, 0x809BC788
		.set RequestUnpause__12RacePauseMgrFv, 0x8085F76C
.elseif (region == 'k' || region == 'K')
		.set sInstance__8Raceinfo, 0x809ABD70
        .set sInstance__8Racedata, 0x809ABD68
		.set RequestUnpause__12RacePauseMgrFv, 0x8084E4C0
.else
    .err
.endif

.set GAMEMODE_PRIVATE_VS, 7
.set GAMEMODE_PUBLIC_VS, 8
.set GAMEMODE_PUBLIC_BATTLE, 9
.set GAMEMODE_PRIVATE_BATTLE, 0xA

.set RACESTATE_RACE, 2

lis r3, sInstance__8Racedata@ha
lwz r12, sInstance__8Racedata@l (r3)
lwz r12, 0xB70 (r12)
cmpwi r12, GAMEMODE_PRIVATE_VS
blt end

cmpwi r12, GAMEMODE_PRIVATE_BATTLE
bgt end

lwz r12, sInstance__8Raceinfo@l (r3)
lwz r12, 0x28 (r12)
cmpwi r12, RACESTATE_RACE
ble end

mr r3, r31
lis r12, RequestUnpause__12RacePauseMgrFv@h 
ori r12, r12, RequestUnpause__12RacePauseMgrFv@l 
mtctr r12
bctrl

end:
lis r3, sInstance__8Racedata@ha # Original instruction



# Don't allow race inputs in online pause
# NTSC-U 805170EC
# PAL 8051B560
# NTSC-J 8051AEE0
# NTSC-K 80509580

# Prevents doing race inputs on pause menu,
# to avoid controlling the kart, by overring
# the "is paused" bool with false


.set SECTION_P1_WIFI_VS, 0x68
.set SECTION_P2_WIFI_FRIEND_COIN, 0x77


lbz r0, 0x38B (r3) # Original instruction

lwz r12, 0 (r3)
cmpwi r12, SECTION_P1_WIFI_VS
blt end

cmpwi r12, SECTION_P2_WIFI_FRIEND_COIN
bgt end

li r0, 0

end:



# Prevent game stop/freeze/pause in online pause
# NTSC-U 8054EE2C
# PAL 80554E4C
# NTSC-J 805547CC
# NTSC-K 80542EA4

# Prevents the game from freezing/pausing
# when paused online by overriding the
# "is paused" bool with false


.set SECTION_P1_WIFI_VS, 0x68
.set SECTION_P2_WIFI_FRIEND_COIN, 0x77

lwz r12, 0 (r3)

lbz r3, 0x38B (r3) # Original instruction

cmpwi r12, SECTION_P1_WIFI_VS
blt end

cmpwi r12, SECTION_P2_WIFI_FRIEND_COIN
bgt end

li r3, 0

end:



# Prevent sounds and music stop on pause
# NTSC-U 805F15A0
# PAL 80622454
# NTSC-J 80621BA0
# NTSC-K 8061084C

# Prevents sounds and music from
# stopping when pausing in online
# races


.set SECTION_P1_WIFI_VS, 0x68
.set SECTION_P2_WIFI_FRIEND_COIN, 0x77


lwz r3, 0 (r28) # Original instruction
cmpwi r3, SECTION_P1_WIFI_VS
blt end

cmpwi r3, SECTION_P2_WIFI_FRIEND_COIN
bgt end

li r3, 0

end:



# Allow pause open SFX in online pause
# NTSC-U 80837FD0
# PAL 80859A60
# NTSC-J 808590CC
# NTSC-K 80847E20

# When preventing the game from freezing/stopping in pause,
# pause SFX no longer plays, only in Ghost Replay

# Add check for VS pause on Replay Pause check to check for
# both, for sound to play on either pause


.set PAGE_VS_RACE_PAUSE_MENU, 0x18
.set PAGE_GHOST_REPLAY_PAUSE_MENU, 0x1F 


cmpwi r0, PAGE_VS_RACE_PAUSE_MENU
beq skip

cmpwi r0, PAGE_GHOST_REPLAY_PAUSE_MENU # Original instruction

skip:



# Allow pause close SFX in online pause
# NTSC-U 808384D8
# PAL 80859F68
# NTSC-J 808595D4
# NTSC-K 80848328

# Same thing as the hook above, but for close
# SFX


.set PAGE_VS_RACE_PAUSE_MENU, 0x18
.set PAGE_GHOST_REPLAY_PAUSE_MENU, 0x1F 


cmpwi r0, PAGE_VS_RACE_PAUSE_MENU
beq skip

cmpwi r0, PAGE_GHOST_REPLAY_PAUSE_MENU # Original instruction

skip:



# Controller image in online pause (Part 1)
# NTSC-U 8083739C
# PAL 80858E2C
# NTSC-J 80858498
# NTSC-K 808471EC

# Constructs and displays controller image
# in online pauses, by overriding the
# loaded section with GP on controller
# creation function


.set SECTION_GP, 0x1E
.set SECTION_P1_WIFI_VS, 0x68
.set SECTION_P2_WIFI_FRIEND_COIN, 0x77


lwz r3, 0 (r3) # Original instruction
cmpwi r3, SECTION_P1_WIFI_VS
blt end

cmpwi r3, SECTION_P2_WIFI_FRIEND_COIN
bgt end

li r3, SECTION_GP

end:



# Controller image in online pause (Part 2)
# NTSC-U 808375C8
# PAL 80859058
# NTSC-J 808586C4
# NTSC-K 80847418

# Same thing as the hook above

.set SECTION_GP, 0x1E
.set SECTION_P1_WIFI_VS, 0x68
.set SECTION_P2_WIFI_FRIEND_COIN, 0x77


lwz r0, 0 (r3)  # Original instruction
cmpwi r0, SECTION_P1_WIFI_VS
blt end

cmpwi r0, SECTION_P2_WIFI_FRIEND_COIN
bgt end

li r0, SECTION_GP

end:
