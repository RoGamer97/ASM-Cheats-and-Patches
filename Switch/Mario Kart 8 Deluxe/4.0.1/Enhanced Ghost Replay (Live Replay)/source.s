//; Game: Mario Kart 8 Deluxe
//; Game version: 4.0.1
//; Code: Enhanced Ghost Replay (Live Replay)

//; You can find some documented headers here to learn more about the game
//; and know some offsets: https://github.com/fishguy6564/MK8DX-Headers

//; Hooks are written over unused functions (never executed).
//; There is a bit of free space in .text, but for some reason the emulator
//; crashes when executing code in that space. Writing over unused functions
//; doesn't cause a crash.


//; Disable replay ghost transparency
//; object::KartVehicle::KartVehicle(int, object::KartUnit *, gear::ResourceKartBase const&, float) + 0x798
//; 0x1701F0 -> BL 0x622910

//; Overrides the loaded kart's "isGhost" bool with false for replay ghost only
//; (Ghost player ID is 0 when being watched, and 1 when being raced against)

//; Register reference:
//; X19 = object::KartVehicle*


LDRB W8, [X19, #0xD4] //; Original instruction

LDR W9, [X19, #0xA8]
CMP W9, #0
CSEL W8, WZR, W8, EQ
RET


//; Fix start transparency fade
//; object::KartVehicle::calcXluAlpha_(void) + 0x1C
//; 0x178638 -> BL 0x622924

//; Fixes an issue where the ghost starts transparent and then fades
//; to opaque at the start of the replay.

//; Overrides the kart's loaded transparency with 1.0 (opaque)

//; Same logic as the code above to only affect replay ghost


//; Register reference:
//; X19 = object::KartVehicle*


LDR S0, [X19, #0x278] //; Original instruction

LDRB W9, [X19, #0xD4]
CBZ W9, end //; Not a ghost

LDR W9, [X19, #0xA8]
CBNZ W9, end //; Not player ID 0

FMOV S0, #1.0

end:
RET


//; Replay ghost has player minimap round
//; ui::Control_RaceDRCCharaIcon::setupVisible + 0x30
//; 0x50A674 -> BL 0x622940

//; Replay ghost will have player minimap icon round.

//; Overrides the loaded player type to player for
//; ghost if racer amount is 1 (Only ghost present = Replay)


//; Register reference:
//; X8 = gear::RaceKartInfo*
//; X0 = gear::RaceInfo*


.set PLAYERTYPE_GHOST, 3

LDR W22, [X8, #0x44] //; Original instruction
CMP W22, PLAYERTYPE_GHOST
BNE end

LDR W8, [X0, #0x180]
CMP W8, #1
CSEL W22, WZR, W22, EQ

end:
RET



//; Replay ghost collides with map objects
//; object::KartUnit::calcPosition(float) + 0x44
//; 0x16CC74 -> BL 0xAB51A0

//; Replay ghost will be able to collide with map
//; objects, collecting coins, pushing pylon cones
//; etc

//; Calls kart collision functions that calculate
//; position and reaction for replay ghost, it
//; normally isn't called for them

//; After calcPosition call, set all collision bits
//; because inside of the function, collision bits are
//; zero'd for ghost kart, making it unsolid


//; Register reference:
//; W8 = Kart type
//; X19 = object::KartUnit*


.set REPLAY_KART, 2

CMP W8, #REPLAY_KART //; Original instruction
BNE end

LDR X0, [X19, #8]

LDRB W9, [X0, #0xD4]
CBZ W9, end

LDR W9, [X0, #0xA8]
CBNZ W9, end

STP X29, X30, [SP, #-0x10]!

LDR X0, [X0, #0x48]
BL 0x13A774 //; object::KartCollision::calcPosition(void)

LDR X0, [X19, #8]
LDR X0, [X0, #0x48]

MOV W8, #0xFFFFFFFF //; Set all collision bits
STR W8, [X0, #0x2C]

BL 0x13B468 //; object::KartCollision::calcReaction(void)

LDP X29, X30, [SP], #0x10

end:
RET