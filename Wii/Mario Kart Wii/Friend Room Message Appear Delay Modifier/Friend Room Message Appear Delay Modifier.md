## Friend Room Message Appear Delay Modifier

Allows you to modify the message appear delay in Friend Rooms.

Note that this is clientsided, meaning others will still have the delay, and you will see other people's messages with modified delay on your end.

<details>
<summary>NTSC-U</summary>

Replace XX with seconds:

XX: Seconds in Frames (Original is 0xB4 -> 3 seconds (3 * 60) = 180 frames)

```
0462AE4C 2C0000XX
```
</details>

<details>
<summary>PAL</summary>

Replace XX with seconds:

XX: Seconds in Frames (Original is 0xB4 -> 3 seconds (3 * 60) = 180 frames)

```
045DA8D8 2C0000XX
```
</details>

<details>
<summary>NTSC-J</summary>

Replace XX with seconds:

XX: Seconds in Frames (Original is 0xB4 -> 3 seconds (3 * 60) = 180 frames)

```
045DA1B4 2C0000XX
```
</details>

<details>
<summary>NTSC-K</summary>

Replace XX with seconds:

XX: Seconds in Frames (Original is 0xB4 -> 3 seconds (3 * 60) = 180 frames)

```
045C8A74 2C0000XX
```
</details>
