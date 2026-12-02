# Game: Mario Kart Wii
# Code: Fix Pocha Water Splash Effect Reactivation

# NTSC-U 80696F20
# PAL 8069B3A8
# NTSC-J 8069AA14
# NTSC-K 80689750

# Increments a timer in padding byte if splash
# effect is active, and resets splash active
# bool after time delay to allow new splash
# to happen


.set SPLASH_DELAY_TIMER, 60

lbz r31, 0x78 (r3)
cmpwi r31, 0
beq storeTimer

lbz r31, 0xE (r3)
addi r31, r31, 1
cmpwi r31, SPLASH_DELAY_TIMER
blt storeTimer

li r31, 0
stb r31, 0x78 (r3)

storeTimer:
stb r31, 0xE (r3)

mr r31, r3 # Original instruction