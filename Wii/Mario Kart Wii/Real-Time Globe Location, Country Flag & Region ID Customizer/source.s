# Game: Mario Kart Wii
# Code: Real-Time Globe Location, Country Flag & Region ID Customizer
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Show country flag when having default region
# Line by Vega
# NTSC-U 8000AEDC
# PAL 8000AF7C
# NTSC-J 8000AEA0
# NTSC-K 8000B028
# Replace 'li r5, 0' with 'b 0x5C' to jump to part of the
# function that sets country flag, to always set the flag
# even if having the default region


# Never use default region globe latidude
# NTSC-U 8000AF4C
# PAL 8000AFEC
# NTSC-J 8000AF10
# NTSC-K 8000B098
# Replace 'lwz r6, 0xF8 (r3)' with 'b 0x9C' to jump to part
# of the function that sets globe latitude, to always set
# it even if having the default region



# Never use default region globe longitude
# NTSC-U 8000B000
# PAL 8000B0A0
# NTSC-J 8000AFC4
# NTSC-K 8000B14C
# Replace 'lwz r6, 0xF8 (r3)' with 'b 0x9C' to jump to part
# of the function that sets globe longitude, to always set
# it even if having the default region



# Main control code
# NTSC-U 8062AE6C
# PAL 805DA8F8
# NTSC-J 805DA1D4
# NTSC-K 805C8A94

# Skip the code if any dialog is open (Quit or message window)

# Set action to none by default

# Load the needed pointers and addresses

# Make an array with move speed for each zoom type and load it based
# on zoom type

# If either stick X and Y is not neutral, multiply X and Y (Y is done later) with speed and convert to int
# Wrap minimum and maximum globe latitude and longetite, skip movement
# for that direction if it's min/max.
# Add converted int to latitute/longetite to move mii and set the move
# action bit

# Increment/decrement region ID if D-Pad Left/Right is triggered,
# wrap it between valid IDs and store it to the static region ID 
# address and set the region ID change action bit.
# Also store the new region ID to USER packet to update it for other
# players

# Load the zoom button for each controller and change zoom type if
# button is triggered, store new zoom type to EVA and set the zoom 
# type changed action bit

# Increment/decrement a timer if D-Pad Up/Down is held, for 
# changing flag. On 1st frame of hold, change flag, on 18th, change
# again, on 24th, change again and reset timer to 18 to change
# flag every 5 frames if held (only after first 18 frames)
# Store it to the static country flag address and set the flag change
# action bit. Also store the held timer
# Also store the new country flag ID to USER packet to update it for other
# players

# If no action is set, skip the code

# If flag change or region ID change bits are set, play the menu
# navigate sound effect

# If mii's prompted message isn't mine, set it to mine and override 
# r31, so that it replaces the message with my mii instead, and set
# the override player message bit

# Override r21 with 0 and branch to somewhere in the function that
# forces the mii message, to update the mii's position etc (but
# no message will appear, and other hooks will patch out other things) 


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.
   
.if (region == 'e' || region == 'E')
    .set addr_globeLatidude, 0x8042785C
    .set addr_globeLongitude, 0x8042785E
    .set addr_countryFlag, 0x80426858
    .set addr_regionID, 0x804267E7
    .set sInstance__Q25RKNet11USERHandler, 0x809BD958
    .set sInstance__Q25RKNet10Controller, 0x809BD918
    .set sInstance__Q25Input7Manager, 0x809B8F4C
	.set sInstance__Q25Audio10RSARPlayer, 0x809BDC10
.elseif (region == 'p' || region == 'P')
    .set addr_globeLatidude, 0x8042BBDC
    .set addr_globeLongitude, 0x8042BBDE
    .set addr_countryFlag, 0x8042ABD8
    .set addr_regionID, 0x8042AB67
    .set sInstance__Q25RKNet11USERHandler, 0x809C2108
    .set sInstance__Q25RKNet10Controller, 0x809C20D8
    .set sInstance__Q25Input7Manager , 0x809BD70C
	.set sInstance__Q25Audio10RSARPlayer, 0x809C2850
.elseif (region == 'j' || region == 'J' )
    .set addr_globeLatidude, 0x8042B55C
    .set addr_globeLongitude, 0x8042B55E
    .set addr_countryFlag, 0x8042A558
    .set addr_regionID, 0x8042A4E7
    .set sInstance__Q25RKNet11USERHandler, 0x809C1168
    .set sInstance__Q25RKNet10Controller, 0x809C1138
    .set sInstance__Q25Input7Manager , 0x809BC76C
    .set sInstance__Q25Audio10RSARPlayer, 0x809C18B0
.elseif (region == 'k' || region == 'K' )
    .set addr_globeLatidude, 0x80419BFC
    .set addr_globeLongitude, 0x80419BFE
    .set addr_countryFlag, 0x80418BF8
    .set addr_regionID, 0x80418B87
    .set sInstance__Q25RKNet11USERHandler, 0x809B0748
    .set sInstance__Q25RKNet10Controller, 0x809B0718
    .set sInstance__Q25Input7Manager , 0x809ABD4C
	.set sInstance__Q25Audio10RSARPlayer, 0x809B0E90
.else
    .err
.endif


.set ADDR_UPPERHALF, 0x93700000
.set ADDR_ZOOM_TYPE, 0x9370054C
.set ADDR_FLAG_BUTTON_HELD_TIMER, 0x9370054D
.set ADDR_ACTION_BITS, 0x9370054E

.set ACTION_NONE, 0
.set ACTION_MOVE, 1 << 0                    # 1
.set ACTION_FLAG_CHANGE, 1 << 1				# 2
.set ACTION_OVERRIDE_PLAYER_MESSAGE, 1 << 2 # 4
.set ACTION_REGIONID_CHANGE, 1 << 3 		# 8
.set ACTION_ZOOMTYPE_TYPE_CHANGE, 1 << 4    # 0x10

.set ZOOMTYPE_FAR, 0
.set ZOOMTYPE_CLOSE, 1
.set ZOOMTYPE_MEDIUM, 2

.set BUTTONBIT_START_GCN, 1 << 2  # 4
.set BUTTONBIT_Y_Z_GCN, 1 << 8    # 0x100
.set BUTTONBIT_MINUS_C, 1 << 8    # 0x100
.set BUTTONBIT_HOME, 1 << 7       # 0x80
.set BUTTONBIT_DPAD_UP, 1 << 3    # 8
.set BUTTONBIT_DPAD_DOWN, 1 << 4  # 0x10
.set BUTTONBIT_DPAD_LEFT, 1 << 5  # 0x20
.set BUTTONBIT_DPAD_RIGHT, 1 << 6 # 0x40

.set CONTROLLER_GAMECUBE, 3

.set REGIONID_JAPAN, 0
.set REGIONID_KOREA, 5

.set GLOBE_LATIDUDE_MIN_FULL, 0xFFFFC001
.set GLOBE_LATIDUDE_MIN_UPHALF, 0xC001
.set GLOBE_LATIDUDE_MAX_UPHALF, 0x3FFF

.set SOUND_MENU_NAVIGATE, 7

.set BUTTONHOLD_DELAY_TIMER, 18
.set BUTTONHOLD_DELAY_TIMER_AFTER_RESET, 23

.set STICK_X_Y_NEUTRAL, 0x0707


lwz r3, 0x358 (r30)
lbz r3, 0x140 (r3)
cmpwi r3, 0
bne end

mflr r0
stw r0, 0x1C (sp)

lis r21, ADDR_UPPERHALF@h

li r7, ACTION_NONE
stb r7, ADDR_ACTION_BITS@l (r21)

lis r11, addr_globeLatidude@ha
lbz r3, ADDR_ZOOM_TYPE@l (r21)
lha r4, addr_globeLatidude@l (r11)
lha r5, addr_globeLongitude@l (r11)
lwz r6, sInstance__Q25RKNet11USERHandler@l (r27)
lwz r10, sInstance__Q25Input7Manager@l (r27)


bl speeds

.float 400 # Far zoom speed
.float 50  # Close zoom speed
.float 200 # Medium zoom speed

speeds:

mflr r22
mulli r12, r3, 4
lfsx f1, r22, r12

lhz r12, 0x3C (r10)
cmpwi r12, STICK_X_Y_NEUTRAL
beq loadControllerInputs

lfs f0, 0x38 (r10)
fmuls f0, f0, f1
fctiwz f0, f0
stfd f0, 0x10 (sp)
lwz r12, 0x14 (sp)

add r4, r4, r12

cmpwi r4, GLOBE_LATIDUDE_MIN_FULL
bgt isMaxUp

ori r4, r7, GLOBE_LATIDUDE_MIN_UPHALF
b calcLongitudeMove

isMaxUp:
cmpwi r4, GLOBE_LATIDUDE_MAX_UPHALF
blt calcLongitudeMove

li r4, GLOBE_LATIDUDE_MAX_UPHALF

calcLongitudeMove:
lfs f0, 0x34 (r10)
fmuls f0, f0, f1
fctiwz f0, f0
stfd f0, 0x10 (sp)
lwz r12, 0x14 (sp)

add r5, r5, r12

sth r4, addr_globeLatidude@l (r11)
sth r5, addr_globeLongitude@l (r11)
sth r4, 0xBC (r6)
sth r5, 0xBE (r6)

ori r7, r7, ACTION_MOVE

loadControllerInputs:
lwz r12, 0x60 (r10)
lwz r22, 0x94 (r10)

andc r22, r12, r22

andis. r5, r22, (BUTTONBIT_DPAD_LEFT | BUTTONBIT_DPAD_RIGHT)
beq zoomButtonWiimote

lbz r5, addr_regionID@l (r11)

andis. r4, r22, BUTTONBIT_DPAD_RIGHT
beq prevRegion

addi r5, r5, 1
b isValidRegID

prevRegion:
subi r5, r5, 1

isValidRegID:
cmpwi r5, REGIONID_JAPAN
bge isAboveMax

li r5, REGIONID_KOREA

isAboveMax:
cmpwi r5, REGIONID_KOREA
ble storeRegID

li r5, REGIONID_JAPAN

storeRegID:
stb r5, addr_regionID@l (r11)
stb r5, 0xC5 (r6)

ori r7, r7, ACTION_REGIONID_CHANGE

zoomButtonWiimote:
lis r4, (BUTTONBIT_MINUS_C | BUTTONBIT_HOME)

lwz r5, 0xCC (r10)
cmpwi r5, CONTROLLER_GAMECUBE
bne isZoomButtonPressed

lis r4, (BUTTONBIT_START_GCN | BUTTONBIT_Y_Z_GCN)

isZoomButtonPressed:
and. r5, r22, r4
beq calcFlagChange

subi r3, r3, 1

cmpwi r3, ZOOMTYPE_FAR
bge storeZoom

li r3, ZOOMTYPE_MEDIUM

storeZoom:
stb r3, ADDR_ZOOM_TYPE@l (r21)

ori r7, r7, ACTION_ZOOMTYPE_TYPE_CHANGE

calcFlagChange:
li r4, 0

andis. r3, r12, (BUTTONBIT_DPAD_UP | BUTTONBIT_DPAD_DOWN)
beq storeFlagChangeBtnTimer

lbz r3, addr_countryFlag@l (r11)
lbz r4, 0x54D (r21)
addi r4, r4, 1

cmpwi r4, 1
beq isPrevFlag

cmpwi r4, BUTTONHOLD_DELAY_TIMER
beq isPrevFlag

cmpwi r4, BUTTONHOLD_DELAY_TIMER_AFTER_RESET
blt storeFlagChangeBtnTimer

li r4, BUTTONHOLD_DELAY_TIMER

isPrevFlag:
andis. r22, r12, BUTTONBIT_DPAD_UP
beq decFlag

addi r3, r3, 1
b storeFlag

decFlag:
subi r3, r3, 1

storeFlag:
stb r3, addr_countryFlag@l (r11)
stb r3, 0xB8 (r6)

ori r7, r7, ACTION_FLAG_CHANGE

storeFlagChangeBtnTimer:
stb r4, ADDR_FLAG_BUTTON_HELD_TIMER@l (r21)

cmpwi r7, ACTION_NONE
beq end

andi. r0, r7, (ACTION_FLAG_CHANGE | ACTION_REGIONID_CHANGE)
beq isMyPromptedMessage

stwu sp, -0x80 (sp)
stmw r3, 8 (sp)
lis r3, sInstance__Q25Audio10RSARPlayer@ha
lwz r3, sInstance__Q25Audio10RSARPlayer@l (r3)
li r4, SOUND_MENU_NAVIGATE
lwz r12, 0 (r3)
lwz r12, 0x20 (r12)
mtctr r12
bctrl
lmw r3, 8 (sp)
addi sp, sp, 0x80 

isMyPromptedMessage:
lbz r31, 0x2B0C (r29)
lwz r30, sInstance__Q25RKNet10Controller@l (r27)
lbz r30, 0x59 (r30)
cmpw r31, r30
beq storeActionState

stb r30, 0x2B0C (r29)
mr r31, r30

ori r7, r7, ACTION_OVERRIDE_PLAYER_MESSAGE

storeActionState:
stb r7, ADDR_ACTION_BITS@l (r21)

li r21, 0
lwz r12, 0x1C (sp)
addi r12, r12, 0x2A0 
mtlr r12
blr

end:
cmpwi r17, 0 # Original instruction



# Avoid resetting message timer if actions are being performed (so actions don't interfer with message sending afterward) and set zoom type to Close
# NTSC-U 8062B150
# PAL 805DABDC
# NTSC-J 805DA4B8
# NTSC-K 805C8D78

# Prevents message timer from being reset if
# any action is being performed, so it doesn't
# interfer with messages afterward

# Also set zoom type to Close

# Using cr1 for check because condition flags
# must be preserved here


.set ACTION_NONE, 0

.set ZOOMTYPE_CLOSE, 1

.set ADDR_ZOOM_TYPE, 0x9370054C
.set ADDR_ACTION_BITS, 0x9370054E


lis r3, ADDR_ACTION_BITS@h
lbz r4, ADDR_ACTION_BITS@l (r3)
cmpwi cr1, r4, ACTION_NONE
bne cr1, skip

stw r0, 0x2AEC (r29) # Original instruction

li r0, ZOOMTYPE_CLOSE
stb r0, ADDR_ZOOM_TYPE@l (r3)

skip:


# Avoid myself from sending messages if actions are being performed (since message player ID is forced to be me, 
# if others send messages while I'm performing actions, my mii will send a message after I stop the action)
# NTSC-U 8062B4AC
# PAL 805DAF38
# NTSC-J 805DA814
# NTSC-K 805C90D4

# Prevents me from sending messages if performing actions,
# to avoid sending messages after performing action, because
# of message player override


.set ACTION_NONE, 0

.set ADDR_ACTION_BITS, 0x9370054E


lis r25, ADDR_ACTION_BITS@h
lbz r25, ADDR_ACTION_BITS@l (r25)
cmpwi r25, ACTION_NONE
bnelr

stwu sp, -0x30(sp) # Original instruction


# Change country name text pane color (which is also Friend Code) to region ID color in Friend Rooms and reset it to original outside of Friend Rooms
# NTSC-U 805CE918
# PAL 805E46F4
# NTSC-J 805E3FD0
# NTSC-K 805D2890

# Get the friend/country name code pane and save the original color to EVA
# if it'snot saved

# If in a friend room, set the FC/country name pane color to the region ID color,
# else set it to the saved original one

# Also reset button held timer and actions if not in a friend room


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'E' || region == 'e') 
    .set GetPaneByName__10BaseLayoutCFPCc, 0x805D1C7C
    .set addr_user_id_paneString, 0x8088FADC
    .set addr_lineColors, 0x808A44D4
    .set addr_regionID, 0x804267E7
    .set sInstance__Q25RKNet10Controller, 0x809BD918
.elseif (region == 'P' || region == 'p') 
    .set GetPaneByName__10BaseLayoutCFPCc, 0x805E8368
    .set addr_user_id_paneString, 0x808953D4
    .set addr_lineColors, 0x808A9DFC
    .set addr_regionID, 0x8042AB67
    .set sInstance__Q25RKNet10Controller, 0x809C20D8
.elseif (region == 'J' || region == 'j') 
    .set GetPaneByName__10BaseLayoutCFPCc, 0x805E7C44
    .set addr_user_id_paneString, 0x80894A24
    .set addr_lineColors, 0x808A8F5C  
    .set addr_regionID, 0x8042A4E7
    .set sInstance__Q25RKNet10Controller, 0x809C1138
.elseif (region == 'K' || region == 'k') 
    .set GetPaneByName__10BaseLayoutCFPCc, 0x805D6504
    .set addr_user_id_paneString, 0x808837E4
    .set addr_lineColors, 0x8089825C
    .set addr_regionID, 0x80418B87
    .set sInstance__Q25RKNet10Controller, 0x809B0718
.else
    .err
.endif

.set REGIONID_TAIWAN, 4

.set ACTION_NONE, 0

.set WIFIMENU_OWN_FRIEND_ROOM, 5
.set WIFIMENU_OTHER_FRIEND_ROOM, 6

.set ADDR_UPPERHALF, 0x93700000
.set ADDR_FC_COUNTRY_NAME_PANE_RGB1, 0x93700544
.set ADDR_FC_COUNTRY_NAME_PANE_RGB2, 0x93700548
.set ADDR_FLAG_BUTTON_HELD_TIMER, 0x9370054D
.set ADDR_ACTION_BITS, 0x9370054E


mr r29, r3

