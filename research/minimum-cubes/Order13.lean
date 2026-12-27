import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal13

def entries (i : ℕ) : ℕ :=
  (if i < 1098 then
  (if i < 549 then
  (if i < 274 then
  (if i < 137 then
  (if i < 68 then
  (if i < 34 then
  (if i < 17 then
  (if i < 8 then
  (if i < 4 then
  (if i < 2 then
  0 else (if i < 3 then
  1 else 0)) else 0) else (if i < 12 then
  0 else (if i < 14 then
  0 else (if i < 15 then
  0 else (if i < 16 then
  0 else 125))))) else (if i < 25 then
  0 else (if i < 29 then
  (if i < 27 then
  0 else (if i < 28 then
  463 else 0)) else (if i < 31 then
  (if i < 30 then
  19 else 0) else 0)))) else (if i < 51 then
  (if i < 42 then
  (if i < 38 then
  0 else (if i < 40 then
  (if i < 39 then
  0 else 328) else 0)) else (if i < 46 then
  (if i < 44 then
  (if i < 43 then
  0 else 87) else 0) else 0)) else (if i < 59 then
  (if i < 55 then
  (if i < 53 then
  0 else (if i < 54 then
  0 else 495)) else 0) else 0))) else (if i < 102 then
  (if i < 85 then
  (if i < 76 then
  (if i < 72 then
  0 else (if i < 74 then
  (if i < 73 then
  0 else 32) else 0)) else 0) else (if i < 93 then
  (if i < 89 then
  (if i < 87 then
  (if i < 86 then
  33 else 410) else 0) else 0) else (if i < 97 then
  0 else (if i < 99 then
  0 else (if i < 100 then
  0 else (if i < 101 then
  0 else 35)))))) else (if i < 119 then
  (if i < 110 then
  0 else (if i < 114 then
  (if i < 112 then
  0 else (if i < 113 then
  0 else 57)) else (if i < 116 then
  (if i < 115 then
  349 else 0) else 0))) else (if i < 128 then
  0 else (if i < 132 then
  (if i < 130 then
  (if i < 129 then
  0 else 38) else 0) else 0))))) else (if i < 205 then
  (if i < 171 then
  (if i < 154 then
  (if i < 145 then
  (if i < 141 then
  0 else (if i < 143 then
  (if i < 142 then
  15 else 465) else 0)) else (if i < 149 then
  0 else (if i < 151 then
  (if i < 150 then
  41 else 0) else 0))) else (if i < 162 then
  (if i < 158 then
  0 else (if i < 160 then
  0 else (if i < 161 then
  0 else 42))) else (if i < 166 then
  (if i < 164 then
  (if i < 163 then
  405 else 0) else 0) else (if i < 168 then
  0 else (if i < 169 then
  0 else (if i < 170 then
  0 else 391)))))) else (if i < 188 then
  (if i < 179 then
  (if i < 175 then
  (if i < 173 then
  0 else (if i < 174 then
  16 else 0)) else 0) else (if i < 183 then
  (if i < 181 then
  0 else (if i < 182 then
  0 else 13)) else (if i < 185 then
  0 else (if i < 186 then
  178 else 0)))) else (if i < 196 then
  (if i < 192 then
  0 else (if i < 194 then
  0 else (if i < 195 then
  0 else 168))) else (if i < 200 then
  (if i < 198 then
  (if i < 197 then
  0 else 120) else 0) else 0)))) else (if i < 239 then
  (if i < 222 then
  (if i < 213 then
  (if i < 209 then
  0 else (if i < 211 then
  (if i < 210 then
  39 else 134) else 0)) else 0) else (if i < 230 then
  (if i < 226 then
  (if i < 224 then
  0 else (if i < 225 then
  0 else 380)) else 0) else 0)) else (if i < 256 then
  (if i < 247 then
  (if i < 243 then
  (if i < 241 then
  0 else (if i < 242 then
  34 else 460)) else 0) else (if i < 251 then
  0 else (if i < 253 then
  0 else (if i < 254 then
  0 else (if i < 255 then
  309 else 0))))) else (if i < 265 then
  0 else (if i < 269 then
  0 else (if i < 271 then
  (if i < 270 then
  37 else 427) else 0))))))) else (if i < 411 then
  (if i < 342 then
  (if i < 308 then
  (if i < 291 then
  (if i < 282 then
  0 else (if i < 286 then
  (if i < 284 then
  (if i < 283 then
  319 else 0) else 0) else 0)) else (if i < 299 then
  (if i < 295 then
  0 else (if i < 297 then
  0 else (if i < 298 then
  119 else 162))) else 0)) else (if i < 325 then
  (if i < 316 then
  (if i < 312 then
  (if i < 310 then
  0 else (if i < 311 then
  201 else 0)) else 0) else (if i < 320 then
  (if i < 318 then
  (if i < 317 then
  0 else 43) else (if i < 319 then
  408 else 0)) else 0)) else (if i < 333 then
  (if i < 329 then
  0 else (if i < 331 then
  (if i < 330 then
  0 else 312) else 0)) else (if i < 337 then
  0 else (if i < 339 then
  0 else (if i < 340 then
  0 else (if i < 341 then
  394 else 0))))))) else (if i < 376 then
  (if i < 359 then
  (if i < 350 then
  0 else (if i < 354 then
  (if i < 352 then
  0 else (if i < 353 then
  0 else 104)) else 0)) else (if i < 367 then
  (if i < 363 then
  0 else (if i < 365 then
  0 else (if i < 366 then
  18 else 0))) else 0)) else (if i < 393 then
  (if i < 384 then
  (if i < 380 then
  (if i < 378 then
  (if i < 377 then
  0 else 7) else 0) else (if i < 382 then
  (if i < 381 then
  466 else 0) else 0)) else (if i < 388 then
  0 else (if i < 390 then
  0 else (if i < 391 then
  0 else (if i < 392 then
  171 else 0))))) else (if i < 402 then
  (if i < 397 then
  (if i < 395 then
  (if i < 394 then
  0 else 111) else 0) else 0) else 0)))) else (if i < 480 then
  (if i < 445 then
  (if i < 428 then
  (if i < 419 then
  (if i < 415 then
  (if i < 413 then
  0 else (if i < 414 then
  44 else 0)) else 0) else (if i < 423 then
  0 else (if i < 425 then
  0 else (if i < 426 then
  45 else (if i < 427 then
  175 else 0))))) else (if i < 436 then
  0 else (if i < 440 then
  0 else (if i < 442 then
  (if i < 441 then
  0 else 47) else 0)))) else (if i < 462 then
  (if i < 453 then
  0 else (if i < 457 then
  (if i < 455 then
  (if i < 454 then
  48 else 318) else 0) else (if i < 459 then
  0 else (if i < 460 then
  0 else (if i < 461 then
  0 else 50))))) else (if i < 471 then
  0 else (if i < 475 then
  (if i < 473 then
  0 else (if i < 474 then
  51 else 313)) else 0)))) else (if i < 514 then
  (if i < 497 then
  (if i < 488 then
  0 else (if i < 492 then
  (if i < 490 then
  (if i < 489 then
  0 else 53) else 0) else 0)) else (if i < 505 then
  (if i < 501 then
  0 else (if i < 503 then
  (if i < 502 then
  54 else 298) else 0)) else (if i < 509 then
  0 else (if i < 511 then
  (if i < 510 then
  0 else 332) else 0)))) else (if i < 531 then
  (if i < 522 then
  (if i < 518 then
  0 else (if i < 520 then
  0 else (if i < 521 then
  0 else 468))) else (if i < 526 then
  (if i < 524 then
  0 else (if i < 525 then
  4 else 0)) else 0)) else (if i < 540 then
  (if i < 535 then
  0 else (if i < 537 then
  0 else (if i < 538 then
  416 else 0))) else 0)))))) else (if i < 823 then
  (if i < 686 then
  (if i < 617 then
  (if i < 583 then
  (if i < 566 then
  (if i < 557 then
  (if i < 553 then
  (if i < 551 then
  (if i < 550 then
  8 else 0) else 0) else 0) else (if i < 561 then
  (if i < 559 then
  0 else (if i < 560 then
  475 else 0)) else (if i < 563 then
  (if i < 562 then
  11 else 0) else 0))) else (if i < 574 then
  0 else (if i < 578 then
  0 else (if i < 580 then
  0 else (if i < 581 then
  0 else (if i < 582 then
  110 else 180)))))) else (if i < 600 then
  (if i < 591 then
  0 else (if i < 595 then
  (if i < 593 then
  0 else (if i < 594 then
  0 else 357)) else 0)) else (if i < 608 then
  0 else (if i < 612 then
  (if i < 610 then
  (if i < 609 then
  0 else 49) else (if i < 611 then
  311 else 0)) else 0)))) else (if i < 651 then
  (if i < 634 then
  (if i < 625 then
  (if i < 621 then
  0 else (if i < 623 then
  (if i < 622 then
  0 else 404) else 0)) else (if i < 629 then
  0 else (if i < 631 then
  (if i < 630 then
  52 else 133) else 0))) else (if i < 642 then
  0 else (if i < 646 then
  (if i < 644 then
  (if i < 643 then
  153 else 0) else 0) else 0))) else (if i < 668 then
  (if i < 659 then
  (if i < 655 then
  0 else (if i < 657 then
  0 else (if i < 658 then
  55 else 314))) else 0) else (if i < 677 then
  (if i < 672 then
  (if i < 670 then
  0 else (if i < 671 then
  154 else 0)) else 0) else (if i < 681 then
  (if i < 679 then
  0 else (if i < 680 then
  27 else 0)) else 0))))) else (if i < 754 then
  (if i < 720 then
  (if i < 703 then
  (if i < 694 then
  (if i < 690 then
  0 else (if i < 692 then
  (if i < 691 then
  3 else 330) else 0)) else 0) else (if i < 711 then
  (if i < 707 then
  (if i < 705 then
  0 else (if i < 706 then
  0 else 5)) else 0) else (if i < 715 then
  0 else (if i < 717 then
  0 else (if i < 718 then
  0 else (if i < 719 then
  0 else 341)))))) else (if i < 737 then
  (if i < 728 then
  0 else (if i < 732 then
  (if i < 730 then
  (if i < 729 then
  10 else 0) else (if i < 731 then
  0 else 431)) else 0)) else (if i < 745 then
  0 else (if i < 749 then
  0 else (if i < 751 then
  0 else (if i < 752 then
  0 else (if i < 753 then
  100 else 400))))))) else (if i < 788 then
  (if i < 771 then
  (if i < 762 then
  0 else (if i < 766 then
  (if i < 764 then
  0 else (if i < 765 then
  0 else 156)) else (if i < 768 then
  (if i < 767 then
  36 else 0) else 0))) else (if i < 779 then
  (if i < 775 then
  (if i < 773 then
  (if i < 772 then
  0 else 24) else (if i < 774 then
  344 else 0)) else 0) else (if i < 783 then
  0 else (if i < 785 then
  0 else (if i < 786 then
  350 else (if i < 787 then
  59 else 0)))))) else (if i < 805 then
  (if i < 796 then
  0 else (if i < 800 then
  0 else (if i < 802 then
  (if i < 801 then
  60 else 353) else 0))) else (if i < 814 then
  (if i < 809 then
  0 else (if i < 811 then
  0 else (if i < 812 then
  0 else (if i < 813 then
  0 else 310)))) else (if i < 818 then
  (if i < 816 then
  (if i < 815 then
  61 else 0) else 0) else 0)))))) else (if i < 960 then
  (if i < 891 then
  (if i < 857 then
  (if i < 840 then
  (if i < 831 then
  (if i < 827 then
  0 else (if i < 829 then
  (if i < 828 then
  0 else 62) else (if i < 830 then
  362 else 0))) else 0) else (if i < 848 then
  (if i < 844 then
  (if i < 842 then
  (if i < 841 then
  0 else 132) else (if i < 843 then
  63 else 0)) else 0) else (if i < 852 then
  0 else (if i < 854 then
  (if i < 853 then
  0 else 64) else 0)))) else (if i < 874 then
  (if i < 865 then
  0 else (if i < 869 then
  (if i < 867 then
  (if i < 866 then
  127 else 149) else 0) else 0)) else (if i < 882 then
  (if i < 878 then
  0 else (if i < 880 then
  0 else (if i < 881 then
  0 else 76))) else 0))) else (if i < 925 then
  (if i < 908 then
  (if i < 899 then
  (if i < 895 then
  (if i < 893 then
  0 else (if i < 894 then
  77 else 155)) else 0) else 0) else (if i < 916 then
  (if i < 912 then
  (if i < 910 then
  (if i < 909 then
  88 else 297) else 0) else 0) else (if i < 920 then
  (if i < 918 then
  (if i < 917 then
  20 else 0) else 0) else 0))) else (if i < 942 then
  (if i < 933 then
  (if i < 929 then
  (if i < 927 then
  0 else (if i < 928 then
  0 else 21)) else (if i < 931 then
  (if i < 930 then
  469 else 0) else 0)) else (if i < 937 then
  0 else (if i < 939 then
  (if i < 938 then
  74 else 0) else 0))) else (if i < 951 then
  (if i < 946 then
  0 else (if i < 948 then
  0 else (if i < 949 then
  0 else (if i < 950 then
  97 else 140)))) else 0)))) else (if i < 1029 then
  (if i < 994 then
  (if i < 977 then
  (if i < 968 then
  (if i < 964 then
  0 else (if i < 966 then
  (if i < 965 then
  0 else 108) else 0)) else 0) else (if i < 985 then
  (if i < 981 then
  (if i < 979 then
  (if i < 978 then
  109 else 169) else 0) else 0) else (if i < 989 then
  0 else (if i < 991 then
  0 else (if i < 992 then
  0 else (if i < 993 then
  14 else 0)))))) else (if i < 1011 then
  (if i < 1002 then
  0 else (if i < 1006 then
  (if i < 1004 then
  0 else (if i < 1005 then
  0 else 174)) else 0)) else (if i < 1020 then
  0 else (if i < 1024 then
  (if i < 1022 then
  (if i < 1021 then
  0 else 12) else (if i < 1023 then
  433 else 0)) else 0)))) else (if i < 1063 then
  (if i < 1046 then
  (if i < 1037 then
  (if i < 1033 then
  0 else (if i < 1035 then
  (if i < 1034 then
  0 else 158) else 0)) else 0) else (if i < 1054 then
  (if i < 1050 then
  (if i < 1048 then
  0 else (if i < 1049 then
  0 else 78)) else (if i < 1052 then
  (if i < 1051 then
  301 else 0) else 0)) else (if i < 1058 then
  0 else (if i < 1060 then
  0 else (if i < 1061 then
  0 else (if i < 1062 then
  0 else 161)))))) else (if i < 1080 then
  (if i < 1071 then
  0 else (if i < 1075 then
  0 else (if i < 1077 then
  0 else (if i < 1078 then
  141 else (if i < 1079 then
  89 else 0))))) else (if i < 1089 then
  (if i < 1084 then
  0 else (if i < 1086 then
  (if i < 1085 then
  22 else 479) else 0)) else (if i < 1093 then
  0 else (if i < 1095 then
  0 else (if i < 1096 then
  0 else (if i < 1097 then
  0 else 435))))))))))) else (if i < 1647 then
  (if i < 1372 then
  (if i < 1235 then
  (if i < 1166 then
  (if i < 1132 then
  (if i < 1115 then
  (if i < 1106 then
  (if i < 1102 then
  0 else (if i < 1104 then
  0 else (if i < 1105 then
  0 else 98))) else (if i < 1110 then
  (if i < 1108 then
  (if i < 1107 then
  176 else 0) else 0) else 0)) else (if i < 1123 then
  (if i < 1119 then
  (if i < 1117 then
  0 else (if i < 1118 then
  0 else 182)) else 0) else 0)) else (if i < 1149 then
  (if i < 1140 then
  (if i < 1136 then
  (if i < 1134 then
  (if i < 1133 then
  0 else 46) else (if i < 1135 then
  164 else 0)) else 0) else (if i < 1144 then
  0 else (if i < 1146 then
  0 else (if i < 1147 then
  187 else 0)))) else (if i < 1157 then
  0 else (if i < 1161 then
  0 else (if i < 1163 then
  (if i < 1162 then
  172 else 0) else 0))))) else (if i < 1200 then
  (if i < 1183 then
  (if i < 1174 then
  0 else (if i < 1178 then
  (if i < 1176 then
  (if i < 1175 then
  121 else 0) else 0) else 0)) else (if i < 1191 then
  0 else (if i < 1195 then
  (if i < 1193 then
  0 else (if i < 1194 then
  67 else 0)) else 0))) else (if i < 1217 then
  (if i < 1208 then
  (if i < 1204 then
  0 else (if i < 1206 then
  (if i < 1205 then
  0 else 68) else (if i < 1207 then
  315 else 0))) else 0) else (if i < 1226 then
  (if i < 1221 then
  0 else (if i < 1223 then
  (if i < 1222 then
  79 else 0) else 0)) else (if i < 1230 then
  0 else (if i < 1232 then
  0 else (if i < 1233 then
  0 else (if i < 1234 then
  80 else 138)))))))) else (if i < 1303 then
  (if i < 1269 then
  (if i < 1252 then
  (if i < 1243 then
  (if i < 1239 then
  0 else (if i < 1241 then
  (if i < 1240 then
  0 else 90) else (if i < 1242 then
  150 else 0))) else 0) else (if i < 1260 then
  (if i < 1256 then
  (if i < 1254 then
  (if i < 1253 then
  122 else 0) else 0) else 0) else (if i < 1264 then
  0 else (if i < 1266 then
  (if i < 1265 then
  0 else 148) else 0)))) else (if i < 1286 then
  (if i < 1277 then
  0 else (if i < 1281 then
  0 else (if i < 1283 then
  (if i < 1282 then
  0 else 30) else 0))) else (if i < 1294 then
  0 else (if i < 1298 then
  (if i < 1296 then
  (if i < 1295 then
  58 else 418) else 0) else (if i < 1300 then
  0 else (if i < 1301 then
  0 else (if i < 1302 then
  99 else 0))))))) else (if i < 1337 then
  (if i < 1320 then
  (if i < 1311 then
  0 else (if i < 1315 then
  (if i < 1313 then
  0 else (if i < 1314 then
  56 else 147)) else 0)) else (if i < 1328 then
  0 else (if i < 1332 then
  (if i < 1330 then
  (if i < 1329 then
  0 else 17) else 0) else 0))) else (if i < 1354 then
  (if i < 1345 then
  (if i < 1341 then
  0 else (if i < 1343 then
  (if i < 1342 then
  112 else 179) else 0)) else 0) else (if i < 1363 then
  (if i < 1358 then
  0 else (if i < 1360 then
  0 else (if i < 1361 then
  0 else (if i < 1362 then
  69 else 130)))) else 0))))) else (if i < 1509 then
  (if i < 1440 then
  (if i < 1406 then
  (if i < 1389 then
  (if i < 1380 then
  (if i < 1376 then
  (if i < 1374 then
  0 else (if i < 1375 then
  304 else 0)) else 0) else 0) else (if i < 1397 then
  (if i < 1393 then
  (if i < 1391 then
  (if i < 1390 then
  81 else 166) else 0) else 0) else (if i < 1401 then
  0 else (if i < 1403 then
  (if i < 1402 then
  0 else 243) else 0)))) else (if i < 1423 then
  (if i < 1414 then
  (if i < 1410 then
  (if i < 1408 then
  0 else (if i < 1409 then
  0 else 236)) else (if i < 1412 then
  (if i < 1411 then
  91 else 0) else 0)) else (if i < 1418 then
  0 else (if i < 1420 then
  0 else (if i < 1421 then
  0 else (if i < 1422 then
  139 else 0))))) else (if i < 1431 then
  0 else (if i < 1435 then
  (if i < 1433 then
  0 else (if i < 1434 then
  0 else 123)) else 0)))) else (if i < 1474 then
  (if i < 1457 then
  (if i < 1448 then
  0 else (if i < 1452 then
  (if i < 1450 then
  0 else (if i < 1451 then
  25 else 429)) else 0)) else (if i < 1465 then
  (if i < 1461 then
  0 else (if i < 1463 then
  0 else (if i < 1464 then
  419 else 0))) else (if i < 1469 then
  0 else (if i < 1471 then
  (if i < 1470 then
  101 else 193) else 0)))) else (if i < 1491 then
  (if i < 1482 then
  0 else (if i < 1486 then
  (if i < 1484 then
  (if i < 1483 then
  322 else 0) else 0) else 0)) else (if i < 1500 then
  (if i < 1495 then
  0 else (if i < 1497 then
  0 else (if i < 1498 then
  113 else (if i < 1499 then
  160 else 0)))) else 0)))) else (if i < 1578 then
  (if i < 1543 then
  (if i < 1526 then
  (if i < 1517 then
  (if i < 1513 then
  (if i < 1511 then
  (if i < 1510 then
  0 else 136) else 0) else 0) else 0) else (if i < 1534 then
  (if i < 1530 then
  0 else (if i < 1532 then
  0 else (if i < 1533 then
  0 else 70))) else 0)) else (if i < 1560 then
  (if i < 1551 then
  (if i < 1547 then
  (if i < 1545 then
  0 else (if i < 1546 then
  71 else 152)) else 0) else (if i < 1555 then
  (if i < 1553 then
  0 else (if i < 1554 then
  82 else 0)) else 0)) else (if i < 1569 then
  (if i < 1564 then
  0 else (if i < 1566 then
  (if i < 1565 then
  0 else 83) else (if i < 1567 then
  265 else 0))) else 0))) else (if i < 1612 then
  (if i < 1595 then
  (if i < 1586 then
  (if i < 1582 then
  (if i < 1580 then
  0 else (if i < 1581 then
  92 else 207)) else 0) else (if i < 1590 then
  (if i < 1588 then
  0 else (if i < 1589 then
  0 else 114)) else 0)) else (if i < 1603 then
  (if i < 1599 then
  0 else (if i < 1601 then
  0 else (if i < 1602 then
  115 else 143))) else 0)) else (if i < 1629 then
  (if i < 1620 then
  (if i < 1616 then
  0 else (if i < 1618 then
  (if i < 1617 then
  124 else 0) else 0)) else 0) else (if i < 1638 then
  (if i < 1633 then
  (if i < 1631 then
  (if i < 1630 then
  145 else 0) else 0) else 0) else 0)))))) else (if i < 1922 then
  (if i < 1784 then
  (if i < 1715 then
  (if i < 1681 then
  (if i < 1664 then
  (if i < 1655 then
  (if i < 1651 then
  (if i < 1649 then
  (if i < 1648 then
  0 else 26) else 0) else 0) else (if i < 1659 then
  0 else (if i < 1661 then
  (if i < 1660 then
  0 else 9) else (if i < 1662 then
  461 else 0)))) else (if i < 1672 then
  (if i < 1668 then
  (if i < 1666 then
  (if i < 1665 then
  0 else 102) else 0) else 0) else (if i < 1676 then
  0 else (if i < 1678 then
  (if i < 1677 then
  0 else 103) else (if i < 1679 then
  184 else 0))))) else (if i < 1698 then
  0 else (if i < 1706 then
  (if i < 1702 then
  (if i < 1700 then
  0 else (if i < 1701 then
  0 else 28)) else (if i < 1704 then
  (if i < 1703 then
  198 else 0) else 0)) else (if i < 1710 then
  0 else (if i < 1712 then
  0 else (if i < 1713 then
  0 else (if i < 1714 then
  0 else 422))))))) else (if i < 1749 then
  (if i < 1732 then
  (if i < 1723 then
  (if i < 1719 then
  0 else (if i < 1721 then
  0 else (if i < 1722 then
  84 else 255))) else 0) else (if i < 1740 then
  (if i < 1736 then
  (if i < 1734 then
  0 else (if i < 1735 then
  305 else 0)) else 0) else 0)) else (if i < 1766 then
  (if i < 1757 then
  (if i < 1753 then
  (if i < 1751 then
  (if i < 1750 then
  142 else 93) else 0) else 0) else (if i < 1761 then
  (if i < 1759 then
  (if i < 1758 then
  116 else 128) else 0) else 0)) else (if i < 1775 then
  (if i < 1770 then
  0 else (if i < 1772 then
  (if i < 1771 then
  151 else 0) else 0)) else 0)))) else (if i < 1853 then
  (if i < 1818 then
  (if i < 1801 then
  (if i < 1792 then
  (if i < 1788 then
  (if i < 1786 then
  (if i < 1785 then
  0 else 159) else 0) else 0) else (if i < 1796 then
  0 else (if i < 1798 then
  0 else (if i < 1799 then
  66 else 0)))) else (if i < 1809 then
  0 else (if i < 1813 then
  0 else (if i < 1815 then
  0 else (if i < 1816 then
  0 else (if i < 1817 then
  72 else 411)))))) else (if i < 1835 then
  (if i < 1826 then
  0 else (if i < 1830 then
  (if i < 1828 then
  0 else (if i < 1829 then
  0 else 325)) else (if i < 1832 then
  0 else (if i < 1833 then
  0 else (if i < 1834 then
  2 else 336))))) else (if i < 1844 then
  0 else (if i < 1848 then
  (if i < 1846 then
  0 else (if i < 1847 then
  329 else 0)) else 0)))) else (if i < 1887 then
  (if i < 1870 then
  (if i < 1861 then
  0 else (if i < 1865 then
  0 else (if i < 1867 then
  (if i < 1866 then
  73 else 0) else 0))) else (if i < 1878 then
  (if i < 1874 then
  0 else (if i < 1876 then
  0 else (if i < 1877 then
  0 else 96))) else (if i < 1882 then
  (if i < 1880 then
  (if i < 1879 then
  302 else 0) else 0) else 0))) else (if i < 1904 then
  (if i < 1895 then
  (if i < 1891 then
  0 else (if i < 1893 then
  0 else (if i < 1894 then
  117 else 0))) else 0) else (if i < 1913 then
  (if i < 1908 then
  (if i < 1906 then
  (if i < 1905 then
  0 else 86) else (if i < 1907 then
  167 else 0)) else 0) else (if i < 1917 then
  0 else (if i < 1919 then
  0 else (if i < 1920 then
  0 else (if i < 1921 then
  94 else 212))))))))) else (if i < 2059 then
  (if i < 1990 then
  (if i < 1956 then
  (if i < 1939 then
  (if i < 1930 then
  (if i < 1926 then
  (if i < 1924 then
  0 else (if i < 1925 then
  0 else 105)) else 0) else (if i < 1934 then
  0 else (if i < 1936 then
  0 else (if i < 1937 then
  0 else (if i < 1938 then
  106 else 146))))) else (if i < 1947 then
  0 else (if i < 1951 then
  0 else (if i < 1953 then
  0 else (if i < 1954 then
  31 else 0))))) else (if i < 1973 then
  (if i < 1964 then
  0 else (if i < 1968 then
  (if i < 1966 then
  (if i < 1965 then
  0 else 118) else (if i < 1967 then
  190 else 0)) else 0)) else (if i < 1981 then
  (if i < 1977 then
  0 else (if i < 1979 then
  0 else (if i < 1980 then
  0 else 126))) else 0))) else (if i < 2024 then
  (if i < 2007 then
  (if i < 1998 then
  (if i < 1994 then
  (if i < 1992 then
  0 else (if i < 1993 then
  0 else 137)) else 0) else 0) else (if i < 2015 then
  (if i < 2011 then
  0 else (if i < 2013 then
  0 else (if i < 2014 then
  0 else 29))) else 0)) else (if i < 2041 then
  (if i < 2032 then
  (if i < 2028 then
  (if i < 2026 then
  0 else (if i < 2027 then
  23 else 455)) else 0) else (if i < 2036 then
  (if i < 2034 then
  (if i < 2033 then
  0 else 75) else (if i < 2035 then
  317 else 0)) else 0)) else (if i < 2050 then
  (if i < 2045 then
  0 else (if i < 2047 then
  (if i < 2046 then
  0 else 131) else 0)) else 0)))) else (if i < 2128 then
  (if i < 2093 then
  (if i < 2076 then
  (if i < 2067 then
  (if i < 2063 then
  (if i < 2061 then
  0 else (if i < 2062 then
  6 else 387)) else 0) else (if i < 2071 then
  0 else (if i < 2073 then
  0 else (if i < 2074 then
  0 else (if i < 2075 then
  129 else 0))))) else (if i < 2084 then
  0 else (if i < 2088 then
  0 else (if i < 2090 then
  (if i < 2089 then
  0 else 165) else (if i < 2091 then
  95 else 0))))) else (if i < 2110 then
  (if i < 2101 then
  (if i < 2097 then
  (if i < 2095 then
  (if i < 2094 then
  40 else 321) else 0) else 0) else (if i < 2105 then
  0 else (if i < 2107 then
  (if i < 2106 then
  0 else 399) else 0))) else (if i < 2119 then
  0 else (if i < 2123 then
  (if i < 2121 then
  0 else (if i < 2122 then
  107 else 381)) else 0)))) else (if i < 2162 then
  (if i < 2145 then
  (if i < 2136 then
  (if i < 2132 then
  0 else (if i < 2134 then
  0 else (if i < 2135 then
  157 else 0))) else 0) else (if i < 2153 then
  (if i < 2149 then
  0 else (if i < 2151 then
  (if i < 2150 then
  163 else 0) else 0)) else 0)) else (if i < 2179 then
  (if i < 2170 then
  (if i < 2166 then
  (if i < 2164 then
  (if i < 2163 then
  65 else 0) else 0) else 0) else 0) else (if i < 2188 then
  (if i < 2183 then
  (if i < 2181 then
  0 else (if i < 2182 then
  0 else 85)) else (if i < 2185 then
  (if i < 2184 then
  316 else 0) else 0)) else (if i < 2192 then
  0 else (if i < 2194 then
  0 else (if i < 2195 then
  0 else (if i < 2196 then
  417 else 0))))))))))))

def witness : Box 13 := fun x y z => entries ((x.val*13+y.val)*13+z.val)

def lines (i : ℕ) : Line 13 :=
  (if i < 253 then
  (if i < 126 then
  (if i < 63 then
  (if i < 31 then
  (if i < 15 then
  (if i < 7 then
  (if i < 3 then
  (if i < 1 then
  (0,0,0) else (if i < 2 then
  (2,0,0) else (0,11,0))) else (if i < 5 then
  (if i < 4 then
  (1,4,1) else (0,1,4)) else (if i < 6 then
  (2,4,2) else (0,2,7)))) else (if i < 11 then
  (if i < 9 then
  (if i < 8 then
  (1,2,0) else (2,3,3)) else (if i < 10 then
  (1,9,9) else (1,4,0))) else (if i < 13 then
  (if i < 12 then
  (1,3,2) else (0,0,7)) else (if i < 14 then
  (0,1,0) else (2,5,11))))) else (if i < 23 then
  (if i < 19 then
  (if i < 17 then
  (if i < 16 then
  (1,0,11) else (0,0,4)) else (if i < 18 then
  (2,7,11) else (2,2,2))) else (if i < 21 then
  (if i < 20 then
  (0,2,3) else (2,5,5)) else (if i < 22 then
  (1,5,5) else (0,5,5)))) else (if i < 27 then
  (if i < 25 then
  (if i < 24 then
  (1,11,11) else (0,7,5)) else (if i < 26 then
  (0,7,7) else (2,9,9))) else (if i < 29 then
  (if i < 28 then
  (2,4,0) else (0,0,11)) else (if i < 30 then
  (2,11,11) else (2,7,7)))))) else (if i < 47 then
  (if i < 39 then
  (if i < 35 then
  (if i < 33 then
  (if i < 32 then
  (2,11,7) else (2,0,5)) else (if i < 34 then
  (1,0,7) else (0,5,7))) else (if i < 37 then
  (if i < 36 then
  (2,0,7) else (0,6,12)) else (if i < 38 then
  (0,7,9) else (2,0,9)))) else (if i < 43 then
  (if i < 41 then
  (if i < 40 then
  (0,3,1) else (0,5,0)) else (if i < 42 then
  (2,0,11) else (1,0,5))) else (if i < 45 then
  (if i < 44 then
  (0,11,5) else (2,2,5)) else (if i < 46 then
  (1,2,9) else (0,9,2))))) else (if i < 55 then
  (if i < 51 then
  (if i < 49 then
  (if i < 48 then
  (2,2,7) else (1,2,11)) else (if i < 50 then
  (0,7,11) else (2,2,9))) else (if i < 53 then
  (if i < 52 then
  (1,2,5) else (0,9,5)) else (if i < 54 then
  (2,2,11) else (1,2,7)))) else (if i < 59 then
  (if i < 57 then
  (if i < 56 then
  (0,11,7) else (1,7,0)) else (if i < 58 then
  (1,0,9) else (1,7,7))) else (if i < 61 then
  (if i < 60 then
  (0,8,6) else (0,9,7)) else (if i < 62 then
  (0,10,8) else (0,11,9))))))) else (if i < 94 then
  (if i < 78 then
  (if i < 70 then
  (if i < 66 then
  (if i < 64 then
  (0,12,10) else (if i < 65 then
  (2,5,0) else (2,12,10))) else (if i < 68 then
  (if i < 67 then
  (2,10,8) else (2,7,0)) else (if i < 69 then
  (1,7,9) else (0,0,9)))) else (if i < 74 then
  (if i < 72 then
  (if i < 71 then
  (2,9,0) else (1,9,11)) else (if i < 73 then
  (0,9,9) else (2,11,0))) else (if i < 76 then
  (if i < 75 then
  (2,5,7) else (0,0,5)) else (if i < 77 then
  (2,5,2) else (1,5,9))))) else (if i < 86 then
  (if i < 82 then
  (if i < 80 then
  (if i < 79 then
  (0,2,9) else (2,7,2)) else (if i < 81 then
  (1,7,11) else (0,2,11))) else (if i < 84 then
  (if i < 83 then
  (2,9,2) else (1,9,5)) else (if i < 85 then
  (0,2,5) else (0,11,11)))) else (if i < 90 then
  (if i < 88 then
  (if i < 87 then
  (1,11,7) else (1,0,4)) else (if i < 89 then
  (1,5,11) else (1,6,12))) else (if i < 92 then
  (if i < 91 then
  (1,7,5) else (1,8,6)) else (if i < 93 then
  (1,9,7) else (1,10,8)))))) else (if i < 110 then
  (if i < 102 then
  (if i < 98 then
  (if i < 96 then
  (if i < 95 then
  (1,11,9) else (1,12,10)) else (if i < 97 then
  (1,11,5) else (1,5,0))) else (if i < 100 then
  (if i < 99 then
  (0,7,0) else (2,7,9)) else (if i < 101 then
  (0,5,11) else (0,9,0)))) else (if i < 106 then
  (if i < 104 then
  (if i < 103 then
  (2,9,11) else (1,9,0)) else (if i < 105 then
  (2,2,1) else (2,11,5))) else (if i < 108 then
  (if i < 107 then
  (1,11,0) else (0,7,2)) else (if i < 109 then
  (2,5,9) else (1,5,2))))) else (if i < 118 then
  (if i < 114 then
  (if i < 112 then
  (if i < 111 then
  (0,5,9) else (1,2,4)) else (if i < 113 then
  (1,7,2) else (0,11,2))) else (if i < 116 then
  (if i < 115 then
  (2,9,5) else (1,9,2)) else (if i < 117 then
  (0,5,2) else (2,11,2)))) else (if i < 122 then
  (if i < 120 then
  (if i < 119 then
  (1,11,2) else (0,9,11)) else (if i < 121 then
  (0,2,2) else (2,6,12))) else (if i < 124 then
  (if i < 123 then
  (2,7,5) else (2,8,6)) else (if i < 125 then
  (2,9,7) else (2,0,1)))))))) else (if i < 189 then
  (if i < 157 then
  (if i < 141 then
  (if i < 133 then
  (if i < 129 then
  (if i < 127 then
  (2,11,9) else (if i < 128 then
  (1,5,7) else (1,10,3))) else (if i < 131 then
  (if i < 130 then
  (2,12,3) else (1,8,10)) else (if i < 132 then
  (2,12,1) else (0,12,9)))) else (if i < 137 then
  (if i < 135 then
  (if i < 134 then
  (1,3,6) else (0,3,2)) else (if i < 136 then
  (1,12,7) else (2,8,12))) else (if i < 139 then
  (if i < 138 then
  (2,11,10) else (0,3,12)) else (if i < 140 then
  (2,8,5) else (0,8,1))))) else (if i < 149 then
  (if i < 145 then
  (if i < 143 then
  (if i < 142 then
  (1,6,11) else (1,10,7)) else (if i < 144 then
  (0,6,3) else (1,0,3))) else (if i < 147 then
  (if i < 146 then
  (2,9,8) else (0,6,1)) else (if i < 148 then
  (0,10,1) else (2,7,6)))) else (if i < 153 then
  (if i < 151 then
  (if i < 150 then
  (0,1,8) else (1,7,6)) else (if i < 152 then
  (2,10,6) else (0,1,12))) else (if i < 155 then
  (if i < 154 then
  (2,3,10) else (2,3,12)) else (if i < 156 then
  (0,3,10) else (0,6,11)))))) else (if i < 173 then
  (if i < 165 then
  (if i < 161 then
  (if i < 159 then
  (if i < 158 then
  (2,12,8) else (2,6,1)) else (if i < 160 then
  (2,10,7) else (1,8,3))) else (if i < 163 then
  (if i < 162 then
  (2,6,3) else (1,1,12)) else (if i < 164 then
  (2,12,9) else (1,6,3)))) else (if i < 169 then
  (if i < 167 then
  (if i < 166 then
  (1,12,9) else (1,8,12)) else (if i < 168 then
  (0,3,8) else (0,2,0))) else (if i < 171 then
  (if i < 170 then
  (0,10,3) else (1,6,7)) else (if i < 172 then
  (0,4,1) else (2,6,11))))) else (if i < 181 then
  (if i < 177 then
  (if i < 175 then
  (if i < 174 then
  (2,1,3) else (2,5,12)) else (if i < 176 then
  (0,6,10) else (1,6,1))) else (if i < 179 then
  (if i < 178 then
  (0,11,3) else (1,1,3)) else (if i < 180 then
  (0,12,3) else (1,3,10)))) else (if i < 185 then
  (if i < 183 then
  (if i < 182 then
  (1,1,0) else (2,6,8)) else (if i < 184 then
  (0,9,6) else (0,12,1))) else (if i < 187 then
  (if i < 186 then
  (2,3,9) else (0,11,4)) else (if i < 188 then
  (2,6,10) else (1,5,4))))))) else (if i < 221 then
  (if i < 205 then
  (if i < 197 then
  (if i < 193 then
  (if i < 191 then
  (if i < 190 then
  (1,2,1) else (0,8,3)) else (if i < 192 then
  (2,1,1) else (2,4,6))) else (if i < 195 then
  (if i < 194 then
  (1,8,1) else (1,4,9)) else (if i < 196 then
  (2,4,12) else (1,7,3)))) else (if i < 201 then
  (if i < 199 then
  (if i < 198 then
  (0,0,10) else (1,10,12)) else (if i < 200 then
  (2,8,0) else (0,9,12))) else (if i < 203 then
  (if i < 202 then
  (2,1,10) else (0,10,4)) else (if i < 204 then
  (2,7,10) else (0,10,5))))) else (if i < 213 then
  (if i < 209 then
  (if i < 207 then
  (if i < 206 then
  (1,3,5) else (1,12,5)) else (if i < 208 then
  (1,9,8) else (0,12,7))) else (if i < 211 then
  (if i < 210 then
  (1,3,7) else (2,6,9)) else (if i < 212 then
  (0,8,4) else (1,11,10)))) else (if i < 217 then
  (if i < 215 then
  (if i < 214 then
  (1,5,8) else (1,5,1)) else (if i < 216 then
  (0,3,7) else (0,10,11))) else (if i < 219 then
  (if i < 218 then
  (1,7,12) else (2,7,3)) else (if i < 220 then
  (1,2,10) else (2,2,6)))))) else (if i < 237 then
  (if i < 229 then
  (if i < 225 then
  (if i < 223 then
  (if i < 222 then
  (1,11,3) else (1,9,12)) else (if i < 224 then
  (2,9,1) else (0,5,10))) else (if i < 227 then
  (if i < 226 then
  (1,10,4) else (2,10,0)) else (if i < 228 then
  (0,1,5) else (1,12,4)))) else (if i < 233 then
  (if i < 231 then
  (if i < 230 then
  (0,4,11) else (2,6,4)) else (if i < 232 then
  (1,5,10) else (2,5,3))) else (if i < 235 then
  (if i < 234 then
  (1,6,2) else (0,4,7)) else (if i < 236 then
  (2,10,4) else (1,8,5))))) else (if i < 245 then
  (if i < 241 then
  (if i < 239 then
  (if i < 238 then
  (2,5,8) else (0,3,9)) else (if i < 240 then
  (1,6,9) else (2,7,4))) else (if i < 243 then
  (if i < 242 then
  (0,4,6) else (0,5,3)) else (if i < 244 then
  (2,8,3) else (2,10,5)))) else (if i < 249 then
  (if i < 247 then
  (if i < 246 then
  (0,2,12) else (1,7,1)) else (if i < 248 then
  (2,8,2) else (0,12,2))) else (if i < 251 then
  (if i < 250 then
  (1,8,2) else (0,7,1)) else (if i < 252 then
  (1,11,1) else (2,11,6))))))))) else (if i < 380 then
  (if i < 316 then
  (if i < 284 then
  (if i < 268 then
  (if i < 260 then
  (if i < 256 then
  (if i < 254 then
  (2,11,3) else (if i < 255 then
  (1,1,2) else (1,10,6))) else (if i < 258 then
  (if i < 257 then
  (1,4,11) else (1,9,3)) else (if i < 259 then
  (2,9,6) else (0,4,9)))) else (if i < 264 then
  (if i < 262 then
  (if i < 261 then
  (2,12,4) else (0,5,4)) else (if i < 263 then
  (1,8,4) else (1,11,4))) else (if i < 266 then
  (if i < 265 then
  (1,12,2) else (0,3,6)) else (if i < 267 then
  (0,6,2) else (1,10,2))))) else (if i < 276 then
  (if i < 272 then
  (if i < 270 then
  (if i < 269 then
  (0,0,12) else (1,9,4)) else (if i < 271 then
  (1,7,4) else (0,6,4))) else (if i < 274 then
  (if i < 273 then
  (0,9,3) else (2,8,11)) else (if i < 275 then
  (2,6,7) else (0,8,2)))) else (if i < 280 then
  (if i < 278 then
  (if i < 277 then
  (2,5,1) else (1,5,3)) else (if i < 279 then
  (2,5,10) else (0,8,0))) else (if i < 282 then
  (if i < 281 then
  (1,6,0) else (2,1,9)) else (if i < 283 then
  (2,2,4) else (0,7,4)))))) else (if i < 300 then
  (if i < 292 then
  (if i < 288 then
  (if i < 286 then
  (if i < 285 then
  (1,11,8) else (0,1,7)) else (if i < 287 then
  (1,9,1) else (2,9,12))) else (if i < 290 then
  (if i < 289 then
  (2,1,2) else (0,9,4)) else (if i < 291 then
  (2,3,5) else (2,7,12)))) else (if i < 296 then
  (if i < 294 then
  (if i < 293 then
  (0,9,1) else (1,6,4)) else (if i < 295 then
  (2,8,9) else (0,12,4))) else (if i < 298 then
  (if i < 297 then
  (0,10,2) else (1,5,12)) else (if i < 299 then
  (0,12,8) else (2,9,4))))) else (if i < 308 then
  (if i < 304 then
  (if i < 302 then
  (if i < 301 then
  (0,4,8) else (1,6,10)) else (if i < 303 then
  (0,1,6) else (0,1,3))) else (if i < 306 then
  (if i < 305 then
  (2,8,1) else (2,10,3)) else (if i < 307 then
  (2,11,4) else (0,4,10)))) else (if i < 312 then
  (if i < 310 then
  (if i < 309 then
  (2,11,8) else (2,1,6)) else (if i < 311 then
  (0,10,7) else (1,3,12))) else (if i < 314 then
  (if i < 313 then
  (2,1,12) else (0,10,6)) else (if i < 315 then
  (1,3,8) else (0,1,10))))))) else (if i < 348 then
  (if i < 332 then
  (if i < 324 then
  (if i < 320 then
  (if i < 318 then
  (if i < 317 then
  (1,12,12) else (1,12,6)) else (if i < 319 then
  (0,8,12) else (2,1,8))) else (if i < 322 then
  (if i < 321 then
  (1,1,11) else (1,12,1)) else (if i < 323 then
  (2,8,10) else (0,3,11)))) else (if i < 328 then
  (if i < 326 then
  (if i < 325 then
  (1,8,11) else (2,10,10)) else (if i < 327 then
  (0,4,5) else (2,8,4))) else (if i < 330 then
  (if i < 329 then
  (1,0,0) else (2,10,12)) else (if i < 331 then
  (1,4,2) else (1,10,0))))) else (if i < 340 then
  (if i < 336 then
  (if i < 334 then
  (if i < 333 then
  (2,3,0) else (2,4,1)) else (if i < 335 then
  (0,10,9) else (0,3,0))) else (if i < 338 then
  (if i < 337 then
  (1,10,1) else (0,2,6)) else (if i < 339 then
  (2,10,11) else (2,10,2)))) else (if i < 344 then
  (if i < 342 then
  (if i < 341 then
  (1,3,3) else (2,4,3)) else (if i < 343 then
  (0,6,7) else (1,1,7))) else (if i < 346 then
  (if i < 345 then
  (0,7,6) else (0,11,12)) else (if i < 347 then
  (1,4,4) else (1,9,6)))))) else (if i < 364 then
  (if i < 356 then
  (if i < 352 then
  (if i < 350 then
  (if i < 349 then
  (2,9,3) else (0,8,10)) else (if i < 351 then
  (0,8,5) else (1,2,8))) else (if i < 354 then
  (if i < 353 then
  (2,2,12) else (0,9,8)) else (if i < 355 then
  (0,12,5) else (1,1,5)))) else (if i < 360 then
  (if i < 358 then
  (if i < 357 then
  (1,1,9) else (2,3,6)) else (if i < 359 then
  (0,7,12) else (0,0,3))) else (if i < 362 then
  (if i < 361 then
  (2,3,7) else (2,12,5)) else (if i < 363 then
  (0,11,10) else (1,2,6))))) else (if i < 372 then
  (if i < 368 then
  (if i < 366 then
  (if i < 365 then
  (2,2,10) else (1,2,12)) else (if i < 367 then
  (2,2,8) else (0,11,8))) else (if i < 370 then
  (if i < 369 then
  (2,4,7) else (2,3,11)) else (if i < 371 then
  (1,4,7) else (2,4,10)))) else (if i < 376 then
  (if i < 374 then
  (if i < 373 then
  (0,1,9) else (1,8,9)) else (if i < 375 then
  (1,4,5) else (1,11,6))) else (if i < 378 then
  (if i < 377 then
  (0,8,9) else (0,2,10)) else (if i < 379 then
  (0,10,0) else (2,6,2)))))))) else (if i < 443 then
  (if i < 411 then
  (if i < 395 then
  (if i < 387 then
  (if i < 383 then
  (if i < 381 then
  (2,1,4) else (if i < 382 then
  (1,12,3) else (1,7,10))) else (if i < 385 then
  (if i < 384 then
  (2,7,1) else (1,0,10)) else (if i < 386 then
  (2,5,4) else (0,4,12)))) else (if i < 391 then
  (if i < 389 then
  (if i < 388 then
  (1,12,8) else (0,3,5)) else (if i < 390 then
  (1,10,5) else (0,0,6))) else (if i < 393 then
  (if i < 392 then
  (0,0,1) else (2,12,0)) else (if i < 394 then
  (2,12,2) else (2,2,0))))) else (if i < 403 then
  (if i < 399 then
  (if i < 397 then
  (if i < 396 then
  (0,0,2) else (1,1,4)) else (if i < 398 then
  (1,10,9) else (2,11,1))) else (if i < 401 then
  (if i < 400 then
  (2,12,6) else (0,5,12)) else (if i < 402 then
  (2,12,11) else (0,6,9)))) else (if i < 407 then
  (if i < 405 then
  (if i < 404 then
  (1,4,6) else (2,3,8)) else (if i < 406 then
  (0,12,6) else (2,0,8))) else (if i < 409 then
  (if i < 408 then
  (2,1,0) else (1,1,6)) else (if i < 410 then
  (2,4,8) else (0,6,8)))))) else (if i < 427 then
  (if i < 419 then
  (if i < 415 then
  (if i < 413 then
  (if i < 412 then
  (1,10,10) else (0,7,3)) else (if i < 414 then
  (2,4,9) else (1,4,8))) else (if i < 417 then
  (if i < 416 then
  (2,0,3) else (2,3,2)) else (if i < 418 then
  (2,12,12) else (0,8,8)))) else (if i < 423 then
  (if i < 421 then
  (if i < 420 then
  (2,8,8) else (1,3,4)) else (if i < 422 then
  (0,2,4) else (2,10,1))) else (if i < 425 then
  (if i < 424 then
  (1,8,0) else (2,4,11)) else (if i < 426 then
  (1,4,10) else (0,5,1))))) else (if i < 435 then
  (if i < 431 then
  (if i < 429 then
  (if i < 428 then
  (1,1,10) else (0,3,4)) else (if i < 430 then
  (1,8,8) else (1,1,1))) else (if i < 433 then
  (if i < 432 then
  (0,4,3) else (0,12,0)) else (if i < 434 then
  (1,6,8) else (0,1,2)))) else (if i < 439 then
  (if i < 437 then
  (if i < 436 then
  (2,6,6) else (1,4,12)) else (if i < 438 then
  (0,9,10) else (0,11,1))) else (if i < 441 then
  (if i < 440 then
  (1,12,0) else (0,12,11)) else (if i < 442 then
  (2,4,4) else (1,0,8))))))) else (if i < 475 then
  (if i < 459 then
  (if i < 451 then
  (if i < 447 then
  (if i < 445 then
  (if i < 444 then
  (2,0,6) else (1,8,7)) else (if i < 446 then
  (2,6,0) else (1,0,6))) else (if i < 449 then
  (if i < 448 then
  (2,0,12) else (1,7,8)) else (if i < 450 then
  (0,11,6) else (1,10,11)))) else (if i < 455 then
  (if i < 453 then
  (if i < 452 then
  (2,1,11) else (0,8,11)) else (if i < 454 then
  (1,3,11) else (2,8,7))) else (if i < 457 then
  (if i < 456 then
  (0,12,12) else (0,6,5)) else (if i < 458 then
  (1,6,5) else (1,4,3))))) else (if i < 467 then
  (if i < 463 then
  (if i < 461 then
  (if i < 460 then
  (0,7,8) else (1,1,8)) else (if i < 462 then
  (0,10,10) else (0,7,10))) else (if i < 465 then
  (if i < 464 then
  (1,0,1) else (2,1,7)) else (if i < 466 then
  (0,10,12) else (1,2,3)))) else (if i < 471 then
  (if i < 469 then
  (if i < 468 then
  (1,3,9) else (1,3,1)) else (if i < 470 then
  (0,6,6) else (2,9,10))) else (if i < 473 then
  (if i < 472 then
  (0,1,1) else (2,3,1)) else (if i < 474 then
  (2,2,3) else (0,3,3)))))) else (if i < 491 then
  (if i < 483 then
  (if i < 479 then
  (if i < 477 then
  (if i < 476 then
  (1,3,0) else (2,7,8)) else (if i < 478 then
  (0,8,7) else (2,11,12))) else (if i < 481 then
  (if i < 480 then
  (1,6,6) else (2,0,10)) else (if i < 482 then
  (0,2,1) else (2,0,2)))) else (if i < 487 then
  (if i < 485 then
  (if i < 484 then
  (2,10,9) else (1,11,12)) else (if i < 486 then
  (0,4,0) else (2,3,4))) else (if i < 489 then
  (if i < 488 then
  (1,9,10) else (2,12,7)) else (if i < 490 then
  (1,5,6) else (2,5,6))))) else (if i < 499 then
  (if i < 495 then
  (if i < 493 then
  (if i < 492 then
  (0,4,4) else (0,5,8)) else (if i < 494 then
  (0,1,11) else (2,1,5))) else (if i < 497 then
  (if i < 496 then
  (2,0,4) else (1,0,2)) else (if i < 498 then
  (0,0,8) else (1,2,2)))) else (if i < 503 then
  (if i < 501 then
  (if i < 500 then
  (0,5,6) else (2,4,5)) else (if i < 502 then
  (2,6,5) else (1,12,11))) else (if i < 505 then
  (if i < 504 then
  (1,0,12) else (0,2,8)) else (if i < 506 then
  (0,6,0) else (0,4,2))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 253 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*13^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 13, Exact C ∧ support C = 253) ∧
    (∀ C : Box 13, Exact C → 253 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal13
