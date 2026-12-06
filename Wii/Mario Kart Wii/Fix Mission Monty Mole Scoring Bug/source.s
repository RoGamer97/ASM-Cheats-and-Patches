# Game: Mario Kart Wii
# Code: Fix Tournament/Mission Monty Mole Scoring Bug


# NTSC-U 806B5D6C
# PAL 806BA1F4
# NTSC-J 806B9860
# NTSC-K 806A859C

# Overrides the loaded gamemode with GP in 
# Monty Mole damage function if kart is not in 
# Star, Mega, or Bullet.
# It skips adding points if gamemode is not Tournament/Mission


.set GAMEMODE_GP, 0

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15 # 0x8000 (Upper bit, full bit is checked as 0x80000000)
.set KARTSTATUSBIT_C_UPPERHALF_BULLET, 1 << 11 # 0x800 (Upper bit, full bit is checked as 0x8000000)
.set KARTSTATUSBIT_C_MEGA, 1 << 15 # 0x8000

lwz r0, 0xB70 (r6) # Original instruction

lwz r12, 0 (r30)
lwz r12, 4 (r12)
lwz r11, 8 (r12)
andis. r11, r11, KARTSTATUSBIT_8_UPPERHALF_STAR
bne end

lwz r12, 0xC (r12)
lis r11, KARTSTATUSBIT_C_UPPERHALF_BULLET
ori r11, r11, KARTSTATUSBIT_C_MEGA
and. r12, r12, r11
bne end

li r0, GAMEMODE_GP

end: