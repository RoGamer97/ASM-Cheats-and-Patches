# Game: Mario Kart Wii
# Code: Infinite Item Wheel
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8078E95C
# PAL 80797968
# NTSC-J 80796FD4
# NTSC-K 80785D28

# Skips code if not local player kart and if desired
# controller is not the one being used

# Makes an array of items, and another array of buttons
# for these items

# Iterate through arrays and finds item if button combination
# is pressed

# Sets bool for "has ever pressed button" to true so that
# you only have infinite items if pressing button at least
# once, and save it in a padding byte.
# Also save the item to another padding byte

# When changing item, clear stock and destroy spawned items
# from drop that haven't dropped yet because of drop delay

# Don't set item to stock if already having that item or
# item is "No Item"

# If slot is spinning (which can happen if using the item right before collecting an item
# box, clear the slot to end the spin and have the item


.set CONTROLLER_WII_WHEEL, 0
.set CONTROLLER_NUNCHUK, 1
.set CONTROLLER_CLASSIC, 2
.set CONTROLLER_GCN, 3

.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.set controller, CONTROLLER_GCN # Set to GCN as placeholder, change it to your desired controller

.if (region == 'E' || region == 'e')
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807ADF94
    .set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807ADEE0
	.set Clear__Q24Item14PlayerRouletteFv, 0x807AB8F0
.elseif (region == 'P' || region == 'p')
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC9F4
    .set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BC940
	.set Clear__Q24Item14PlayerRouletteFv, 0x807BA350
.elseif (region == 'J' || region == 'j')
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC060
    .set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BBFAC
	.set Clear__Q24Item14PlayerRouletteFv, 0x807B99BC
.elseif (region == 'K' || region == 'k')
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807AADB4
    .set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807AAD00
	.set Clear__Q24Item14PlayerRouletteFv, 0x807A8710
.else
    .err
.endif

.if (controller == CONTROLLER_WII_WHEEL)
	.set BUTTONBIT_DPAD_LEFT,  1 << 3  # 8
	.set BUTTONBIT_DPAD_RIGHT, 1 << 2  # 4
	.set BUTTONBIT_DPAD_DOWN,  1 << 0  # 1
	.set BUTTONBIT_DPAD_UP,    1 << 1  # 2
	.set BUTTONBIT_PLUS,       1 << 4  # 0x10
	.set BUTTONBIT_TWO,        1 << 8  # 0x100
	.set BUTTONBIT_ONE,        1 << 9  # 0x200
	.set BUTTONBIT_B,          1 << 10 # 0x400
	.set BUTTONBIT_A,          1 << 11 # 0x800
	.set BUTTONBIT_MINUS,      1 << 12 # 0x1000
	.set BUTTONBIT_HOME,       1 << 15 # 0x8000
.elseif (controller == CONTROLLER_NUNCHUK)
	.set BUTTONBIT_DPAD_LEFT,  1 << 0  # 1
	.set BUTTONBIT_DPAD_RIGHT, 1 << 1  # 2
	.set BUTTONBIT_DPAD_DOWN,  1 << 2  # 4
	.set BUTTONBIT_DPAD_UP,    1 << 3  # 8
	.set BUTTONBIT_PLUS,       1 << 4  # 0x10
	.set BUTTONBIT_TWO,        1 << 8  # 0x100
	.set BUTTONBIT_ONE,        1 << 9  # 0x200
	.set BUTTONBIT_B,          1 << 10 # 0x400
	.set BUTTONBIT_A,          1 << 11 # 0x800
	.set BUTTONBIT_MINUS,      1 << 12 # 0x1000
	.set BUTTONBIT_Z,          1 << 13 # 0x2000
	.set BUTTONBIT_C,          1 << 14 # 0x4000
	.set BUTTONBIT_HOME,       1 << 15 # 0x8000
.elseif (controller == CONTROLLER_CLASSIC)
	.set BUTTONBIT_DPAD_LEFT,  1 << 0  # 1
	.set BUTTONBIT_DPAD_RIGHT, 1 << 1  # 2
	.set BUTTONBIT_ZR,         1 << 2  # 4
	.set BUTTONBIT_X,          1 << 3  # 8
	.set BUTTONBIT_A,          1 << 4  # 0x10
	.set BUTTONBIT_Y,          1 << 5  # 0x20
	.set BUTTONBIT_B,          1 << 6  # 0x40
	.set BUTTONBIT_ZL,         1 << 7  # 0x80
	.set BUTTONBIT_R,          1 << 9  # 0x200
	.set BUTTONBIT_PLUS,       1 << 10 # 0x400
	.set BUTTONBIT_HOME,       1 << 11 # 0x800
	.set BUTTONBIT_MINUS,      1 << 12 # 0x1000
	.set BUTTONBIT_L,          1 << 13 # 0x2000
	.set BUTTONBIT_DPAD_DOWN,  1 << 14 # 0x4000
	.set BUTTONBIT_DPAD_RIGHT, 1 << 15 # 0x8000
