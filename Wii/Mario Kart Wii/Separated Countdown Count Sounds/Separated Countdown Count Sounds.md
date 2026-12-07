## Separated Countdown Count Sounds

Separates the countdown count sounds to allow the user to play different sounds (and any) on each count number.

<details>
<summary>NTSC-U</summary>


Replace XXX, YYY and ZZZ with sound's revo index ID:  

XXX: 3  
YYY: 2  
ZZZ: 1  

```
C2835D50 00000004
38800XXX 2C060001
41800010 38800YYY
41820008 38800ZZZ
60000000 00000000
```
</details>

<details>
<summary>PAL</summary>

Replace XXX, YYY and ZZZ with sound's revo index ID:  

XXX: 3  
YYY: 2  
ZZZ: 1  

```
C28577E0 00000004
38800XXX 2C060001
41800010 38800YYY
41820008 38800ZZZ
60000000 00000000
```
</details>

<details>
<summary>NTSC-J</summary>

Replace XXX, YYY and ZZZ with sound's revo index ID:  

XXX: 3  
YYY: 2  
ZZZ: 1  
```
C2856E4C 00000004
38800XXX 2C060001
41800010 38800YYY
41820008 38800ZZZ
60000000 00000000
```
</details>

<details>
<summary>NTSC-K</summary>

Replace XXX, YYY and ZZZ with sound's revo index ID:  

XXX: 3  
YYY: 2  
ZZZ: 1  

```
C2845BA0 00000004
38800XXX 2C060001
41800010 38800YYY
41820008 38800ZZZ
60000000 00000000
```
</details>

[ASM source](source.s)