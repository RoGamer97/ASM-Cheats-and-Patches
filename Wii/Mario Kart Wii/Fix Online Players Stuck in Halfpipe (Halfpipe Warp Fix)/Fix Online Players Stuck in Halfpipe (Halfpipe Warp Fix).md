## Fix Online Players Stuck in Halfpipe (Halfpipe Warp Fix)

Fixes an issue where online players get stuck in halfpipe state on your screen for a very long time or for the rest of the race when falling into the void, usually on Rainbow Road.

<details>
<summary>NTSC-U</summary>

```
C2585734 00000005
81640008 556C056B
41820018 A81F0056
2C000052 4180000C
556B05A8 91640008
7D645B78 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C258BF58 00000005
81640008 556C056B
41820018 A81F0056
2C000052 4180000C
556B05A8 91640008
7D645B78 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C258B8D8 00000005
81640008 556C056B
41820018 A81F0056
2C000052 4180000C
556B05A8 91640008
7D645B78 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2579FB0 00000005
81640008 556C056B
41820018 A81F0056
2C000052 4180000C
556B05A8 91640008
7D645B78 00000000
```
</details>

[ASM source](source.s)