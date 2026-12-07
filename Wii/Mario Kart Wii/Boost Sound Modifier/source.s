# Game: Mario Kart Wii
# Code: Boost Sound Modifier

# NTSC-U 80701950
# PAL 807082F4
# NTSC-J 80707960
# NTSC-K 806F669C

# Replace dash sound with another ID (star barrier for example)

# To replace other sounds with other sounds, find their index IDs in the revo_kart.brsar file

.set SOUND_DASH, 0x19C
.set SOUND_STAR_BARRIER, 0x110


cmpwi r4, SOUND_DASH
bne end

li r4, SOUND_STAR_BARRIER

end:
stw r31, 0x2C (sp) # Original instruction
