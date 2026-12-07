# Game: Mario Kart Wii
# Code: Real-Time VR/BR Customizer in WFC Mode Select 
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8060C6F4
# PAL 8063DB14
# NTSC-J 8063D180
# NTSC-K 8062BE2C

# Skip the code if not in WFC mode select screen

# Skip the code if the current pane is not the VS/Battle ones
# (by checking if a part of the pane's string has "24", only
# those panes has "w124" on the name)

# Load the savegame pointer (replicate how theg ame loads it)

# Load VR or BR BMG ID and adjust savegame pointer to BR based
# on what menu option is selected

# If D-Pad Left/Right is held, increment a timer in a padding byte,
#  on first frame of timer, check if Minus/C/X/Z/ZR is held, if it 
# is, set increment number to 100, else use 1, then check if D-Pad 
# Right is pressed, it is is, decrement current VR/BR with increment
# number, else increment.
# If holding the button, after 17 frames, inc/dec VR/BR every frame

# If VR is below 1 and above 9999, skip setting VR
# Store new VR/BR to savegame and update VR/BR string text with new
# VR/BR value, and then play the sound effect


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'E' || region == 'e') 
    .set sInstance__Q25Audio10RSARPlayer, 0x809BDC10
    .set sInstance__Q25Input7Manager, 0x809B8F4C
    .set sInstance__Q25RKSYS3Mgr, 0x809B8F88
    .set SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info, 0x8060C89C
    .set addr_goString, 0x8089225D
.elseif (region == 'P' || region == 'p') 
    .set sInstance__Q25Audio10RSARPlayer, 0x809C2850
    .set sInstance__Q25Input7Manager , 0x809BD70C
    .set sInstance__Q25RKSYS3Mgr, 0x809BD748
    .set SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info , 0x8063DCBC
    .set addr_goString, 0x80899AED
.elseif (region == 'J' || region == 'j') 
    .set sInstance__Q25Input7Manager , 0x809BC76C
    .set sInstance__Q25Audio10RSARPlayer, 0x809C18B0
    .set sInstance__Q25RKSYS3Mgr, 0x809BC7A8
    .set SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info , 0x8063D328
    .set addr_goString, 0x80898C4D
.elseif (region == 'K' || region == 'k') 
    .set sInstance__Q25Input7Manager , 0x809ABD4C
    .set sInstance__Q25Audio10RSARPlayer, 0x809B0E90
    .set sInstance__Q25RKSYS3Mgr, 0x809ABD88
    .set SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info , 0x8062BFD4
    .set addr_goString, 0x80887F25
.else
.err
.endif

.set BUTTONBIT_UPPERHALF_DPAD_LEFT, 1 << 5 			# 0x20
.set BUTTONBIT_UPPERHALF_DPAD_RIGHT, 1 << 6 			# 0x40
.set BUTTONBIT_UPPERHALF_MULTI_MINUS_C_X_Z_ZR, 1 << 8 # 0x100

.set PAGE_WFC_SELECT, 0x8C

.set BMG_VR, 0x106A
.set BMG_BR, 0x106B

.set SOUND_SHEET_LEFT, 0x14
.set SOUND_SHEET_RIGHT, 0x15

.set MIN_VR, 1
.set MAX_VR, 9999

.set STRING_24, 0x3234

.set BUTTONHOLD_DELAY_TIMER, 18

.set VR_CHANGE_BY_1, 1
.set VR_CHANGE_BY_100, 100


stwu sp, -0x80 (sp)
stmw r3, 8 (sp)

lis r27, sInstance__Q25Audio10RSARPlayer@ha
lwz r12, sInstance__Q25Audio10RSARPlayer@l (r27)
lwz r12, 4 (r12)
cmpwi r12, PAGE_WFC_SELECT
bne end

lhz r12, 0xD9 (r3)
cmpwi r12, STRING_24
bne end

lwz r6, sInstance__Q25RKSYS3Mgr@l (r27)
lha r0, 0x36 (r6)
lis r5, 1
clrlwi r4, r0, 24
addi r0, r5, -0x6C10
mullw r0, r0, r4
add r4, r6, r0
addi r4, r4, 0x38
addis r6, r4, 1

lwz r4, 0x98 (r3)
lbz r4, 0x35 (r4)
cmpwi r4, 0
beq end

li r5, BMG_VR

cmpwi r30, 1
beq isRateChange

li r5, BMG_BR
addi r6, r6, 8

isRateChange:
lhz r7, -0x6FE8 (r6)
li r28, 0
lwz r12, sInstance__Q25Input7Manager@l (r27)
lwz r10, 0x60 (r12)
andis. r11, r10, (BUTTONBIT_UPPERHALF_DPAD_LEFT | BUTTONBIT_UPPERHALF_DPAD_RIGHT)
beq storeRateChangeBtnTimer

lbz r28, 4 (r31)
addi r28, r28, 1
cmpwi r28, 1
beq incDecDefault

cmpwi r28, BUTTONHOLD_DELAY_TIMER
blt storeRateChangeBtnTimer

incDecDefault:
li r4, VR_CHANGE_BY_1

andis. r11, r10, BUTTONBIT_UPPERHALF_MULTI_MINUS_C_X_Z_ZR
beq isRateDec

li r4, VR_CHANGE_BY_100

isRateDec:
andis. r11, r10, BUTTONBIT_UPPERHALF_DPAD_RIGHT
beq decRate

add r7, r7, r4
li r29, SOUND_SHEET_RIGHT
b isMinRate

decRate:
sub r7, r7, r4
li r29, SOUND_SHEET_LEFT

isMinRate:
cmpwi r7, MIN_VR
blt end

cmpwi r7, MAX_VR
bgt end

sth r7, -0x6FE8 (r6)
stw r7, 0x10 (sp)
addi r6, sp, 0x10

lis r4, addr_goString@h
ori r4, r4, addr_goString@l
lis r12, SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info@h
ori r12, r12, SetTextBoxMessage__15LayoutUIControlFPCcUiPCQ24Text4Info@l
mtctr r12
bctrl

lwz r3, sInstance__Q25Audio10RSARPlayer@l (r27)
mr r4, r29
lwz r12, 0 (r3)
lwz r12, 0x20 (r12)
mtctr r12
bctrl

storeRateChangeBtnTimer:
stb r28, 4 (r31)

end:
lmw r3, 8 (sp)
addi sp, sp, 0x80

lwz r12, 0 (r3) # Original instruction 