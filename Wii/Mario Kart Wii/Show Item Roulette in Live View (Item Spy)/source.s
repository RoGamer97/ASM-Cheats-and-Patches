# Game: Mario Kart Wii
# Code: Show Item Roulette in Live View (Item Spy)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Remove "LIVE" text by replacing BMG message ID. 
# Not a hook!
# NTSC-U 80842620
# PAL 807EFA44
# NTSC-J 807EF0B0
# NTSC-K 807DDE04
# Replace 'li r4, 0x539' (LIVE text BMG ID) with 'li r4, 0' (Empty/invalid text)
# Removing the "LIVE message" HUD element from Live View Layout also removes the 
# "You'll join the next race. Please wait a moment..." text, so replace "LIVE" BMG 
# ID with empty BMG ID to only remove that part



# Add Item Window HUD element to VS Live View Layout
# NTSC-U 80602700
# PAL 806335B4
# NTSC-J 80632D00
# NTSC-K 806219AC

# ORRs the item window HUD element to VS live view
# for it to appear

# Hooking instead of modifying the load directly to make
# it compatible with Show Position in Live View code on the go


.set HUDELEMENTSBIT_ITEM_WINDOW, 1 << 6 # 0x40


ori r3, r3, HUDELEMENTSBIT_ITEM_WINDOW
blr # Original instruction



# Add Item Window HUD element to Battle Live View Layout
# NTSC-U 80602670
# PAL 80633524
# NTSC-J 80632C70
# NTSC-K 8062191C

# ORRs the item window HUD element to Battle live view
# for it to appear

# Hooking instead of modifying the load directly to make
# it compatible with Show Battle Score in Live View code 
# on the go


.set HUDELEMENTSBIT_ITEM_WINDOW, 1 << 6 # 0x40


ori r3, r3, HUDELEMENTSBIT_ITEM_WINDOW
blr # Original instruction



# Prevent/Fix Squished and Frozen Rotating Item Window HUD 
# NTSC-U 807E4E44
# PAL 807EF154
# NTSC-J 807EE7C0
# NTSC-K 807DD514

# There are bugs with the item window HUD:
# One causes the roulette to be "squised" when it ends prematurely/too early
# because when the roulette starts spinning, it's squished and slowly expands.

# This can be seen by using item roulette related hacks like Instant Item Receive.
# The other one causes the roulette to be completely "frozen" when spinning, as if 
# the game froze

# The first issue is caused when the player you're watching has an item rotating and
# you switch the camera to a player who has a decided item
# The second issue is caused by the same reason as the first, but a bit differently.

# Set squishness to zero if it's too squished, to unsquish it.
# If rotating item window is visible, override the saved item count with 0 to force
# updating the item window, unfreezing it

# The part of the function this code is hooked at only runs if the player has an item
# on stock, where normally it is impossible for item window to be that squished
# or 2nd item window to be visible


.set ITEMWINDOW_MAX_SQUISH_FOR_FIX_FLOAT_UPPERHALF, 0x4160


lwz r0, 0x19C (r28) # Original instruction

lwz r4, 0xA0 (r28)
lhz r3, 0x208 (r4)
cmpwi r3, ITEMWINDOW_MAX_SQUISH_FOR_FIX_FLOAT_UPPERHALF
blt isSecondItemWindowVisible

li r3, 0
stw r3, 0x200 (r4)
stw r3, 0x208 (r4)

isSecondItemWindowVisible:
lwz r4, 0x1B0 (r28)
lbz r4, 0xBB (r4)
cmpwi r4, 0
beq end

li r0, 0

end:



# Calculate network player item slot
# NTSC-U 8065EC1C
# PAL 8065DF94
# NTSC-J 8065D600
# NTSC-K 8064C2AC

# Replicates clientsided item slot and stock for etwork player
# based on what item and network slot state is received from them.
# Clientsided item slot and stock is never set for network players

# Skips the code if not in Live View

# Loads received item and state. Replace item with Mushroom if it's
# "No Item" (for network request fail) or invalid IDs


# If network slot state is empty, clear clientsided slot spin (if spinning) and stock (if not empty)

# If network slot state is request or request done, the player's slot is spinning, start a clientsided
# spin (if it's not spinning), by calling the start spin function, then after the call, replace the
# item to be decided with the received item, set the current spin time to infinite (negative) to never allow 
# the spin to end and set the item window "screen ID" to -1 to not allow item spin and decide sounds.

# If network slot state is above request done (one of the 3 stocks or request fail), the player has an item.
# Calculate slot and stock:
# If clientsided slot is not spinning, calculate stock item count by subtracting 7 with the current 
# network slot state (4 is for 3 stock items, 5 is for 2 stock items and 6 is for 1 stock item), 
# 7 - state = amount of items (7 - 6 = 1 | 7 - 5 = 2 | 7 - 4 = 3).
# If the netowrk slot state is request fail (item limit reached or item denied by a player),
# the player receives a Mushroom or Triple Mushrooms, but the sent item is the"No Item", which
# was replaced with Mushroom earlier in the hook. If the clientsided stock item is Triple Mushroom, 
# skip updating it, as the actual mushroom count is unknown (the state is always 7). Mushrooms won't be seen
# being used, and the stock will only clear once empty. If it's not, set stock amount to 1.
# If it's not request fail, check if network stock item and amount is the same as clientsided one, if it isn't,
# update stock by setting item and new amount

# Also calculate the Bullet's "fake" item. If the kart is in a Bullet, set the "fake" item to Bullet if it's not, 
# and then set it to "No Item" if not in a Bullet.
# This is calculated for every network slot state to avoid desyncs in case of lag

# Interesting info: Players that use regular item hacks will send that their request failed, so you'll see a mushroom
# on their slot


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling! Lowercase letters can also be used.

.if (region == 'E' || region == 'e')
    .set ItemSlot__startSlot, 0x807AB550
    .set ItemSlot__setFakeStockItem, 0x807ABB70
	.set Clear__Q24Item14PlayerRouletteFv, 0x807AB8F0
    .set SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib, 0x807ADEA8
	.set ClearAll__Q24Item15PlayerInventoryFv, 0x807ADF60
    .set sInstance__Q24Kart7Manager, 0x809BD110
    .set sInstance__8Racedata, 0x809B8F68
    .set sInstance__8Raceinfo, 0x809B8F70
    .set sInstance__Q24Item7Manager, 0x809BEE20
.elseif (region == 'P' || region == 'p')
    .set ItemSlot__startSlot, 0x807B9FB0
    .set ItemSlot__setFakeStockItem, 0x807BA5D0
	.set Clear__Q24Item14PlayerRouletteFv, 0x807BA350
    .set SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib, 0x807BC908
	.set ClearAll__Q24Item15PlayerInventoryFv, 0x807BC9C0
    .set sInstance__Q24Kart7Manager, 0x809C18F8
    .set sInstance__8Racedata, 0x809BD728
    .set sInstance__8Raceinfo, 0x809BD730
    .set sInstance__Q24Item7Manager, 0x809C3618
.elseif (region == 'J' || region == 'j')
    .set ItemSlot__startSlot, 0x807B961C
    .set ItemSlot__setFakeStockItem, 0x807B9C3C
	.set Clear__Q24Item14PlayerRouletteFv, 0x807B99BC
    .set SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib, 0x807BBF74
	.set ClearAll__Q24Item15PlayerInventoryFv, 0x807BC02C
    .set sInstance__Q24Kart7Manager, 0x809C0958
    .set sInstance__8Racedata, 0x809BC788
    .set sInstance__8Raceinfo, 0x809BC790
    .set sInstance__Q24Item7Manager, 0x809C2678
.elseif (region == 'K' || region == 'k')
    .set ItemSlot__startSlot, 0x807A8370
    .set ItemSlot__setFakeStockItem, 0x807A8990
	.set Clear__Q24Item14PlayerRouletteFv, 0x807A8710
    .set SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib, 0x807AACC8
	.set ClearAll__Q24Item15PlayerInventoryFv, 0x807AAD80
    .set sInstance__Q24Kart7Manager, 0x809AFF38
    .set sInstance__8Racedata, 0x809ABD68
    .set sInstance__8Raceinfo, 0x809ABD70
    .set sInstance__Q24Item7Manager, 0x809B1C58
.else
    .err
.endif

.set GAMETYPE_LIVE_VIEW, 6

.set ITEMSLOT_NET_STATE_EMPTY, 0
.set ITEMSLOT_NET_STATE_REQUEST, 1
.set ITEMSLOT_NET_STATE_REQUEST_DONE, 2
.set ITEMSLOT_NET_STATE_STOPPED, 3
.set ITEMSLOT_NET_STATE_STOCK_3, 4
.set ITEMSLOT_NET_STATE_STOCK_2, 5
.set ITEMSLOT_NET_STATE_STOCK_1, 6
.set ITEMSLOT_NET_STATE_REQUEST_FAIL, 7

.set ITEMSLOT_MUSHROOM, 4
.set ITEMSLOT_TRIPLE_MUSHROOM, 5
.set ITEMSLOT_THUNDER_CLOUD, 0xE
.set ITEMSLOT_BULLET_BILL, 0xF
.set ITEMSLOT_NONE, 0x14

.set ITEMSLOTSTATE_STOPPED, 0
.set ITEMSLOTSTATE_LAST_SPIN, 2

.set ITEMSLOT_INITIAL_ROTATE_TIMER, 32768

.set INVALID_WINDOW_SCREEN_ID, -1

