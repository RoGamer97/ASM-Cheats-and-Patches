# Game: Mario Kart Wii
# Code: Disable Boundaries
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# Local Player Only 

# NTSC-U 8056ECB0
# PAL 80573B00
# NTSC-J 80573480
# NTSC-K 80561B58

# Clears the out of bounds cameras and
# returns from out of bounds function
# for local player kart, to avoid
# starting out of bounds


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTCAMERAFLAGS_OOB1, 1 << 3 # 8
.set KARTCAMERAFLAGS_OOB2, 1 << 4 # 0x10


lwz r11, 4 (r3)
lwz r12, 4 (r11)
lwz r12, 0x14 (r12)
andi. r12, r12, KARTFLAGS_LOCAL_PLAYER
beq end

lwz r11, 0x24 (r11)
lhz r12, 0x334 (r11)
andi. r12, r12, ~(KARTCAMERAFLAGS_OOB1 | KARTCAMERAFLAGS_OOB2) & 0xFFFF
sth r12, 0x334 (r11)
blr

end:
stwu sp, -0x20 (sp) # Original instruction



# Everyone

# NTSC-U 8056ECB0
# PAL 80573B00
# NTSC-J 80573480
# NTSC-K 80561B58


# Clears the out of bounds cameras and
# returns from out of bounds function
# to avoid starting out of bounds

# Doesn't clear out of bounds camera
# if camera is nullptr (not local
# player kart)


.set KARTCAMERAFLAGS_OOB1, 1 << 3 # 8
.set KARTCAMERAFLAGS_OOB2, 1 << 4 # 0x10


lwz r11, 4 (r3)

lwz r11, 0x24 (r11)
cmpwi r11, 0
beqlr

lhz r12, 0x334 (r11)
andi. r12, r12, ~(KARTCAMERAFLAGS_OOB1 | KARTCAMERAFLAGS_OOB2) & 0xFFFF
sth r12, 0x334 (r11)
blr