.elseif (controller == CONTROLLER_GCN)
	.set BUTTONBIT_DPAD_LEFT,  1 << 0  # 1
	.set BUTTONBIT_DPAD_RIGHT, 1 << 1  # 2
	.set BUTTONBIT_DPAD_DOWN,  1 << 2  # 4
	.set BUTTONBIT_DPAD_UP,    1 << 3  # 8
	.set BUTTONBIT_Z,          1 << 4  # 0x10
	.set BUTTONBIT_R,          1 << 5  # 0x20
	.set BUTTONBIT_L,          1 << 6  # 0x40
	.set BUTTONBIT_A,          1 << 8  # 0x100
	.set BUTTONBIT_B,          1 << 9  # 0x200
	.set BUTTONBIT_X,          1 << 10 # 0x400
	.set BUTTONBIT_Y,          1 << 11 # 0x800
	.set BUTTONBIT_START,      1 << 12 # 0x1000
.else
    .err
.endif

.set NO_BUTTON, 0
.set CHOSEN_CONTROLLER, controller

.set ITEMSLOT_GREEN_SHELL, 0
.set ITEMSLOT_RED_SHELL, 1
.set ITEMSLOT_BANANA, 2
.set ITEMSLOT_FAKE_ITEM_BOX, 3
.set ITEMSLOT_MUSHROOM, 4
.set ITEMSLOT_TRIPLE_MUSHROOM, 5
.set ITEMSLOT_BOBOMB, 6
.set ITEMSLOT_BLUE_SHELL, 7
.set ITEMSLOT_LIGHTNING, 8
.set ITEMSLOT_STAR, 9
.set ITEMSLOT_GOLDEN_MUSHROOM, 0xA
.set ITEMSLOT_MEGA_MUSHROOM, 0xB
.set ITEMSLOT_BLOOPER, 0xC
.set ITEMSLOT_POW, 0xD
.set ITEMSLOT_THUNDER_CLOUD, 0xE
.set ITEMSLOT_BULLET_BILL, 0xF
.set ITEMSLOT_TRIPLE_GREEN_SHELL, 0x10
.set ITEMSLOT_TRIPLE_RED_SHELL, 0x11
.set ITEMSLOT_TRIPLE_BANANA, 0x12
.set ITEMSLOT_NONE, 0x14

.set ITEMSLOTSTATE_STOPPED, 0

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


mr r28, r5

lwz r4, 0xC8 (r3)
cmpwi r4, CHOSEN_CONTROLLER
bne end

lwz r4, 0 (r29)
lwz r4, 4 (r4)
lwz r4, 0x14 (r4)
andi. r4, r4, KARTFLAGS_LOCAL_PLAYER
beq end


# Items with multiple buttons that have one button for a single item MUST be placed on top
# For example, if D-Pad Right comes before B and D-Pad Right, the code will see that D-Pad was pressed and will give you the item assigned, and will never get to B and D-Pad Right
# But if B and D-Pad Right comes first, and if only one D-Pad is pressed, it will not give the assigned item since B wasn't pressed, and will give it for D-Pad
# Please look below how the code should be structured

# If you don't want to assign all buttons/items, set them to NO_BUTTON/ITEMSLOT_NONE

bl buttonsItemsTable

buttonTable:
.hword  BUTTONBIT_B + BUTTONBIT_DPAD_RIGHT          # Red Shell
.hword  BUTTONBIT_B + BUTTONBIT_DPAD_LEFT           # Bullet Bill
.hword  BUTTONBIT_B + BUTTONBIT_DPAD_UP             # Banana
.hword  BUTTONBIT_B + BUTTONBIT_DPAD_DOWN           # Fake Item Box
.hword  BUTTONBIT_Y + BUTTONBIT_DPAD_LEFT           # Blue Shell
.hword  BUTTONBIT_Y + BUTTONBIT_DPAD_UP             # Blooper
.hword  BUTTONBIT_Y + BUTTONBIT_DPAD_DOWN           # POW
.hword  BUTTONBIT_Y + BUTTONBIT_DPAD_RIGHT          # Thunder Cloud
.hword  BUTTONBIT_X + BUTTONBIT_DPAD_DOWN           # Triple Banana
.hword  BUTTONBIT_X + BUTTONBIT_DPAD_LEFT           # Triple Red Shell
.hword  BUTTONBIT_X + BUTTONBIT_DPAD_RIGHT          # Triple Green Shell
.hword  BUTTONBIT_X + BUTTONBIT_Y + BUTTONBIT_Z     # None (Clear item slot, can get items from item box)
.hword  BUTTONBIT_X                                   # Star
.hword  BUTTONBIT_Z                                   # Triple Mushroom
.hword  BUTTONBIT_DPAD_DOWN                          # Bob-omb
.hword  BUTTONBIT_DPAD_RIGHT                         # Green Shell
.hword  BUTTONBIT_DPAD_LEFT                          # Lightning
.hword  BUTTONBIT_Y                                   # Mega Mushroom
.hword  BUTTONBIT_DPAD_UP                            # Golden Mushroom
.hword  BUTTONBIT_R + BUTTONBIT_L                    # Mushroom
.long   0                                      # End of the table (DO NOT REMOVE)
buttonTableEnd:

.set BUTTON_TABLE_SIZE, (buttonTableEnd - buttonTable)

.byte ITEMSLOT_RED_SHELL          # B and D-Pad Right
.byte ITEMSLOT_BULLET_BILL         # B and D-Pad Left
.byte ITEMSLOT_BANANA              # B and D-Pad Up
.byte ITEMSLOT_FAKE_ITEM_BOX       # B and D-Pad Down
.byte ITEMSLOT_BLUE_SHELL          # Y and D-Pad Left
.byte ITEMSLOT_BLOOPER              # Y and D-Pad Up
.byte ITEMSLOT_POW                  # Y and D-Pad Down
.byte ITEMSLOT_THUNDER_CLOUD       # Y and D-Pad Right
.byte ITEMSLOT_TRIPLE_BANANA       # X and D-Pad Down
.byte ITEMSLOT_TRIPLE_RED_SHELL    # X and D-Pad Left
.byte ITEMSLOT_TRIPLE_GREEN_SHELL  # X and D-Pad Right
.byte ITEMSLOT_NONE                # X, Y and Z
.byte ITEMSLOT_STAR                # X
.byte ITEMSLOT_TRIPLE_MUSHROOM     # Z
.byte ITEMSLOT_BOBOMB              # D-Pad Down
.byte ITEMSLOT_GREEN_SHELL         # D-Pad Right
.byte ITEMSLOT_LIGHTNING           # D-Pad Left
.byte ITEMSLOT_MEGA_MUSHROOM       # Y
.byte ITEMSLOT_GOLDEN_MUSHROOM     # D-Pad Up
.byte ITEMSLOT_MUSHROOM            # R + L

.balign 4

buttonsItemsTable:
mflr r4
addi r5, r4, BUTTON_TABLE_SIZE

li r6, 0

loop:
lhz r0, 0 (r4)
cmpwi r0, 0
beq hasEverSelectedItem

lwz r7, 0x2C (r3)
and r12, r7, r0
cmpw r0, r12
bne incLoop

lwz r11, 0x44 (r3)
andc r11, r7, r11
and. r0, r0, r11
bne loadItem

incLoop:
addi r4, r4, 2
addi r6, r6, 1
b loop

loadItem:
lwz r3, 0x58 (r29)
cmpwi r3, ITEMSLOTSTATE_STOPPED
bne end

lbzx r4, r5, r6
stb r4, 0xB3 (r29)

li r3, 1
stb r3, 0xB2 (r29)

lwz r3, 0x8C (r29)
cmpw r3, r4
beq end

cmpwi r3, ITEMSLOT_NONE
beq setItem

addi r3, r29, 0x88
lis r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@h 
ori r12, r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@l 
mtctr r12
bctrl
b setItem

hasEverSelectedItem:
lbz r3, 0xB2 (r29)
cmpwi r3, 0
beq end

lwz r3, 0x8C (r29)
cmpwi r3, ITEMSLOT_NONE
bne end

setItem:
lbz r4, 0xB3 (r29)
cmpwi r4, ITEMSLOT_NONE
beq end

addi r3, r29, 0x88
li r5, 0
lis r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@h
ori r12, r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@l
mtctr r12
bctrl

lwz r3, 0x58 (r29)
cmpwi r3, ITEMSLOTSTATE_STOPPED
beq end

addi r3, r29, 0x54
lis r12, Clear__Q24Item14PlayerRouletteFv@h
ori r12, r12, Clear__Q24Item14PlayerRouletteFv@l 
mtctr r12
bctrl

end:
mr r5, r28
lis r3, -1 # Original instruction