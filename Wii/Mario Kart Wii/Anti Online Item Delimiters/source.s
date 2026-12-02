# Game: Mario Kart Wii
# Code: Anti Online Item Delimiters
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 80788940
# PAL 8079194C
# NTSC-J 80790FB8
# NTSC-K 8077FD0C

# Overrides the received dragged item ID with none if
# the received item is illegal/undraggable, to prevent
# it from being activated on your end


.set ITEMSLOT_MUSHROOM, 4
.set ITEMSLOT_TRIPLE_MUSHROOM, 5
.set ITEMSLOT_LIGHTNING, 8
.set ITEMSLOT_BULLET_BILL, 0xF
.set ITEMSLOT_NONE, 0x14

mr r31, r3 # Original instruction

cmpwi r31, ITEMSLOT_MUSHROOM
beq replace

cmpwi r31, ITEMSLOT_TRIPLE_MUSHROOM
beq replace

cmpwi r31, ITEMSLOT_LIGHTNING
blt end

cmpwi r31, ITEMSLOT_BULLET_BILL
bgt end

replace:
li r31, ITEMSLOT_NONE

end:
