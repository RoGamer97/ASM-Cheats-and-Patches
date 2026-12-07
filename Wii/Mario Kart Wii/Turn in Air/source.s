# Game: Mario Kart Wii
# Code: Turn in Air


# Source for local player only

# Turn 

# Allow turning in air part 1
# NTSC-U 8057418C
# PAL 8057A9F0
# NTSC-J 8057A370
# NTSC-K 80568A48

# Overrides the loaded kart status
# bit with zero for local player,
# for air check, to skip code that
# prevents turning in air


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r0, 4 (r4) # Original instruction

lwz r5, 0x14 (r4)
andi. r5, r5, KARTFLAGS_LOCAL_PLAYER
beq end

li r0, 0

end:



# Allow turning in air part 2
# NTSC-U 80576160
# PAL 8057C9C4
# NTSC-J 8057C344
# NTSC-K 8056AA1C

# Overrides the loaded kart status
# bit with zero for local player,
# for air check, to skip code that
# prevents turning in air


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r5, 0x14 (r4)
andi. r5, r5, KARTFLAGS_LOCAL_PLAYER
beq end

ori r8, r8, 0x8000 # TODO

end:
rlwinm. r0, r8, 0, 16, 16 # Original instruction



# Don't lock turning when in a hop
# NTSC-U 8057411C
# PAL 8057A980
# NTSC-J 8057A300
# NTSC-K 805689D8


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2


lwz r0, 0x14 (r10)
andi. r0, r0, KARTFLAGS_LOCAL_PLAYER
beq end

li r11, 0

end:
rlwinm. r0, r11, 0, 12, 12 # Original instruction



# Direction 

# Go to facing direction in air
# NTSC-U 80573A24
# PAL 8057A288
# NTSC-J 80579C08
# NTSC-K 805682E0

# ORRs the Bullet bit to the loaded
# kart status bits for the Bullet check,
# for local player kart, to allow 
# going to the direction the kart 
# is facing while in air, as if kart 
# is in a Bullet


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

set KARTSTATUSBIT_UPPERHALF_BULLET, 1 << 11 # 0x800 (Upper bit, full bit is checked as 0x8000000)


lwz r3, 0xC (r5) # Original instruction

lwz r0, 0x14 (r5)
andi. r0, r0, KARTFLAGS_LOCAL_PLAYER
beq end

oris r3, r3, KARTSTATUSBIT_UPPERHALF_BULLET
 
end: