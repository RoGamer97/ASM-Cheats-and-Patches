# Game: Mario Kart Wii
# Code: Night Time Courses (Like Old Texture Hacks)
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# Remove skybox and set night time bool based on course
# NTSC-U 807852B8
# PAL 8078E2C4
# NTSC-J 8078D930
# NTSC-K 8077C684

# If model being loaded is skybox model (vrcorn_model),
# iterate through array of unaffected courses and check
# if current course is in the list, if it isn't, 
# override skybox model scale with 0.0 to remove it and
# store night bool to free address in memory

# Since skybox is removed, void is visible, its color will
# be changed in a later hook


.set region, '' #Fill in E, P, J, or K within the quotes for your region when compiling (E for NTSC-U, P for PAL, J for NTSC-J, K for NTSC-K). Lowercase letters can also be used.

.if (region == 'e' || region == 'E')
        .set sInstance__8Racedata, 0x809B8F68
.elseif (region == 'p' || region == 'P')
        .set sInstance__8Racedata, 0x809BD728
.elseif (region == 'j' || region == 'J' )
        .set sInstance__8Racedata, 0x809BC788
.elseif (region == 'k' || region == 'K' )
        .set sInstance__8Racedata, 0x809ABD68
.else
        .err
.endif

.set COURSE_MOONVIEW_HIGHWAY, 0xA
.set COURSE_RAINBOW_ROAD, 0xD
.set COURSE_SNES_GHOST_VALLEY_2, 0x19
.set COURSE_CHAIN_CHOMP_WHEEL, 0x22
.set COURSE_FUNKY_STADIUM, 0x23
.set COURSE_DS_TWILIGHT_HOUSE, 0x26
.set COURSE_N64_SKYSCRAPER, 0x29
.set COURSE_GALAXY_COLOSSEUM, 0x36

.set END_OF_LIST, 0xFF

.set STRING_VR, 0x7672

lfs f0, 0x220 (r4) # Original instruction

lhz r12, 0 (r27)
cmpwi r12, STRING_VR
bne end

bl unaffectedCourses

.byte COURSE_MOONVIEW_HIGHWAY
.byte COURSE_RAINBOW_ROAD
.byte COURSE_SNES_GHOST_VALLEY_2
.byte COURSE_CHAIN_CHOMP_WHEEL
.byte COURSE_FUNKY_STADIUM
.byte COURSE_DS_TWILIGHT_HOUSE
.byte COURSE_N64_SKYSCRAPER
.byte COURSE_GALAXY_COLOSSEUM
.byte END_OF_LIST

.balign 4

unaffectedCourses:
mflr r4

li r0, 0

loop:
lbz r12, 0 (r4)
cmpwi r12, END_OF_LIST
beq setNightBool

lis r11, sInstance__8Racedata@ha
lwz r11, sInstance__8Racedata@l (r11)
lwz r11, 0xB68 (r11)
cmpw r11, r12
beq storeNightBool

addi r4, r4, 1
b loop

setNightBool:
li r0, 1

fsubs f0, f0, f0

storeNightBool:
lis r11, 0x8000
stb r0, 0x1630 (r11)

end:



# Force dark screen
# NTSC-U 8054A298
# PAL 8054F7D4
# NTSC-J 8054F154
# NTSC-K 8053D82C

# Force dark course/screen if night bool is true.
# Same darkening thing as Lightning, but darker


lfs f1, 0x24 (r3) # Original instruction

lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
beq end

bl darkness

.float 130

darkness:
mflr r12

lfs f1, 0 (r12)
stfs f1, 0x24 (r3)

end:



# Disable Lightning flash/darknening
# NTSC-U 80549C74
# PAL 8054F1B0
# NTSC-J 8054EB30
# NTSC-K 8053D208

# Disables Lightning flash/darkening
# if night bool is true


lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
bnelr

stwu sp, -0x30 (sp) # Original instruction



# Change void color to dark blue
# NTSC-U 80240074
# PAL 80240F30
# NTSC-J 80240E50
# NTSC-K 802412A4

# Sets the void color to dark blue
# instead of black, because skybox
# is removed, so void is visible


.set COLOR_BLUE, 0x45


lbz r5, 0x16 (r3) # Original instruction

lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
beq end

li r5, COLOR_BLUE

end:



# Set shadow KCL bit
# NTSC-U 807AF078
# PAL 807BDAD8
# NTSC-J 807BD144
# NTSC-K 807ABE98

# Sets shadow KCL bit if night bool is true,
# for darker driver and kart

# Prevent setting the bit for water/lava spash,
# since it removes the effect for some reason


lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
beq end

andis. r4, r4, 1
bne end # Water/lava
 
ori r5, r5, 0x100

end:
sth r5, 4 (r3) # Original instruction



