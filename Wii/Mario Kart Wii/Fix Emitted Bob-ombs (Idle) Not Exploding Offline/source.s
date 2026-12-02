# Game: Mario Kart Wii
# Code: Fix Emitted Bob-ombs (Idle) Not Exploding Offline
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8079E164
# PAL 807A7170
# NTSC-J 807A67DC
# NTSC-K 80795530

# Replaces Bob-omb behavior with dropped when
# emitted from object to avoid being idle,
# and also set a custom explosion tiemr for 
# customization


.set ITEMTYPE_BOB_OMB, 9

.set TIME_UNTIL_EXPLOSION, 5 * 60 # 5 seconds

lwz r4, 4 (r30)
cmpwi r4, ITEMTYPE_BOB_OMB
bne end

li r0, TIME_UNTIL_EXPLOSION
stw r0, 0x1DC (r30)

lwz r0, -0xFC (r5)

end:
stw r0, 0x170 (r30) # Original instruction