addi r3, r31, 0x270
lis r4, addr_user_id_paneString@h
ori r4, r4, addr_user_id_paneString@l
lis r12, GetPaneByName__10BaseLayoutCFPCc@h
ori r12, r12, GetPaneByName__10BaseLayoutCFPCc@l
mtctr r12
bctrl

lwz r3, 0x28 (r3)

lis r28, ADDR_UPPERHALF@h

lwz r5, ADDR_FC_COUNTRY_NAME_PANE_RGB1@l (r28)
cmpwi r5, 0
bne isFRoom

lwz r5, 0x18 (r3)
stw r5, ADDR_FC_COUNTRY_NAME_PANE_RGB1@l (r28)
lwz r5, 0x1C (r3)
stw r5, ADDR_FC_COUNTRY_NAME_PANE_RGB2@l (r28)

isFRoom:
lis r5, sInstance__Q25RKNet10Controller@ha
lwz r12, sInstance__Q25RKNet10Controller@l (r5)
lwz r12, 0xE8 (r12)
cmpwi r12, WIFIMENU_OWN_FRIEND_ROOM
beq setPaneColor

cmpwi r12, WIFIMENU_OTHER_FRIEND_ROOM
beq setPaneColor

lwz r5, ADDR_FC_COUNTRY_NAME_PANE_RGB1@l (r28)
stw r5, 0x18 (r3)
lwz r5, ADDR_FC_COUNTRY_NAME_PANE_RGB2@l (r28)
stw r5, 0x1C (r3)

li r5, 0
sth r5, ADDR_FLAG_BUTTON_HELD_TIMER@l (r28)
b end

setPaneColor:
lis r5, addr_regionID@h
lbz r5, addr_regionID@l (r5)
lis r4, addr_lineColors@h
ori r4, r4, addr_lineColors@l

cmpwi cr1, r5, REGIONID_TAIWAN
bne cr1, isPink

addi r4, r4, 8

isPink:
ble cr1, storePaneColor

subi r4, r4, 4

storePaneColor:
mulli r5, r5, 4
add r4, r4, r5
lbz r5, 0 (r4)
stb r5, 0x19 (r3)
lbz r5, 1 (r4)
stb r5, 0x1B (r3)
lbz r5, 2 (r4)
stb r5, 0x1D (r3)

end:
lwz r0, 0x33C (r29) # Original instruction
mr r3, r29



# Avoid hiding mii, mii name and flag if specific actions are being performed
# NTSC-U 805CFEE8
# PAL 805E5CC4
# NTSC-J 805E55A0
# NTSC-K 805D3E60

# Avoids hiding mii if specific actions are performed

# If flag change action is being performed, jump to
# part of the function that hides flag but not miis,
# flag must be hidden in order for it to update
# (Another hook makes it appear after a frame)

# If any other action are being performed, jump to
# part of the function past mii and flag hiding


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'k' || region == 'K' )
        .set ORIGINAL_UPPERHALF, 0x809B
.else
        .set ORIGINAL_UPPERHALF, 0x809C
.endif

.set ADDR_ACTION_BITS, 0x9370054E

.set ACTION_NONE, 0
.set ACTION_FLAG_CHANGE, 1 >> 1 # 2


mflr r11
mr r22, r3

lis r27, ADDR_ACTION_BITS@h
lbz r12, ADDR_ACTION_BITS@l (r27)

andi. r0, r12, ACTION_FLAG_CHANGE
bne jump

cmpwi r12, ACTION_NONE
beq end

addi r11, r11, 0x18

jump:
lis r27, ORIGINAL_UPPERHALF

addi r11, r11, 0x88
mtlr r11
blr

end:
lwz r0, 0x38 (r3) # Original instruction



# Set globe zoom type and prevent earth from spinning if any action is being performed
# NTSC-U 805CFFC0
# PAL 805E5D9C
# NTSC-J 805E5678
# NTSC-K 805D3F38

# Stores r4 (r2) to globe spinning value to prevent it
# from spinning (it is checked in the function it calls
# later in the code) when performing actions, and override
# the zoom type with the saved one to update it


.set ACTION_NONE, 0

.set ADDR_ZOOM_TYPE, 0x9370054C
.set ADDR_ACTION_BITS, 0x9370054E


stw r0, 0x14 (sp) # Original instruction

lis r5, ADDR_ACTION_BITS@h
lbz r0, ADDR_ACTION_BITS@l (r5)
cmpwi r0, ACTION_NONE
beq end

stb r4, 0x3C (r3)

