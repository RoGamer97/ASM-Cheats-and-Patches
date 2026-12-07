## No Speed Decrease When Shocked or Squished

Kart speed won't be slower when shocked or squished.

### Local Player Only

Only affects you and other local players in Multiplayer.

<details>
<summary>NTSC-U</summary>

```
C2575570 00000003
81840014 718C0002
41820008 C37E0090
819D000C 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C257BDD4 00000003
81840014 718C0002
41820008 C37E0090
819D000C 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C257B754 00000003
81840014 718C0002
41820008 C37E0090
819D000C 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2569E2C 00000003
81840014 718C0002
41820008 C37E0090
819D000C 00000000
```
</details>

### Everyone

Affects everyone.

<details>
<summary>NTSC-U</summary>

```
04575560 C37E0090
04575564 4800000C
```
</details>

<details>
<summary>PAL</summary>

```
0457BDC4 C37E0090
0457BDC8 4800000C
```
</details>

<details>
<summary>NTSC-J</summary>

```
0457B744 C37E0090
0457B748 4800000C
```
</details>

<details>
<summary>NTSC-K</summary>

```
04569E1C C37E0090
04569E20 4800000C
```
</details>

[ASM source](source.s)