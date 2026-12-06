## Unrestricted Drift Direction

Allows changing direction while drifting. When drifting to the opposite direction of the drift, you'll drift to that direction.

### Local Player Only

Only affects you and other local players in Multiplayer.

<details>
<summary>NTSC-U</summary>

```
C257422C 00000003
81830014 80630004
718C0002 41820008
38600000 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C257AA90 00000003
81830014 80630004
718C0002 41820008
38600000 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C257A410 00000003
81830014 80630004
718C0002 41820008
38600000 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2568AE8 00000003
81830014 80630004
718C0002 41820008
38600000 00000000
```
</details>

### Everyone

Affects everyone.

<details>
<summary>NTSC-U</summary>


```
0457422C 38600000
```
</details>

<details>
<summary>PAL</summary>

```
0457AA90 38600000
```
</details>

<details>
<summary>NTSC-J</summary>

```
0457A410 38600000
```
</details>

<details>
<summary>NTSC-K</summary>

```
04568AE8 38600000
```
</details>

[ASM source](source.s)