.set KARTSTATUSBIT_C_UPPERHALF_BULLET, 1 << 11 # 0x800 (Upper bit, full bit is checked as 0x8000000)


stwu sp, -0x80 (sp)
stmw r3, 8 (sp)

lis r12, sInstance__8Racedata@ha
lwz r11, sInstance__8Racedata@l (r12)
lwz r11, 0xB74 (r11)
cmpwi r11, GAMETYPE_LIVE_VIEW
bne end

lbz r28, 0x11 (r3)
lbz r31, 0x13 (r3)

cmpwi r28, ITEMSLOT_NONE
blt getItemPtr

li r28, ITEMSLOT_MUSHROOM


getItemPtr:
lwz r30, sInstance__Q24Item7Manager@l (r12)
lwz r30, 0x14 (r30)
mulli r11, r26, 0x248
add r30, r30, r11
lwz r3, 0x58 (r30)

isNetworkItemSlotEmpty:
cmpwi r31, ITEMSLOT_NET_STATE_EMPTY
beq clearSlotAndItem

cmpwi r31, ITEMSLOT_NET_STATE_REQUEST_DONE
bgt updateSlotAndStock

cmpwi r3, ITEMSLOTSTATE_STOPPED
bne calcFakeKillerItem

addi r3, r30, 0x54
li r4, 0
lwz r5, sInstance__8Raceinfo@l (r12)
lwz r5, 0xC (r5)
mulli r6, r26, 4
lwzx r5, r5, r6
lbz r5, 0x20 (r5)
li r6, 0
li r7, 0
lis r12, ItemSlot__startSlot@h
ori r12, r12, ItemSlot__startSlot@l
mtctr r12
bctrl

stw r28, 0x74 (r30)

lis r3, ITEMSLOT_INITIAL_ROTATE_TIMER
stw r3, 0x5C (r30)

li r3, INVALID_WINDOW_SCREEN_ID
stw r3, 0x234 (r30)

li r4, ITEMSLOT_NONE
b isSameFakeStockItem


clearSlotAndItem:
cmpwi r3, ITEMSLOTSTATE_STOPPED
beq isSlotEmpty

clearSlot:
addi r3, r30, 0x54
lis r12, Clear__Q24Item14PlayerRouletteFv@h
ori r12, r12, Clear__Q24Item14PlayerRouletteFv@l
mtctr r12
bctrl

isSlotEmpty:
lwz r3, 0x8C (r30)
cmpwi r3, ITEMSLOT_NONE
beq calcFakeKillerItem

addi r3, r30, 0x88
lis r12, ClearAll__Q24Item15PlayerInventoryFv@h
ori r12, r12, ClearAll__Q24Item15PlayerInventoryFv@l
mtctr r12
bctrl
b calcFakeKillerItem

updateSlotAndStock:
cmpwi r3, ITEMSLOTSTATE_STOPPED
beq updateStock

cmpwi r3, ITEMSLOTSTATE_LAST_SPIN
beq calcFakeKillerItem

lwz r3, 0x74 (r30)
cmpwi r3, ITEMSLOT_THUNDER_CLOUD
beq clearSlot

li r3, ITEMSLOTSTATE_LAST_SPIN
stw r3, 0x58 (r30)
b calcFakeKillerItem

updateStock:
lwz r3, 0x8C (r30)
mr r4, r28
subfic r5, r31, 7
li r6, 0

cmpwi r31, ITEMSLOT_NET_STATE_REQUEST_FAIL
bne isSameStockAsNetwork

cmpwi r3, ITEMSLOT_TRIPLE_MUSHROOM
beq calcFakeKillerItem

li r5, 1
li r6, 1

isSameStockAsNetwork:
cmpw r3, r4
bne setStockItemWithCount

lwz r3, 0x90 (r30)
cmpw r3, r5
beq calcFakeKillerItem

setStockItemWithCount:
addi r3, r30, 0x88
lis r12, SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib@h
ori r12, r12, SetItemWithCount__Q24Item15PlayerInventoryF6ItemIdib@l
mtctr r12
bctrl

calcFakeKillerItem:
li r4, ITEMSLOT_NONE

lwz r3, 0 (r30)
lwz r3, 4 (r3)
lwz r3, 0xC (r3)
andis. r3, r3, KARTSTATUSBIT_C_UPPERHALF_BULLET
beq isSameFakeStockItem

setEmptyDisplayItem:
li r4, ITEMSLOT_BULLET_BILL

isSameFakeStockItem:
lwz r3, 0x78 (r30)
cmpw r3, r4
beq end

addi r3, r30, 0x54
lis r12, ItemSlot__setFakeStockItem@h
ori r12, r12, ItemSlot__setFakeStockItem@l
mtctr r12
bctrl

end:
lmw r3, 8 (sp)
addi sp, sp, 0x80

lbz r0, 0x13 (r3) # Original instruction