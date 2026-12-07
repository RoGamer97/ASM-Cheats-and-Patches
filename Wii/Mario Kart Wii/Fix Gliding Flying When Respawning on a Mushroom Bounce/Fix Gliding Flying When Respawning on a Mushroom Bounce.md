## Fix Gliding/Flying When Respawning on a Mushroom Bounce

Fixes a bug where your kart flies/glides when respawning directly on top of a mushroom or bounce collision, until you touch the ground.

<details>
<summary>NTSC-U</summary>

```
C257B45C 00000003
70C04040 2C004040
41820008 38C00000
54C00463 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C2581CC0 00000003
70C04040 2C004040
41820008 38C00000
54C00463 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C2581640 00000003
70C04040 2C004040
41820008 38C00000
54C00463 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C256FD18 00000003
70C04040 2C004040
41820008 38C00000
54C00463 00000000
```
</details>

[ASM source](source.s)