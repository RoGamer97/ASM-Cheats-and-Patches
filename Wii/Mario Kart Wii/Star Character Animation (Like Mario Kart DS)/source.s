# Game: Mario Kart Wii
# Code: MKDS Star Character Animation
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.

# NTSC-U 807BE87C
# PAL 807CD2DC
# NTSC-J 807CC948
# NTSC-K 807BB69C

# Forces the 1st place win animation
# if kart is in a Star


.set CHARACTER_ANIMATION_WIN_1ST, 8

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15 # 0x8000 (Upper bit, full bit is checked as 0x80000000)


lhz r0, 0xF6 (r31) # Original instruction

lwz r12, 0 (r31)
lwz r12, 4 (r12)
lwz r12, 8 (r12)
andis. r12, r12, KARTSTATUSBIT_8_UPPERHALF_STAR
beq end

li r0, CHARACTER_ANIMATION_WIN_1ST
sth r0, 0xF6 (r31)

end: