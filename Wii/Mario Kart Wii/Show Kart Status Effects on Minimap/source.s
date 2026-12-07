# Game: Mario Kart Wii
# Code: Show Kart Status Effects on Minimap
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Don't hide character icon when someone disconnects or ghost finishes Time Trials (Both versions)
# NTSC-U 807E19EC
# PAL 807EB298
# NTSC-J 807EA904
# NTSC-K 807D9658
# Replace 'bne 0x807E1A14' with 'b 0x807E1A20' to skip hiding character icon
# if someone disconnects or ghost finishes Time Trials.
# Prevents hiding to see them shrink on the minimap



# Force everyone to use local player's minimap code (Fancy version only)
# NTSC-U 807E1CA4
# PAL 807EB550
# NTSC-J 807EABBC
# NTSC-K 807D9910
# Replace 'lwz r0, 0x38 (r3)' with 'li r0, 0' to override the loaded player
# type with local player, to force everyone to use local player's minimap
# code (to calculate searchlight direction for non-locals, for Bullet icon)



# Force non-local players to use their correct minimap code after using local players' (Fancy version only)
# NTSC-U 807E1E34
# PAL 807EB6E0
# NTSC-J 807EAD4C
# NTSC-K 807D9AA0

# Since non-local players use the local players' minimap
# code to calculate the searchlight, it'll also have
# local player elements like the icon being opaque, having
# searchlight visible etc.

# After calculating searchlight code, branch to non-local
# player calculation part to restore transparency, hide
# searchlight etc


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

.set PLAYERTYPE_LOCAL, 0


stfs f0, 0x48 (r3) # Original instruction

lis r5, sInstance__8Racedata@ha
lbz r12, 0x1B4 (r28)
lwz r11, sInstance__8Racedata@l (r5)
mulli r12, r12, 0xF0
add r11, r11, r12

lwz r11, 0x38 (r11)
cmpwi r11, PLAYERTYPE_LOCAL
beq end

isWatchedPlayer:
cmpwi r29, 0
mflr r12
addi r12, r12, 0xA4
mtlr r12
beqlr

end:



# Play character icon damage animation when burning out (Both versions)
# NTSC-U 807E1AE0
# PAL 807EB38C
# NTSC-J 807EA9F8
# NTSC-K 807D974C

# ORRs the damage bit with loaded 
# kart status bits on minimap calc
# function if kart is burn out, to
# play the damage animation


.set KARTSTATUSBIT_8_DAMAGE, 1 << 0  # 1
.set KARTSTATUSBIT_8_UPPERHALF_BURNOUT, 1 << 2 # 4 (Upper bit, full bit is checked as 0x40000)


lwz r0, 8 (r3) # Original instruction

andis. r12, r0, KARTSTATUSBIT_8_UPPERHALF_BURNOUT
beq end

ori r0, r0, KARTSTATUSBIT_8_DAMAGE

end:



# Lower star icon height if character icon is a mii (Fancy version only)
# NTSC-U 807E1904
# PAL 807EB1B0
# NTSC-J 807EA81C
# NTSC-K 807D9570

# Sets a lower star icon height if the character icon
# is a Mii, by hooking at the part of the function that
# sets the Mii icon


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'k' || region == 'K' )
        .set ORIGINAL_UPPERHALF, 0x809B
.else
        .set ORIGINAL_UPPERHALF, 0x809C
.endif

.set STAR_ICON_HEIGHT_MII_UPPERHALF_FLOAT, 0xC020 # 0xC0200000 (-2.5)

lwz r3, 0x1B8 (r30)
lis r4, STAR_ICON_HEIGHT_MII_UPPERHALF_FLOAT
stw r4, 0x614 (r3)

lis r4, ORIGINAL_UPPERHALF



# Kart Status Effects on Minimap (Fancy version)
# NTSC-U 807E2120
# PAL 807EB9CC
# NTSC-J 807EB038
# NTSC-K 807D9D8C

# Skip calculating code if game is paused

# Get new Star and Bullet panes and preserve it in other
# registers to use through the code. If it's nullptr, pane
# doesn't exist, skip the code

# Make an array of floats for min/max kart size (To cap icon
# from being too big or too small) and star icon rotation
# stuff

# Load kart X and Y size, clamp it to min/max size, except if
# kart is shrinking, to allow icon to fully shrink and disappear

# For shocked and squished, do some logic to make it icon grow
# and appear correctly when squished and shocked at the same time

# Set icon color to black if inked, and white if not inked

# If in Bullet, set Bullet icon visible, hide character icon and
# copy searchlight rotation to Bullet icon. Also force the character
# icon to always be normal size (Avoid big Bullet icon in Mega).
# Copy character icon opacity to Bullet icon for transparent Bullet
# for non-local players

# Multiply kart scale with character icon size to change character
# icon size based on kart scale

# Disable outline "black" animation, which prevents colors from
# being applied to it. It'll still be black by default

# Copy the kart's color to the outline color. By default, kart
# color is black, so outline is black. If in Star, outline will
# have the star color

# Set star icon visible if in star, and also set outline
# visible for non-local players. For local player,
# calculate star "fade" for outline transparency, so when
# star fades, the outline transparency changes to fade too,
# not needed for non-local players

# Calculate the star "blue" color for the icon's white flashing
# anim by increasing and decreasing the color and also flip a
# bit to determine if it should increment or decrement.
# Calculate the star icon rotation as well

# If in team mode, make the Star/Bullet shadow outline pane
# visible and set the color to red or blue based on team

# Also set some pane setting value manually to fix alpha issue


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
		.set sInstance__Q24Kart7Manager, 0x809BD110
		.set sInstance__10SectionMgr, 0x809BD508
		.set GetPaneByName__10BaseLayoutCFPCc, 0x805D1C7C
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
		.set sInstance__Q24Kart7Manager, 0x809C18F8
		.set sInstance__10SectionMgr, 0x809C1E38
		.set GetPaneByName__10BaseLayoutCFPCc, 0x805E8368
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
		.set sInstance__Q24Kart7Manager, 0x809C0958
		.set sInstance__10SectionMgr, 0x809C0E98
		.set GetPaneByName__10BaseLayoutCFPCc, 0x805E7C44
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
        .set sInstance__Q24Kart7Manager, 0x809AFF38
		.set sInstance__10SectionMgr, 0x809B0478
		.set GetPaneByName__10BaseLayoutCFPCc, 0x805D6504
.else
        .err
.endif

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15     # 0x8000 (Upper bit, full bit is checked as 0x80000000)
.set KARTSTATUSBIT_C_UPPERHALF_BULLET, 1 << 11   # 0x800 (Upper bit, full bit is checked as 0x8000000)
.set KARTSTATUSBIT_C_UPPERHALF_SQUISHED, 1 << 0  # 1 (Upper bit, full bit is checked as 0x10000) 
.set KARTSTATUSBIT_C_UPPERHALF_SHRINK, 1 << 2    # 4 (Upper bit, full bit is checked as 0x40000)
.set KARTSTATUSBIT_C_UPPERHALF_SHRUNK, 1 << 3    # 8 (Upper bit, full bit is checked as 0x80000)
.set KARTSTATUSBIT_C_UPPERHALF_INKED, 1 << 12    # 0x1000 (Upper bit, full bit is checked as 0x10000000)

.set RGBCOLOR_WHITE, 0xFFFFFFFF
.set RGBCOLOR_BLACK, 0x00000000

.set STAR_BLUE_COLOR_INCREASE_SPEED, 15
.set STAR_BLUE_COLOR_DECREASE_SPEED, -15

.set KART_SQUISH_GROWTH_HALF_SCALE_UPPERHALF, 0x4200

.set TEAM_RED, 0
.set TEAM_BLUE, 1
.set TEAM_NONE, 2


stwu sp, -0x80 (sp)
stmw r3, 8 (sp)

lis r3, sInstance__10SectionMgr@ha
lwz r3, sInstance__10SectionMgr@l (r3)
lwz r3, 0 (r3)
lbz r3, 0x389 (r3)
cmpwi r3, 0
bne end

addi r3, r28, 0xA8
bl starString

.string "star"
.balign 4

starString:
mflr r4

lis r12, GetPaneByName__10BaseLayoutCFPCc@h
ori r12, r12, GetPaneByName__10BaseLayoutCFPCc@l 
mtctr r12
bctrl
cmpwi r3, 0
beq end

mr r24, r3

addi r3, r28, 0xA8
bl killerString

.string "killer"
.balign 4

killerString:
mflr r4

lis r12, GetPaneByName__10BaseLayoutCFPCc@h
ori r12, r12, GetPaneByName__10BaseLayoutCFPCc@l 
mtctr r12
bctrl
cmpwi r3, 0
beq end

mr r25, r3

lis r12, sInstance__8Racedata@ha
lwz r10, sInstance__8Racedata@l (r12)
lwz r12, sInstance__Q24Kart7Manager@l (r12)
lwz r12, 0x20 (r12)
lbz r11, 0x1B4 (r28)
mulli r27, r11, 0xF0
mulli r11, r11, 4
add r27, r10, r27
lwzx r12, r12, r11
lwz r6, 0 (r12)

bl iconValues

.float 0.8 	# Minumum kart X/Y size
.float 1.25 # Maximum kart X/Y size
.float 0.05 # To increase with kart Y size for squished icon
.float 3.5  # Star icon rotation speed
.float -360 # Maximum star icon rotation

iconValues:
mflr r8

lwz r10, 0x1B8 (r28)
lwz r29, 0x1BC (r28)
lwz r9, 0x1C0 (r28)
lwz r4, 0x1C4 (r28)

lfs f0, 0x44 (r10)
lfs f2, 0x44 (r9)
lfs f6, 0x48 (r9)
lfs f7, 0x48 (r10)

lwz r12, 0x28 (r6)
lfs f3, 0x164 (r12)
lfs f5, 0x168 (r12)

lfs f4, 4 (r8)
fcmpo cr0, f3, f4
ble isKartMaxYSize

fmr f3, f4

isKartMaxYSize:
fcmpo cr0, f5, f4
ble isVanish

fmr f5, f4

isVanish:
lwz r5, 4 (r6)
lwz r7, 0xC (r5)
andis. r0, r7, (KARTSTATUSBIT_C_UPPERHALF_SHRINK | KARTSTATUSBIT_C_UPPERHALF_SHRUNK)
bne isGesso

lfs f4, 0 (r8)
fcmpo cr0, f3, f4
bge isKartMinYSize

fmr f3, f4

isKartMinYSize:
fcmpo cr0, f5, f4
bge isGesso

andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_SQUISHED
bne squishKartMinYSize

lbz r12, -0x24 (r5)
cmpwi r12, 0
beq setKartMinYSize

lhz r12, -0x20 (r5)
cmpwi r12, KART_SQUISH_GROWTH_HALF_SCALE_UPPERHALF
bge setKartMinYSize

squishKartMinYSize:
lfs f1, 8 (r8)
fadds f4, f5, f1

setKartMinYSize:
fmr f5, f4

isGesso:
andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_INKED
li r0, RGBCOLOR_WHITE
beq storeColor

setColorBlack:
li r0, RGBCOLOR_BLACK

storeColor:
stw r0, 0x149 (r10)
stb r0, 0x14D (r10)

lwz r12, 0x58 (r6)
lbz r12, 0x12 (r12)
cmpwi r12, 0
bne isKiller

li r0, 1
stb r0, 0x80 (r28)

isKiller:
andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_BULLET
li r0, 0
beq storeKillerVisibility

stb r0, 0xB8 (r9)
stb r0, 0xB8 (r29)

li r0, 1

lfs f3, 8 (r30)
fmr f5, f3

lfs f4, 0x40 (r4)
stfs f4, 0x254 (r10)

fsubs f4, f4, f4
stfs f4, 0x40 (r10)

storeKillerVisibility:
stb r0, 0xBB (r25)

xori r0, r0, 1
mulli r12, r0, 0xFF
stb r12, 0x14F (r10)

lha r12, 0xB8 (r10)
stb r12, 0xB8 (r24)
stb r12, 0xB8 (r25)
stb r12, 0x2A0 (r10) 

fmuls f2, f2, f3
fmuls f0, f0, f3
fmuls f6, f6, f5
fmuls f7, f7, f5

stfs f0, 0x44 (r10)
stfs f2, 0x44 (r29)
stfs f2, 0x44 (r9)
stfs f2, 0x44 (r4)

stfs f7, 0x48 (r10)
stfs f7, 0x48 (r29)
stfs f6, 0x48 (r9)
stfs f6, 0x48 (r4)

lwz r11, 0x98 (r28)
lwz r11, 0x44 (r11)
lwz r11, 0 (r11)
lwz r11, 0xC (r11)
li r12, 0
stb r12, 0x30 (r11)
stb r12, 0xFC (r11)

lwz r12, 0x54 (r6)
lbz r9, 0x14 (r12)
lbz r7, 0x15 (r12)
lbz r11, 0x16 (r12)

stb r9, 0x149 (r29)
stb r9, 0x34D (r29)
stb r7, 0x14B (r29)
stb r7, 0x34F (r29)
stb r11, 0x14D (r29)
stb r11, 0x351 (r29)

isStar:
lwz r11, 8 (r5)
andis. r0, r11, KARTSTATUSBIT_8_UPPERHALF_STAR
li r0, 0
li r6, 0
beq resetStarIconRotation

isLocalPlayer:
lbz r11, 0xBB (r4)
cmpwi r11, 0
bne loadStarIconBlueColor

lfs f0, 0x18 (r12)
lfs f1, 0x88 (r30)
fmuls f0, f0, f1
fctiwz f0, f0
stfd f0, -8 (sp)
lwz r9, -4 (sp)

isStarFadeout:
lbz r11, 0x1E (r12)
cmpwi r11, 0
beq storeOutlineTransparency

lbz r9, 0x14 (r12)

storeOutlineTransparency:
stb r9, 0xB8 (r29)
stb r9, 0x2BC (r29)

loadStarIconBlueColor:
lbz r6, 0x14D (r24)

li r7, 0 # Color limit
li r9, STAR_BLUE_COLOR_DECREASE_SPEED

lbz r11, 0x14E (r24)
cmpwi r11, 0
bne isColorLimit

li r7, 0xFF # Color limit
li r9, STAR_BLUE_COLOR_INCREASE_SPEED

isColorLimit:
cmpw r6, r7
beq flipFadeState

add r6, r6, r9
b storeFadeState

flipFadeState:
xori r11, r11, 1

storeFadeState:
stb r11, 0x14E (r24)

li r0, 1

stb r0, 0xBB (r29)
lwz r9, 0x1C0 (r28)
stb r0, 0xBB (r9)

li r31, 0

lfs f0, 0x40 (r24)
lfs f1, 0x10 (r8)
lfs f2, 0xC (r8)

fsubs f0, f0, f2

fcmpo cr0, f0, f1
bge storeStarIconRotation

resetStarIconRotation:
fsubs f0, f0, f0

storeStarIconRotation:
stfs f0, 0x40 (r24)

stb r0, 0xBB (r24)
stb r6, 0x14D (r24)

lis r12, sInstance__8Racedata@ha
lwz r12, sInstance__8Racedata@l (r12)
lwz r12, 0xB90 (r12)
andi. r12, r12, TEAM_NONE
beq end

li r4, 0xFF

lwz r0, 0xF4 (r27)
cmpwi r0, TEAM_BLUE
beq blueTeam
bgt end

stb r4, 0x141 (r24)
stb r4, 0x329 (r25)
stb r4, 0x331 (r25)
b storeKillerShadowVisibility

blueTeam:
stb r4, 0x145 (r24)
stb r4, 0x32D (r25)
stb r4, 0x335 (r25)

storeKillerShadowVisibility:
stb r4, 0x337 (r25)

li r4, 0x8C
stb r4, 0x1D6 (r25)

end:
mr r0, r31
lmw r3, 8 (sp)
addi sp, sp, 0x80
mr r31, r0

lfs f1, 0 (r30) # Original instruction



# Kart Status Effect on Minimap (Lite version)
# NTSC-U 807E2120
# PAL 807EB9CC
# NTSC-J 807EB038
# NTSC-K 807D9D8C

# Skip calculating code if game is paused


# Make an array of floats for min/max kart size (To cap icon
# from being too big or too small)

# Load kart X and Y size, clamp it to min/max size, except if
# kart is shrinking, to allow icon to fully shrink and disappear

# For shocked and squished, do some logic to make it icon grow
# and appear correctly when squished and shocked at the same time

# Set icon color to black if inked, and white if not inked

# Multiply kart scale with character icon size to change character
# icon size based on kart scale

# Disable outline "black" animation, which prevents colors from
# being applied to it. It'll still be black by default

# Copy the kart's color to the outline color. By default, kart
# color is black, so outline is black. If in Star, outline will
# have the star color

# If in Star or Bullet, set the outline visible. For star, for local player,
# calculate star "fade" for outline transparency, so when
# star fades, the outline transparency changes to fade too,
# not needed for non-local players.

# Disable the team outline if in Star or Bullet


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
    .set sInstance__Q24Kart7Manager, 0x809BD110
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
    .set sInstance__Q24Kart7Manager, 0x809C18F8
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
    .set sInstance__Q24Kart7Manager, 0x809C0958
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
        .set sInstance__Q24Kart7Manager, 0x809AFF38
.else
        .err
.endif

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15     # 0x8000 (Upper bit, full bit is checked as 0x80000000)
.set KARTSTATUSBIT_C_UPPERHALF_BULLET, 1 << 11   # 0x800 (Upper bit, full bit is checked as 0x8000000)
.set KARTSTATUSBIT_C_UPPERHALF_SQUISHED, 1 << 0  # 1 (Upper bit, full bit is checked as 0x10000) 
.set KARTSTATUSBIT_C_UPPERHALF_SHRINK, 1 << 2    # 4 (Upper bit, full bit is checked as 0x40000)
.set KARTSTATUSBIT_C_UPPERHALF_SHRUNK, 1 << 3    # 8 (Upper bit, full bit is checked as 0x80000)
.set KARTSTATUSBIT_C_UPPERHALF_INKED, 1 << 12    # 0x1000 (Upper bit, full bit is checked as 0x10000000)

.set RGBCOLOR_WHITE, 0xFFFFFFFF
.set RGBCOLOR_BLACK, 0x00000000

.set KART_SQUISH_GROWTH_HALF_SCALE_UPPERHALF, 0x4200


stwu sp, -0x80 (sp)
stmw r3, 8 (sp)

lis r12, sInstance__8Racedata@ha
lwz r10, sInstance__8Racedata@l (r12)
lwz r12, sInstance__Q24Kart7Manager@l (r12)
lwz r12, 0x20 (r12)
lbz r11, 0x1B4 (r28)
mulli r11, r11, 4
lwzx r12, r12, r11
lwz r6, 0 (r12)

bl iconValues

.float 0.8 	# Minumum kart X/Y size
.float 1.25 # Maximum kart X/Y size
.float 0.05 # To increase with kart Y size for squished icon

iconValues:
mflr r8

lwz r10, 0x1B8 (r28)
lwz r29, 0x1BC (r28)
lwz r9, 0x1C0 (r28)
lwz r4, 0x1C4 (r28)

lfs f0, 0x44 (r10)
lfs f2, 0x44 (r9)
lfs f6, 0x48 (r9)
lfs f7, 0x48 (r10)

