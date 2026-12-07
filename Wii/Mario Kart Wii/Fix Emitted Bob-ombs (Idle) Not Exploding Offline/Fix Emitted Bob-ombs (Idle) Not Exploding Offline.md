## Fix Emitted Bob-ombs (Idle) Not Exploding Offline

Fixes an issue where emitted Bob-ombs (dropped from Bushes/Woodboxes) stay on sitting animation, slide on slanted surfaces and never explode in offline play.

<details>
<summary>NTSC-U</summary>

XXXX: Time until explosion (In frames)  
Original value: 012C (300 frames -> 5 seconds)  
For reference, backward throw duration value is 005A (90 frames -> 1.5 seconds)  

```
C279E164 00000004
809E0004 2C040009
40820010 3800XXXX
901E01DC 8005FF04
901E0170 00000000
```
</details>

<details>
<summary>PAL</summary>

XXXX: Time until explosion (In frames)  
Original value: 012C (300 frames -> 5 seconds)  
For reference, backward throw duration value is 005A (90 frames -> 1.5 seconds)  

```
C27A7170 00000004
809E0004 2C040009
40820010 3800XXXX
901E01DC 8005FF04
901E0170 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

XXXX: Time until explosion (In frames)  
Original value: 012C (300 frames -> 5 seconds)  
For reference, backward throw duration value is 005A (90 frames -> 1.5 seconds)    

```
C27A67DC 00000004
809E0004 2C040009
40820010 3800XXXX
901E01DC 8005FF04
901E0170 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

XXXX: Time until explosion (In frames)  
Original value: 012C (300 frames -> 5 seconds)  
For reference, backward throw duration value is 005A (90 frames -> 1.5 seconds)  

```
C2795530 00000004
809E0004 2C040009
40820010 3800XXXX
901E01DC 8005FF04
901E0170 00000000
```
</details>

[ASM source](source.s)