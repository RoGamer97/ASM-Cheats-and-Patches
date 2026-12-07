# Game: Mario Kart Wii
# Code: Trickable Cannons
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 8057E38C
# PAL 80584BB0
# NTSC-J  80584530
# NTSC-K 80572C08

# Sets the "can trick" bit together with
# cannon bit to allow tricking on cannon enter

.set KARTSTATUSBIT_8_CANNON, 1 << 4 			  # 0x10
.set KARTSTATUSBIT_8_UPPERHALF_CAN_TRICK, 1 << 14 # 0x4000

ori r0, r0, KARTSTATUSBIT_8_CANNON # Original instruction
oris r0, r0, KARTSTATUSBIT_8_UPPERHALF_CAN_TRICK