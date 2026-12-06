# Game: Mario Kart Wii
# Code: POW & Blooper Use Delimiter
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Prevent Blooper instance create call (It is called in the hook below)
# NTSC-U 80790498
# PAL 807994A4
# NTSC-J 80798B10
# NTSC-K 80787864
# Replace 'bl GessoManager_createInstance' with 'nop' as it will be called
# in the hook below



# Create new POW and Blooper instance array and multiple POW and Blooper instances
# NTSC-U 8079049C
# PAL 807994A8
# NTSC-J 80798B14
# NTSC-K 80787868

# Create an array for storing every POW and Blooper instance
# created. This array will replace the static addresses of the
# POW and Blooper instance. Everything that reads from it will
# have to be changed to read from the instances from the array instead

# Amount of instances created will be the amount of that item's limit.

# Loop through the createInstance function, r29 (new array address) and 
# r30 (loop index) are stored in stack by default, and will be used in 
# another hook inside of the called function


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set __nw__FUl, 0x80229A48
	.set POWInstance, 0x809BF798
	.set GessoInstance, 0x809BF790
	.set POWManager_createInstance, 0x807D9614
	.set GessoManager_createInstance, 0x807D5CC4
	.set POW_LIMIT, 0x809BEC58
	.set GESSO_LIMIT, 0x809BEBE4
.elseif (region == 'p' || region == 'P')
	.set __nw__FUl, 0x80229DCC
	.set POWInstance, 0x809C3660
	.set GessoInstance, 0x809C3648
	.set POWManager_createInstance, 0x807B1BC0
	.set GessoManager_createInstance, 0x807A8F04
	.set POW_LIMIT, 0x809C3450
	.set GESSO_LIMIT, 0x809C33DC
.elseif (region == 'j' || region == 'J' )
	.set __nw__FUl, 0x80229CEC
	.set POWInstance, 0x809C26C0
	.set GessoInstance, 0x809C26A8
	.set POWManager_createInstance, 0x807B122C
	.set GessoManager_createInstance, 0x807A8570 
	.set POW_LIMIT, 0x809C24B0
	.set GESSO_LIMIT, 0x809C243C
.elseif (region == 'k' || region == 'K' )
	.set __nw__FUl, 0x8022A140
	.set POWInstance, 0x809B1CA0
	.set GessoInstance, 0x809B1C88
	.set POWManager_createInstance, 0x8079FF80
	.set GessoManager_createInstance, 0x807972C4
	.set POW_LIMIT, 0x809B1A90
	.set GESSO_LIMIT, 0x809B1A1C
.else
        .err
.endif


lis r28, POW_LIMIT@ha
lwz r28, POW_LIMIT@l (r28)
mulli r3, r28, 4
addi r3, r3, 4
lis r12, __nw__FUl@h
ori r12, r12, __nw__FUl@l
mtctr r12
bctrl
mr r29, r3
lis r12, POWInstance@ha
stw r29, POWInstance@l (r12)

li r30, 0

loopPOW:
lis r12, POWManager_createInstance@h
ori r12, r12, POWManager_createInstance@l
mtctr r12
bctrl

addi r30, r30, 1
cmpw r30, r28
blt loopPOW

lis r28, GESSO_LIMIT@ha
lwz r28, GESSO_LIMIT@l (r28)
mulli r3, r28, 4
addi r3, r3, 4
lis r12, __nw__FUl@h
ori r12, r12, __nw__FUl@l
mtctr r12
bctrl
mr r29, r3
lis r12, GessoInstance@ha
stw r29, GessoInstance@l (r12)

li r30, 0

loopGesso:
lis r12, GessoManager_createInstance@h
ori r12, r12, GessoManager_createInstance@l
mtctr r12
bctrl

addi r30, r30, 1
cmpw r30, r28
blt loopGesso



# Store each POW instance to new instance array
# NTSC-U 807D96A0
# PAL 807B1C4C
# NTSC-J 807B12B8
# NTSC-K 807A000C

# Load array address and loop index and save the
# created instance to the array by index * 4


lwz r3, 0x14 (sp)
lwz r4, 0x18 (sp)
mulli r4, r4, 4
stwx r31, r3, r4



# Store each Blooper instance to new instance array
# NTSC-U 807D5D40
# PAL 807A8F80
# NTSC-J 807A85EC
# NTSC-K 80797340

# Load array address and loop index and save the
# created instance to the array by index * 4


lwz r3, 0x14 (sp)
lwz r4, 0x18 (sp)
mulli r4, r4, 4
stwx r31, r3, r4



# Prevent Blooper manager initialization call (It is called in the hook below)
# NTSC-U 8079081C
# PAL 80799828
# NTSC-J 80798E94
# NTSC-K 80787BE8
# Replace 'bl GessoManager_init' with 'nop' as it will be called
# in the hook below



# Initialize multiple POW and Blooper managers
# NTSC-U 80790820
# PAL 8079982C
# NTSC-J 80798E98
# NTSC-K 80787BEC

# Initialize various POW and Blooper managers,
# similar to the first hook, by the amount of 
# the item's limit

# Also like the first hook, the loop index will
# be used in another hook inside of the function
# called


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set POWManager_init, 0x807D96FC
	.set GessoManager_init, 0x807D5D98
	.set POW_LIMIT, 0x809BEC58
	.set GESSO_LIMIT, 0x809BEBE4
.elseif (region == 'p' || region == 'P')
	.set POWManager_init, 0x807B1CA8
	.set GessoManager_init, 0x807A8FD8
	.set POW_LIMIT, 0x809C3450
	.set GESSO_LIMIT, 0x809C33DC
.elseif (region == 'j' || region == 'J' )
	.set POWManager_init, 0x807B1314
	.set GessoManager_init, 0x807A8644 
	.set POW_LIMIT, 0x809C24B0
	.set GESSO_LIMIT, 0x809C243C
.elseif (region == 'k' || region == 'K' )
	.set POWManager_init, 0x807A0068
	.set GessoManager_init, 0x80797398
	.set POW_LIMIT, 0x809B1A90
	.set GESSO_LIMIT, 0x809B1A1C
.else
        .err
.endif


li r28, 0

loopPOW:
lis r12, POWManager_init@h
ori r12, r12, POWManager_init@l
mtctr r12
bctrl

addi r28, r28, 1
lis r12, POW_LIMIT@ha
lwz r12, POW_LIMIT@l (r12)
cmpw r28, r12
blt loopPOW

li r28, 0

loopGesso:
lis r12, GessoManager_init@h
ori r12, r12, GessoManager_init@l
mtctr r12
bctrl

addi r28, r28, 1
lis r12, GESSO_LIMIT@ha
lwz r12, GESSO_LIMIT@l (r12)
cmpw r28, r12
blt loopGesso



# Initialize each POW manager
# NTSC-U 807D971C
# PAL 807B1CC8
# NTSC-J 807B1334
# NTSC-K 807A0088

# Load instance from array by index
# (r28 is left untouched from init
# calls)


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set POWInstance, 0x809BF798
.elseif (region == 'p' || region == 'P')
	.set POWInstance, 0x809C3660
.elseif (region == 'j' || region == 'J' )
	.set POWInstance, 0x809C26C0
.elseif (region == 'k' || region == 'K' )
	.set POWInstance, 0x809B1CA0 
.else
        .err
.endif


lwz r27, POWInstance@l (r3)
mulli r28, r28, 4
lwzx r27, r27, r28



# Initialize each Blooper manager
# NTSC-U 807D5DBC
# PAL 807A8FFC
# NTSC-J 807A8668
# NTSC-K 807973BC

# Load instance from array by index
# (r28 is left untouched from init
# calls)


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set GessoInstance, 0x809BF790
.elseif (region == 'p' || region == 'P')
	.set GessoInstance, 0x809C3648
.elseif (region == 'j' || region == 'J' )
	.set GessoInstance, 0x809C26A8
.elseif (region == 'k' || region == 'K' )
	.set GessoInstance, 0x809B1C88
.else
        .err
.endif


lwz r27, GessoInstance@l (r4) # Original instruction
mulli r28, r28, 4
lwzx r27, r27, r28



# Load specific POW instance for deploy by index and increment index for next use
# NTSC-U 807D95A0
# PAL 807B1B4C
# NTSC-J 807B11B8
# NTSC-K 8079FF0C

# Load instance from array by index for using the item, and increment 
# the index of the next instance to use

# Reset index if going past the item's limit


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set POWInstance, 0x809BF798
	.set POW_LIMIT, 0x809BEC58
.elseif (region == 'p' || region == 'P')
	.set POWInstance, 0x809C3660
	.set POW_LIMIT, 0x809C3450
.elseif (region == 'j' || region == 'J' )
	.set POWInstance, 0x809C26C0
	.set POW_LIMIT, 0x809C24B0
.elseif (region == 'k' || region == 'K' )
	.set POWInstance, 0x809B1CA0
	.set POW_LIMIT, 0x809B1A90
.else
        .err
.endif


lwz r5, POWInstance@l (r4)
lis r12, POW_LIMIT@ha
lwz r12, POW_LIMIT@l (r12)
mulli r12, r12, 4
lwzx r4, r5, r12
lwzx r3, r5, r4

addi r4, r4, 4
cmpw r4, r12
blt store

li r4, 0

store:
stwx r4, r5, r12



# Load specific POW instance for deploy by index and increment index for next use (Received/network player POWs)
# NTSC-U 8078DDAC
# PAL 80796DB8
# NTSC-J 80796424
# NTSC-K 80785178

# Load instance from array by index for using the item, and increment 
# the index of the next instance to use

# Reset index if going past the item's limit

# For POWs received by online/network players


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set POWInstance, 0x809BF798
	.set POW_LIMIT, 0x809BEC58
.elseif (region == 'p' || region == 'P')
	.set POWInstance, 0x809C3660
	.set POW_LIMIT, 0x809C3450
.elseif (region == 'j' || region == 'J' )
	.set POWInstance, 0x809C26C0
	.set POW_LIMIT, 0x809C24B0
.elseif (region == 'k' || region == 'K' )
	.set POWInstance, 0x809B1CA0
	.set POW_LIMIT, 0x809B1A90
.else
        .err
.endif

lwz r5, POWInstance@l (r4)
lis r12, POW_LIMIT@ha
lwz r12, POW_LIMIT@l (r12)
mulli r12, r12, 4
lwzx r4, r5, r12
lwzx r3, r5, r4

addi r4, r4, 4
cmpw r4, r12
blt store

li r4, 0

store:
stwx r4, r5, r12

clrlwi r4, r0, 24 # Original instruction


# Restart active POW on use if active
# NTSC-U 807D9818
# PAL 807B1DC4
# NTSC-J 807B1430
# NTSC-K 807A0184
# Replace 'lwz r0, 0 (r3)' with 'li r0, 0' to override
# the loaded POW timer with zero to always allow reuse



# Load specific Blooper instance for deploy by index and increment index for next use
# NTSC-U 807D4F90
# PAL 807A81D0
# NTSC-J 807A783C
# NTSC-K 80796590

# Load instance from array by index for using the item, and increment 
# the index of the next instance to use

# Reset index if going past the item's limit


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set GessoInstance, 0x809BF790
	.set GESSO_LIMIT, 0x809BEBE4
.elseif (region == 'p' || region == 'P')
	.set GessoInstance, 0x809C3648
	.set GESSO_LIMIT, 0x809C33DC
.elseif (region == 'j' || region == 'J' )
	.set GessoInstance, 0x809C26A8
	.set GESSO_LIMIT, 0x809C243C
.elseif (region == 'k' || region == 'K' )
	.set GessoInstance, 0x809B1C88
	.set GESSO_LIMIT, 0x809B1A1C
.else
        .err
.endif

lwz r28, GessoInstance@l (r4)
lis r12, GESSO_LIMIT@ha
lwz r12, GESSO_LIMIT@l (r12)
mulli r12, r12, 4

lwzx r22, r28, r12
lwzx r24, r28, r22
addi r22, r22, 4
cmpw r22, r12
blt store

li r22, 0

store:
stwx r22, r28, r12



# Load specific Blooper instance for deploy by index and increment index for next use (Received/network player Bloopers)
# NTSC-U 8078DD7C
# PAL 80796D88
# NTSC-J 807963F4
# NTSC-K 80785148

# Load instance from array by index for using the item, and increment 
# the index of the next instance to use

# Reset index if going past the item's limit

# For Bloopers received by online/network players


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set GessoInstance, 0x809BF790
	.set GESSO_LIMIT, 0x809BEBE4
.elseif (region == 'p' || region == 'P')
	.set GessoInstance, 0x809C3648
	.set GESSO_LIMIT, 0x809C33DC
.elseif (region == 'j' || region == 'J' )
	.set GessoInstance, 0x809C26A8
	.set GESSO_LIMIT, 0x809C243C
.elseif (region == 'k' || region == 'K' )
	.set GessoInstance, 0x809B1C88
	.set GESSO_LIMIT, 0x809B1A1C
.else
        .err
.endif

lwz r5, GessoInstance@l (r4)
lis r12, GESSO_LIMIT@ha
lwz r12, GESSO_LIMIT@l (r12)
mulli r12, r12, 4
lwzx r4, r5, r12
lwzx r3, r5, r4

addi r4, r4, 4
cmpw r4, r12
blt store

li r4, 0

store:
stwx r4, r5, r12

clrlwi r4, r0, 24 # Original instruction


# Restart active Blooper on use if active
# NTSC-U 807D4F98
# PAL 807A81D8
# NTSC-J 807A7844
# NTSC-K 80796598
# Replace 'lwz r0, 8 (r24)' with 'li r0, 0' to override
# the loaded POW timer with zero to always allow reuse



# Restart active Blooper on use if active (Received/network player use)
# NTSC-U 807D5EFC
# PAL 807A913C
# NTSC-J 807A87A8
# NTSC-K 807974FC
# Replace 'lwz r0, 8 (r3)' with 'li r0, 0' to override
# the loaded POW timer with zero to always allow reuse



# Remove POW and Blooper receive delay
# NTSC-U 807AC940
# PAL 807BB3A0
# NTSC-J 807BAA0C
# NTSC-K 807A9760
# Replace 'cmpwi r4, 0xA' (ITEMTYPE_BLOOPER) with 'b 0x10'
# to skip both POW and Blooper checks and always return
# false for check that prevents it from showing if 
# in delay period (true)



# Prevent Blooper calc/update (It is called in the hook below)
# NTSC-U 80790870
# PAL 8079987C
# NTSC-J 80798EE8
# NTSC-K 80787C3C
# Replace 'bl Update__Q24Item6GessoMgrFv' with 'nop' as it will be called
# in the hook below



# Calc/update every POW and Blooper
# NTSC-U 8079087C
# PAL 80799888
# NTSC-J 80798EF4
# NTSC-K 80787C48

# Call calc/update for every POW/Blooper instance in the array

.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.


.if (region == 'e' || region == 'E')
	.set POWInstance, 0x809BF798
	.set GessoInstance, 0x809BF790
	.set Update__Q24Item6PowMgrFv, 0x807D9D4C
	.set calcGesso, 0x807D6070
	.set POW_LIMIT, 0x809BEC58
	.set GESSO_LIMIT, 0x809BEBE4
.elseif (region == 'p' || region == 'P')
	.set POWInstance, 0x809C3660
	.set GessoInstance, 0x809C3648
	.set Update__Q24Item6PowMgrFv, 0x807B22F8
	.set calcGesso, 0x807A92B0
	.set POW_LIMIT, 0x809C3450
	.set GESSO_LIMIT, 0x809C33DC
.elseif (region == 'j' || region == 'J' )
	.set POWInstance, 0x809C26C0
	.set GessoInstance, 0x809C26A8 
	.set Update__Q24Item6PowMgrFv, 0x807B1964
	.set calcGesso, 0x807A891C
	.set POW_LIMIT, 0x809C24B0
	.set GESSO_LIMIT, 0x809C243C
.elseif (region == 'k' || region == 'K' )
	.set POWInstance, 0x809B1CA0
	.set GessoInstance, 0x809B1C88 
	.set Update__Q24Item6PowMgrFv, 0x807A06B8
	.set calcGesso, 0x80797670
	.set POW_LIMIT, 0x809B1A90
	.set GESSO_LIMIT, 0x809B1A1C
.else
        .err
.endif

li r31, 0

loopPOW:
lis r3, POWInstance@ha
lwz r3, POWInstance@l (r3)
lwzx r3, r3, r31

lis r12, Update__Q24Item6PowMgrFv@h
ori r12, r12, Update__Q24Item6PowMgrFv@l
mtctr r12
bctrl

addi r31, r31, 4
lis r12, POW_LIMIT@ha
lwz r12, POW_LIMIT@l (r12)
mulli r12, r12, 4
cmpw r31, r12
blt loopPOW

li r31, 0

loopGesso:
lis r3, GessoInstance@ha
lwz r3, GessoInstance@l (r3)
lwzx r3, r3, r31

lis r12, calcGesso@h
ori r12, r12, calcGesso@l
mtctr r12
bctrl

addi r31, r31, 4
lis r12, GESSO_LIMIT@ha
lwz r12, GESSO_LIMIT@l (r12)
mulli r12, r12, 4
cmpw r31, r12
blt loopGesso



# Cancel every POW on Battle end
# NTSC-U 8078DB0C
# PAL 80796B18
# NTSC-J 80796184
# NTSC-K 80784ED8

# Cancel every POW when going to MSPT/after Battle finish


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set POWInstance, 0x809BF798
	.set POW_LIMIT, 0x809BEC58
	.set ItemPow_vanish, 0x807D9EC8
.elseif (region == 'p' || region == 'P')
	.set POWInstance, 0x809C3660
	.set POW_LIMIT, 0x809C3450
	.set ItemPow_vanish, 0x807B2474
.elseif (region == 'j' || region == 'J' )
	.set POWInstance, 0x809C26C0
	.set POW_LIMIT, 0x809C24B0
	.set ItemPow_vanish, 0x807B1AE0
.elseif (region == 'k' || region == 'K' )
	.set POWInstance, 0x809B1CA0
	.set POW_LIMIT, 0x809B1A90
	.set ItemPow_vanish, 0x807A0834
.else
        .err
.endif

li r31, 0

loop:
lis r3, POWInstance@ha
lwz r3, POWInstance@l (r3)
lwzx r3, r3, r31
lis r12, ItemPow_vanish@h
ori r12, r12, ItemPow_vanish@l
mtctr r12
bctrl

addi r31, r31, 4
lis r12, POW_LIMIT@ha
lwz r12, POW_LIMIT@l (r12)
cmpw r31, r12
blt loop



# Cancel every Blooper on Battle end
# NTSC-U 8078DAFC
# PAL 80796B08
# NTSC-J 80796174
# NTSC-K 80784EC8

# Cancel every Blooper when going to MSPT/after Battle finish


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
	.set GessoInstance, 0x809BF790
	.set GESSO_LIMIT, 0x809BEBE4
	.set ItemGesso_vanish, 0X807D5154
.elseif (region == 'p' || region == 'P')
	.set GessoInstance, 0x809C3648
	.set GESSO_LIMIT, 0x809C33DC
	.set ItemGesso_vanish, 0x807A8394
.elseif (region == 'j' || region == 'J' )
	.set GessoInstance, 0x809C26A8
	.set GESSO_LIMIT, 0x809C243C
	.set ItemGesso_vanish, 0x807A7A00
.elseif (region == 'k' || region == 'K' )
	.set GessoInstance, 0x809B1C88
	.set GESSO_LIMIT, 0x809B1A1C
	.set ItemGesso_vanish, 0x80796754
.else
        .err
.endif

li r31, 0

loop:
lis r3, GessoInstance@ha
lwz r3, GessoInstance@l (r3)
lwzx r3, r3, r31
lis r12, ItemGesso_vanish@h
ori r12, r12, ItemGesso_vanish@l
mtctr r12
bctrl

addi r31, r31, 4
lis r12, GESSO_LIMIT@ha
lwz r12, GESSO_LIMIT@l (r12)
cmpw r31, r12
blt loop