lbz r4, ADDR_ZOOM_TYPE@l (r5)
addi r4, r4, 1

end:



# Change mii state, force mii visible, hide prompted message and avoid mii reset in specific action states
# NTSC-U 805CFFDC
# PAL 805E5DB8
# NTSC-J 805E5694
# NTSC-K 805D3F54

# Load mii state in r30 (message send as default) and replace it with Worldwide
# opponent reveal if performing actions, to show country name

# If action is flag change, override player message, region ID change or
# zoom type change, force mii to be visible by setting a bool and replace
# some other mii related value

# If mii state is less than message send, some action state is set,
# jump over some code that hides the mii, except if action is
# override player message, else it doesn't update the mii and name
# shown


.set ACTION_NONE, 0
.set ACTION_FLAG_CHANGE, 1 << 1				# 2
.set ACTION_OVERRIDE_PLAYER_MESSAGE, 1 << 2 # 4
.set ACTION_REGIONID_CHANGE, 1 << 3 		# 8
.set ACTION_ZOOMTYPE_TYPE_CHANGE, 1 << 4        # 0x10

.set MIISTATE_WORLDWIDE_OPPONENT_REVEAL, 2
.set MIISTATE_MESSAGE_SEND, 0xA

.set ADDR_ACTION_BITS, 0x9370054E


li r30, MIISTATE_MESSAGE_SEND

lis r5, ADDR_ACTION_BITS@h
lbz r12, ADDR_ACTION_BITS@l (r5)
cmpwi r12, ACTION_NONE
beq end

li r30, MIISTATE_WORLDWIDE_OPPONENT_REVEAL

andi. r0, r12, (ACTION_FLAG_CHANGE | ACTION_OVERRIDE_PLAYER_MESSAGE | ACTION_REGIONID_CHANGE | ACTION_ZOOMTYPE_TYPE_CHANGE)
bne forceMiiVisible

lwz r0, 0x33C (r28)
cmpwi r0, MIISTATE_MESSAGE_SEND
blt jump

forceMiiVisible:
li r4, 1
lwz r11, 0x14 (r3)
stb r4, 0xF9 (r11)

li r4, 3
stw r4, 0x38 (r22)

isOverridePlayer:
andi. r12, r12, ACTION_OVERRIDE_PLAYER_MESSAGE
bne end

jump:
mflr r11
addi r11, r11, 0x10
mtlr r11
blr

end: 
addi r4, r28, 0x340 # Original instruction



# Replace mii state store register (Not a hook)
# NTSC-U 805CFFE8
# PAL 805E5DC4
# NTSC-J 805E56A0
# NTSC-K 805D3F60
# Replace 'stw r0, 0x33C (r28)' with 'stw r30, 0x33C(r28)'. It cannot be r0 because of how the previous hook is designed and how a function skip happens



# Instantly update mii name, flag and country name if actions are being performed
# NTSC-U 805CEB58
# PAL 805E4934
# NTSC-J 805E4210
# NTSC-K 805D2AD0

# Instantly makes mii name, flag and country name
# appear and update if actions are being performed


.set ACTION_NONE, 0

.set ADDR_ACTION_BITS, 0x9370054E


lwz r0, 0x38 (r3) # Original instruction

lis r3, ADDR_ACTION_BITS@h
lbz r3, ADDR_ACTION_BITS@l (r3)
cmpwi r3, ACTION_NONE
beq end

li r0, 0

end:


# Set globe zoom timer if actions are being performed (Instant zoom type change zoom and avoid slippery mii movement)
# NTSC-U 80749C88
# PAL 8074F1C8
# NTSC-J 8074E834
# NTSC-K 8073D588


# Set globe zoom timer to specific one
# if actions are being performed, for 
# zoom to instantly change and to make
# mii movement instant 
# (Without it, due to how the zoom works,
# the movement looks "slippery")

# Can't set zoom timer to maximum due to
# other side effects, must be 4 frames
# below maximum


.set ACTION_NONE, 0

.set ZOOM_TIMER_MAX, 90

.set FORCED_ZOOM_TIMER, 90 - 4

.set ADDR_ACTION_BITS, 0x9370054E


lis r31, ADDR_ACTION_BITS@h
lbz r31, ADDR_ACTION_BITS@l (r31)
cmpwi r31, ACTION_NONE
beq end

li r31, FORCED_ZOOM_TIMER
stw r31, 0xD4 (r29)
stw r31, 0x8C (r29)

end:
lwz r31, 0x8C (sp) # Original instruction