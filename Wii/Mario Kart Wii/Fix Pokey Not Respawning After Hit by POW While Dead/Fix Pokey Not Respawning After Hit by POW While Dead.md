## Fix Pokey Not Respawning After Hit by POW While Dead

Fixes a bug where if a Pokey is hit by a POW while dead, it will never respawn.

<details>
<summary>NTSC-U</summary>

```
C2766180 00000002
2C000001 41820008
2C000003 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C277AC50 00000002
2C000001 41820008
2C000003 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C277A2BC 00000002
2C000001 41820008
2C000003 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2769010 00000002
2C000001 41820008
2C000003 00000000
```
</details>

[ASM source](source.s)