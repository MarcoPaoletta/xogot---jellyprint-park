# Runtime evidence

Output captured from the editor CLI. The touch session also received output from the simultaneous structural audit. The baseline timing probe emitted an integer division warning for its median index. The final probe uses an integer shift.

## audit

36 ms in xo.

~~~
Sun cells 36 pitch 1.33333333333333 named scene paths & limits true
Fish cells 49 pitch 1.14285714285714 named scene paths & limits true
Flower cells 64 pitch 1.0 named scene paths & limits true
Heart cells 81 pitch 0.88888888888889 named scene paths & limits true
Fox cells 100 pitch 0.8 named scene paths & limits true
camera perspective true angle (-45.75, 0.0, 0.0)
failures 0
~~~

## qa

16464 ms in xo.

~~~
title
PASS retry
PASS boundary
PASS wrong red
PASS overprint
PASS seal
PASS edge
PASS empty
PASS mix 12
PASS mix 21
PASS mix 13
PASS mix 31
PASS mix 23
PASS mix 32
PASS same primary
PASS reset
PASS audio on
PASS audio off
PASS pause settings
PASS back
PASS controller
PASS mouse
PASS touch
PASS home
failures 0
~~~

## key

134531 ms in xo.

~~~
boot title[3, 3, 0, 0, 0]true
PASS boot
PASS start Sun
capture playing-Sun (1920, 1080) 0
PASS key Sun hops 29 cells 24 stars 3
capture reveal-Sun (1920, 1080) 0
PASS start Fish
capture playing-Fish (1920, 1080) 0
PASS key Fish hops 46 cells 33 stars 3
capture reveal-Fish (1920, 1080) 0
PASS start Flower
capture playing-Flower (1920, 1080) 0
PASS key Flower hops 50 cells 32 stars 3
capture reveal-Flower (1920, 1080) 0
PASS start Heart
GodotInstance::focus_in()
GodotInstance::focus_out()
capture playing-Heart (1920, 1080) 0
PASS key Heart hops 79 cells 46 stars 3
capture reveal-Heart (1920, 1080) 0
PASS start Fox
capture playing-Fox (1920, 1080) 0
PASS key Fox hops 119 cells 62 stars 3
capture reveal-Fox (1920, 1080) 0
capture results (1920, 1080) 0
PASS finish key
failures 0 best [3, 3, 3, 3, 3]
~~~

## touch

134422 ms in xo.

~~~
boot title[3, 3, 3, 3, 3]true
PASS boot
PASS start Sun
capture playing-Sun (1920, 1080) 0
PASS touch Sun hops 29 cells 24 stars 3
capture reveal-Sun (1920, 1080) 0
PASS start Fish
capture playing-Fish (1920, 1080) 0
PASS touch Fish hops 46 cells 33 stars 3
capture reveal-Fish (1920, 1080) 0
PASS start Flower
capture playing-Flower (1920, 1080) 0
PASS touch Flower hops 50 cells 32 stars 3
capture reveal-Flower (1920, 1080) 0
PASS start Heart
capture playing-Heart (1920, 1080) 0
PASS touch Heart hops 79 cells 46 stars 3
capture reveal-Heart (1920, 1080) 0
PASS start Fox
campaigns0
audit0
capture playing-Fox (1920, 1080) 0
Sun cells 36 pitch 1.33333333333333 named scene paths & limits true
Fish cells 49 pitch 1.14285714285714 named scene paths & limits true
Flower cells 64 pitch 1.0 named scene paths & limits true
Heart cells 81 pitch 0.88888888888889 named scene paths & limits true
Fox cells 100 pitch 0.8 named scene paths & limits true
camera perspective true angle (-45.75, 0.0, 0.0)
failures 0
PASS touch Fox hops 119 cells 62 stars 3
capture reveal-Fox (1920, 1080) 0
capture results (1920, 1080) 0
PASS finish touch
failures 0 best [3, 3, 3, 3, 3]
~~~

## controller

134361 ms in xo.

~~~
boot 2026-12-12T00:22:35 title[3, 3, 3, 3, 3]true
PASS boot
PASS start Sun
PASS pad Sun hops 29 cells 24 stars 3
PASS start Fish
PASS pad Fish hops 46 cells 33 stars 3
PASS start Flower
PASS pad Flower hops 50 cells 32 stars 3
PASS start Heart
PASS pad Heart hops 79 cells 46 stars 3
PASS start Fox
PASS pad Fox hops 119 cells 62 stars 3
PASS finish pad
N=7922 ms=134337.017000001 Hz=58.9710876191329 p50=16.675 p95=17.309 p99=23.852 max=969.067 >20=125 >50=2
viewport (1920.0, 1080.0) draw 575.0 prim 532034.0
end 2026-12-12T00:24:50 failures 0 best [3, 3, 3, 3, 3]
~~~

## repeat

134222 ms in xo.

~~~
boot 2026-12-12T00:25:52 title[3, 3, 3, 3, 3]true
PASS boot
PASS start Sun
PASS pad Sun hops 29 cells 24 stars 3
PASS start Fish
PASS pad Fish hops 46 cells 33 stars 3
PASS start Flower
PASS pad Flower hops 50 cells 32 stars 3
PASS start Heart
slow 2026-12-12T00:26:51 52.126 ms at 3 play hops 15 load 4
slow 2026-12-12T00:26:56 41.947 ms at 3 play hops 28 load 5
slow 2026-12-12T00:26:56 42.717 ms at 3 play hops 28 load 4
slow 2026-12-12T00:26:57 54.844 ms at 3 play hops 30 load 3
slow 2026-12-12T00:26:58 42.746 ms at 3 play hops 33 load 0
slow 2026-12-12T00:26:58 51.454 ms at 3 play hops 33 load 5
slow 2026-12-12T00:26:58 39.597 ms at 3 play hops 35 load 3
slow 2026-12-12T00:26:59 43.586 ms at 3 play hops 38 load 5
slow 2026-12-12T00:27:00 36.441 ms at 3 play hops 40 load 4
slow 2026-12-12T00:27:01 38.82 ms at 3 play hops 41 load 3
slow 2026-12-12T00:27:01 40.517 ms at 3 play hops 42 load 2
slow 2026-12-12T00:27:06 47.845 ms at 3 play hops 56 load 0
slow 2026-12-12T00:27:06 38.32 ms at 3 play hops 58 load 4
slow 2026-12-12T00:27:07 38.548 ms at 3 play hops 59 load 3
slow 2026-12-12T00:27:08 41.318 ms at 3 play hops 62 load 5
slow 2026-12-12T00:27:09 43.763 ms at 3 play hops 66 load 1
slow 2026-12-12T00:27:12 42.371 ms at 3 play hops 73 load 2
slow 2026-12-12T00:27:14 37.41 ms at 3 play hops 79 load 3
PASS pad Heart hops 79 cells 46 stars 3
slow 2026-12-12T00:27:14 44.318 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:27:15 47.279 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:27:18 36.975 ms at 3 reveal hops 79 load 2
PASS start Fox
slow 2026-12-12T00:27:18 44.779 ms at 4 play hops 1 load 0
slow 2026-12-12T00:27:21 42.265 ms at 4 play hops 9 load 3
slow 2026-12-12T00:27:21 48.604 ms at 4 play hops 10 load 3
slow 2026-12-12T00:27:22 41.034 ms at 4 play hops 12 load 1
slow 2026-12-12T00:27:25 43.222 ms at 4 play hops 19 load 4
slow 2026-12-12T00:27:25 42.498 ms at 4 play hops 19 load 5
slow 2026-12-12T00:27:26 41.588 ms at 4 play hops 22 load 4
slow 2026-12-12T00:27:26 41.197 ms at 4 play hops 22 load 3
slow 2026-12-12T00:27:27 39.811 ms at 4 play hops 24 load 2
slow 2026-12-12T00:27:29 52.811 ms at 4 play hops 31 load 2
slow 2026-12-12T00:27:30 48.692 ms at 4 play hops 33 load 0
slow 2026-12-12T00:27:32 35.18 ms at 4 play hops 38 load 5
slow 2026-12-12T00:27:32 40.083 ms at 4 play hops 39 load 5
slow 2026-12-12T00:27:33 48.192 ms at 4 play hops 42 load 3
slow 2026-12-12T00:27:33 52.234 ms at 4 play hops 42 load 2
slow 2026-12-12T00:27:34 41.403 ms at 4 play hops 44 load 1
slow 2026-12-12T00:27:37 38.548 ms at 4 play hops 52 load 5
slow 2026-12-12T00:27:37 35.557 ms at 4 play hops 53 load 5
slow 2026-12-12T00:27:37 36.938 ms at 4 play hops 53 load 5
slow 2026-12-12T00:27:37 38.934 ms at 4 play hops 53 load 5
slow 2026-12-12T00:27:38 45.019 ms at 4 play hops 54 load 5
slow 2026-12-12T00:27:39 47.627 ms at 4 play hops 58 load 4
slow 2026-12-12T00:27:40 55.634 ms at 4 play hops 58 load 3
slow 2026-12-12T00:27:40 35.987 ms at 4 play hops 60 load 5
slow 2026-12-12T00:27:45 50.574 ms at 4 play hops 73 load 4
slow 2026-12-12T00:27:45 42.218 ms at 4 play hops 73 load 5
slow 2026-12-12T00:27:45 42.131 ms at 4 play hops 73 load 5
slow 2026-12-12T00:27:45 50.426 ms at 4 play hops 74 load 5
slow 2026-12-12T00:27:47 38.866 ms at 4 play hops 78 load 2
slow 2026-12-12T00:27:48 39.26 ms at 4 play hops 81 load 5
slow 2026-12-12T00:27:58 42.794 ms at 4 play hops 106 load 5
slow 2026-12-12T00:27:58 37.388 ms at 4 play hops 107 load 5
slow 2026-12-12T00:27:58 46.188 ms at 4 play hops 107 load 4
slow 2026-12-12T00:28:00 47.957 ms at 4 play hops 112 load 3
PASS pad Fox hops 119 cells 62 stars 3
PASS finish pad
N=7482 ms=134199.342 Hz=55.7528814112963 p50=16.702 p95=29.224 p99=34.166 max=55.634 >20=837 >50=8
viewport (1920.0, 1080.0) draw 575.0 prim 532034.0
end 2026-12-12T00:28:06 failures 0 best [3, 3, 3, 3, 3]
~~~

## finalroute

134125 ms in xo.

~~~
boot 2026-12-12T00:29:32 title[0, 0, 0, 0, 0]true
PASS boot
slow 2026-12-12T00:29:32 48.223 ms at 0 play hops 0 load 0
PASS start Sun
slow 2026-12-12T00:29:34 36.9 ms at 0 play hops 7 load 0
PASS pad Sun hops 29 cells 24 stars 3
slow 2026-12-12T00:29:45 36.948 ms at 0 results hops 29 load 1
slow 2026-12-12T00:29:45 52.413 ms at 1 play hops 0 load 0
PASS start Fish
slow 2026-12-12T00:29:47 35.311 ms at 1 play hops 6 load 5
slow 2026-12-12T00:29:48 36.942 ms at 1 play hops 7 load 5
PASS pad Fish hops 46 cells 33 stars 3
PASS start Flower
PASS pad Flower hops 50 cells 32 stars 3
PASS start Heart
slow 2026-12-12T00:30:29 36.312 ms at 3 play hops 10 load 3
slow 2026-12-12T00:30:34 35.593 ms at 3 play hops 23 load 3
slow 2026-12-12T00:30:36 36.923 ms at 3 play hops 27 load 5
slow 2026-12-12T00:30:37 35.931 ms at 3 play hops 33 load 5
slow 2026-12-12T00:30:38 50.772 ms at 3 play hops 34 load 5
slow 2026-12-12T00:30:39 36.695 ms at 3 play hops 38 load 5
slow 2026-12-12T00:30:39 35.282 ms at 3 play hops 38 load 5
slow 2026-12-12T00:30:40 39.122 ms at 3 play hops 38 load 5
slow 2026-12-12T00:30:40 35.956 ms at 3 play hops 39 load 5
slow 2026-12-12T00:30:41 51.581 ms at 3 play hops 44 load 5
slow 2026-12-12T00:30:43 44.784 ms at 3 play hops 50 load 1
slow 2026-12-12T00:30:43 37.377 ms at 3 play hops 50 load 1
slow 2026-12-12T00:30:43 35.943 ms at 3 play hops 50 load 1
slow 2026-12-12T00:30:45 44.416 ms at 3 play hops 53 load 3
slow 2026-12-12T00:30:46 37.345 ms at 3 play hops 56 load 5
slow 2026-12-12T00:30:48 35.318 ms at 3 play hops 62 load 5
slow 2026-12-12T00:30:48 37.217 ms at 3 play hops 62 load 5
slow 2026-12-12T00:30:50 40.505 ms at 3 play hops 68 load 5
slow 2026-12-12T00:30:52 58.607 ms at 3 play hops 74 load 1
slow 2026-12-12T00:30:52 36.39 ms at 3 play hops 75 load 5
slow 2026-12-12T00:30:52 35.525 ms at 3 play hops 75 load 5
slow 2026-12-12T00:30:53 45.962 ms at 3 play hops 76 load 5
slow 2026-12-12T00:30:53 49.944 ms at 3 play hops 76 load 5
slow 2026-12-12T00:30:53 49.227 ms at 3 play hops 76 load 5
slow 2026-12-12T00:30:53 35.141 ms at 3 play hops 76 load 5
slow 2026-12-12T00:30:53 44.025 ms at 3 play hops 76 load 5
PASS pad Heart hops 79 cells 46 stars 3
slow 2026-12-12T00:30:56 35.434 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:30:57 35.095 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:30:57 47.43 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:30:58 35.388 ms at 3 reveal hops 79 load 2
slow 2026-12-12T00:30:58 35.52 ms at 3 reveal hops 79 load 2
PASS start Fox
slow 2026-12-12T00:30:59 35.632 ms at 4 play hops 2 load 5
slow 2026-12-12T00:31:01 36.209 ms at 4 play hops 10 load 3
slow 2026-12-12T00:31:01 43.316 ms at 4 play hops 11 load 2
slow 2026-12-12T00:31:01 37.477 ms at 4 play hops 11 load 2
slow 2026-12-12T00:31:01 43.623 ms at 4 play hops 11 load 1
slow 2026-12-12T00:31:08 37.15 ms at 4 play hops 29 load 4
slow 2026-12-12T00:31:11 35.229 ms at 4 play hops 36 load 3
slow 2026-12-12T00:31:12 35.028 ms at 4 play hops 40 load 5
slow 2026-12-12T00:31:12 42.911 ms at 4 play hops 40 load 5
slow 2026-12-12T00:31:12 41.824 ms at 4 play hops 41 load 4
slow 2026-12-12T00:31:13 44.438 ms at 4 play hops 42 load 3
slow 2026-12-12T00:31:13 40.106 ms at 4 play hops 43 load 2
slow 2026-12-12T00:31:13 54.577 ms at 4 play hops 43 load 2
slow 2026-12-12T00:31:13 42.277 ms at 4 play hops 44 load 1
slow 2026-12-12T00:31:13 57.544 ms at 4 play hops 44 load 1
slow 2026-12-12T00:31:14 40.852 ms at 4 play hops 45 load 5
slow 2026-12-12T00:31:16 41.021 ms at 4 play hops 52 load 0
slow 2026-12-12T00:31:20 47.654 ms at 4 play hops 61 load 5
slow 2026-12-12T00:31:20 38.553 ms at 4 play hops 61 load 4
slow 2026-12-12T00:31:21 37.453 ms at 4 play hops 64 load 2
slow 2026-12-12T00:31:21 56.95 ms at 4 play hops 64 load 2
slow 2026-12-12T00:31:21 36.861 ms at 4 play hops 64 load 2
slow 2026-12-12T00:31:24 46.653 ms at 4 play hops 71 load 5
slow 2026-12-12T00:31:24 35.665 ms at 4 play hops 71 load 5
slow 2026-12-12T00:31:26 40.608 ms at 4 play hops 75 load 5
slow 2026-12-12T00:31:26 36.846 ms at 4 play hops 77 load 3
slow 2026-12-12T00:31:26 41.785 ms at 4 play hops 77 load 3
slow 2026-12-12T00:31:27 35.992 ms at 4 play hops 80 load 0
slow 2026-12-12T00:31:27 39.835 ms at 4 play hops 80 load 0
slow 2026-12-12T00:31:29 45.402 ms at 4 play hops 84 load 3
slow 2026-12-12T00:31:29 36.109 ms at 4 play hops 84 load 3
slow 2026-12-12T00:31:33 39.752 ms at 4 play hops 95 load 3
slow 2026-12-12T00:31:33 41.563 ms at 4 play hops 95 load 3
slow 2026-12-12T00:31:34 36.909 ms at 4 play hops 97 load 1
slow 2026-12-12T00:31:35 50.386 ms at 4 play hops 99 load 5
slow 2026-12-12T00:31:35 44.501 ms at 4 play hops 99 load 5
slow 2026-12-12T00:31:36 40.897 ms at 4 play hops 102 load 3
slow 2026-12-12T00:31:37 36.257 ms at 4 play hops 105 load 5
slow 2026-12-12T00:31:38 35.2 ms at 4 play hops 108 load 5
slow 2026-12-12T00:31:40 36.152 ms at 4 play hops 114 load 0
slow 2026-12-12T00:31:40 36.835 ms at 4 play hops 115 load 0
slow 2026-12-12T00:31:40 49.667 ms at 4 play hops 115 load 0
slow 2026-12-12T00:31:40 42.898 ms at 4 play hops 115 load 0
slow 2026-12-12T00:31:42 35.892 ms at 4 play hops 118 load 4
slow 2026-12-12T00:31:42 35.77 ms at 4 play hops 118 load 3
slow 2026-12-12T00:31:42 41.158 ms at 4 play hops 119 load 3
slow 2026-12-12T00:31:42 42.302 ms at 4 play hops 119 load 3
PASS pad Fox hops 119 cells 62 stars 3
slow 2026-12-12T00:31:44 35.771 ms at 4 reveal hops 119 load 2
PASS finish pad
N=7504 ms=134110.169 Hz=55.9539970455186 p50=16.813 p95=29.542 p99=35.434 max=58.607 >20=1909 >50=8
viewport (1920.0, 1080.0) draw 470.0 prim 349590.0
end 2026-12-12T00:31:46 failures 0 best [3, 3, 3, 3, 3]
~~~

## compare

37383 ms in xo.

~~~
sample 0
N=487 ms=8385.745 Hz=58.0747447006796 p50=16.721 p95=24.8 p99=33.249 max=35.934 >20=96 >50=0
viewport (1920.0, 1080.0) draw 719.0 prim 376862.0
sample 1
N=488 ms=8333.981 Hz=58.5554490704982 p50=16.679 p95=23.965 p99=32.819 max=33.426 >20=82 >50=0
viewport (1920.0, 1080.0) draw 719.0 prim 376862.0
sample 2
N=484 ms=8397.97900000001 Hz=57.6329138236711 p50=16.762 p95=25.036 p99=32.723 max=35.703 >20=106 >50=0
viewport (1920.0, 1080.0) draw 614.0 prim 288270.0
sample 3
N=486 ms=8352.31600000001 Hz=58.1874536356143 p50=16.73 p95=24.774 p99=33.278 max=34.538 >20=109 >50=0
viewport (1920.0, 1080.0) draw 719.0 prim 376862.0
~~~

## extra

38980 ms in xo.

~~~
PASS persisted all parks
audio bus peak dB -25.9496288299561
PASS music output
capture choose (1920, 1080) 0
capture paused (1920, 1080) 0
capture settings (1920, 1080) 0
PASS disable hints
PASS enable hints
PASS lower score preserves best at 39
PASS replay
PASS lower score preserves best at 59
PASS replay
failures 0
~~~

## postcard

6979 ms in xo.

~~~
(5, 3) height 0.61626982688904 ink 3 done 14 hints false
capture postcard (1920, 1080) 0
~~~

## hero

6549 ms in xo.

~~~
(5, 4) height 0.62952667474747 ink 3 done 13
capture sun-hop (1920, 1080) 0
~~~

## baseline

15689 ms in xo.

~~~
begin 2026-12-12T00:18:08 title
board 4
N=901 ms=15071.067 Hz=59.7834247568537 p50=16.676 p95=17.047 p99=18.532 max=30.331 >20=6 >50=0
viewport (1920.0, 1080.0) draw 2835.0 prim 1229790.0
end 2026-12-12T00:18:23
warning: INTEGER_DIVISION
Integer division. Decimal part will be discarded.
~~~

## after

15688 ms in xo.

~~~
begin 2026-12-12T00:19:48 title
board 4
N=898 ms=15070.7 Hz=59.5858188405316 p50=16.679 p95=17.178 p99=21.829 max=36.402 >20=12 >50=0
viewport (1920.0, 1080.0) draw 1025.0 prim 585018.0
end 2026-12-12T00:20:04
~~~

## errors

~~~
{"errors": [], "total_errors": 0, "total_warnings": 0, "warnings": []}
~~~

## reset

8 ms in xo.

~~~
[stars]
Sun=3
Fish=3
Flower=3
Heart=3
Fox=3
backed up test stars 0
~~~

## boot

1 ms in xo.

~~~
Maintitletrue[0, 0, 0, 0, 0]1true
~~~

## fresh

~~~
{"errors": [], "total_errors": 0, "total_warnings": 0, "warnings": []}
~~~
