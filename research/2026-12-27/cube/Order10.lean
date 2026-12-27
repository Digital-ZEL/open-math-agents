import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal10

def entries (i : ℕ) : ℕ :=
  (if i < 500 then
  (if i < 250 then
  (if i < 125 then
  (if i < 62 then
  (if i < 31 then
  (if i < 15 then
  (if i < 7 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  99 else 0)) else 0) else (if i < 11 then
  0 else (if i < 13 then
  (if i < 12 then
  133 else 0) else 0))) else (if i < 23 then
  0 else (if i < 27 then
  (if i < 25 then
  (if i < 24 then
  37 else 0) else 0) else 0))) else (if i < 46 then
  (if i < 38 then
  (if i < 34 then
  (if i < 32 then
  0 else (if i < 33 then
  35 else 210)) else 0) else (if i < 42 then
  0 else (if i < 44 then
  0 else (if i < 45 then
  0 else 64)))) else (if i < 54 then
  0 else (if i < 58 then
  (if i < 56 then
  (if i < 55 then
  30 else 150) else 0) else 0)))) else (if i < 93 then
  (if i < 77 then
  (if i < 69 then
  (if i < 65 then
  0 else (if i < 67 then
  0 else (if i < 68 then
  29 else 0))) else (if i < 73 then
  0 else (if i < 75 then
  0 else (if i < 76 then
  0 else 1)))) else (if i < 85 then
  (if i < 81 then
  (if i < 79 then
  (if i < 78 then
  190 else 0) else 0) else 0) else (if i < 89 then
  0 else (if i < 91 then
  (if i < 90 then
  67 else 0) else 0)))) else (if i < 109 then
  (if i < 101 then
  (if i < 97 then
  0 else (if i < 99 then
  (if i < 98 then
  0 else 25) else (if i < 100 then
  142 else 144))) else (if i < 105 then
  (if i < 103 then
  (if i < 102 then
  32 else 0) else 0) else 0)) else (if i < 117 then
  (if i < 113 then
  (if i < 111 then
  (if i < 110 then
  0 else 74) else (if i < 112 then
  73 else 0)) else 0) else (if i < 121 then
  0 else (if i < 123 then
  (if i < 122 then
  0 else 61) else (if i < 124 then
  164 else 0))))))) else (if i < 187 then
  (if i < 156 then
  (if i < 140 then
  (if i < 132 then
  0 else (if i < 136 then
  (if i < 134 then
  (if i < 133 then
  118 else 0) else 0) else 0)) else (if i < 148 then
  (if i < 144 then
  0 else (if i < 146 then
  (if i < 145 then
  31 else 177) else 0)) else (if i < 152 then
  0 else (if i < 154 then
  0 else (if i < 155 then
  166 else 0))))) else (if i < 171 then
  (if i < 163 then
  0 else (if i < 167 then
  (if i < 165 then
  0 else (if i < 166 then
  0 else 50)) else (if i < 169 then
  (if i < 168 then
  248 else 0) else 0))) else (if i < 179 then
  (if i < 175 then
  0 else (if i < 177 then
  (if i < 176 then
  0 else 75) else 0)) else 0))) else (if i < 218 then
  (if i < 202 then
  (if i < 194 then
  (if i < 190 then
  (if i < 188 then
  0 else (if i < 189 then
  66 else 91)) else 0) else (if i < 198 then
  0 else (if i < 200 then
  (if i < 199 then
  145 else 0) else 0))) else (if i < 210 then
  (if i < 206 then
  (if i < 204 then
  (if i < 203 then
  0 else 18) else 0) else 0) else (if i < 214 then
  (if i < 212 then
  0 else (if i < 213 then
  11 else 254)) else 0))) else (if i < 234 then
  (if i < 226 then
  (if i < 222 then
  0 else (if i < 224 then
  0 else (if i < 225 then
  0 else 59))) else 0) else (if i < 242 then
  (if i < 238 then
  (if i < 236 then
  (if i < 235 then
  62 else 122) else 0) else 0) else (if i < 246 then
  0 else (if i < 248 then
  (if i < 247 then
  0 else 26) else 0))))))) else (if i < 375 then
  (if i < 312 then
  (if i < 281 then
  (if i < 265 then
  (if i < 257 then
  (if i < 253 then
  0 else (if i < 255 then
  0 else (if i < 256 then
  0 else 12))) else (if i < 261 then
  (if i < 259 then
  (if i < 258 then
  267 else 0) else 0) else 0)) else (if i < 273 then
  (if i < 269 then
  0 else (if i < 271 then
  (if i < 270 then
  19 else 0) else 0)) else (if i < 277 then
  0 else (if i < 279 then
  (if i < 278 then
  0 else 17) else (if i < 280 then
  223 else 0))))) else (if i < 296 then
  (if i < 288 then
  (if i < 284 then
  (if i < 282 then
  60 else 0) else 0) else (if i < 292 then
  (if i < 290 then
  0 else (if i < 291 then
  3 else 86)) else 0)) else (if i < 304 then
  (if i < 300 then
  0 else (if i < 302 then
  0 else (if i < 303 then
  5 else 257))) else 0))) else (if i < 343 then
  (if i < 327 then
  (if i < 319 then
  (if i < 315 then
  (if i < 313 then
  283 else 0) else 0) else (if i < 323 then
  0 else (if i < 325 then
  (if i < 324 then
  0 else 36) else (if i < 326 then
  73 else 0)))) else (if i < 335 then
  (if i < 331 then
  0 else (if i < 333 then
  0 else (if i < 334 then
  0 else 92))) else 0)) else (if i < 359 then
  (if i < 351 then
  (if i < 347 then
  (if i < 345 then
  0 else (if i < 346 then
  0 else 16)) else (if i < 349 then
  (if i < 348 then
  264 else 0) else 0)) else (if i < 355 then
  0 else (if i < 357 then
  (if i < 356 then
  0 else 204) else 0))) else (if i < 367 then
  0 else (if i < 371 then
  (if i < 369 then
  (if i < 368 then
  0 else 8) else (if i < 370 then
  98 else 0)) else 0))))) else (if i < 437 then
  (if i < 406 then
  (if i < 390 then
  (if i < 382 then
  (if i < 378 then
  0 else (if i < 380 then
  (if i < 379 then
  85 else 0) else (if i < 381 then
  42 else 189))) else 0) else (if i < 398 then
  (if i < 394 then
  (if i < 392 then
  (if i < 391 then
  77 else 0) else 0) else 0) else (if i < 402 then
  0 else (if i < 404 then
  0 else (if i < 405 then
  0 else 70))))) else (if i < 421 then
  (if i < 413 then
  0 else (if i < 417 then
  (if i < 415 then
  (if i < 414 then
  0 else 41) else (if i < 416 then
  185 else 0)) else 0)) else (if i < 429 then
  (if i < 425 then
  0 else (if i < 427 then
  0 else (if i < 428 then
  24 else 0))) else (if i < 433 then
  0 else (if i < 435 then
  0 else (if i < 436 then
  0 else 10)))))) else (if i < 468 then
  (if i < 452 then
  (if i < 444 then
  (if i < 440 then
  (if i < 438 then
  260 else 0) else 0) else (if i < 448 then
  0 else (if i < 450 then
  (if i < 449 then
  0 else 69) else 0))) else (if i < 460 then
  (if i < 456 then
  0 else (if i < 458 then
  0 else (if i < 459 then
  68 else 114))) else (if i < 464 then
  (if i < 462 then
  (if i < 461 then
  0 else 38) else 0) else 0))) else (if i < 484 then
  (if i < 476 then
  (if i < 472 then
  (if i < 470 then
  0 else (if i < 471 then
  32 else 259)) else 0) else (if i < 480 then
  0 else (if i < 482 then
  0 else (if i < 483 then
  0 else 71)))) else (if i < 492 then
  0 else (if i < 496 then
  (if i < 494 then
  (if i < 493 then
  2 else 228) else 0) else 0))))))) else (if i < 750 then
  (if i < 625 then
  (if i < 562 then
  (if i < 531 then
  (if i < 515 then
  (if i < 507 then
  (if i < 503 then
  0 else (if i < 505 then
  (if i < 504 then
  0 else 40) else (if i < 506 then
  198 else 0))) else (if i < 511 then
  0 else (if i < 513 then
  0 else (if i < 514 then
  0 else 212)))) else (if i < 523 then
  0 else (if i < 527 then
  (if i < 525 then
  0 else (if i < 526 then
  0 else 22)) else (if i < 529 then
  (if i < 528 then
  141 else 0) else 0)))) else (if i < 546 then
  (if i < 538 then
  (if i < 534 then
  0 else (if i < 536 then
  0 else (if i < 537 then
  234 else 0))) else 0) else (if i < 554 then
  (if i < 550 then
  (if i < 548 then
  0 else (if i < 549 then
  58 else 192)) else 0) else (if i < 558 then
  0 else (if i < 560 then
  (if i < 559 then
  159 else 0) else (if i < 561 then
  33 else 236)))))) else (if i < 593 then
  (if i < 577 then
  (if i < 569 then
  0 else (if i < 573 then
  (if i < 571 then
  (if i < 570 then
  0 else 79) else 0) else 0)) else (if i < 585 then
  (if i < 581 then
  0 else (if i < 583 then
  (if i < 582 then
  0 else 65) else (if i < 584 then
  103 else 0))) else (if i < 589 then
  0 else (if i < 591 then
  0 else (if i < 592 then
  0 else 95))))) else (if i < 609 then
  (if i < 601 then
  0 else (if i < 605 then
  0 else (if i < 607 then
  0 else (if i < 608 then
  53 else 0)))) else (if i < 617 then
  (if i < 613 then
  0 else (if i < 615 then
  0 else (if i < 616 then
  0 else 55))) else (if i < 621 then
  (if i < 619 then
  (if i < 618 then
  169 else 0) else 0) else 0))))) else (if i < 687 then
  (if i < 656 then
  (if i < 640 then
  (if i < 632 then
  (if i < 628 then
  0 else (if i < 630 then
  (if i < 629 then
  0 else 45) else 0)) else (if i < 636 then
  0 else (if i < 638 then
  0 else (if i < 639 then
  44 else 251)))) else (if i < 648 then
  (if i < 644 then
  (if i < 642 then
  (if i < 641 then
  0 else 7) else 0) else 0) else (if i < 652 then
  (if i < 650 then
  0 else (if i < 651 then
  43 else 239)) else 0))) else (if i < 671 then
  (if i < 663 then
  0 else (if i < 667 then
  (if i < 665 then
  (if i < 664 then
  23 else 0) else 0) else 0)) else (if i < 679 then
  (if i < 675 then
  (if i < 673 then
  (if i < 672 then
  0 else 15) else (if i < 674 then
  258 else 0)) else 0) else (if i < 683 then
  0 else (if i < 685 then
  0 else (if i < 686 then
  54 else 0)))))) else (if i < 718 then
  (if i < 702 then
  (if i < 694 then
  0 else (if i < 698 then
  (if i < 696 then
  (if i < 695 then
  52 else 151) else 0) else 0)) else (if i < 710 then
  (if i < 706 then
  0 else (if i < 708 then
  (if i < 707 then
  20 else 213) else 0)) else (if i < 714 then
  0 else (if i < 716 then
  0 else (if i < 717 then
  84 else 0))))) else (if i < 734 then
  (if i < 726 then
  0 else (if i < 730 then
  (if i < 728 then
  0 else (if i < 729 then
  27 else 81)) else 0)) else (if i < 742 then
  (if i < 738 then
  0 else (if i < 740 then
  (if i < 739 then
  96 else 0) else (if i < 741 then
  21 else 271))) else 0))))) else (if i < 875 then
  (if i < 812 then
  (if i < 781 then
  (if i < 765 then
  (if i < 757 then
  (if i < 753 then
  (if i < 751 then
  194 else 0) else 0) else (if i < 761 then
  0 else (if i < 763 then
  (if i < 762 then
  0 else 48) else (if i < 764 then
  90 else 0)))) else (if i < 773 then
  (if i < 769 then
  0 else (if i < 771 then
  0 else (if i < 772 then
  0 else 173))) else 0)) else (if i < 796 then
  (if i < 788 then
  (if i < 784 then
  0 else (if i < 786 then
  (if i < 785 then
  28 else 82) else 0)) else (if i < 792 then
  0 else (if i < 794 then
  0 else (if i < 795 then
  235 else 0)))) else (if i < 804 then
  0 else (if i < 808 then
  0 else (if i < 810 then
  (if i < 809 then
  0 else 9) else 0))))) else (if i < 843 then
  (if i < 827 then
  (if i < 819 then
  (if i < 815 then
  0 else (if i < 817 then
  0 else (if i < 818 then
  0 else 6))) else (if i < 823 then
  (if i < 821 then
  (if i < 820 then
  143 else 0) else (if i < 822 then
  51 else 0)) else 0)) else (if i < 835 then
  (if i < 831 then
  (if i < 829 then
  0 else (if i < 830 then
  0 else 47)) else (if i < 833 then
  (if i < 832 then
  148 else 0) else 0)) else 0)) else (if i < 859 then
  (if i < 851 then
  (if i < 847 then
  (if i < 845 then
  (if i < 844 then
  14 else 0) else 0) else 0) else (if i < 855 then
  (if i < 853 then
  (if i < 852 then
  0 else 57) else (if i < 854 then
  229 else 0)) else 0)) else (if i < 867 then
  (if i < 863 then
  0 else (if i < 865 then
  0 else (if i < 866 then
  34 else 0))) else (if i < 871 then
  0 else (if i < 873 then
  0 else (if i < 874 then
  0 else 56))))))) else (if i < 937 then
  (if i < 906 then
  (if i < 890 then
  (if i < 882 then
  (if i < 878 then
  (if i < 876 then
  137 else 0) else 0) else (if i < 886 then
  0 else (if i < 888 then
  (if i < 887 then
  0 else 39) else 0))) else (if i < 898 then
  (if i < 894 then
  0 else (if i < 896 then
  0 else (if i < 897 then
  4 else 116))) else 0)) else (if i < 921 then
  (if i < 913 then
  (if i < 909 then
  (if i < 907 then
  0 else (if i < 908 then
  0 else 13)) else (if i < 911 then
  (if i < 910 then
  276 else 0) else 0)) else (if i < 917 then
  0 else (if i < 919 then
  (if i < 918 then
  0 else 88) else (if i < 920 then
  0 else 63)))) else (if i < 929 then
  (if i < 925 then
  (if i < 923 then
  (if i < 922 then
  124 else 0) else 0) else 0) else (if i < 933 then
  (if i < 931 then
  (if i < 930 then
  0 else 115) else 0) else 0)))) else (if i < 968 then
  (if i < 952 then
  (if i < 944 then
  (if i < 940 then
  0 else (if i < 942 then
  0 else (if i < 943 then
  49 else 107))) else 0) else (if i < 960 then
  (if i < 956 then
  (if i < 954 then
  (if i < 953 then
  78 else 0) else 0) else 0) else (if i < 964 then
  0 else (if i < 966 then
  (if i < 965 then
  72 else 100) else 0)))) else (if i < 984 then
  (if i < 976 then
  (if i < 972 then
  0 else (if i < 974 then
  0 else (if i < 975 then
  130 else 0))) else 0) else (if i < 992 then
  (if i < 988 then
  (if i < 986 then
  0 else (if i < 987 then
  46 else 161)) else 0) else (if i < 996 then
  0 else (if i < 998 then
  (if i < 997 then
  83 else 0) else 0)))))))))

def witness : Box 10 := fun x y z => entries ((x.val*10+y.val)*10+z.val)

def lines (i : ℕ) : Line 10 :=
  (if i < 150 then
  (if i < 75 then
  (if i < 37 then
  (if i < 18 then
  (if i < 9 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  (1,0,0) else (1,0,6)) else (if i < 3 then
  (1,4,2) else (1,2,0))) else (if i < 6 then
  (if i < 5 then
  (1,8,6) else (0,0,2)) else (if i < 7 then
  (1,8,8) else (if i < 8 then
  (2,6,4) else (0,6,8))))) else (if i < 13 then
  (if i < 11 then
  (if i < 10 then
  (2,8,0) else (1,4,6)) else (if i < 12 then
  (1,2,2) else (1,2,6))) else (if i < 15 then
  (if i < 14 then
  (0,0,8) else (2,8,4)) else (if i < 16 then
  (1,6,2) else (if i < 17 then
  (0,4,6) else (1,2,8)))))) else (if i < 27 then
  (if i < 22 then
  (if i < 20 then
  (if i < 19 then
  (2,2,0) else (2,2,6)) else (if i < 21 then
  (0,0,6) else (0,4,0))) else (if i < 24 then
  (if i < 23 then
  (0,2,6) else (2,6,6)) else (if i < 25 then
  (2,4,2) else (if i < 26 then
  (1,0,8) else (2,2,4))))) else (if i < 32 then
  (if i < 29 then
  (if i < 28 then
  (0,2,8) else (0,8,4)) else (if i < 30 then
  (2,0,6) else (if i < 31 then
  (1,0,4) else (0,4,4)))) else (if i < 34 then
  (if i < 33 then
  (1,4,0) else (0,6,0)) else (if i < 35 then
  (2,8,6) else (if i < 36 then
  (1,0,2) else (0,2,4))))))) else (if i < 56 then
  (if i < 46 then
  (if i < 41 then
  (if i < 39 then
  (if i < 38 then
  (2,0,2) else (2,4,6)) else (if i < 40 then
  (2,8,8) else (0,0,4))) else (if i < 43 then
  (if i < 42 then
  (1,4,4) else (0,8,0)) else (if i < 44 then
  (1,6,0) else (if i < 45 then
  (1,6,8) else (2,6,2))))) else (if i < 51 then
  (if i < 48 then
  (if i < 47 then
  (0,8,6) else (1,8,0)) else (if i < 49 then
  (0,6,2) else (if i < 50 then
  (0,4,2) else (0,6,6)))) else (if i < 53 then
  (if i < 52 then
  (2,8,2) else (1,6,4)) else (if i < 54 then
  (2,6,0) else (if i < 55 then
  (2,6,8) else (1,6,6)))))) else (if i < 65 then
  (if i < 60 then
  (if i < 58 then
  (if i < 57 then
  (1,8,4) else (1,8,2)) else (if i < 59 then
  (0,4,8) else (2,2,2))) else (if i < 62 then
  (if i < 61 then
  (2,2,8) else (0,2,2)) else (if i < 63 then
  (1,2,4) else (if i < 64 then
  (0,2,0) else (2,0,4))))) else (if i < 70 then
  (if i < 67 then
  (if i < 66 then
  (0,8,2) else (0,8,8)) else (if i < 68 then
  (2,0,8) else (if i < 69 then
  (1,4,8) else (2,4,4)))) else (if i < 72 then
  (if i < 71 then
  (2,4,0) else (2,4,8)) else (if i < 73 then
  (0,6,4) else (if i < 74 then
  (1,3,5) else (0,1,0)))))))) else (if i < 112 then
  (if i < 93 then
  (if i < 84 then
  (if i < 79 then
  (if i < 77 then
  (if i < 76 then
  (2,1,7) else (0,7,6)) else (if i < 78 then
  (2,3,9) else (2,9,5))) else (if i < 81 then
  (if i < 80 then
  (2,5,7) else (0,9,0)) else (if i < 82 then
  (1,7,9) else (if i < 83 then
  (1,7,5) else (2,9,9))))) else (if i < 88 then
  (if i < 86 then
  (if i < 85 then
  (2,7,1) else (2,3,7)) else (if i < 87 then
  (0,9,1) else (0,9,6))) else (if i < 90 then
  (if i < 89 then
  (2,9,1) else (2,2,9)) else (if i < 91 then
  (1,7,3) else (if i < 92 then
  (1,1,9) else (2,3,3)))))) else (if i < 102 then
  (if i < 97 then
  (if i < 95 then
  (if i < 94 then
  (1,3,8) else (0,1,8)) else (if i < 96 then
  (2,5,9) else (2,7,3))) else (if i < 99 then
  (if i < 98 then
  (0,9,2) else (1,3,9)) else (if i < 100 then
  (2,0,0) else (if i < 101 then
  (1,9,5) else (1,9,8))))) else (if i < 107 then
  (if i < 104 then
  (if i < 103 then
  (0,7,8) else (1,5,3)) else (if i < 105 then
  (1,7,6) else (if i < 106 then
  (1,1,1) else (2,3,6)))) else (if i < 109 then
  (if i < 108 then
  (1,9,3) else (2,7,2)) else (if i < 110 then
  (2,3,2) else (if i < 111 then
  (2,7,8) else (0,7,0))))))) else (if i < 131 then
  (if i < 121 then
  (if i < 116 then
  (if i < 114 then
  (if i < 113 then
  (1,5,0) else (0,6,3)) else (if i < 115 then
  (0,5,9) else (2,9,3))) else (if i < 118 then
  (if i < 117 then
  (0,9,7) else (0,6,9)) else (if i < 119 then
  (2,1,3) else (if i < 120 then
  (1,3,0) else (2,8,9))))) else (if i < 126 then
  (if i < 123 then
  (if i < 122 then
  (0,4,3) else (0,3,5)) else (if i < 124 then
  (1,7,8) else (if i < 125 then
  (1,9,1) else (1,1,6)))) else (if i < 128 then
  (if i < 127 then
  (0,2,9) else (1,9,2)) else (if i < 129 then
  (1,3,4) else (if i < 130 then
  (1,9,6) else (2,9,7)))))) else (if i < 140 then
  (if i < 135 then
  (if i < 133 then
  (if i < 132 then
  (0,0,1) else (0,2,5)) else (if i < 134 then
  (2,0,1) else (0,6,5))) else (if i < 137 then
  (if i < 136 then
  (0,5,2) else (0,8,5)) else (if i < 138 then
  (0,7,5) else (if i < 139 then
  (2,7,6) else (0,1,6))))) else (if i < 145 then
  (if i < 142 then
  (if i < 141 then
  (0,3,8) else (1,5,7)) else (if i < 143 then
  (0,9,9) else (if i < 144 then
  (0,1,9) else (0,0,0)))) else (if i < 147 then
  (if i < 146 then
  (2,1,9) else (1,2,1)) else (if i < 148 then
  (2,1,1) else (if i < 149 then
  (0,3,1) else (2,8,1))))))))) else (if i < 225 then
  (if i < 187 then
  (if i < 168 then
  (if i < 159 then
  (if i < 154 then
  (if i < 152 then
  (if i < 151 then
  (0,5,5) else (0,9,5)) else (if i < 153 then
  (1,8,9) else (0,3,2))) else (if i < 156 then
  (if i < 155 then
  (0,3,4) else (1,8,7)) else (if i < 157 then
  (2,9,4) else (if i < 158 then
  (2,1,8) else (0,8,9))))) else (if i < 163 then
  (if i < 161 then
  (if i < 160 then
  (2,5,5) else (1,5,2)) else (if i < 162 then
  (1,9,7) else (0,3,0))) else (if i < 165 then
  (if i < 164 then
  (2,5,2) else (1,1,3)) else (if i < 166 then
  (0,2,7) else (if i < 167 then
  (2,1,5) else (2,0,9)))))) else (if i < 177 then
  (if i < 172 then
  (if i < 170 then
  (if i < 169 then
  (2,5,8) else (0,1,7)) else (if i < 171 then
  (0,9,8) else (1,8,5))) else (if i < 174 then
  (if i < 173 then
  (2,9,6) else (2,7,7)) else (if i < 175 then
  (0,8,3) else (if i < 176 then
  (0,2,1) else (2,1,0))))) else (if i < 182 then
  (if i < 179 then
  (if i < 178 then
  (1,1,5) else (1,9,0)) else (if i < 180 then
  (1,1,2) else (if i < 181 then
  (2,0,5) else (1,2,5)))) else (if i < 184 then
  (if i < 183 then
  (2,4,5) else (1,4,9)) else (if i < 185 then
  (2,2,3) else (if i < 186 then
  (0,1,5) else (0,7,4))))))) else (if i < 206 then
  (if i < 196 then
  (if i < 191 then
  (if i < 189 then
  (if i < 188 then
  (2,9,2) else (0,7,2)) else (if i < 190 then
  (1,3,1) else (0,7,7))) else (if i < 193 then
  (if i < 192 then
  (2,0,7) else (1,5,9)) else (if i < 194 then
  (2,8,7) else (if i < 195 then
  (2,7,5) else (2,8,3))))) else (if i < 201 then
  (if i < 198 then
  (if i < 197 then
  (0,5,4) else (1,1,4)) else (if i < 199 then
  (1,5,5) else (if i < 200 then
  (1,8,1) else (0,8,7)))) else (if i < 203 then
  (if i < 202 then
  (0,2,3) else (1,9,4)) else (if i < 204 then
  (2,6,9) else (if i < 205 then
  (2,3,5) else (1,6,5)))))) else (if i < 215 then
  (if i < 210 then
  (if i < 208 then
  (if i < 207 then
  (0,1,1) else (2,9,8)) else (if i < 209 then
  (2,1,4) else (1,0,9))) else (if i < 212 then
  (if i < 211 then
  (0,3,3) else (1,1,8)) else (if i < 213 then
  (2,5,1) else (if i < 214 then
  (1,7,7) else (1,0,5))))) else (if i < 220 then
  (if i < 217 then
  (if i < 216 then
  (1,7,0) else (0,5,6)) else (if i < 218 then
  (1,5,8) else (if i < 219 then
  (1,1,0) else (1,0,7)))) else (if i < 222 then
  (if i < 221 then
  (1,3,6) else (1,7,2)) else (if i < 223 then
  (1,6,7) else (if i < 224 then
  (0,7,9) else (2,6,1)))))))) else (if i < 262 then
  (if i < 243 then
  (if i < 234 then
  (if i < 229 then
  (if i < 227 then
  (if i < 226 then
  (2,1,2) else (2,4,1)) else (if i < 228 then
  (0,5,8) else (0,9,3))) else (if i < 231 then
  (if i < 230 then
  (0,5,3) else (2,4,9)) else (if i < 232 then
  (2,3,8) else (if i < 233 then
  (1,0,1) else (2,7,0))))) else (if i < 238 then
  (if i < 236 then
  (if i < 235 then
  (2,5,3) else (2,7,9)) else (if i < 237 then
  (1,5,1) else (0,5,0))) else (if i < 240 then
  (if i < 239 then
  (2,5,0) else (0,5,1)) else (if i < 241 then
  (2,2,7) else (if i < 242 then
  (0,4,5) else (1,2,9)))))) else (if i < 252 then
  (if i < 247 then
  (if i < 245 then
  (if i < 244 then
  (1,8,3) else (0,3,6)) else (if i < 246 then
  (2,0,3) else (1,6,1))) else (if i < 249 then
  (if i < 248 then
  (1,0,3) else (1,1,7)) else (if i < 250 then
  (0,8,1) else (if i < 251 then
  (2,5,4) else (0,3,9))))) else (if i < 257 then
  (if i < 254 then
  (if i < 253 then
  (1,5,4) else (0,1,4)) else (if i < 255 then
  (0,1,3) else (if i < 256 then
  (1,4,5) else (1,5,6)))) else (if i < 259 then
  (if i < 258 then
  (1,3,3) else (0,7,3)) else (if i < 260 then
  (0,7,1) else (if i < 261 then
  (0,3,7) else (0,4,9))))))) else (if i < 281 then
  (if i < 271 then
  (if i < 266 then
  (if i < 264 then
  (if i < 263 then
  (2,3,0) else (1,7,4)) else (if i < 265 then
  (1,3,7) else (2,2,1))) else (if i < 268 then
  (if i < 267 then
  (0,0,7) else (0,5,7)) else (if i < 269 then
  (0,0,5) else (if i < 270 then
  (2,5,6) else (2,4,3))))) else (if i < 276 then
  (if i < 273 then
  (if i < 272 then
  (1,7,1) else (1,2,3)) else (if i < 274 then
  (2,6,7) else (if i < 275 then
  (0,6,1) else (0,0,3)))) else (if i < 278 then
  (if i < 277 then
  (1,9,9) else (0,6,7)) else (if i < 279 then
  (0,4,1) else (if i < 280 then
  (2,2,5) else (2,3,4)))))) else (if i < 290 then
  (if i < 285 then
  (if i < 283 then
  (if i < 282 then
  (1,6,3) else (2,6,5)) else (if i < 284 then
  (2,3,1) else (1,4,7))) else (if i < 287 then
  (if i < 286 then
  (0,0,9) else (2,8,5)) else (if i < 288 then
  (0,9,4) else (if i < 289 then
  (1,3,2) else (2,9,0))))) else (if i < 295 then
  (if i < 292 then
  (if i < 291 then
  (0,4,7) else (2,4,7)) else (if i < 293 then
  (2,7,4) else (if i < 294 then
  (1,2,7) else (0,1,2)))) else (if i < 297 then
  (if i < 296 then
  (2,6,3) else (1,6,9)) else (if i < 298 then
  (1,4,1) else (if i < 299 then
  (2,1,6) else (1,4,3))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 150 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*10^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 10, Exact C ∧ support C = 150) ∧
    (∀ C : Box 10, Exact C → 150 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal10
