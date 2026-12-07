# Game: Mario Kart Wii
# Code: Slow Motion Toggle + Frame Advance
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8054EE2C
# PAL 80554E4C
# NTSC-J 805547CC
# NTSC-K 80542EA4

# Makes two arrays for buttons for each controller,
# first array is for button to be held to toggle code
# and also button to change mode
# Second array is button to press when button from first
# array is held, to toggle code, and also button to enter 
# frame advance mode (and frame advance)

# Hold toggle button and press frame advance button to toggle
# code on/off. Store toggle bool to padding byte, and set slowmo
# timer to zero (also stored in padding byte) 

# When pressing frame advance button, set mode to frame advance
# (Also set when toggling on)

# When pressing mode change button, increment mode by 1 and clamp it
# between 2x slowmo and 15x slowmo. Set "is paused" bool to true to
# pause the game at that frame, if in slowmo 15x mode, increment a
# timer in padding. If in 2x slowmo, and the timer with 1 and move to
# r3 (is paused bool) to pause the game every other frame, otherwise,
# set the bool to true if the timer is 0, and false otherwise


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__Q25Input7Manager, 0x809B8F4C
.elseif (region == 'p' || region == 'P')
      .set sInstance__Q25Input7Manager , 0x809BD70C
.elseif (region == 'j' || region == 'J' )
        .set sInstance__Q25Input7Manager, 0x809BC76C
.elseif (region == 'k' || region == 'K' )
        .set sInstance__Q25Input7Manager, 0x809ABD4C
.else
    .err
.endif

.set BUTTONBIT_A_WII_WHEEL, 1 << 11       # 0x800
.set BUTTONBIT_MINUS_WII_WHEEL, 1 << 12   # 0x1000
.set BUTTONBIT_C_NUNCHUK, 1 << 14         # 0x4000
.set BUTTONBIT_DPAD_DOWN_NUNCHUK, 1 << 2  # 4
.set BUTTONBIT_X_CLASSIC, 1 << 3          # 8
.set BUTTONBIT_ZR_CLASSIC, 1 << 2         # 4
.set BUTTONBIT_Z_GCN, 1 << 4              # 0x10
.set BUTTONBIT_Y_GCN, 1 << 11             # 0x800

.set MODE_FRAME_ADVANCE, 0
.set MODE_SLOWMO_2X, 1
.set MODE_SLOWMO_15X, 2
.set MODE_MAX, 3

.set SLOWMO_15X_DELAY, 30


mr r4, r3

lbz r3, 0x38B (r3) # Original instruction
cmpwi r3, 0
bne end

lbz r0, 4 (r4)
lis r12, sInstance__Q25Input7Manager@ha
lwz r12, sInstance__Q25Input7Manager@l (r12)

bl buttons

.hword BUTTONBIT_A_WII_WHEEL
.hword BUTTONBIT_C_NUNCHUK
.hword BUTTONBIT_X_CLASSIC
.hword BUTTONBIT_Z_GCN

.hword BUTTONBIT_MINUS_WII_WHEEL
.hword BUTTONBIT_DPAD_DOWN_NUNCHUK
.hword BUTTONBIT_ZR_CLASSIC
.hword BUTTONBIT_Y_GCN

buttons:
mflr r5

lwz r6, 0xCC (r12)
mulli r6, r6, 2
lhzx r7, r5, r6

addi r5, r5, 8
lhzx r5, r5, r6

lwz r11, 0x60 (r12)
lwz r12, 0x94 (r12)
andc r10, r11, r12
and. r8, r11, r7
beq isEnabled

and. r8, r10, r5
beq isEnabled

xori r0, r0, 1
stb r0, 4 (r4)
li r12, 0
stb r12, 6 (r4)

isEnabled:
andi. r0, r0, 1
beq end

and. r3, r10, r5
beq loadMode

li r3, MODE_FRAME_ADVANCE
stb r3, 5 (r4)
b end

loadMode:
lbz r5, 5 (r4)
and. r3, r10, r7
beq checkMode

addi r5, r5, 1
cmpwi r5, MODE_MAX
blt storeMode

li r5, MODE_SLOWMO_2X

storeMode:
stb r5, 5 (r4)

checkMode:
li r3, 1
cmpwi r5, MODE_FRAME_ADVANCE
beq end

calcTimer:
lbz r6, 6 (r4)
addi r6, r6, 1
cmpwi r6, SLOWMO_15X_DELAY
blt storeTimer

li r6, 0

storeTimer:
stb r6, 6 (r4)

andi. r3, r6, 1
cmpwi r5, MODE_SLOWMO_2X
beq end

cntlzw r3, r6
srwi r3, r3, 5
xori r3, r3, 1

end:
