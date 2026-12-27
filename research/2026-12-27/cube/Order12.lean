import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal12

def entries (i : ℕ) : ℕ :=
  (if i < 864 then
  (if i < 432 then
  (if i < 216 then
  (if i < 108 then
  (if i < 54 then
  (if i < 27 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  46 else 0)) else 0) else 0) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  69 else 0) else 0) else 0)) else (if i < 40 then
  (if i < 33 then
  (if i < 30 then
  (if i < 28 then
  39 else 0) else 0) else (if i < 36 then
  0 else (if i < 38 then
  0 else (if i < 39 then
  24 else 354)))) else (if i < 47 then
  0 else (if i < 50 then
  0 else (if i < 52 then
  0 else (if i < 53 then
  0 else 2)))))) else (if i < 81 then
  (if i < 67 then
  (if i < 60 then
  0 else (if i < 63 then
  0 else (if i < 65 then
  (if i < 64 then
  0 else 57) else (if i < 66 then
  373 else 0)))) else (if i < 74 then
  0 else (if i < 77 then
  0 else (if i < 79 then
  0 else (if i < 80 then
  18 else 0))))) else (if i < 94 then
  (if i < 87 then
  0 else (if i < 90 then
  0 else (if i < 92 then
  (if i < 91 then
  37 else 344) else 0))) else (if i < 101 then
  0 else (if i < 104 then
  0 else (if i < 106 then
  (if i < 105 then
  0 else 59) else 0)))))) else (if i < 162 then
  (if i < 135 then
  (if i < 121 then
  (if i < 114 then
  0 else (if i < 117 then
  (if i < 115 then
  0 else (if i < 116 then
  0 else 64)) else (if i < 119 then
  (if i < 118 then
  212 else 0) else 0))) else (if i < 128 then
  0 else (if i < 131 then
  0 else (if i < 133 then
  (if i < 132 then
  70 else 0) else 0)))) else (if i < 148 then
  (if i < 141 then
  0 else (if i < 144 then
  (if i < 142 then
  0 else (if i < 143 then
  74 else 277)) else (if i < 146 then
  (if i < 145 then
  54 else 80) else 0))) else (if i < 155 then
  0 else (if i < 158 then
  (if i < 156 then
  0 else (if i < 157 then
  119 else 131)) else 0)))) else (if i < 189 then
  (if i < 175 then
  (if i < 168 then
  0 else (if i < 171 then
  (if i < 169 then
  0 else (if i < 170 then
  0 else 1)) else (if i < 173 then
  (if i < 172 then
  371 else 0) else 0))) else (if i < 182 then
  0 else (if i < 185 then
  (if i < 183 then
  117 else 0) else 0))) else (if i < 202 then
  (if i < 195 then
  0 else (if i < 198 then
  (if i < 196 then
  0 else (if i < 197 then
  28 else 245)) else 0)) else (if i < 209 then
  (if i < 205 then
  0 else (if i < 207 then
  0 else (if i < 208 then
  0 else 218))) else 0))))) else (if i < 324 then
  (if i < 270 then
  (if i < 243 then
  (if i < 229 then
  (if i < 222 then
  0 else (if i < 225 then
  (if i < 223 then
  81 else (if i < 224 then
  343 else 0)) else 0)) else (if i < 236 then
  (if i < 232 then
  0 else (if i < 234 then
  0 else (if i < 235 then
  167 else 0))) else 0)) else (if i < 256 then
  (if i < 249 then
  (if i < 246 then
  0 else (if i < 247 then
  0 else (if i < 248 then
  0 else 30))) else (if i < 252 then
  (if i < 250 then
  172 else 0) else 0)) else (if i < 263 then
  (if i < 259 then
  0 else (if i < 261 then
  (if i < 260 then
  0 else 120) else 0)) else 0))) else (if i < 297 then
  (if i < 283 then
  (if i < 276 then
  (if i < 273 then
  0 else (if i < 274 then
  0 else (if i < 275 then
  17 else 113))) else 0) else (if i < 290 then
  (if i < 286 then
  0 else (if i < 288 then
  (if i < 287 then
  349 else 0) else 0)) else (if i < 293 then
  (if i < 291 then
  0 else (if i < 292 then
  101 else 0)) else 0))) else (if i < 310 then
  (if i < 303 then
  (if i < 300 then
  0 else (if i < 301 then
  0 else (if i < 302 then
  0 else 91))) else (if i < 306 then
  (if i < 304 then
  201 else 0) else 0)) else (if i < 317 then
  0 else (if i < 320 then
  (if i < 318 then
  49 else 0) else 0))))) else (if i < 378 then
  (if i < 351 then
  (if i < 337 then
  (if i < 330 then
  (if i < 327 then
  0 else (if i < 328 then
  0 else (if i < 329 then
  6 else 382))) else 0) else (if i < 344 then
  (if i < 340 then
  0 else (if i < 342 then
  0 else (if i < 343 then
  0 else 29))) else 0)) else (if i < 364 then
  (if i < 357 then
  (if i < 354 then
  0 else (if i < 355 then
  99 else (if i < 356 then
  123 else 0))) else 0) else (if i < 371 then
  (if i < 367 then
  0 else (if i < 369 then
  0 else (if i < 370 then
  31 else 0))) else 0))) else (if i < 405 then
  (if i < 391 then
  (if i < 384 then
  (if i < 381 then
  (if i < 379 then
  0 else (if i < 380 then
  0 else 9)) else (if i < 382 then
  128 else 0)) else 0) else (if i < 398 then
  (if i < 394 then
  0 else (if i < 396 then
  (if i < 395 then
  0 else 38) else 0)) else 0)) else (if i < 418 then
  (if i < 411 then
  (if i < 408 then
  (if i < 406 then
  0 else (if i < 407 then
  97 else 325)) else (if i < 409 then
  0 else (if i < 410 then
  79 else 0))) else 0) else (if i < 425 then
  (if i < 421 then
  (if i < 419 then
  0 else (if i < 420 then
  0 else 104)) else (if i < 423 then
  (if i < 422 then
  181 else 0) else 0)) else 0)))))) else (if i < 648 then
  (if i < 540 then
  (if i < 486 then
  (if i < 459 then
  (if i < 445 then
  (if i < 438 then
  (if i < 435 then
  (if i < 433 then
  0 else (if i < 434 then
  0 else 61)) else (if i < 436 then
  229 else 0)) else 0) else (if i < 452 then
  (if i < 448 then
  (if i < 446 then
  0 else (if i < 447 then
  192 else 0)) else 0) else 0)) else (if i < 472 then
  (if i < 465 then
  (if i < 462 then
  (if i < 460 then
  0 else (if i < 461 then
  89 else 251)) else 0) else 0) else (if i < 479 then
  (if i < 475 then
  (if i < 473 then
  303 else 0) else 0) else 0))) else (if i < 513 then
  (if i < 499 then
  (if i < 492 then
  (if i < 489 then
  (if i < 487 then
  13 else (if i < 488 then
  396 else 0)) else 0) else (if i < 495 then
  0 else (if i < 497 then
  0 else (if i < 498 then
  0 else 169)))) else (if i < 506 then
  0 else (if i < 509 then
  0 else (if i < 511 then
  0 else (if i < 512 then
  0 else 47))))) else (if i < 526 then
  (if i < 519 then
  (if i < 516 then
  (if i < 514 then
  143 else 0) else 0) else (if i < 522 then
  0 else (if i < 524 then
  0 else (if i < 525 then
  380 else 0)))) else (if i < 533 then
  0 else (if i < 536 then
  0 else (if i < 538 then
  0 else (if i < 539 then
  102 else 133))))))) else (if i < 594 then
  (if i < 567 then
  (if i < 553 then
  (if i < 546 then
  0 else (if i < 549 then
  0 else (if i < 551 then
  (if i < 550 then
  0 else 161) else (if i < 552 then
  0 else 98)))) else (if i < 560 then
  (if i < 556 then
  (if i < 554 then
  127 else 0) else 0) else (if i < 563 then
  0 else (if i < 565 then
  (if i < 564 then
  0 else 316) else 0)))) else (if i < 580 then
  0 else (if i < 587 then
  (if i < 583 then
  (if i < 581 then
  0 else (if i < 582 then
  103 else 0)) else 0) else (if i < 590 then
  0 else (if i < 592 then
  0 else (if i < 593 then
  65 else 111)))))) else (if i < 621 then
  (if i < 607 then
  0 else (if i < 614 then
  (if i < 610 then
  (if i < 608 then
  107 else 0) else 0) else (if i < 617 then
  0 else (if i < 619 then
  (if i < 618 then
  0 else 12) else (if i < 620 then
  279 else 0))))) else (if i < 634 then
  (if i < 627 then
  0 else (if i < 630 then
  0 else (if i < 632 then
  0 else (if i < 633 then
  0 else 86)))) else (if i < 641 then
  0 else (if i < 644 then
  0 else (if i < 646 then
  (if i < 645 then
  22 else 166) else 0))))))) else (if i < 756 then
  (if i < 702 then
  (if i < 675 then
  (if i < 661 then
  (if i < 654 then
  0 else (if i < 657 then
  0 else (if i < 659 then
  0 else (if i < 660 then
  84 else 0)))) else (if i < 668 then
  0 else (if i < 671 then
  (if i < 669 then
  0 else (if i < 670 then
  0 else 19)) else (if i < 673 then
  (if i < 672 then
  170 else 0) else (if i < 674 then
  66 else 0))))) else (if i < 688 then
  (if i < 681 then
  0 else (if i < 684 then
  0 else (if i < 686 then
  (if i < 685 then
  52 else 265) else 0))) else (if i < 695 then
  0 else (if i < 698 then
  0 else (if i < 700 then
  (if i < 699 then
  0 else 67) else 0))))) else (if i < 729 then
  (if i < 715 then
  (if i < 708 then
  0 else (if i < 711 then
  (if i < 709 then
  0 else (if i < 710 then
  0 else 83)) else (if i < 713 then
  (if i < 712 then
  136 else 0) else 0))) else (if i < 722 then
  0 else (if i < 725 then
  (if i < 723 then
  0 else (if i < 724 then
  0 else 105)) else (if i < 727 then
  (if i < 726 then
  129 else 0) else 0)))) else (if i < 742 then
  (if i < 735 then
  0 else (if i < 738 then
  (if i < 736 then
  0 else (if i < 737 then
  110 else 0)) else 0)) else (if i < 749 then
  0 else (if i < 752 then
  (if i < 750 then
  0 else (if i < 751 then
  23 else 132)) else 0))))) else (if i < 810 then
  (if i < 783 then
  (if i < 769 then
  (if i < 762 then
  0 else (if i < 765 then
  (if i < 763 then
  168 else 0) else 0)) else (if i < 776 then
  0 else (if i < 779 then
  (if i < 777 then
  4 else (if i < 778 then
  121 else 0)) else 0))) else (if i < 796 then
  (if i < 789 then
  (if i < 786 then
  0 else (if i < 787 then
  0 else (if i < 788 then
  0 else 135))) else 0) else (if i < 803 then
  (if i < 799 then
  0 else (if i < 801 then
  0 else (if i < 802 then
  0 else 14))) else (if i < 806 then
  (if i < 804 then
  327 else 0) else 0)))) else (if i < 837 then
  (if i < 823 then
  (if i < 816 then
  (if i < 813 then
  0 else (if i < 814 then
  0 else (if i < 815 then
  407 else 0))) else (if i < 819 then
  (if i < 817 then
  76 else (if i < 818 then
  266 else 0)) else 0)) else (if i < 830 then
  (if i < 826 then
  0 else (if i < 828 then
  0 else (if i < 829 then
  237 else 0))) else 0)) else (if i < 850 then
  (if i < 843 then
  (if i < 840 then
  0 else (if i < 841 then
  0 else (if i < 842 then
  0 else 62))) else (if i < 846 then
  (if i < 844 then
  259 else 0) else 0)) else (if i < 857 then
  (if i < 853 then
  0 else (if i < 855 then
  (if i < 854 then
  0 else 158) else 0)) else 0))))))) else (if i < 1296 then
  (if i < 1080 then
  (if i < 972 then
  (if i < 918 then
  (if i < 891 then
  (if i < 877 then
  (if i < 870 then
  0 else (if i < 873 then
  (if i < 871 then
  0 else (if i < 872 then
  34 else 0)) else 0)) else (if i < 884 then
  (if i < 880 then
  0 else (if i < 882 then
  0 else (if i < 883 then
  27 else 356))) else 0)) else (if i < 904 then
  (if i < 897 then
  0 else (if i < 900 then
  (if i < 898 then
  90 else 0) else 0)) else (if i < 911 then
  (if i < 907 then
  0 else (if i < 909 then
  (if i < 908 then
  0 else 92) else (if i < 910 then
  138 else 0))) else 0))) else (if i < 945 then
  (if i < 931 then
  (if i < 924 then
  (if i < 921 then
  0 else (if i < 922 then
  0 else (if i < 923 then
  0 else 15))) else 0) else (if i < 938 then
  (if i < 934 then
  0 else (if i < 936 then
  (if i < 935 then
  73 else 297) else (if i < 937 then
  0 else 75))) else 0)) else (if i < 958 then
  (if i < 951 then
  (if i < 948 then
  0 else (if i < 949 then
  41 else (if i < 950 then
  304 else 0))) else 0) else (if i < 965 then
  (if i < 961 then
  0 else (if i < 963 then
  0 else (if i < 964 then
  85 else 0))) else 0)))) else (if i < 1026 then
  (if i < 999 then
  (if i < 985 then
  (if i < 978 then
  (if i < 975 then
  (if i < 973 then
  0 else (if i < 974 then
  0 else 56)) else (if i < 976 then
  153 else 0)) else 0) else (if i < 992 then
  (if i < 988 then
  0 else (if i < 990 then
  (if i < 989 then
  0 else 108) else 0)) else 0)) else (if i < 1012 then
  (if i < 1005 then
  (if i < 1002 then
  (if i < 1000 then
  0 else (if i < 1001 then
  82 else 199)) else 0) else 0) else (if i < 1019 then
  (if i < 1015 then
  (if i < 1013 then
  0 else (if i < 1014 then
  0 else 72)) else (if i < 1017 then
  (if i < 1016 then
  122 else 0) else 0)) else 0))) else (if i < 1053 then
  (if i < 1039 then
  (if i < 1032 then
  (if i < 1029 then
  (if i < 1027 then
  278 else 0) else 0) else 0) else (if i < 1046 then
  (if i < 1042 then
  (if i < 1040 then
  0 else (if i < 1041 then
  44 else 249)) else 0) else (if i < 1049 then
  0 else (if i < 1051 then
  0 else (if i < 1052 then
  0 else 223))))) else (if i < 1066 then
  0 else (if i < 1073 then
  (if i < 1069 then
  (if i < 1067 then
  51 else (if i < 1068 then
  286 else 0)) else 0) else (if i < 1076 then
  0 else (if i < 1078 then
  0 else (if i < 1079 then
  144 else 0)))))))) else (if i < 1188 then
  (if i < 1134 then
  (if i < 1107 then
  (if i < 1093 then
  (if i < 1086 then
  (if i < 1083 then
  (if i < 1081 then
  60 else (if i < 1082 then
  324 else 0)) else 0) else (if i < 1089 then
  0 else (if i < 1091 then
  0 else (if i < 1092 then
  0 else 288)))) else (if i < 1100 then
  0 else (if i < 1103 then
  0 else (if i < 1105 then
  0 else (if i < 1106 then
  0 else 95))))) else (if i < 1120 then
  (if i < 1113 then
  (if i < 1110 then
  (if i < 1108 then
  233 else 0) else 0) else (if i < 1116 then
  0 else (if i < 1118 then
  0 else (if i < 1119 then
  299 else 0)))) else (if i < 1127 then
  0 else (if i < 1130 then
  0 else (if i < 1132 then
  0 else (if i < 1133 then
  87 else 187)))))) else (if i < 1161 then
  (if i < 1147 then
  (if i < 1140 then
  0 else (if i < 1143 then
  0 else (if i < 1145 then
  (if i < 1144 then
  0 else 282) else 0))) else 0) else (if i < 1174 then
  (if i < 1167 then
  (if i < 1164 then
  (if i < 1162 then
  42 else 0) else 0) else (if i < 1170 then
  0 else (if i < 1172 then
  0 else (if i < 1173 then
  88 else 109)))) else (if i < 1181 then
  0 else (if i < 1184 then
  0 else (if i < 1186 then
  0 else (if i < 1187 then
  0 else 11))))))) else (if i < 1242 then
  (if i < 1215 then
  (if i < 1201 then
  (if i < 1194 then
  0 else (if i < 1197 then
  0 else (if i < 1199 then
  (if i < 1198 then
  0 else 10) else (if i < 1200 then
  405 else 0)))) else (if i < 1208 then
  (if i < 1204 then
  (if i < 1202 then
  93 else 0) else 0) else (if i < 1211 then
  0 else (if i < 1213 then
  (if i < 1212 then
  0 else 94) else (if i < 1214 then
  163 else 0))))) else (if i < 1228 then
  (if i < 1221 then
  0 else (if i < 1224 then
  0 else (if i < 1226 then
  0 else (if i < 1227 then
  0 else 63)))) else (if i < 1235 then
  0 else (if i < 1238 then
  0 else (if i < 1240 then
  (if i < 1239 then
  33 else 116) else 0))))) else (if i < 1269 then
  (if i < 1255 then
  (if i < 1248 then
  0 else (if i < 1251 then
  0 else (if i < 1253 then
  0 else (if i < 1254 then
  58 else 0)))) else (if i < 1262 then
  0 else (if i < 1265 then
  (if i < 1263 then
  0 else (if i < 1264 then
  0 else 5)) else (if i < 1267 then
  (if i < 1266 then
  140 else 0) else 0)))) else (if i < 1282 then
  (if i < 1275 then
  0 else (if i < 1278 then
  0 else (if i < 1280 then
  (if i < 1279 then
  0 else 35) else 0))) else (if i < 1289 then
  0 else (if i < 1292 then
  (if i < 1290 then
  0 else (if i < 1291 then
  36 else 365)) else 0))))))) else (if i < 1512 then
  (if i < 1404 then
  (if i < 1350 then
  (if i < 1323 then
  (if i < 1309 then
  (if i < 1302 then
  0 else (if i < 1305 then
  (if i < 1303 then
  0 else (if i < 1304 then
  0 else 96)) else (if i < 1307 then
  (if i < 1306 then
  112 else 0) else 0))) else (if i < 1316 then
  0 else (if i < 1319 then
  (if i < 1317 then
  148 else 0) else 0))) else (if i < 1336 then
  (if i < 1329 then
  0 else (if i < 1332 then
  (if i < 1330 then
  0 else (if i < 1331 then
  55 else 131)) else 0)) else (if i < 1343 then
  (if i < 1339 then
  0 else (if i < 1341 then
  0 else (if i < 1342 then
  0 else 357))) else (if i < 1346 then
  (if i < 1344 then
  0 else (if i < 1345 then
  106 else 298)) else 0)))) else (if i < 1377 then
  (if i < 1363 then
  (if i < 1356 then
  0 else (if i < 1359 then
  (if i < 1357 then
  178 else 0) else 0)) else (if i < 1370 then
  0 else (if i < 1373 then
  (if i < 1371 then
  45 else (if i < 1372 then
  224 else 0)) else 0))) else (if i < 1390 then
  (if i < 1383 then
  (if i < 1380 then
  0 else (if i < 1381 then
  0 else (if i < 1382 then
  0 else 210))) else 0) else (if i < 1397 then
  (if i < 1393 then
  0 else (if i < 1395 then
  0 else (if i < 1396 then
  0 else 80))) else (if i < 1400 then
  (if i < 1398 then
  147 else 0) else 0))))) else (if i < 1458 then
  (if i < 1431 then
  (if i < 1417 then
  (if i < 1410 then
  (if i < 1407 then
  0 else (if i < 1408 then
  0 else (if i < 1409 then
  333 else 0))) else 0) else (if i < 1424 then
  (if i < 1420 then
  0 else (if i < 1422 then
  0 else (if i < 1423 then
  53 else 261))) else 0)) else (if i < 1444 then
  (if i < 1437 then
  (if i < 1434 then
  0 else (if i < 1435 then
  124 else 0)) else 0) else (if i < 1451 then
  0 else (if i < 1454 then
  (if i < 1452 then
  7 else 0) else 0)))) else (if i < 1485 then
  (if i < 1471 then
  (if i < 1464 then
  (if i < 1461 then
  0 else (if i < 1462 then
  0 else (if i < 1463 then
  71 else 346))) else (if i < 1467 then
  (if i < 1465 then
  0 else (if i < 1466 then
  48 else 0)) else 0)) else (if i < 1478 then
  (if i < 1474 then
  0 else (if i < 1476 then
  0 else (if i < 1477 then
  20 else 165))) else 0)) else (if i < 1498 then
  (if i < 1491 then
  0 else (if i < 1494 then
  (if i < 1492 then
  43 else 0) else 0)) else (if i < 1505 then
  (if i < 1501 then
  0 else (if i < 1503 then
  (if i < 1502 then
  0 else 21) else (if i < 1504 then
  385 else 0))) else 0))))) else (if i < 1620 then
  (if i < 1566 then
  (if i < 1539 then
  (if i < 1525 then
  (if i < 1518 then
  (if i < 1515 then
  0 else (if i < 1516 then
  0 else (if i < 1517 then
  0 else 3))) else 0) else (if i < 1532 then
  (if i < 1528 then
  0 else (if i < 1530 then
  (if i < 1529 then
  100 else 308) else 0)) else 0)) else (if i < 1552 then
  (if i < 1545 then
  (if i < 1542 then
  0 else (if i < 1543 then
  0 else (if i < 1544 then
  16 else 0))) else 0) else (if i < 1559 then
  (if i < 1555 then
  (if i < 1553 then
  0 else (if i < 1554 then
  0 else 40)) else (if i < 1557 then
  (if i < 1556 then
  320 else 0) else 0)) else 0))) else (if i < 1593 then
  (if i < 1579 then
  (if i < 1572 then
  (if i < 1569 then
  0 else (if i < 1570 then
  50 else 0)) else 0) else (if i < 1586 then
  (if i < 1582 then
  (if i < 1580 then
  0 else (if i < 1581 then
  8 else 368)) else 0) else 0)) else (if i < 1606 then
  (if i < 1599 then
  (if i < 1596 then
  (if i < 1594 then
  0 else (if i < 1595 then
  77 else 352)) else 0) else 0) else (if i < 1613 then
  (if i < 1609 then
  (if i < 1607 then
  193 else (if i < 1608 then
  0 else 25)) else (if i < 1611 then
  (if i < 1610 then
  310 else 0) else 0)) else 0)))) else (if i < 1674 then
  (if i < 1647 then
  (if i < 1633 then
  (if i < 1626 then
  (if i < 1623 then
  (if i < 1621 then
  196 else 0) else 0) else 0) else (if i < 1640 then
  (if i < 1636 then
  (if i < 1634 then
  0 else (if i < 1635 then
  26 else 280)) else 0) else (if i < 1643 then
  0 else (if i < 1645 then
  0 else (if i < 1646 then
  0 else 377))))) else (if i < 1660 then
  0 else (if i < 1667 then
  (if i < 1663 then
  (if i < 1661 then
  78 else (if i < 1662 then
  319 else 0)) else 0) else (if i < 1670 then
  0 else (if i < 1672 then
  0 else (if i < 1673 then
  162 else 0)))))) else (if i < 1701 then
  (if i < 1687 then
  (if i < 1680 then
  0 else (if i < 1683 then
  0 else (if i < 1685 then
  0 else (if i < 1686 then
  0 else 68)))) else (if i < 1694 then
  (if i < 1690 then
  (if i < 1688 then
  226 else 0) else 0) else (if i < 1697 then
  0 else (if i < 1699 then
  (if i < 1698 then
  0 else 334) else 0)))) else (if i < 1714 then
  (if i < 1707 then
  0 else (if i < 1710 then
  0 else (if i < 1712 then
  0 else (if i < 1713 then
  32 else 114)))) else (if i < 1721 then
  0 else (if i < 1724 then
  0 else (if i < 1726 then
  (if i < 1725 then
  387 else 0) else 0))))))))))

