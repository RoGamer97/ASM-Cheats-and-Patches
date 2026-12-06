## Turn in Air

Alows turning and changing kart direction in the air.

## Turn 

Allows steering/turning your kart in the air, but the kart won't go to the direction you're facing.

### Local Player Only

<details>
<summary>NTSC-U</summary>

```
C257418C 00000003
80040004 80A40014
70A50002 41820008
38000000 00000000
C2576160 00000003
80A40014 70A50002
41820008 61088000
55000421 00000000
C257411C 00000003
800A0014 70000002
41820008 39600000
55600319 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C257A9F0 00000003
80040004 80A40014
70A50002 41820008
38000000 00000000
C257C9C4 00000003
80A40014 70A50002
41820008 61088000
55000421 00000000
C257A980 00000003
800A0014 70000002
41820008 39600000
55600319 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C257A370 00000003
80040004 80A40014
70A50002 41820008
38000000 00000000
C257C344 00000003
80A40014 70A50002
41820008 61088000
55000421 00000000
C257A300 00000003
800A0014 70000002
41820008 39600000
55600319 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2568A48 00000003
80040004 80A40014
70A50002 41820008
38000000 00000000
C256AA1C 00000003
80A40014 70A50002
41820008 61088000
55000421 00000000
C25689D8 00000003
800A0014 70000002
41820008 39600000
55600319 00000000
```
</details>

### Everyone

<details>
<summary>NTSC-U</summary>

```
04574194 48000014
04576164 4800017C
04574120 48000034
```
</details>

<details>
<summary>PAL</summary>

```
0457A9F8 48000014
0457C9C8 4800017C
0457A984 48000034
```
</details>

<details>
<summary>NTSC-J</summary>

```
0457A378 48000014
0457C348 4800017C
0457A304 48000034
```
</details>

<details>
<summary>NTSC-K</summary>

```
04568A50 48000014
0456AA20 4800017C
045689DC 48000034
```
</details>

## Direction

Kart goes to the direction you're facing in air. Does not allow turning/steering unless if using the "Turn" code.

### Local Player Only

<details>
<summary>NTSC-U</summary>

```
C2573A24 00000003
8065000C 80050014
70000002 41820008
64630800 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C257A288 00000003
8065000C 80050014
70000002 41820008
64630800 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C2579C08 00000003
8065000C 80050014
70000002 41820008
64630800 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C25682E0 00000003
8065000C 80050014
70000002 41820008
64630800 00000000
```
</details>

### Everyone

<details>
<summary>NTSC-U</summary>

```
04573A2C 48000014
```
</details>

<details>
<summary>PAL</summary>

```
0457A290 48000014
```
</details>

<details>
<summary>NTSC-J</summary>

```
04579C10 48000014
```
</details>

<details>
<summary>NTSC-K</summary>

```
045682E8 48000014
```
</details>


[ASM source](source.s)