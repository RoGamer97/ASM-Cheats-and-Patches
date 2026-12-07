## Anti Item Route Link Lag

Fixes an issue where if an item route links to itself on a Custom Track, it causes red and blue shells to corrupt and rotate around that route point at extremely high speed and velocity, causing the game to lag down to 1FPS.

<details>
<summary>NTSC-U</summary>

```
C2796734 00000007
C03D0048 801D0004
2C000001 4182000C
2C000005 40820020
C05D0258 C01F0004
FC020040 41800010
EC210828 D03D0258
C03F0010 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C279F740 00000007
C03D0048 801D0004
2C000001 4182000C
2C000005 40820020
C05D0258 C01F0004
FC020040 41800010
EC210828 D03D0258
C03F0010 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C279EDAC 00000007
C03D0048 801D0004
2C000001 4182000C
2C000005 40820020
C05D0258 C01F0004
FC020040 41800010
EC210828 D03D0258
C03F0010 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C278DB00 00000007
C03D0048 801D0004
2C000001 4182000C
2C000005 40820020
C05D0258 C01F0004
FC020040 41800010
EC210828 D03D0258
C03F0010 00000000
```
</details>

[ASM source](source.s)