# Game: Mario Kart Wii
# Code: Item Cycler
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Debug version
# NTSC-U 8078EDCC
# PAL 80797DD8
# NTSC-J 80797444
# NTSC-K 80786198

# Skips the code if not local player kart, 
# using a Wii Wheel or slot is spinning

# Press D-Pad Left/Right to cycle through items,
# if using Classic Controller or GameCube Controller,
# Y must be held too

# Press the item use button to give the last cycled item, 
# as long as it's not the "No Item", stock is empty and 
# no item is being dragged/rotating the kart 

# Cycling:
# Increment/decrement the current cycled item index
# and store it in a padding byte
# Wrap it between 0 and the last index of the list
# Clear stock and destroy spawned items from drop
# that haven't dropped yet because of drop delay

# Giving item (cycling or item use button):
# Get the item from the array of items by index and set it to stock, 
# if the item is "No Item", don't set it


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x80589BD0
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807ADF94
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807ADEE0
.elseif (region == 'P' || region == 'p')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x805903F4
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC9F4
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BC940
.elseif (region == 'J' || region == 'j')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8058FD74
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC060
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BBFAC
.elseif (region == 'K' || region == 'k')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8057E44C
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807AADB4
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807AAD00
.else
    .err
.endif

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
.set ITEMSLOT_POW_BLOCK, 0xD
.set ITEMSLOT_THUNDER_CLOUD, 0xE
.set ITEMSLOT_BULLET_BILL, 0xF
.set ITEMSLOT_TRIPLE_GREEN_SHELL, 0x10
.set ITEMSLOT_TRIPLE_RED_SHELL, 0x11
.set ITEMSLOT_TRIPLE_BANANA, 0x12
.set ITEMSLOT_NONE, 0x14

.set ITEMTYPE_NONE, 0x10

.set ITEMSLOTSTATE_STOPPED, 0

.set BUTTONBIT_UPPERHALF_DPAD_LEFT, 1 << 5   # 0x20
.set BUTTONBIT_UPPERHALF_DPAD_RIGHT, 1 << 6  # 0x40

.set BUTTONBIT_Y_GCN, 1 << 11 # 0x800
.set BUTTONBIT_Y_CLASSIC, 1 << 5  # 0x20

.set CONTROLLER_WIIWHEEL, 0
.set CONTROLLER_CLASSIC, 2

.set KARTITEM_FLAGS_USE_BUTTON_TRIG, 1 << 6 # 0x40

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r3, 0 (r29)
lwz r3, 4 (r3)
lwz r3, 0x14 (r3)
andi. r3, r3, KARTFLAGS_LOCAL_PLAYER
beq end

mr r3, r29
lis r12, GetControllerHolder__Q24Kart4LinkCFv@h
ori r12, r12, GetControllerHolder__Q24Kart4LinkCFv@l
mtctr r12
bctrl

lwz r5, 0xC8 (r3)
cmpwi r5, CONTROLLER_WIIWHEEL
beq end

lwz r0, 0x58 (r29)
cmpwi r0, ITEMSLOTSTATE_STOPPED
bne end

lbz r4, 0xB3 (r29)

lhz r0, 0xC (r29)
andi. r0, r0, KARTITEM_FLAGS_USE_BUTTON_TRIG
beq isCycleItem

lwz r0, 0x8C (r29)
cmpwi r0, ITEMSLOT_NONE
bne isCycleItem

lwz r0, 0xC8 (r29)
cmpwi r0, ITEMTYPE_NONE
beq getListItemByIdx

isCycleItem:
lwz r0, 0x5C (r3)
lwz r3, 0x90 (r3)
cmpwi r5, CONTROLLER_CLASSIC
blt isCycleBtnTrig 

li r5, BUTTONBIT_Y_CLASSIC
beq isYHold

li r5, BUTTONBIT_Y_GCN

isYHold:
and. r5, r0, r5
beq end

isCycleBtnTrig:
andc. r0, r0, r3
andis. r3, r0, (BUTTONBIT_UPPERHALF_DPAD_LEFT | BUTTONBIT_UPPERHALF_DPAD_RIGHT)
beq end

andis. r3, r0, BUTTONBIT_UPPERHALF_DPAD_LEFT
bne subtractIndex

addi r4, r4, 1
b isBelowFirstIndex

subtractIndex:
subi r4, r4, 1

isBelowFirstIndex:
cmpwi r4, 0
bge isIndexMax

li r4, ITEM_LIST_LAST_INDEX

isIndexMax:
cmpwi r4, ITEM_LIST_LAST_INDEX
ble storeIndex

li r4, 0

storeIndex:
stb r4, 0xB3 (r29)

addi r3, r29, 0x88
lis r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@h 
ori r12, r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@l 
mtctr r12
bctrl

getListItemByIdx:
bl getIndexItem

itemList:
.byte ITEMSLOT_NONE
.byte ITEMSLOT_GREEN_SHELL
.byte ITEMSLOT_RED_SHELL
.byte ITEMSLOT_BANANA
.byte ITEMSLOT_FAKE_ITEM_BOX
.byte ITEMSLOT_MUSHROOM
.byte ITEMSLOT_TRIPLE_MUSHROOM
.byte ITEMSLOT_BOBOMB
.byte ITEMSLOT_BLUE_SHELL
.byte ITEMSLOT_LIGHTNING
.byte ITEMSLOT_STAR
.byte ITEMSLOT_GOLDEN_MUSHROOM
.byte ITEMSLOT_MEGA_MUSHROOM
.byte ITEMSLOT_BLOOPER
.byte ITEMSLOT_POW_BLOCK
.byte ITEMSLOT_THUNDER_CLOUD
.byte ITEMSLOT_BULLET_BILL
.byte ITEMSLOT_TRIPLE_GREEN_SHELL
.byte ITEMSLOT_TRIPLE_RED_SHELL
.byte ITEMSLOT_TRIPLE_BANANA
itemListEnd:

.balign 4

.set ITEM_LIST_LAST_INDEX, (itemListEnd - itemList) - 1

getIndexItem:
mflr r3
lbz r4, 0xB3 (r29)
lbzx r4, r3, r4
cmpwi r4, ITEMSLOT_NONE
beq end

addi r3, r29, 0x88
li r5, 0
lis r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@h
ori r12, r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@l
mtctr r12
bctrl

end:
lhz r0, 0xC (r29) # Original instruction



# Infinite version
# NTSC-U 8078EDCC
# PAL 80797DD8
# NTSC-J 80797444
# NTSC-K 80786198

# Skips the code if not local player kart, 
# using a Wii Wheel or slot is spinning

# Press D-Pad Left/Right to cycle through items,
# if using Classic Controller or GameCube Controller,
# Y must be held too

# Cycling:
# Increment/decrement the current cycled item index
# and store it in a padding byte
# Wrap it between 0 and the last index of the list
# Clear stock and destroy spawned items from drop
# that haven't dropped yet because of drop delay

# Giving item (Cycling or stock is empty):
# Get the item from the array of items by index and set it to stock, 
# if the item is "No Item", don't set it


.set region, '' # Fill in E (NTSC-U), P (PAL), J (NTSC-K), or K (NTSC-K) within the quotes for your region when compiling. Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x80589BD0
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807ADF94
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807ADEE0
.elseif (region == 'P' || region == 'p')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x805903F4
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC9F4
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BC940
.elseif (region == 'J' || region == 'j')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8058FD74
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807BC060
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807BBFAC
.elseif (region == 'K' || region == 'k')
    .set GetControllerHolder__Q24Kart4LinkCFv, 0x8057E44C
	.set ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv, 0x807AADB4
	.set SetItem__Q24Item15PlayerInventoryF6ItemIdb, 0x807AAD00
.else
    .err
.endif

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
.set ITEMSLOT_POW_BLOCK, 0xD
.set ITEMSLOT_THUNDER_CLOUD, 0xE
.set ITEMSLOT_BULLET_BILL, 0xF
.set ITEMSLOT_TRIPLE_GREEN_SHELL, 0x10
.set ITEMSLOT_TRIPLE_RED_SHELL, 0x11
.set ITEMSLOT_TRIPLE_BANANA, 0x12
.set ITEMSLOT_NONE, 0x14

.set ITEMTYPE_NONE, 0x10

.set ITEMSLOTSTATE_STOPPED, 0

.set BUTTONBIT_UPPERHALF_DPAD_LEFT, 1 << 5   # 0x20
.set BUTTONBIT_UPPERHALF_DPAD_RIGHT, 1 << 6  # 0x40

.set BUTTONBIT_Y_GCN, 1 << 11     # 0x800
.set BUTTONBIT_Y_CLASSIC, 1 << 5  # 0x20

.set CONTROLLER_WIIWHEEL, 0
.set CONTROLLER_CLASSIC, 2

.set KARTITEM_FLAGS_USE_BUTTON_TRIG, 1 << 6 # 0x40

.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

lwz r3, 0 (r29)
lwz r3, 4 (r3)
lwz r3, 0x14 (r3)
andi. r3, r3, KARTFLAGS_LOCAL_PLAYER
beq end

mr r3, r29
lis r12, GetControllerHolder__Q24Kart4LinkCFv@h
ori r12, r12, GetControllerHolder__Q24Kart4LinkCFv@l
mtctr r12
bctrl

lwz r5, 0xC8 (r3)
cmpwi r5, CONTROLLER_WIIWHEEL
beq end

lwz r0, 0x58 (r29)
cmpwi r0, ITEMSLOTSTATE_STOPPED
bne end

lbz r4, 0xB3 (r29)

lwz r0, 0x5C (r3)
lwz r3, 0x90 (r3)
cmpwi r5, CONTROLLER_CLASSIC
blt isCycleBtnTrig 

li r5, BUTTONBIT_Y_CLASSIC
beq isYHold

li r5, BUTTONBIT_Y_GCN

isYHold:
and. r5, r0, r5
beq isStockEmpty

isCycleBtnTrig:
andc. r0, r0, r3
andis. r3, r0, (BUTTONBIT_UPPERHALF_DPAD_LEFT | BUTTONBIT_UPPERHALF_DPAD_RIGHT)
beq isStockEmpty

andis. r3, r0, BUTTONBIT_UPPERHALF_DPAD_LEFT
bne subtractIndex

addi r4, r4, 1
b isBelowFirstIndex

subtractIndex:
subi r4, r4, 1

isBelowFirstIndex:
cmpwi r4, 0
bge isIndexMax

li r4, ITEM_LIST_LAST_INDEX

isIndexMax:
cmpwi r4, ITEM_LIST_LAST_INDEX
ble storeIndex

li r4, 0

storeIndex:
stb r4, 0xB3 (r29)

addi r3, r29, 0x88
lis r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@h 
ori r12, r12, ClearAllAndDestroyDropItems__Q24Item15PlayerInventoryFv@l 
mtctr r12
bctrl

isStockEmpty:
lwz r0, 0x8C (r29)
cmpwi r0, ITEMSLOT_NONE
bne end

getListItemByIdx:
bl getIndexItem

itemList:
.byte ITEMSLOT_NONE
.byte ITEMSLOT_GREEN_SHELL
.byte ITEMSLOT_RED_SHELL
.byte ITEMSLOT_BANANA
.byte ITEMSLOT_FAKE_ITEM_BOX
.byte ITEMSLOT_MUSHROOM
.byte ITEMSLOT_TRIPLE_MUSHROOM
.byte ITEMSLOT_BOBOMB
.byte ITEMSLOT_BLUE_SHELL
.byte ITEMSLOT_LIGHTNING
.byte ITEMSLOT_STAR
.byte ITEMSLOT_GOLDEN_MUSHROOM
.byte ITEMSLOT_MEGA_MUSHROOM
.byte ITEMSLOT_BLOOPER
.byte ITEMSLOT_POW_BLOCK
.byte ITEMSLOT_THUNDER_CLOUD
.byte ITEMSLOT_BULLET_BILL
.byte ITEMSLOT_TRIPLE_GREEN_SHELL
.byte ITEMSLOT_TRIPLE_RED_SHELL
.byte ITEMSLOT_TRIPLE_BANANA
itemListEnd:

.balign 4

.set ITEM_LIST_LAST_INDEX, (itemListEnd - itemList) - 1

getIndexItem:
mflr r3
lbz r4, 0xB3 (r29)
lbzx r4, r3, r4
cmpwi r4, ITEMSLOT_NONE
beq end

addi r3, r29, 0x88
li r5, 0
lis r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@h
ori r12, r12, SetItem__Q24Item15PlayerInventoryF6ItemIdb@l
mtctr r12
bctrl

end:
lhz r0, 0xC (r29) # Original instruction