def witness : Box 12 := fun x y z => entries ((x.val*12+y.val)*12+z.val)

def lines (i : ℕ) : Line 12 :=
  (if i < 216 then
  (if i < 108 then
  (if i < 54 then
  (if i < 27 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (1,0,0) else (if i < 2 then
  (0,2,2) else (2,0,4))) else (if i < 4 then
  (2,10,6) else (if i < 5 then
  (0,4,8) else (1,8,4)))) else (if i < 9 then
  (if i < 7 then
  (1,2,4) else (if i < 8 then
  (2,10,0) else (1,10,8))) else (if i < 11 then
  (if i < 10 then
  (1,2,8) else (1,8,10)) else (if i < 12 then
  (2,8,2) else (1,4,6))))) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  (0,4,6) else (if i < 15 then
  (0,6,10) else (2,6,4))) else (if i < 18 then
  (if i < 17 then
  (2,10,8) else (0,10,10)) else (if i < 19 then
  (2,0,6) else (1,4,10)))) else (if i < 23 then
  (if i < 21 then
  (1,10,0) else (if i < 22 then
  (1,10,2) else (1,4,8))) else (if i < 25 then
  (if i < 24 then
  (0,2,6) else (1,0,2)) else (if i < 26 then
  (0,2,0) else (0,4,2)))))) else (if i < 40 then
  (if i < 33 then
  (if i < 30 then
  (if i < 28 then
  (1,6,6) else (if i < 29 then
  (0,4,4) else (2,2,4))) else (if i < 31 then
  (0,8,8) else (if i < 32 then
  (2,2,6) else (0,10,8)))) else (if i < 36 then
  (if i < 34 then
  (1,8,2) else (if i < 35 then
  (2,6,0) else (2,8,10))) else (if i < 38 then
  (if i < 37 then
  (1,8,6) else (1,0,6)) else (if i < 39 then
  (2,2,8) else (2,0,2))))) else (if i < 47 then
  (if i < 43 then
  (if i < 41 then
  (1,10,6) else (if i < 42 then
  (1,6,0) else (2,8,0))) else (if i < 45 then
  (if i < 44 then
  (2,10,4) else (0,2,8)) else (if i < 46 then
  (0,6,2) else (2,0,0)))) else (if i < 50 then
  (if i < 48 then
  (0,6,8) else (if i < 49 then
  (2,10,2) else (2,2,2))) else (if i < 52 then
  (if i < 51 then
  (2,10,10) else (0,4,10)) else (if i < 53 then
  (1,4,0) else (0,10,6))))))) else (if i < 81 then
  (if i < 67 then
  (if i < 60 then
  (if i < 57 then
  (if i < 55 then
  (0,0,0) else (if i < 56 then
  (0,2,10) else (1,6,2))) else (if i < 58 then
  (1,0,4) else (if i < 59 then
  (2,8,8) else (2,0,8)))) else (if i < 63 then
  (if i < 61 then
  (0,6,0) else (if i < 62 then
  (0,0,2) else (0,10,2))) else (if i < 65 then
  (if i < 64 then
  (2,8,6) else (1,0,8)) else (if i < 66 then
  (1,4,4) else (2,4,8))))) else (if i < 74 then
  (if i < 70 then
  (if i < 68 then
  (2,4,10) else (if i < 69 then
  (0,8,6) else (2,0,1))) else (if i < 72 then
  (if i < 71 then
  (2,0,10) else (1,10,10)) else (if i < 73 then
  (0,0,6) else (1,6,10)))) else (if i < 77 then
  (if i < 75 then
  (1,0,10) else (if i < 76 then
  (2,6,6) else (0,8,0))) else (if i < 79 then
  (if i < 78 then
  (0,0,10) else (0,6,4)) else (if i < 80 then
  (2,2,10) else (0,8,4)))))) else (if i < 94 then
  (if i < 87 then
  (if i < 84 then
  (if i < 82 then
  (0,6,6) else (if i < 83 then
  (1,6,4) else (1,4,2))) else (if i < 85 then
  (2,4,6) else (if i < 86 then
  (2,6,8) else (2,4,4)))) else (if i < 90 then
  (if i < 88 then
  (0,10,4) else (if i < 89 then
  (1,8,8) else (0,2,4))) else (if i < 92 then
  (if i < 91 then
  (2,6,2) else (1,2,2)) else (if i < 93 then
  (1,6,8) else (2,8,4))))) else (if i < 101 then
  (if i < 97 then
  (if i < 95 then
  (1,8,0) else (if i < 96 then
  (0,8,2) else (0,0,8))) else (if i < 99 then
  (if i < 98 then
  (1,2,10) else (0,10,0)) else (if i < 100 then
  (1,2,6) else (1,10,4)))) else (if i < 104 then
  (if i < 102 then
  (2,2,0) else (if i < 103 then
  (0,8,10) else (2,4,0))) else (if i < 106 then
  (if i < 105 then
  (1,2,0) else (0,0,4)) else (if i < 107 then
  (0,4,0) else (2,4,2)))))))) else (if i < 162 then
  (if i < 135 then
  (if i < 121 then
  (if i < 114 then
  (if i < 111 then
  (if i < 109 then
  (2,6,10) else (if i < 110 then
  (0,1,9) else (2,5,1))) else (if i < 112 then
  (0,1,5) else (if i < 113 then
  (1,9,9) else (1,1,11)))) else (if i < 117 then
  (if i < 115 then
  (1,11,9) else (if i < 116 then
  (1,0,1) else (0,7,3))) else (if i < 119 then
  (if i < 118 then
  (2,1,3) else (1,1,2)) else (if i < 120 then
  (0,1,0) else (2,1,9))))) else (if i < 128 then
  (if i < 124 then
  (if i < 122 then
  (1,5,9) else (if i < 123 then
  (1,7,7) else (0,5,7))) else (if i < 126 then
  (if i < 125 then
  (2,9,11) else (2,5,4)) else (if i < 127 then
  (0,0,1) else (1,3,1)))) else (if i < 131 then
  (if i < 129 then
  (0,7,9) else (if i < 130 then
  (1,5,5) else (2,1,10))) else (if i < 133 then
  (if i < 132 then
  (1,9,11) else (1,5,7)) else (if i < 134 then
  (1,3,11) else (2,1,0)))))) else (if i < 148 then
  (if i < 141 then
  (if i < 138 then
  (if i < 136 then
  (2,5,5) else (if i < 137 then
  (0,11,3) else (2,2,7))) else (if i < 139 then
  (0,3,9) else (if i < 140 then
  (1,5,8) else (0,9,5)))) else (if i < 144 then
  (if i < 142 then
  (0,3,2) else (if i < 143 then
  (0,2,11) else (1,3,9))) else (if i < 146 then
  (if i < 145 then
  (2,7,5) else (2,8,9)) else (if i < 147 then
  (2,11,10) else (1,9,5))))) else (if i < 155 then
  (if i < 151 then
  (if i < 149 then
  (2,9,1) else (if i < 150 then
  (2,8,7) else (1,1,8))) else (if i < 153 then
  (if i < 152 then
  (1,8,9) else (1,2,7)) else (if i < 154 then
  (0,9,3) else (0,0,9)))) else (if i < 158 then
  (if i < 156 then
  (2,5,2) else (if i < 157 then
  (0,0,7) else (0,5,8))) else (if i < 160 then
  (if i < 159 then
  (2,5,11) else (1,2,9)) else (if i < 161 then
  (0,11,6) else (2,3,9))))))) else (if i < 189 then
  (if i < 175 then
  (if i < 168 then
  (if i < 165 then
  (if i < 163 then
  (2,11,7) else (if i < 164 then
  (0,5,1) else (0,10,9))) else (if i < 166 then
  (0,3,1) else (if i < 167 then
  (0,5,9) else (2,1,7)))) else (if i < 171 then
  (if i < 169 then
  (2,5,3) else (if i < 170 then
  (2,3,5) else (0,7,11))) else (if i < 173 then
  (if i < 172 then
  (0,8,11) else (1,1,9)) else (if i < 174 then
  (1,1,0) else (0,6,9))))) else (if i < 182 then
  (if i < 178 then
  (if i < 176 then
  (0,1,4) else (if i < 177 then
  (2,4,1) else (1,9,6))) else (if i < 180 then
  (if i < 179 then
  (2,9,5) else (1,8,3)) else (if i < 181 then
  (0,3,6) else (0,11,1)))) else (if i < 185 then
  (if i < 183 then
  (1,3,6) else (if i < 184 then
  (0,10,11) else (0,9,8))) else (if i < 187 then
  (if i < 186 then
  (2,10,3) else (2,9,2)) else (if i < 188 then
  (1,7,5) else (2,4,5)))))) else (if i < 202 then
  (if i < 195 then
  (if i < 192 then
  (if i < 190 then
  (2,4,7) else (if i < 191 then
  (2,3,6) else (1,5,6))) else (if i < 193 then
  (2,3,1) else (if i < 194 then
  (2,11,1) else (2,7,0)))) else (if i < 198 then
  (if i < 196 then
  (1,7,10) else (if i < 197 then
  (2,11,3) else (2,8,1))) else (if i < 200 then
  (if i < 199 then
  (1,8,5) else (0,11,5)) else (if i < 201 then
  (0,1,1) else (0,1,3))))) else (if i < 209 then
  (if i < 205 then
  (if i < 203 then
  (2,1,8) else (if i < 204 then
  (1,4,3) else (0,7,6))) else (if i < 207 then
  (if i < 206 then
  (0,8,5) else (0,10,1)) else (if i < 208 then
  (0,4,9) else (2,9,0)))) else (if i < 212 then
  (if i < 210 then
  (2,6,9) else (if i < 211 then
  (2,9,7) else (1,1,1))) else (if i < 214 then
  (if i < 213 then
  (0,9,9) else (1,10,1)) else (if i < 215 then
  (1,4,5) else (1,5,4))))))))) else (if i < 324 then
  (if i < 270 then
  (if i < 243 then
  (if i < 229 then
  (if i < 222 then
  (if i < 219 then
  (if i < 217 then
  (0,3,0) else (if i < 218 then
  (0,5,10) else (2,1,5))) else (if i < 220 then
  (2,4,11) else (if i < 221 then
  (1,5,2) else (1,11,0)))) else (if i < 225 then
  (if i < 223 then
  (2,2,5) else (if i < 224 then
  (2,7,3) else (1,9,3))) else (if i < 227 then
  (if i < 226 then
  (2,3,10) else (1,11,7)) else (if i < 228 then
  (2,9,8) else (1,6,9))))) else (if i < 236 then
  (if i < 232 then
  (if i < 230 then
  (1,3,3) else (if i < 231 then
  (2,6,3) else (0,8,9))) else (if i < 234 then
  (if i < 233 then
  (0,0,5) else (1,7,3)) else (if i < 235 then
  (2,5,0) else (2,3,8)))) else (if i < 239 then
  (if i < 237 then
  (0,1,8) else (if i < 238 then
  (2,5,9) else (1,6,3))) else (if i < 241 then
  (if i < 240 then
  (0,2,7) else (1,11,4)) else (if i < 242 then
  (0,11,2) else (0,8,7)))))) else (if i < 256 then
  (if i < 249 then
  (if i < 246 then
  (if i < 244 then
  (0,7,2) else (if i < 245 then
  (1,9,8) else (1,1,5))) else (if i < 247 then
  (1,1,4) else (if i < 248 then
  (0,4,5) else (1,1,6)))) else (if i < 252 then
  (if i < 250 then
  (1,7,9) else (if i < 251 then
  (2,1,1) else (1,3,5))) else (if i < 254 then
  (if i < 253 then
  (1,4,9) else (1,3,2)) else (if i < 255 then
  (1,4,11) else (1,9,2))))) else (if i < 263 then
  (if i < 259 then
  (if i < 257 then
  (1,8,1) else (if i < 258 then
  (2,8,5) else (0,9,10))) else (if i < 261 then
  (if i < 260 then
  (1,5,3) else (1,2,1)) else (if i < 262 then
  (1,9,7) else (0,7,4)))) else (if i < 266 then
  (if i < 264 then
  (1,3,10) else (if i < 265 then
  (0,1,10) else (0,9,1))) else (if i < 268 then
  (if i < 267 then
  (1,5,1) else (1,7,8)) else (if i < 269 then
  (0,5,6) else (2,9,6))))))) else (if i < 297 then
  (if i < 283 then
  (if i < 276 then
  (if i < 273 then
  (if i < 271 then
  (1,11,10) else (if i < 272 then
  (1,0,9) else (0,5,0))) else (if i < 274 then
  (2,1,4) else (if i < 275 then
  (2,7,10) else (0,5,4)))) else (if i < 279 then
  (if i < 277 then
  (2,0,9) else (if i < 278 then
  (0,11,11) else (2,7,1))) else (if i < 281 then
  (if i < 280 then
  (0,3,7) else (1,11,3)) else (if i < 282 then
  (2,6,11) else (2,7,11))))) else (if i < 290 then
  (if i < 286 then
  (if i < 284 then
  (0,1,2) else (if i < 285 then
  (1,9,0) else (2,2,11))) else (if i < 288 then
  (if i < 287 then
  (1,7,11) else (0,6,3)) else (if i < 289 then
  (2,7,7) else (0,9,0)))) else (if i < 293 then
  (if i < 291 then
  (2,3,0) else (if i < 292 then
  (2,4,3) else (2,2,1))) else (if i < 295 then
  (if i < 294 then
  (2,7,2) else (2,11,8)) else (if i < 296 then
  (0,10,5) else (0,10,7)))))) else (if i < 310 then
  (if i < 303 then
  (if i < 300 then
  (if i < 298 then
  (0,5,11) else (if i < 299 then
  (1,9,1) else (2,7,9))) else (if i < 301 then
  (0,2,5) else (if i < 302 then
  (0,4,11) else (1,2,3)))) else (if i < 306 then
  (if i < 304 then
  (2,3,3) else (if i < 305 then
  (0,7,1) else (0,1,6))) else (if i < 308 then
  (if i < 307 then
  (2,11,4) else (1,6,5)) else (if i < 309 then
  (0,7,5) else (0,3,4))))) else (if i < 317 then
  (if i < 313 then
  (if i < 311 then
  (1,11,1) else (if i < 312 then
  (1,10,5) else (1,6,11))) else (if i < 315 then
  (if i < 314 then
  (1,5,0) else (2,9,10)) else (if i < 316 then
  (0,3,8) else (2,3,11)))) else (if i < 320 then
  (if i < 318 then
  (2,4,9) else (if i < 319 then
  (0,8,3) else (1,11,5))) else (if i < 322 then
  (if i < 321 then
  (0,9,7) else (2,5,10)) else (if i < 323 then
  (0,6,5) else (0,4,3)))))))) else (if i < 378 then
  (if i < 351 then
  (if i < 337 then
  (if i < 330 then
  (if i < 327 then
  (if i < 325 then
  (1,7,1) else (if i < 326 then
  (0,9,11) else (0,10,3))) else (if i < 328 then
  (1,5,11) else (if i < 329 then
  (2,7,8) else (0,7,0)))) else (if i < 333 then
  (if i < 331 then
  (0,0,3) else (if i < 332 then
  (1,4,1) else (0,8,1))) else (if i < 335 then
  (if i < 334 then
  (2,9,9) else (2,11,9)) else (if i < 336 then
  (2,11,2) else (1,10,7))))) else (if i < 344 then
  (if i < 340 then
  (if i < 338 then
  (2,7,4) else (if i < 339 then
  (0,9,4) else (0,2,9))) else (if i < 342 then
  (if i < 341 then
  (2,3,2) else (2,5,6)) else (if i < 343 then
  (2,5,8) else (1,1,7)))) else (if i < 347 then
  (if i < 345 then
  (0,7,7) else (if i < 346 then
  (2,6,7) else (0,1,11))) else (if i < 349 then
  (if i < 348 then
  (1,0,11) else (1,7,0)) else (if i < 350 then
  (2,1,11) else (1,7,6)))))) else (if i < 364 then
  (if i < 357 then
  (if i < 354 then
  (if i < 352 then
  (2,0,11) else (if i < 353 then
  (1,11,11) else (1,10,11))) else (if i < 355 then
  (0,3,3) else (if i < 356 then
  (0,9,2) else (0,1,7)))) else (if i < 360 then
  (if i < 358 then
  (2,9,3) else (if i < 359 then
  (0,2,1) else (0,0,11))) else (if i < 362 then
  (if i < 361 then
  (2,10,9) else (0,6,7)) else (if i < 363 then
  (1,0,7) else (1,2,11))))) else (if i < 371 then
  (if i < 367 then
  (if i < 365 then
  (0,11,4) else (if i < 366 then
  (0,11,7) else (1,1,10))) else (if i < 369 then
  (if i < 368 then
  (0,3,10) else (0,11,9)) else (if i < 370 then
  (1,7,4) else (2,6,5)))) else (if i < 374 then
  (if i < 372 then
  (1,1,3) else (if i < 373 then
  (2,1,2) else (0,5,5))) else (if i < 376 then
  (if i < 375 then
  (0,9,6) else (1,0,5)) else (if i < 377 then
  (2,10,11) else (2,11,5))))))) else (if i < 405 then
  (if i < 391 then
  (if i < 384 then
  (if i < 381 then
  (if i < 379 then
  (2,0,3) else (if i < 380 then
  (1,6,1) else (2,3,7))) else (if i < 382 then
  (2,0,7) else (if i < 383 then
  (0,3,5) else (2,6,1)))) else (if i < 387 then
  (if i < 385 then
  (2,7,6) else (if i < 386 then
  (0,5,3) else (1,4,7))) else (if i < 389 then
  (if i < 388 then
  (2,11,11) else (2,2,3)) else (if i < 390 then
  (0,7,8) else (1,6,7))))) else (if i < 398 then
  (if i < 394 then
  (if i < 392 then
  (0,4,1) else (if i < 393 then
  (1,3,4) else (1,0,3))) else (if i < 396 then
  (if i < 395 then
  (1,7,2) else (0,11,8)) else (if i < 397 then
  (1,3,7) else (2,11,6)))) else (if i < 401 then
  (if i < 399 then
  (0,5,2) else (if i < 400 then
  (0,6,1) else (1,8,7))) else (if i < 403 then
  (if i < 402 then
  (2,8,11) else (1,11,6)) else (if i < 404 then
  (1,11,2) else (2,9,4)))))) else (if i < 418 then
  (if i < 411 then
  (if i < 408 then
  (if i < 406 then
  (0,3,11) else (if i < 407 then
  (2,10,5) else (2,5,7))) else (if i < 409 then
  (2,10,7) else (if i < 410 then
  (2,3,4) else (0,2,3)))) else (if i < 414 then
  (if i < 412 then
  (0,6,11) else (if i < 413 then
  (1,9,10) else (1,9,4))) else (if i < 416 then
  (if i < 415 then
  (1,3,0) else (2,8,3)) else (if i < 417 then
  (1,8,11) else (2,10,1))))) else (if i < 425 then
  (if i < 421 then
  (if i < 419 then
  (1,10,9) else (if i < 420 then
  (1,11,8) else (0,11,0))) else (if i < 423 then
  (if i < 422 then
  (1,5,10) else (2,2,9)) else (if i < 424 then
  (0,11,10) else (2,1,6)))) else (if i < 428 then
  (if i < 426 then
  (0,4,7) else (if i < 427 then
  (0,7,10) else (1,3,8))) else (if i < 430 then
  (if i < 429 then
  (1,10,3) else (2,11,0)) else (if i < 431 then
  (2,0,5) else (1,2,5))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 216 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*12^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 12, Exact C ∧ support C = 216) ∧
    (∀ C : Box 12, Exact C → 216 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal12
