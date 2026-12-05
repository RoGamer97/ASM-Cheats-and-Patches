## Online Player Bubble Skip Time Modifier

Modifies how long until the bubble skips to the next player when seeing opponents in a Worldwide or Regional.

<details>
<summary>NTSC-U</summary>

Replace XX and YY with seconds (in hex).

XX: How long until bubble skips to next player (original is 0x78 -> 120 frames -> 2 seconds)
YY: How long until bubble skips to next player when pressing A (original is 0x3C -> 60 frames -> 1 second)

```
005E4D73 000000XX
005E4D7B 000000YY
```
</details>

<details>
<summary>PAL</summary>

Replace XX and YY with seconds (in hex).

XX: How long until bubble skips to next player (original is 0x78 -> 120 frames -> 2 seconds)
YY: How long until bubble skips to next player when pressing A (original is 0x3C -> 60 frames -> 1 second)

```
00609647 000000XX
0060964F 000000YY
```
</details>

<details>
<summary>NTSC-J</summary>

Replace XX and YY with seconds (in hex).

XX: How long until bubble skips to next player (original is 0x78 -> 120 frames -> 2 seconds)
YY: How long until bubble skips to next player when pressing A (original is 0x3C -> 60 frames -> 1 second)

```
00608DBB 000000XX
00608DC3 000000YY
```
</details>

<details>
<summary>NTSC-K</summary>

Replace XX and YY with seconds (in hex).

XX: How long until bubble skips to next player (original is 0x78 -> 120 frames -> 2 seconds)
YY: How long until bubble skips to next player when pressing A (original is 0x3C -> 60 frames -> 1 second)


```
005F7A67 000000XX
005F7A6F 000000YY
```
</details>