# Prevent shadow change by shadow KCL
# NTSC-U 8055C9C0
# PAL 80560D40
# NTSC-J 805606C0
# NTSC-K 8054ED98

# Prevents course shadow KCL from changing
# driver and kart, to always have the same
# shadow, if night bool is true

# Will still be affected by forced shadow bit


lfs f2, 0x28 (r3) # Original instruction

lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
beq end

fsubs f1, f1, f1

end:




# Remove specific objects
# NTSC-U 80813480
# PAL 80826F94
# NTSC-J 80826600
# NTSC-K 80815354

# Replace specific objects with unused
# BlackHole object (Nothing) if night
# bool is true

# Done because some objects don't match
# the night atmosphere, like the sun


.set OBJECT_SOUND_AUDIENCE, 0xD
.set OBJECT_SUN, 0x6F  
.set OBJECT_SKYSHIP, 0xD2
.set OBJECT_SEAGULL, 0xE3   
.set OBJECT_BIRD, 0xED
.set OBJECT_HEYHO2, 0x149    
.set OBJECT_TRUCKCHIMSMK, 0x14C
.set OBJECT_MIIOBJ01, 0x14D    
.set OBJECT_MIIOBJ02, 0x14E
.set OBJECT_MIIOBJ03, 0x14F
.set OBJECT_MONTE_A, 0x165
.set OBJECT_SHMII_OBJ01, 0x167
.set OBJECT_SHMII_OBJ02, 0x168
.set OBJECT_SHMII_OBJ03, 0x169
.set OBJECT_DK_MIIOBJ00, 0x16C
.set OBJECT_BLACKHOLE, 0x179
.set OBJECT_CARB, 0x181
.set OBJECT_GROUP_MONTE_A, 0x185
.set OBJECT_GROUP_ENEMY_B, 0x2BD
.set OBJECT_GROUP_ENEMY_C, 0x2BE
.set OBJECT_TRUCKCHIMSMK_W, 0x2C0
.set OBJECT_GROUP_ENEMY_A, 0x2C3
.set OBJECT_GROUP_ENEMY_E, 0x2C8
.set OBJECT_GROUP_MONTE_L, 0x2C9
.set OBJECT_GROUP_ENEMY_F, 0x2CA
.set OBJECT_FLASH_L, 0x2D0
.set OBJECT_FLASH_B, 0x2D1     
.set OBJECT_FLASH_W, 0x2D2
.set OBJECT_FLASH_M, 0x2D3 
.set OBJECT_MIIOBJD01, 0x2E8
.set OBJECT_MIIOBJD02, 0x2E9
.set OBJECT_MIIOBJD03, 0x2EA   
.set OBJECT_MARE_A, 0x2EB
.set OBJECT_MARE_B, 0x2EC            
.set END_OF_LIST, 0xFFFF


lhz r5, 0 (r3) # Original instruction

lis r12, 0x8000
lbz r12, 0x1630 (r12)
cmpwi r12, 0
beq end

bl objectsToRemove

.hword OBJECT_SOUND_AUDIENCE
.hword OBJECT_SUN
.hword OBJECT_SKYSHIP
.hword OBJECT_SEAGULL
.hword OBJECT_BIRD
.hword OBJECT_HEYHO2
.hword OBJECT_TRUCKCHIMSMK
.hword OBJECT_MIIOBJ01
.hword OBJECT_MIIOBJ02
.hword OBJECT_MIIOBJ03
.hword OBJECT_MONTE_A
.hword OBJECT_SHMII_OBJ01
.hword OBJECT_SHMII_OBJ02
.hword OBJECT_SHMII_OBJ03
.hword OBJECT_DK_MIIOBJ00
.hword OBJECT_CARB
.hword OBJECT_GROUP_MONTE_A
.hword OBJECT_GROUP_ENEMY_B
.hword OBJECT_GROUP_ENEMY_C
.hword OBJECT_TRUCKCHIMSMK_W
.hword OBJECT_GROUP_ENEMY_A
.hword OBJECT_GROUP_ENEMY_E
.hword OBJECT_GROUP_MONTE_L
.hword OBJECT_GROUP_ENEMY_F
.hword OBJECT_FLASH_L
.hword OBJECT_FLASH_B 
.hword OBJECT_FLASH_W
.hword OBJECT_FLASH_M
.hword OBJECT_MIIOBJD01
.hword OBJECT_MIIOBJD02
.hword OBJECT_MIIOBJD03 
.hword OBJECT_MARE_A
.hword OBJECT_MARE_B
.hword END_OF_LIST

.balign 4

objectsToRemove:
mflr r12

loop:
lhz r11, 0 (r12)
cmplwi r11, END_OF_LIST
beq end

cmpw r5, r11
beq removeObject

addi r12, r12, 2
b loop

removeObject:
li r5, OBJECT_BLACKHOLE
sth r5, 0 (r3)

end: