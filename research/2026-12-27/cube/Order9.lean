import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal9

def entries (i : ℕ) : ℕ :=
  (if i < 364 then
  (if i < 182 then
  (if i < 91 then
  (if i < 45 then
  (if i < 22 then
  (if i < 11 then
  (if i < 5 then
  (if i < 2 then
  (if i < 1 then
  0 else 11) else 0) else (if i < 8 then
  0 else (if i < 9 then
  0 else (if i < 10 then
  10 else 0)))) else (if i < 16 then
  0 else (if i < 19 then
  0 else (if i < 20 then
  0 else (if i < 21 then
  47 else 0))))) else (if i < 33 then
  (if i < 27 then
  (if i < 24 then
  0 else (if i < 25 then
  0 else (if i < 26 then
  179 else 0))) else (if i < 30 then
  0 else (if i < 31 then
  0 else (if i < 32 then
  0 else 111)))) else (if i < 39 then
  (if i < 36 then
  (if i < 34 then
  0 else (if i < 35 then
  0 else 15)) else (if i < 37 then
  70 else 0)) else 0))) else (if i < 68 then
  (if i < 56 then
  (if i < 50 then
  (if i < 47 then
  0 else (if i < 48 then
  0 else (if i < 49 then
  0 else 98))) else 0) else (if i < 62 then
  (if i < 59 then
  0 else (if i < 60 then
  0 else (if i < 61 then
  52 else 0))) else (if i < 65 then
  0 else (if i < 66 then
  0 else (if i < 67 then
  0 else 6))))) else (if i < 79 then
  (if i < 73 then
  (if i < 70 then
  (if i < 69 then
  0 else 72) else 0) else (if i < 76 then
  (if i < 74 then
  159 else (if i < 75 then
  0 else 1)) else 0)) else (if i < 85 then
  (if i < 82 then
  0 else (if i < 83 then
  204 else 0)) else (if i < 88 then
  (if i < 86 then
  5 else 0) else (if i < 89 then
  0 else (if i < 90 then
  0 else 214))))))) else (if i < 136 then
  (if i < 113 then
  (if i < 102 then
  (if i < 96 then
  0 else (if i < 99 then
  (if i < 97 then
  0 else (if i < 98 then
  0 else 2)) else (if i < 100 then
  0 else (if i < 101 then
  0 else 62)))) else 0) else (if i < 124 then
  (if i < 118 then
  (if i < 115 then
  0 else (if i < 116 then
  0 else (if i < 117 then
  227 else 0))) else (if i < 121 then
  0 else (if i < 122 then
  0 else (if i < 123 then
  54 else 0)))) else (if i < 130 then
  (if i < 127 then
  (if i < 125 then
  74 else 0) else (if i < 128 then
  0 else (if i < 129 then
  0 else 40))) else 0))) else (if i < 159 then
  (if i < 147 then
  (if i < 141 then
  0 else (if i < 144 then
  (if i < 142 then
  150 else (if i < 143 then
  33 else 0)) else (if i < 145 then
  0 else (if i < 146 then
  0 else 27)))) else (if i < 153 then
  0 else (if i < 156 then
  0 else (if i < 157 then
  112 else 0)))) else (if i < 170 then
  (if i < 164 then
  0 else (if i < 167 then
  (if i < 165 then
  0 else (if i < 166 then
  0 else 66)) else 0)) else (if i < 176 then
  (if i < 173 then
  0 else (if i < 174 then
  60 else 0)) else (if i < 179 then
  (if i < 177 then
  0 else (if i < 178 then
  48 else 0)) else 0)))))) else (if i < 273 then
  (if i < 227 then
  (if i < 204 then
  (if i < 193 then
  (if i < 187 then
  0 else (if i < 190 then
  (if i < 188 then
  0 else (if i < 189 then
  147 else 51)) else (if i < 191 then
  102 else 0))) else (if i < 198 then
  0 else (if i < 201 then
  0 else (if i < 202 then
  16 else (if i < 203 then
  0 else 151))))) else (if i < 215 then
  (if i < 209 then
  0 else (if i < 212 then
  (if i < 210 then
  96 else 0) else 0)) else (if i < 221 then
  (if i < 218 then
  (if i < 216 then
  35 else 0) else (if i < 219 then
  0 else (if i < 220 then
  223 else 9))) else (if i < 224 then
  0 else (if i < 225 then
  0 else (if i < 226 then
  0 else 59)))))) else (if i < 250 then
  (if i < 238 then
  (if i < 232 then
  0 else (if i < 235 then
  (if i < 233 then
  0 else (if i < 234 then
  0 else 177)) else 0)) else (if i < 244 then
  (if i < 241 then
  0 else (if i < 242 then
  56 else 0)) else (if i < 247 then
  (if i < 245 then
  0 else (if i < 246 then
  0 else 79)) else 0))) else (if i < 261 then
  (if i < 255 then
  (if i < 252 then
  (if i < 251 then
  0 else 42) else 0) else (if i < 258 then
  (if i < 256 then
  7 else 0) else (if i < 259 then
  0 else (if i < 260 then
  196 else 0)))) else (if i < 267 then
  (if i < 264 then
  (if i < 262 then
  0 else (if i < 263 then
  4 else 0)) else (if i < 265 then
  0 else (if i < 266 then
  0 else 81))) else 0)))) else (if i < 318 then
  (if i < 295 then
  (if i < 284 then
  (if i < 278 then
  (if i < 275 then
  (if i < 274 then
  0 else 208) else (if i < 276 then
  0 else (if i < 277 then
  13 else 0))) else (if i < 281 then
  (if i < 279 then
  0 else (if i < 280 then
  49 else 0)) else 0)) else (if i < 289 then
  (if i < 286 then
  (if i < 285 then
  0 else 92) else 0) else (if i < 292 then
  0 else (if i < 293 then
  29 else 0)))) else (if i < 306 then
  (if i < 300 then
  (if i < 297 then
  0 else (if i < 298 then
  0 else (if i < 299 then
  65 else 0))) else 0) else (if i < 312 then
  0 else (if i < 315 then
  (if i < 313 then
  0 else (if i < 314 then
  0 else 142)) else (if i < 316 then
  0 else (if i < 317 then
  0 else 120)))))) else (if i < 341 then
  (if i < 329 then
  (if i < 323 then
  (if i < 320 then
  0 else (if i < 321 then
  55 else 0)) else 0) else (if i < 335 then
  (if i < 332 then
  (if i < 330 then
  44 else (if i < 331 then
  0 else 162)) else (if i < 333 then
  0 else (if i < 334 then
  0 else 140))) else 0)) else (if i < 352 then
  (if i < 346 then
  (if i < 343 then
  (if i < 342 then
  0 else 210) else (if i < 344 then
  0 else (if i < 345 then
  0 else 8))) else 0) else (if i < 358 then
  (if i < 355 then
  (if i < 353 then
  0 else (if i < 354 then
  0 else 165)) else 0) else 0)))))) else (if i < 546 then
  (if i < 455 then
  (if i < 409 then
  (if i < 386 then
  (if i < 375 then
  (if i < 369 then
  (if i < 366 then
  (if i < 365 then
  137 else 0) else (if i < 367 then
  0 else (if i < 368 then
  0 else 12))) else (if i < 372 then
  0 else (if i < 373 then
  0 else (if i < 374 then
  0 else 101)))) else (if i < 380 then
  (if i < 377 then
  0 else (if i < 378 then
  0 else (if i < 379 then
  0 else 53))) else 0)) else (if i < 397 then
  (if i < 391 then
  0 else (if i < 394 then
  0 else (if i < 395 then
  58 else 0))) else (if i < 403 then
  (if i < 400 then
  (if i < 398 then
  0 else (if i < 399 then
  43 else 0)) else (if i < 401 then
  0 else (if i < 402 then
  0 else 90))) else (if i < 406 then
  0 else (if i < 407 then
  0 else (if i < 408 then
  17 else 0)))))) else (if i < 432 then
  (if i < 420 then
  (if i < 414 then
  0 else (if i < 417 then
  (if i < 415 then
  0 else (if i < 416 then
  41 else 0)) else 0)) else (if i < 426 then
  (if i < 423 then
  (if i < 421 then
  139 else 0) else 0) else (if i < 429 then
  0 else (if i < 430 then
  0 else (if i < 431 then
  0 else 38))))) else (if i < 443 then
  (if i < 437 then
  (if i < 434 then
  0 else (if i < 435 then
  99 else (if i < 436 then
  36 else 0))) else 0) else (if i < 449 then
  (if i < 446 then
  (if i < 444 then
  0 else (if i < 445 then
  0 else 37)) else 0) else (if i < 452 then
  (if i < 450 then
  0 else (if i < 451 then
  77 else 0)) else 0))))) else (if i < 500 then
  (if i < 477 then
  (if i < 466 then
  (if i < 460 then
  (if i < 457 then
  (if i < 456 then
  45 else 0) else 0) else 0) else (if i < 471 then
  (if i < 468 then
  (if i < 467 then
  0 else 87) else (if i < 469 then
  14 else 0)) else (if i < 474 then
  0 else (if i < 475 then
  0 else (if i < 476 then
  178 else 0))))) else (if i < 488 then
  (if i < 482 then
  (if i < 479 then
  0 else (if i < 480 then
  0 else (if i < 481 then
  0 else 73))) else 0) else (if i < 494 then
  (if i < 491 then
  0 else (if i < 492 then
  0 else (if i < 493 then
  168 else 0))) else (if i < 497 then
  0 else (if i < 498 then
  0 else (if i < 499 then
  0 else 97)))))) else (if i < 523 then
  (if i < 511 then
  (if i < 505 then
  (if i < 502 then
  (if i < 501 then
  32 else 0) else 0) else 0) else (if i < 517 then
  (if i < 514 then
  (if i < 512 then
  21 else 0) else 0) else (if i < 520 then
  0 else (if i < 521 then
  169 else 0)))) else (if i < 534 then
  (if i < 528 then
  (if i < 525 then
  (if i < 524 then
  0 else 212) else 0) else 0) else (if i < 540 then
  (if i < 537 then
  (if i < 535 then
  195 else 0) else (if i < 538 then
  3 else 0)) else (if i < 543 then
  (if i < 541 then
  115 else (if i < 542 then
  0 else 28)) else 0)))))) else (if i < 637 then
  (if i < 591 then
  (if i < 568 then
  (if i < 557 then
  (if i < 551 then
  (if i < 548 then
  0 else (if i < 549 then
  0 else (if i < 550 then
  0 else 132))) else 0) else (if i < 562 then
  (if i < 559 then
  (if i < 558 then
  57 else 0) else 0) else (if i < 565 then
  (if i < 563 then
  61 else 0) else 0))) else (if i < 579 then
  (if i < 573 then
  0 else (if i < 576 then
  (if i < 574 then
  39 else 0) else 0)) else (if i < 585 then
  (if i < 582 then
  0 else (if i < 583 then
  0 else (if i < 584 then
  34 else 0))) else (if i < 588 then
  0 else (if i < 589 then
  0 else (if i < 590 then
  19 else 0)))))) else (if i < 614 then
  (if i < 602 then
  (if i < 596 then
  (if i < 593 then
  (if i < 592 then
  64 else 0) else 0) else (if i < 599 then
  0 else (if i < 600 then
  46 else 0))) else (if i < 608 then
  (if i < 605 then
  (if i < 603 then
  0 else (if i < 604 then
  0 else 18)) else 0) else (if i < 611 then
  0 else (if i < 612 then
  213 else (if i < 613 then
  0 else 154))))) else (if i < 625 then
  (if i < 619 then
  0 else (if i < 622 then
  (if i < 620 then
  0 else (if i < 621 then
  0 else 23)) else 0)) else (if i < 631 then
  (if i < 628 then
  (if i < 626 then
  0 else (if i < 627 then
  188 else 0)) else 0) else (if i < 634 then
  (if i < 632 then
  0 else (if i < 633 then
  68 else 20)) else 0))))) else (if i < 683 then
  (if i < 660 then
  (if i < 648 then
  (if i < 642 then
  0 else (if i < 645 then
  0 else (if i < 646 then
  0 else (if i < 647 then
  130 else 0)))) else (if i < 654 then
  (if i < 651 then
  (if i < 649 then
  0 else (if i < 650 then
  0 else 67)) else 0) else 0)) else (if i < 671 then
  (if i < 665 then
  (if i < 662 then
  0 else (if i < 663 then
  123 else 0)) else (if i < 668 then
  (if i < 666 then
  0 else (if i < 667 then
  31 else 0)) else (if i < 669 then
  0 else (if i < 670 then
  0 else 63)))) else (if i < 677 then
  0 else (if i < 680 then
  0 else (if i < 681 then
  0 else (if i < 682 then
  0 else 50)))))) else (if i < 706 then
  (if i < 694 then
  (if i < 688 then
  (if i < 685 then
  0 else (if i < 686 then
  0 else (if i < 687 then
  26 else 0))) else 0) else (if i < 700 then
  (if i < 697 then
  (if i < 695 then
  22 else 0) else 0) else (if i < 703 then
  (if i < 701 then
  144 else 0) else 0))) else (if i < 717 then
  (if i < 711 then
  (if i < 708 then
  0 else (if i < 709 then
  0 else (if i < 710 then
  0 else 30))) else (if i < 714 then
  0 else (if i < 715 then
  197 else (if i < 716 then
  0 else 25)))) else (if i < 723 then
  0 else (if i < 726 then
  0 else (if i < 727 then
  24 else (if i < 728 then
  0 else 76))))))))))

def witness : Box 9 := fun x y z => entries ((x.val*9+y.val)*9+z.val)

def lines (i : ℕ) : Line 9 :=
  (if i < 121 then
  (if i < 60 then
  (if i < 30 then
  (if i < 15 then
  (if i < 7 then
  (if i < 3 then
  (if i < 1 then
  (0,0,0) else (if i < 2 then
  (1,0,3) else (0,1,8))) else (if i < 5 then
  (if i < 4 then
  (0,5,6) else (0,2,1)) else (if i < 6 then
  (1,1,4) else (0,7,4)))) else (if i < 11 then
  (if i < 9 then
  (if i < 8 then
  (0,1,3) else (0,2,3)) else (if i < 10 then
  (0,6,4) else (2,0,1))) else (if i < 13 then
  (if i < 12 then
  (2,0,0) else (1,4,8)) else (if i < 14 then
  (0,3,6) else (0,7,0))))) else (if i < 22 then
  (if i < 18 then
  (if i < 16 then
  (1,0,8) else (if i < 17 then
  (0,4,3) else (2,5,0))) else (if i < 20 then
  (if i < 19 then
  (0,4,1) else (1,7,4)) else (if i < 21 then
  (1,7,3) else (2,6,2)))) else (if i < 26 then
  (if i < 24 then
  (if i < 23 then
  (1,8,1) else (1,7,0)) else (if i < 25 then
  (1,8,6) else (0,7,5))) else (if i < 28 then
  (if i < 27 then
  (2,8,4) else (2,1,7)) else (if i < 29 then
  (0,6,2) else (2,3,5)))))) else (if i < 45 then
  (if i < 37 then
  (if i < 33 then
  (if i < 31 then
  (2,8,6) else (if i < 32 then
  (1,8,0) else (1,6,5))) else (if i < 35 then
  (if i < 34 then
  (0,6,7) else (2,7,1)) else (if i < 36 then
  (0,5,8) else (1,5,3)))) else (if i < 41 then
  (if i < 39 then
  (if i < 38 then
  (2,5,4) else (2,5,2)) else (if i < 40 then
  (2,7,0) else (2,1,5))) else (if i < 43 then
  (if i < 42 then
  (1,5,1) else (0,0,8)) else (if i < 44 then
  (1,4,2) else (0,0,5))))) else (if i < 52 then
  (if i < 48 then
  (if i < 46 then
  (1,5,5) else (if i < 47 then
  (2,7,3) else (1,0,2))) else (if i < 50 then
  (if i < 49 then
  (1,2,6) else (1,3,0)) else (if i < 51 then
  (2,8,3) else (0,3,0)))) else (if i < 56 then
  (if i < 54 then
  (if i < 53 then
  (2,0,6) else (2,4,6)) else (if i < 55 then
  (1,1,5) else (0,8,5))) else (if i < 58 then
  (if i < 57 then
  (1,2,7) else (1,6,8)) else (if i < 59 then
  (2,4,7) else (2,2,7))))))) else (if i < 90 then
  (if i < 75 then
  (if i < 67 then
  (if i < 63 then
  (if i < 61 then
  (0,1,2) else (if i < 62 then
  (2,6,8) else (2,1,2))) else (if i < 65 then
  (if i < 64 then
  (1,8,4) else (0,2,6)) else (if i < 66 then
  (2,3,6) else (2,2,0)))) else (if i < 71 then
  (if i < 69 then
  (if i < 68 then
  (2,8,0) else (1,7,2)) else (if i < 70 then
  (1,3,1) else (2,0,4))) else (if i < 73 then
  (if i < 72 then
  (0,0,4) else (0,7,6)) else (if i < 74 then
  (2,5,8) else (0,4,7))))) else (if i < 82 then
  (if i < 78 then
  (if i < 76 then
  (1,2,4) else (if i < 77 then
  (0,8,8) else (0,5,0))) else (if i < 80 then
  (if i < 79 then
  (2,0,7) else (0,0,3)) else (if i < 81 then
  (1,0,0) else (0,2,5)))) else (if i < 86 then
  (if i < 84 then
  (if i < 83 then
  (0,2,4) else (2,7,2)) else (if i < 85 then
  (0,0,2) else (2,3,2))) else (if i < 88 then
  (if i < 87 then
  (1,3,3) else (2,5,6)) else (if i < 89 then
  (2,7,7) else (1,1,2)))))) else (if i < 105 then
  (if i < 97 then
  (if i < 93 then
  (if i < 91 then
  (1,4,6) else (if i < 92 then
  (1,5,0) else (0,4,6))) else (if i < 95 then
  (if i < 94 then
  (1,8,2) else (2,8,2)) else (if i < 96 then
  (0,7,2) else (0,5,2)))) else (if i < 101 then
  (if i < 99 then
  (if i < 98 then
  (0,1,4) else (2,0,5)) else (if i < 100 then
  (0,3,2) else (2,8,8))) else (if i < 103 then
  (if i < 102 then
  (2,4,5) else (0,3,1)) else (if i < 104 then
  (1,7,6) else (1,0,4))))) else (if i < 113 then
  (if i < 109 then
  (if i < 107 then
  (if i < 106 then
  (1,3,6) else (1,8,8)) else (if i < 108 then
  (1,1,7) else (2,2,1))) else (if i < 111 then
  (if i < 110 then
  (0,2,2) else (1,5,4)) else (if i < 112 then
  (1,0,5) else (2,1,8)))) else (if i < 117 then
  (if i < 115 then
  (if i < 114 then
  (0,8,3) else (0,8,6)) else (if i < 116 then
  (1,6,0) else (1,5,2))) else (if i < 119 then
  (if i < 118 then
  (0,6,8) else (0,6,1)) else (if i < 120 then
  (0,4,0) else (1,3,2)))))))) else (if i < 182 then
  (if i < 151 then
  (if i < 136 then
  (if i < 128 then
  (if i < 124 then
  (if i < 122 then
  (2,3,0) else (if i < 123 then
  (2,5,5) else (2,8,1))) else (if i < 126 then
  (if i < 125 then
  (1,0,6) else (1,5,8)) else (if i < 127 then
  (2,0,3) else (0,5,4)))) else (if i < 132 then
  (if i < 130 then
  (if i < 129 then
  (2,1,4) else (2,6,1)) else (if i < 131 then
  (2,7,8) else (2,2,5))) else (if i < 134 then
  (if i < 133 then
  (1,6,1) else (2,4,8)) else (if i < 135 then
  (0,8,4) else (2,5,3))))) else (if i < 143 then
  (if i < 139 then
  (if i < 137 then
  (1,3,5) else (if i < 138 then
  (1,4,4) else (0,6,0))) else (if i < 141 then
  (if i < 140 then
  (1,5,6) else (2,4,1)) else (if i < 142 then
  (2,3,4) else (2,3,7)))) else (if i < 147 then
  (if i < 145 then
  (if i < 144 then
  (2,6,6) else (0,5,7)) else (if i < 146 then
  (1,4,5) else (0,5,5))) else (if i < 149 then
  (if i < 148 then
  (2,2,2) else (1,8,5)) else (if i < 150 then
  (2,4,4) else (1,1,6)))))) else (if i < 166 then
  (if i < 158 then
  (if i < 154 then
  (if i < 152 then
  (1,2,5) else (if i < 153 then
  (1,1,3) else (2,2,3))) else (if i < 156 then
  (if i < 155 then
  (2,7,5) else (0,1,5)) else (if i < 157 then
  (1,2,2) else (0,3,5)))) else (if i < 162 then
  (if i < 160 then
  (if i < 159 then
  (1,6,4) else (0,8,1)) else (if i < 161 then
  (2,0,8) else (1,2,1))) else (if i < 164 then
  (if i < 163 then
  (0,0,7) else (0,8,2)) else (if i < 165 then
  (1,7,7) else (2,4,3))))) else (if i < 174 then
  (if i < 170 then
  (if i < 168 then
  (if i < 167 then
  (2,8,5) else (2,2,4)) else (if i < 169 then
  (2,6,0) else (2,6,3))) else (if i < 172 then
  (if i < 171 then
  (1,0,1) else (1,6,6)) else (if i < 173 then
  (1,7,1) else (1,4,3)))) else (if i < 178 then
  (if i < 176 then
  (if i < 175 then
  (0,4,4) else (2,3,8)) else (if i < 177 then
  (0,5,1) else (0,8,0))) else (if i < 180 then
  (if i < 179 then
  (1,5,7) else (1,0,7)) else (if i < 181 then
  (2,5,1) else (0,1,1))))))) else (if i < 212 then
  (if i < 197 then
  (if i < 189 then
  (if i < 185 then
  (if i < 183 then
  (1,2,8) else (if i < 184 then
  (2,1,6) else (1,3,8))) else (if i < 187 then
  (if i < 186 then
  (0,2,8) else (0,8,7)) else (if i < 188 then
  (0,1,6) else (0,6,5)))) else (if i < 193 then
  (if i < 191 then
  (if i < 190 then
  (2,6,7) else (1,6,7)) else (if i < 192 then
  (0,7,1) else (2,5,7))) else (if i < 195 then
  (if i < 194 then
  (1,4,1) else (1,8,7)) else (if i < 196 then
  (1,6,3) else (1,3,7))))) else (if i < 204 then
  (if i < 200 then
  (if i < 198 then
  (1,8,3) else (if i < 199 then
  (2,6,5) else (0,7,8))) else (if i < 202 then
  (if i < 201 then
  (0,2,7) else (0,3,3)) else (if i < 203 then
  (0,6,6) else (2,3,1)))) else (if i < 208 then
  (if i < 206 then
  (if i < 205 then
  (1,1,1) else (0,4,5)) else (if i < 207 then
  (2,4,0) else (0,0,6))) else (if i < 210 then
  (if i < 209 then
  (0,3,4) else (2,1,0)) else (if i < 211 then
  (1,4,0) else (2,7,6)))))) else (if i < 227 then
  (if i < 219 then
  (if i < 215 then
  (if i < 213 then
  (2,6,4) else (if i < 214 then
  (1,7,8) else (1,1,0))) else (if i < 217 then
  (if i < 216 then
  (0,0,1) else (2,1,1)) else (if i < 218 then
  (0,7,3) else (2,4,2)))) else (if i < 223 then
  (if i < 221 then
  (if i < 220 then
  (0,3,7) else (1,4,7)) else (if i < 222 then
  (2,3,3) else (2,8,7))) else (if i < 225 then
  (if i < 224 then
  (0,6,3) else (0,1,0)) else (if i < 226 then
  (0,4,8) else (2,0,2))))) else (if i < 235 then
  (if i < 231 then
  (if i < 229 then
  (if i < 228 then
  (2,1,3) else (1,2,0)) else (if i < 230 then
  (1,1,8) else (0,1,7))) else (if i < 233 then
  (if i < 232 then
  (2,7,4) else (2,2,6)) else (if i < 234 then
  (2,2,8) else (1,7,5)))) else (if i < 239 then
  (if i < 237 then
  (if i < 236 then
  (0,5,3) else (0,7,7)) else (if i < 238 then
  (1,3,4) else (0,4,2))) else (if i < 241 then
  (if i < 240 then
  (1,2,3) else (1,6,2)) else (if i < 242 then
  (0,2,0) else (0,3,8)))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 121 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*9^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 9, Exact C ∧ support C = 121) ∧
    (∀ C : Box 9, Exact C → 121 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal9
