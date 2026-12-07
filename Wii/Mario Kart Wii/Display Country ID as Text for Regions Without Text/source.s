# Game: Mario Kart Wii
# Code: Display Country ID as Text for Regions Without Text

# Force no text entry strings to have entry (so string code can execute) and force text replacement
# NTSC-U 805C1260
# PAL 805CDD80
# NTSC-J 805CD65C
# NTSC-K 805BBD40

# Forces country IDs that have no entries in .bmg
# to have empty entries, so that it can be recognized
# for string replacement

# Also force some existing unused country BMG IDs that have 
# entries but no text to be part of the replacement

# Move BMG ID to r22 to check it in the other hook


.set BGMID_FIRST_COUNTRY_STRING, 5600
.set BGMID_LAST_COUNTRY_STRING, 5855

.set BMGID_TAIWAN_COUNTRY, 5728
.set BGMID_HONK_KONG_COUNTRY, 5744
.set BGMID_MACAO_COUNTRY, 5745
.set BGMID_CHINA_COUNTRY, 5760

.set END_OF_LIST, 0


mr r20, r3 # Original instruction

cmpwi r14, BGMID_FIRST_COUNTRY_STRING
blt end
cmpwi r14, BGMID_LAST_COUNTRY_STRING
bgt end

bl existingEmptyStrings

.hword BMGID_TAIWAN_COUNTRY
.hword BGMID_HONK_KONG_COUNTRY
.hword BGMID_MACAO_COUNTRY
.hword BGMID_CHINA_COUNTRY
.hword BGMID_FIRST_COUNTRY_STRING
.hword END_OF_LIST

existingEmptyStrings:
mflr r22

loop:
lhz r12, 0 (r22)

cmpwi r12, END_OF_LIST
beq isNull

cmpw r12, r14
beq forceReplacement

addi r22, r22, 2
b loop

isNull:
cmpwi r20, -1
bne end

forceReplacement:
li r20, 2
mr r22, r14

end:



# Set country ID as text for countries without text
# NTSC-U 805C12A8
# PAL 805CDDC8
# NTSC-J 805CD6A4
# NTSC-K 805BBD88

# Checks if current BMG ID matches with replaced one
# in r22, if it does, it's text that should be replaced

# Call swprintf and pass initial country BMG ID - current
# to get the correct country ID, as then set text to returned
# string, to replace text with country ID


.set region, '' #Fill in E, P, J, or K within the quotes for your region when Compiling! Lowercase letters can also be used.

.if (region == 'E' || region == 'e') # RMCE
    .set swprintf, 0x80016CB4
.elseif (region == 'P' || region == 'p') # RMCP
    .set swprintf, 0x80017814
.elseif (region == 'J' || region == 'j') # RMCJ
    .set swprintf, 0x80017738
.elseif (region == 'K' || region == 'k') # RMCK
    .set swprintf, 0x8001787C
.else
	.err
.endif

.set BGMID_FIRST_COUNTRY_STRING, 5600


cmpw r22, r14
bne end

bl stringFormat

.string16 "%d"
.balign 4

stringFormat:
mflr r5

addi r3, sp, 0x94
li r4, 0x10
subi r6, r14, BGMID_FIRST_COUNTRY_STRING
crset 4 * cr1 + eq
lis r12, swprintf@h
ori r12, r12, swprintf@l
mtctr r12
bctrl

addi r3, sp, 0x94

end:
stw r3, 0x20 (sp) # Original instruction