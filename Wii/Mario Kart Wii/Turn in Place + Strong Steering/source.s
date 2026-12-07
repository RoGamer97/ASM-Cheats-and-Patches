# Game: Mario Kart Wii
# Code: Turn in Place


# Source for local player only


# NTSC-U 80575F38
# PAL 8057C79C
# NTSC-J 8057C11C 
# NTSC-K 8056A7F4

# ORRs the standstill miniturbo bit
# to loaded kart status bits, if local
# player kart, to always execute standstill
# miniturbo turning code


.set KARTFLAGS_LOCAL_PLAYER, 1 << 1 # 2

.set KARTSTATUSBIT_8_STANDSTILL_MINITURBO, 1 <<  9 # 0x200


lwz r8, 8 (r4) # Original instruction

lwz r0, 0x14 (r4)
andi. r0, r0, KARTFLAGS_LOCAL_PLAYER
beq end

oris r8, r8, KARTSTATUSBIT_8_STANDSTILL_MINITURBO

end:
