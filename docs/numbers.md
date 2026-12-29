# Where the numbers come from

The main numbers stand once, in `golden.arcl`, marked `given`, `measured` or `assumed`.

| Number | Value | Where from |
| --- | --- | --- |
| Bore and stroke | 86 x 86 mm | published for the 8 litre road W16 |
| Rows of one bank | 15 degrees apart | published |
| Banks | 90 degrees apart | published |
| Firing order | 1-14-9-4-7-12-15-6-13-8-3-16-11-2-5-10 | a video page and a forum, not the maker |
| Rod length | 148 mm | one simulator page, not confirmed |
| Pin spacing | 73 mm | assumed |
| Bore offset | 16.5 mm | worked out so 4 mm or more of metal stays between two bores |
| Crown to head | 5 mm | worked out from the compression |
| Everything else | see the file | assumed |

## Worked out

- The throw is 43 mm, so the nominal stroke is 86 mm. Because each bore is offset, the piston really travels 86.59 mm and the engine holds 8.05 litres.
- The offset also moves the top of the stroke. Each pin angle is corrected by 12.46 degrees, 7.5 for the lean and 4.96 for the offset. `calc/pose.arcl` checks that every piston is at its highest at its own firing angle, so the 16 cylinders fire 45 degrees apart.
- The camshafts turn at half crank speed. A flat follower rides a round ramp and then a round nose, so the valve leaves and meets its seat at almost no speed. It lifts 9 mm at most.
- The compression is 9.0 to 1. The room around the valve heads, 33.7 cubic centimetres, is measured on the exported model and written in the plan.
- The thinnest metal between two bores is 5.4 mm, at their foot. The plan works it out a little low, 4.8 mm.
- The closest a piston comes to an open valve is 5.7 mm.