lwz r12, 0x28 (r6)
lfs f3, 0x164 (r12)
lfs f5, 0x168 (r12)

lfs f4, 4 (r8)
fcmpo cr0, f3, f4
ble isKartMaxYSize

fmr f3, f4

isKartMaxYSize:
fcmpo cr0, f5, f4
ble isVanish

fmr f5, f4

isVanish:
lwz r5, 4 (r6)
lwz r7, 0xC (r5)
andis. r0, r7, (KARTSTATUSBIT_C_UPPERHALF_SHRINK | KARTSTATUSBIT_C_UPPERHALF_SHRUNK)
bne isGesso

lfs f4, 0 (r8)
fcmpo cr0, f3, f4
bge isKartMinYSize

fmr f3, f4

isKartMinYSize:
fcmpo cr0, f5, f4
bge isGesso

andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_SQUISHED
bne squishKartMinYSize

lbz r12, -0x24 (r5)
cmpwi r12, 0
beq setKartMinYSize

lhz r12, -0x20 (r5)
cmpwi r12, KART_SQUISH_GROWTH_HALF_SCALE_UPPERHALF
bge setKartMinYSize

squishKartMinYSize:
lfs f1, 8 (r8)
fadds f4, f5, f1

setKartMinYSize:
fmr f5, f4

isGesso:
andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_INKED
li r0, RGBCOLOR_WHITE
beq storeColor

setColorBlack:
li r0, RGBCOLOR_BLACK

storeColor:
stw r0, 0x149 (r10)
stb r0, 0x14D (r10)

lwz r12, 0x58 (r6)
lbz r12, 0x12 (r12)
cmpwi r12, 0
bne scaleKartToIconSize

li r0, 1
stb r0, 0x80 (r28)

scaleKartToIconSize:
fmuls f2, f2, f3
fmuls f0, f0, f3
fmuls f6, f6, f5
fmuls f7, f7, f5

stfs f0, 0x44 (r10)
stfs f2, 0x44 (r29)
stfs f2, 0x44 (r9)
stfs f2, 0x44 (r4)

stfs f7, 0x48 (r10)
stfs f7, 0x48 (r29)
stfs f6, 0x48 (r9)
stfs f6, 0x48 (r4)


lwz r11, 0x98 (r28)
lwz r11, 0x44 (r11)
lwz r11, 0 (r11)
lwz r11, 0xC (r11)
li r12, 0
stb r12, 0x30 (r11)
stb r12, 0xFC (r11)

lwz r12, 0x54 (r6)
lbz r9, 0x14 (r12)
lbz r10, 0x15 (r12)
lbz r11, 0x16 (r12)

stb r9, 0x149 (r29)
stb r9, 0x34D (r29)
stb r10, 0x14B (r29)
stb r10, 0x34F (r29)
stb r11, 0x14D (r29)
stb r11, 0x351 (r29)

lwz r11, 8 (r5)
andis. r0, r7, KARTSTATUSBIT_C_UPPERHALF_BULLET
bne setOutlineVisible

andis. r0, r11, KARTSTATUSBIT_8_UPPERHALF_STAR
beq end

lbz r11, 0xBB (r4)
cmpwi r11, 0
bne setOutlineVisible

lfs f0, 0x18 (r12)
lfs f1, 0x88 (r30)
fmuls f0, f0, f1
fctiwz f0, f0
stfd f0, -8 (sp)
lwz r9, -4 (sp)

lbz r11, 0x1E (r12)
cmpwi r11, 0
beq storeOutlineTransparency

lbz r9, 0x14 (r12)

storeOutlineTransparency:
stb r9, 0xB8 (r29)
stb r9, 0x2BC (r29)

setOutlineVisible:
li r0, 1

stb r0, 0xBB (r29)
lwz r9, 0x1C0 (r28)
stb r0, 0xBB (r9)

li r31, 0

end:
lmw r3, 8 (sp)
addi sp, sp, 0x80 

lfs f1, 0 (r30) # Original instruction