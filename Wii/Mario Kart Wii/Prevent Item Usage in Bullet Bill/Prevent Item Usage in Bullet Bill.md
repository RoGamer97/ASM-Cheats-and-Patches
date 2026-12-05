## Prevent Item Usage in Bullet Bill

Prevents using items in Bullet Bill.

## Every Item

Can't use any item in Bullet.

<details>
<summary>NTSC-U</summary>

```
0478EC38 3C600A0C
```
</details>

<details>
<summary>PAL</summary>

```
04797C44 3C600A0C
```
</details>

<details>
<summary>NTSC-J</summary>

```
047972B0 3C600A0C
```
</details>

<details>
<summary>NTSC-K</summary>

```
04786004 3C600A0C
```
</details>

## Use/Non Throw Items Only

Cannot use activation items in Bullet:
* Mushrooms/Goldens
* Star/Mega Mushroom/Bullet
* POW/Blooper/Lightning

<details>
<summary>NTSC-U</summary>

```
C278EC38 00000008
3C60020C 4800000D
0405090A 0F0BFF00
7D6802A6 809D008C
898B0000 2C0C00FF
41820018 7C046000
4182000C 396B0001
4BFFFFE4 64630800
60000000 00000000
```
</details>

<details>
<summary>PAL</summary>

```
C2797C44 00000008
3C60020C 4800000D
0405090A 0F0BFF00
7D6802A6 809D008C
898B0000 2C0C00FF
41820018 7C046000
4182000C 396B0001
4BFFFFE4 64630800
60000000 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

```
C27972B0 00000008
3C60020C 4800000D
0405090A 0F0BFF00
7D6802A6 809D008C
898B0000 2C0C00FF
41820018 7C046000
4182000C 396B0001
4BFFFFE4 64630800
60000000 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

```
C2786004 00000008
3C60020C 4800000D
0405090A 0F0BFF00
7D6802A6 809D008C
898B0000 2C0C00FF
41820018 7C046000
4182000C 396B0001
4BFFFFE4 64630800
60000000 00000000

```
</details>

[ASM source](source.s)