# Game: Mario Kart Wii
# Code: Moving Road Doesn't Move Kart

# Waterfall
# NTSC-U 80591614
# PAL 80597E38
# NTSC-J 805977B8
# NTSC-K 80585E90

# ORRs the star bit to the loaded
# kart status bits, if local player
# kart, to skip moving code for
# waterfall


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15 # 0x8000 (Upper bit, full bit is checked as 0x80000000)


lwz r0, 8 (r3) # Original instruction

lwz r3, 0x14 (r3)
andi. r3, r3, KARTFLAGS_LOCAL_PLAYER
beq end

lis r0, KARTSTATUSBIT_8_UPPERHALF_STAR

end:



# Conveyer Belt and Escalator
# NTSC-U 80591344
# PAL 80597B68
# NTSC-J 805974E8
# NTSC-K 80585BC0

# ORRs the star bit to the loaded
# kart status bits, if local player
# kart, to skip moving code for
# conveyer belts and escalators


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTSTATUSBIT_8_UPPERHALF_STAR, 1 << 15 # 0x8000 (Upper bit, full bit is checked as 0x80000000)


lwz r0, 8 (r4) # Original instruction

lwz r3, 0x14 (r4)
andi. r3, r3, KARTFLAGS_LOCAL_PLAYER
beq end

lis r0, KARTSTATUSBIT_8_UPPERHALF_STAR

end: