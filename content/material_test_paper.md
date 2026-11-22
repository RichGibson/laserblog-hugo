---
title: Material test for paper
date: 2026-11-21
draft: false
categories:
  - Laser
tags:
  - laser
  - materials
  - paper
---

I have some fairly thin paper and wanted to know how to cut and engrave it. The laser is nominally 90 watts, but I have it limited, so call it about 80 watts. I ran three LightBurn material tests: a wide cut test, a narrower cut test, and an engrave test. All of them used 1 pass at 20.0 kHz.

A note on the cut tests: many of the squares are cut almost all the way around, with little "tabs" that hold them in. Those might come from differences in the paper fibres. So "stayed in" below doesn't mean the cut failed. It usually means a tab or two held on.

## Test 1: Cut, wide range

![Wide cut test on thin paper](/images/paper_test_cut_wide.jpg)

- Power (%): 2.0, 7.6, 13.2, 18.8, 24.4, 30.0
- Speed (mm/s): 50, 100, 150, 200, 250, 300

Results:

- 2.0% and 7.6% left no mark at all.
- At 13.2%, the squares dropped out at 50, 100, and 250 mm/s. At 150, 200, and 300 mm/s you can see the cut line, but the square stayed in.
- At 18.8% and up, every square dropped out at every speed.

## Test 2: Cut, narrow range

![Narrow cut test on thin paper](/images/paper_test_cut_fine.jpg)

- Power (%): 7.0, 8.0, 9.0, 10.0, 11.0, 12.0, 13.0, 14.0, 15.0, 16.0
- Speed (mm/s): 50, 100, 150, 200, 250, 300

Results:

- 7.0% and 8.0% left no mark.
- 9.0% left a very faint line.
- 10.0% through 16.0% scored a clear line at every speed.
- Only 14.0%, 15.0%, and 16.0% at 50 mm/s dropped out.

## Test 3: Engrave

![Engrave test on thin paper](/images/paper_test_engrave.jpg)

- Power (%): 5.0, 6.7, 8.3, 10.0, 11.7, 13.3, 15.0, 16.7, 18.3, 20.0
- Speed (mm/s): 50, 100, 150, 200, 250, 300, 350, 400, 450, 500
- Interval: 0.100 mm

Results:

- The marked squares sit over 8.3% through 18.3%. Nothing marked under 5.0%, 6.7%, or 20.0%. I don't know why the 20.0% column didn't engrave, so I ran it again by itself (below).
- At 50 to 100 mm/s, most squares at 10% and above burned through or went black.
- The even tan-to-brown squares are at 200 to 500 mm/s with 11.7% to 18.3%.
- At 8.3% and 10.0%, you only get a mark at the slow speeds.

### The 20% column on its own

![Engrave test at 20% power](/images/paper_test_engrave_20pct.jpg)

- Power (%): 20.0
- Speed (mm/s): 50, 100, 150, 200, 250, 300, 350, 400, 450, 500
- Interval: 0.100 mm

Results:

- 300 to 500 mm/s gave an even tan engrave.
- 250 mm/s went mostly black.
- 50 to 200 mm/s went solid black.
