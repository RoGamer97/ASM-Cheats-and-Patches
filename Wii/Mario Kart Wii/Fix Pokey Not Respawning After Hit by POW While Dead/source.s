# Game: Mario Kart Wii
# Code: Fix Pokey Never Respawning After Hit by POW While Destroyed
# NOTE: Mario Kart Wii has no official symbols. Function names are community names. If a function/address isn't named by the community, I named it myself based on names used in other Mario Kart games.


# NTSC-U 80766180
# PAL 8077AC50
# NTSC-J 8077A2BC
# NTSC-K 80769010

# Pokeys can't shake if already
# shaking

# Add check for dead state to prevent shaking while 
# dying/dead, to avoid the bug


.set SANBOSTATE_DEAD, 1
.set SANBOSTATE_SHAKE, 3


cmpwi r0, SANBOSTATE_DEAD
beq skip

cmpwi r0, SANBOSTATE_SHAKE # Original instruction

skip: