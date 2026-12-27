import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal15

def entries (i : ℕ) : ℕ :=
  (if i < 1687 then
  (if i < 843 then
  (if i < 421 then
  (if i < 210 then
  (if i < 105 then
  (if i < 52 then
  (if i < 26 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  0 else 1)) else 0) else 0) else (if i < 19 then
  (if i < 16 then
  0 else (if i < 17 then
  0 else (if i < 18 then
  0 else 156))) else 0)) else (if i < 39 then
  (if i < 32 then
  (if i < 29 then
  0 else (if i < 30 then
  0 else (if i < 31 then
  0 else 452))) else (if i < 35 then
  (if i < 33 then
  0 else (if i < 34 then
  19 else 0)) else 0)) else (if i < 45 then
  0 else (if i < 48 then
  (if i < 46 then
  650 else 0) else (if i < 50 then
  (if i < 49 then
  0 else 6) else 0))))) else (if i < 78 then
  (if i < 65 then
  (if i < 58 then
  0 else (if i < 61 then
  0 else (if i < 63 then
  (if i < 62 then
  0 else 660) else 0))) else 0) else (if i < 91 then
  (if i < 84 then
  0 else (if i < 87 then
  (if i < 85 then
  0 else (if i < 86 then
  50 else 0)) else 0)) else (if i < 98 then
  0 else (if i < 101 then
  (if i < 99 then
  0 else (if i < 100 then
  51 else 525)) else 0))))) else (if i < 157 then
  (if i < 131 then
  (if i < 118 then
  (if i < 111 then
  0 else (if i < 114 then
  0 else (if i < 116 then
  0 else (if i < 117 then
  0 else 53)))) else 0) else (if i < 144 then
  (if i < 137 then
  (if i < 134 then
  (if i < 132 then
  54 else (if i < 133 then
  227 else 0)) else 0) else 0) else (if i < 150 then
  (if i < 147 then
  0 else (if i < 148 then
  0 else (if i < 149 then
  0 else 56))) else 0))) else (if i < 183 then
  (if i < 170 then
  (if i < 163 then
  0 else (if i < 166 then
  (if i < 164 then
  57 else (if i < 165 then
  172 else 0)) else 0)) else (if i < 176 then
  (if i < 173 then
  (if i < 171 then
  0 else (if i < 172 then
  59 else 0)) else 0) else 0)) else (if i < 196 then
  (if i < 189 then
  (if i < 186 then
  (if i < 184 then
  0 else (if i < 185 then
  0 else 60)) else (if i < 187 then
  553 else 0)) else 0) else (if i < 203 then
  0 else (if i < 206 then
  (if i < 204 then
  62 else 0) else 0)))))) else (if i < 315 then
  (if i < 262 then
  (if i < 236 then
  (if i < 223 then
  (if i < 216 then
  0 else (if i < 219 then
  (if i < 217 then
  0 else (if i < 218 then
  40 else 224)) else 0)) else (if i < 229 then
  (if i < 226 then
  0 else (if i < 227 then
  549 else 0)) else (if i < 232 then
  (if i < 230 then
  37 else 0) else 0))) else (if i < 249 then
  (if i < 242 then
  (if i < 239 then
  0 else (if i < 240 then
  0 else (if i < 241 then
  13 else 0))) else (if i < 245 then
  (if i < 243 then
  0 else (if i < 244 then
  236 else 0)) else 0)) else (if i < 255 then
  0 else (if i < 258 then
  (if i < 256 then
  449 else (if i < 257 then
  0 else 14)) else 0)))) else (if i < 288 then
  (if i < 275 then
  (if i < 268 then
  0 else (if i < 271 then
  0 else (if i < 273 then
  (if i < 272 then
  123 else 247) else 0))) else 0) else (if i < 301 then
  (if i < 294 then
  (if i < 291 then
  (if i < 289 then
  0 else (if i < 290 then
  557 else 0)) else 0) else 0) else (if i < 308 then
  0 else (if i < 311 then
  (if i < 309 then
  0 else (if i < 310 then
  52 else 437)) else 0))))) else (if i < 368 then
  (if i < 341 then
  (if i < 328 then
  (if i < 321 then
  0 else (if i < 324 then
  0 else (if i < 326 then
  (if i < 325 then
  191 else 0) else 0))) else 0) else (if i < 354 then
  (if i < 347 then
  (if i < 344 then
  (if i < 342 then
  55 else (if i < 343 then
  444 else 0)) else 0) else 0) else (if i < 361 then
  (if i < 357 then
  (if i < 355 then
  0 else (if i < 356 then
  0 else 568)) else 0) else 0))) else (if i < 394 then
  (if i < 381 then
  (if i < 374 then
  (if i < 371 then
  0 else (if i < 372 then
  0 else (if i < 373 then
  0 else 58))) else (if i < 377 then
  (if i < 375 then
  218 else 0) else 0)) else (if i < 387 then
  0 else (if i < 390 then
  (if i < 388 then
  0 else (if i < 389 then
  418 else 0)) else 0))) else (if i < 407 then
  (if i < 400 then
  (if i < 397 then
  (if i < 395 then
  0 else (if i < 396 then
  61 else 550)) else 0) else 0) else (if i < 414 then
  (if i < 410 then
  0 else (if i < 412 then
  (if i < 411 then
  412 else 0) else 0)) else 0)))))) else (if i < 632 then
  (if i < 526 then
  (if i < 473 then
  (if i < 447 then
  (if i < 434 then
  (if i < 427 then
  0 else (if i < 430 then
  (if i < 428 then
  64 else (if i < 429 then
  450 else 0)) else 0)) else (if i < 440 then
  0 else (if i < 443 then
  (if i < 441 then
  0 else (if i < 442 then
  0 else 245)) else 0))) else (if i < 460 then
  (if i < 453 then
  (if i < 450 then
  0 else (if i < 451 then
  0 else (if i < 452 then
  0 else 584))) else 0) else (if i < 466 then
  0 else (if i < 469 then
  (if i < 467 then
  0 else (if i < 468 then
  78 else 0)) else 0)))) else (if i < 499 then
  (if i < 486 then
  (if i < 479 then
  0 else (if i < 482 then
  (if i < 480 then
  0 else (if i < 481 then
  0 else 18)) else 0)) else (if i < 492 then
  0 else (if i < 495 then
  0 else (if i < 497 then
  (if i < 496 then
  7 else 0) else (if i < 498 then
  0 else 646))))) else (if i < 512 then
  (if i < 505 then
  0 else (if i < 508 then
  0 else (if i < 510 then
  0 else (if i < 511 then
  0 else 448)))) else (if i < 519 then
  (if i < 515 then
  (if i < 513 then
  0 else (if i < 514 then
  0 else 17)) else 0) else 0)))) else (if i < 579 then
  (if i < 552 then
  (if i < 539 then
  (if i < 532 then
  0 else (if i < 535 then
  0 else (if i < 537 then
  0 else (if i < 538 then
  65 else 0)))) else (if i < 545 then
  0 else (if i < 548 then
  0 else (if i < 550 then
  0 else (if i < 551 then
  0 else 66))))) else (if i < 565 then
  (if i < 558 then
  (if i < 555 then
  (if i < 553 then
  534 else 0) else 0) else 0) else (if i < 572 then
  (if i < 568 then
  0 else (if i < 570 then
  (if i < 569 then
  0 else 68) else 0)) else 0))) else (if i < 605 then
  (if i < 592 then
  (if i < 585 then
  (if i < 582 then
  0 else (if i < 583 then
  0 else (if i < 584 then
  69 else 564))) else (if i < 588 then
  0 else (if i < 590 then
  0 else (if i < 591 then
  0 else 71)))) else 0) else (if i < 618 then
  (if i < 611 then
  (if i < 608 then
  (if i < 606 then
  72 else (if i < 607 then
  521 else 0)) else 0) else 0) else (if i < 625 then
  (if i < 621 then
  0 else (if i < 623 then
  0 else (if i < 624 then
  74 else 0))) else 0))))) else (if i < 737 then
  (if i < 684 then
  (if i < 658 then
  (if i < 645 then
  (if i < 638 then
  (if i < 635 then
  0 else (if i < 636 then
  0 else (if i < 637 then
  0 else 75))) else (if i < 641 then
  (if i < 639 then
  223 else 0) else 0)) else (if i < 651 then
  0 else (if i < 654 then
  0 else (if i < 656 then
  (if i < 655 then
  0 else 77) else 0)))) else (if i < 671 then
  (if i < 664 then
  0 else (if i < 667 then
  0 else (if i < 669 then
  0 else (if i < 670 then
  117 else 185)))) else (if i < 677 then
  0 else (if i < 680 then
  (if i < 678 then
  0 else (if i < 679 then
  250 else 0)) else 0)))) else (if i < 710 then
  (if i < 697 then
  (if i < 690 then
  0 else (if i < 693 then
  (if i < 691 then
  0 else (if i < 692 then
  648 else 0)) else (if i < 695 then
  (if i < 694 then
  0 else 4) else 0))) else (if i < 703 then
  0 else (if i < 706 then
  0 else (if i < 708 then
  0 else (if i < 709 then
  0 else 248))))) else (if i < 723 then
  0 else (if i < 730 then
  (if i < 726 then
  (if i < 724 then
  8 else 0) else 0) else (if i < 733 then
  0 else (if i < 735 then
  0 else (if i < 736 then
  630 else 0))))))) else (if i < 790 then
  (if i < 763 then
  (if i < 750 then
  (if i < 743 then
  (if i < 740 then
  (if i < 738 then
  11 else 0) else 0) else 0) else (if i < 756 then
  0 else (if i < 759 then
  0 else (if i < 761 then
  0 else (if i < 762 then
  67 else 540))))) else (if i < 776 then
  0 else (if i < 783 then
  (if i < 779 then
  (if i < 777 then
  530 else 0) else 0) else 0))) else (if i < 816 then
  (if i < 803 then
  (if i < 796 then
  (if i < 793 then
  0 else (if i < 794 then
  70 else (if i < 795 then
  434 else 0))) else 0) else (if i < 809 then
  (if i < 806 then
  0 else (if i < 807 then
  0 else (if i < 808 then
  0 else 425))) else (if i < 812 then
  0 else (if i < 814 then
  0 else (if i < 815 then
  0 else 73))))) else (if i < 829 then
  (if i < 822 then
  (if i < 819 then
  (if i < 817 then
  548 else 0) else 0) else 0) else (if i < 836 then
  (if i < 832 then
  (if i < 830 then
  0 else (if i < 831 then
  231 else 0)) else 0) else 0))))))) else (if i < 1265 then
  (if i < 1054 then
  (if i < 948 then
  (if i < 895 then
  (if i < 869 then
  (if i < 856 then
  (if i < 849 then
  (if i < 846 then
  0 else (if i < 847 then
  0 else (if i < 848 then
  76 else 541))) else 0) else (if i < 862 then
  0 else (if i < 865 then
  (if i < 863 then
  468 else 0) else 0))) else (if i < 882 then
  (if i < 875 then
  0 else (if i < 878 then
  0 else (if i < 880 then
  (if i < 879 then
  0 else 79) else (if i < 881 then
  484 else 0)))) else (if i < 888 then
  0 else (if i < 891 then
  0 else (if i < 893 then
  0 else (if i < 894 then
  0 else 428)))))) else (if i < 921 then
  (if i < 908 then
  (if i < 901 then
  0 else (if i < 904 then
  (if i < 902 then
  0 else (if i < 903 then
  0 else 9)) else 0)) else (if i < 914 then
  0 else (if i < 917 then
  (if i < 915 then
  0 else (if i < 916 then
  0 else 3)) else (if i < 919 then
  (if i < 918 then
  595 else 0) else 0)))) else (if i < 934 then
  0 else (if i < 941 then
  (if i < 937 then
  (if i < 935 then
  5 else 0) else 0) else 0)))) else (if i < 1001 then
  (if i < 974 then
  (if i < 961 then
  (if i < 954 then
  (if i < 951 then
  (if i < 949 then
  0 else (if i < 950 then
  567 else 0)) else 0) else (if i < 957 then
  0 else (if i < 959 then
  0 else (if i < 960 then
  0 else 10)))) else (if i < 967 then
  (if i < 964 then
  (if i < 962 then
  0 else (if i < 963 then
  0 else 560)) else 0) else 0)) else (if i < 987 then
  0 else (if i < 994 then
  (if i < 990 then
  (if i < 988 then
  0 else (if i < 989 then
  80 else 458)) else 0) else 0))) else (if i < 1027 then
  (if i < 1014 then
  (if i < 1007 then
  (if i < 1004 then
  (if i < 1002 then
  0 else (if i < 1003 then
  0 else 474)) else (if i < 1005 then
  81 else 0)) else (if i < 1010 then
  0 else (if i < 1012 then
  (if i < 1011 then
  82 else 464) else 0))) else (if i < 1020 then
  0 else (if i < 1023 then
  0 else (if i < 1025 then
  0 else (if i < 1026 then
  454 else 83))))) else (if i < 1040 then
  0 else (if i < 1047 then
  (if i < 1043 then
  (if i < 1041 then
  0 else (if i < 1042 then
  0 else 84)) else (if i < 1045 then
  (if i < 1044 then
  187 else 0) else 0)) else 0))))) else (if i < 1159 then
  (if i < 1106 then
  (if i < 1080 then
  (if i < 1067 then
  (if i < 1060 then
  (if i < 1057 then
  0 else (if i < 1058 then
  394 else (if i < 1059 then
  85 else 0))) else 0) else (if i < 1073 then
  0 else (if i < 1076 then
  (if i < 1074 then
  0 else (if i < 1075 then
  86 else 440)) else 0))) else (if i < 1093 then
  (if i < 1086 then
  0 else (if i < 1089 then
  0 else (if i < 1091 then
  (if i < 1090 then
  431 else 87) else 0))) else 0)) else (if i < 1132 then
  (if i < 1119 then
  (if i < 1112 then
  (if i < 1109 then
  (if i < 1107 then
  88 else (if i < 1108 then
  421 else 0)) else 0) else 0) else (if i < 1125 then
  (if i < 1122 then
  (if i < 1120 then
  0 else (if i < 1121 then
  0 else 404)) else (if i < 1123 then
  131 else 0)) else 0)) else (if i < 1145 then
  (if i < 1138 then
  (if i < 1135 then
  (if i < 1133 then
  0 else (if i < 1134 then
  90 else 0)) else 0) else 0) else (if i < 1152 then
  (if i < 1148 then
  (if i < 1146 then
  0 else (if i < 1147 then
  0 else 91)) else (if i < 1150 then
  (if i < 1149 then
  432 else 0) else 0)) else 0)))) else (if i < 1212 then
  (if i < 1185 then
  (if i < 1172 then
  (if i < 1165 then
  0 else (if i < 1168 then
  (if i < 1166 then
  0 else (if i < 1167 then
  0 else 105)) else 0)) else (if i < 1178 then
  0 else (if i < 1181 then
  0 else (if i < 1183 then
  (if i < 1182 then
  106 else 221) else 0)))) else (if i < 1198 then
  0 else (if i < 1205 then
  (if i < 1201 then
  (if i < 1199 then
  120 else (if i < 1200 then
  362 else 0)) else 0) else (if i < 1208 then
  (if i < 1206 then
  0 else (if i < 1207 then
  20 else 0)) else 0)))) else (if i < 1238 then
  (if i < 1225 then
  (if i < 1218 then
  0 else (if i < 1221 then
  (if i < 1219 then
  0 else (if i < 1220 then
  0 else 126)) else (if i < 1223 then
  (if i < 1222 then
  542 else 0) else 0))) else 0) else (if i < 1251 then
  (if i < 1244 then
  (if i < 1241 then
  (if i < 1239 then
  0 else (if i < 1240 then
  0 else 35)) else 0) else 0) else (if i < 1258 then
  (if i < 1254 then
  0 else (if i < 1256 then
  (if i < 1255 then
  36 else 591) else 0)) else (if i < 1261 then
  0 else (if i < 1263 then
  (if i < 1262 then
  130 else 0) else 0)))))))) else (if i < 1476 then
  (if i < 1370 then
  (if i < 1317 then
  (if i < 1291 then
  (if i < 1278 then
  (if i < 1271 then
  0 else (if i < 1274 then
  0 else (if i < 1276 then
  (if i < 1275 then
  0 else 89) else (if i < 1277 then
  189 else 0)))) else 0) else (if i < 1304 then
  (if i < 1297 then
  (if i < 1294 then
  (if i < 1292 then
  0 else (if i < 1293 then
  0 else 145)) else 0) else 0) else (if i < 1310 then
  (if i < 1307 then
  0 else (if i < 1308 then
  146 else (if i < 1309 then
  237 else 0))) else 0))) else (if i < 1343 then
  (if i < 1330 then
  (if i < 1323 then
  0 else (if i < 1326 then
  (if i < 1324 then
  0 else (if i < 1325 then
  160 else 0)) else 0)) else (if i < 1336 then
  0 else (if i < 1339 then
  0 else (if i < 1341 then
  (if i < 1340 then
  198 else 0) else 0)))) else (if i < 1356 then
  0 else (if i < 1363 then
  (if i < 1359 then
  (if i < 1357 then
  0 else (if i < 1358 then
  92 else 441)) else 0) else 0)))) else (if i < 1423 then
  (if i < 1396 then
  (if i < 1383 then
  (if i < 1376 then
  (if i < 1373 then
  (if i < 1371 then
  0 else (if i < 1372 then
  0 else 399)) else 0) else 0) else (if i < 1389 then
  0 else (if i < 1392 then
  (if i < 1390 then
  0 else (if i < 1391 then
  0 else 107)) else (if i < 1394 then
  (if i < 1393 then
  381 else 0) else 0)))) else (if i < 1409 then
  (if i < 1402 then
  0 else (if i < 1405 then
  0 else (if i < 1407 then
  (if i < 1406 then
  0 else 222) else 0))) else 0)) else (if i < 1449 then
  (if i < 1436 then
  (if i < 1429 then
  (if i < 1426 then
  (if i < 1424 then
  315 else (if i < 1425 then
  121 else 0)) else 0) else (if i < 1432 then
  (if i < 1430 then
  0 else (if i < 1431 then
  22 else 559)) else 0)) else (if i < 1442 then
  0 else (if i < 1445 then
  0 else (if i < 1447 then
  (if i < 1446 then
  445 else 0) else 0)))) else (if i < 1462 then
  0 else (if i < 1469 then
  (if i < 1465 then
  (if i < 1463 then
  0 else (if i < 1464 then
  0 else 16)) else (if i < 1467 then
  (if i < 1466 then
  639 else 0) else 0)) else 0))))) else (if i < 1581 then
  (if i < 1528 then
  (if i < 1502 then
  (if i < 1489 then
  (if i < 1482 then
  (if i < 1479 then
  0 else (if i < 1480 then
  254 else 0)) else (if i < 1485 then
  0 else (if i < 1487 then
  (if i < 1486 then
  132 else 283) else 0))) else (if i < 1495 then
  0 else (if i < 1498 then
  0 else (if i < 1500 then
  0 else (if i < 1501 then
  396 else 0))))) else (if i < 1515 then
  0 else (if i < 1521 then
  (if i < 1518 then
  (if i < 1516 then
  0 else (if i < 1517 then
  0 else 147)) else (if i < 1519 then
  256 else 0)) else 0))) else (if i < 1554 then
  (if i < 1541 then
  (if i < 1534 then
  (if i < 1531 then
  0 else (if i < 1532 then
  0 else (if i < 1533 then
  188 else 0))) else 0) else (if i < 1547 then
  0 else (if i < 1550 then
  (if i < 1548 then
  0 else (if i < 1549 then
  0 else 219)) else 0))) else (if i < 1567 then
  (if i < 1560 then
  0 else (if i < 1563 then
  0 else (if i < 1565 then
  (if i < 1564 then
  0 else 161) else 0))) else 0))) else (if i < 1634 then
  (if i < 1607 then
  (if i < 1594 then
  (if i < 1587 then
  (if i < 1584 then
  0 else (if i < 1585 then
  0 else (if i < 1586 then
  93 else 0))) else 0) else (if i < 1600 then
  (if i < 1597 then
  0 else (if i < 1598 then
  0 else (if i < 1599 then
  0 else 119))) else (if i < 1603 then
  (if i < 1601 then
  405 else 0) else 0))) else (if i < 1620 then
  (if i < 1613 then
  0 else (if i < 1616 then
  0 else (if i < 1618 then
  0 else (if i < 1619 then
  0 else 108)))) else (if i < 1627 then
  0 else (if i < 1630 then
  0 else (if i < 1632 then
  0 else (if i < 1633 then
  0 else 109)))))) else (if i < 1660 then
  (if i < 1647 then
  (if i < 1640 then
  (if i < 1637 then
  (if i < 1635 then
  180 else 0) else 0) else (if i < 1643 then
  (if i < 1641 then
  149 else (if i < 1642 then
  181 else 0)) else 0)) else (if i < 1653 then
  0 else (if i < 1656 then
  (if i < 1654 then
  0 else (if i < 1655 then
  162 else 0)) else 0))) else (if i < 1673 then
  (if i < 1666 then
  0 else (if i < 1669 then
  0 else (if i < 1671 then
  (if i < 1670 then
  201 else 0) else 0))) else 0))))))) else (if i < 2531 then
  (if i < 2109 then
  (if i < 1898 then
  (if i < 1792 then
  (if i < 1739 then
  (if i < 1713 then
  (if i < 1700 then
  (if i < 1693 then
  (if i < 1690 then
  (if i < 1688 then
  0 else (if i < 1689 then
  34 else 0)) else 0) else 0) else (if i < 1706 then
  (if i < 1703 then
  (if i < 1701 then
  0 else (if i < 1702 then
  0 else 24)) else (if i < 1704 then
  241 else 0)) else 0)) else (if i < 1726 then
  (if i < 1719 then
  0 else (if i < 1722 then
  0 else (if i < 1724 then
  (if i < 1723 then
  38 else 0) else 0))) else (if i < 1732 then
  0 else (if i < 1735 then
  0 else (if i < 1737 then
  (if i < 1736 then
  0 else 39) else (if i < 1738 then
  176 else 0)))))) else (if i < 1765 then
  (if i < 1752 then
  (if i < 1745 then
  (if i < 1742 then
  (if i < 1740 then
  0 else (if i < 1741 then
  0 else 133)) else 0) else 0) else (if i < 1758 then
  (if i < 1755 then
  0 else (if i < 1756 then
  134 else (if i < 1757 then
  305 else 0))) else 0)) else (if i < 1778 then
  (if i < 1771 then
  0 else (if i < 1774 then
  (if i < 1772 then
  0 else (if i < 1773 then
  0 else 148)) else 0)) else (if i < 1785 then
  0 else (if i < 1788 then
  (if i < 1786 then
  0 else (if i < 1787 then
  0 else 122)) else (if i < 1790 then
  (if i < 1789 then
  177 else 0) else 0)))))) else (if i < 1845 then
  (if i < 1818 then
  (if i < 1805 then
  0 else (if i < 1811 then
  (if i < 1808 then
  0 else (if i < 1809 then
  0 else (if i < 1810 then
  95 else 410))) else 0)) else (if i < 1831 then
  (if i < 1824 then
  0 else (if i < 1827 then
  (if i < 1825 then
  374 else 0) else 0)) else (if i < 1838 then
  0 else (if i < 1841 then
  0 else (if i < 1843 then
  0 else (if i < 1844 then
  110 else 233)))))) else (if i < 1871 then
  (if i < 1858 then
  0 else (if i < 1864 then
  (if i < 1861 then
  (if i < 1859 then
  391 else 0) else 0) else (if i < 1867 then
  (if i < 1865 then
  0 else (if i < 1866 then
  240 else 15)) else 0))) else (if i < 1884 then
  (if i < 1877 then
  0 else (if i < 1880 then
  (if i < 1878 then
  0 else (if i < 1879 then
  0 else 192)) else 0)) else (if i < 1891 then
  0 else (if i < 1894 then
  0 else (if i < 1896 then
  (if i < 1895 then
  163 else 0) else 0))))))) else (if i < 2003 then
  (if i < 1950 then
  (if i < 1924 then
  (if i < 1911 then
  0 else (if i < 1917 then
  (if i < 1914 then
  (if i < 1912 then
  0 else (if i < 1913 then
  12 else 631)) else 0) else 0)) else (if i < 1937 then
  (if i < 1930 then
  (if i < 1927 then
  0 else (if i < 1928 then
  566 else 0)) else 0) else (if i < 1943 then
  0 else (if i < 1946 then
  0 else (if i < 1948 then
  (if i < 1947 then
  63 else 171) else 0))))) else (if i < 1976 then
  (if i < 1963 then
  (if i < 1956 then
  0 else (if i < 1959 then
  0 else (if i < 1961 then
  0 else (if i < 1962 then
  565 else 0)))) else (if i < 1969 then
  (if i < 1966 then
  (if i < 1964 then
  0 else (if i < 1965 then
  0 else 135)) else (if i < 1967 then
  287 else 0)) else 0)) else (if i < 1989 then
  (if i < 1982 then
  (if i < 1979 then
  0 else (if i < 1980 then
  0 else (if i < 1981 then
  263 else 0))) else 0) else (if i < 1996 then
  0 else (if i < 1999 then
  (if i < 1997 then
  0 else (if i < 1998 then
  150 else 194)) else 0))))) else (if i < 2056 then
  (if i < 2029 then
  (if i < 2016 then
  (if i < 2009 then
  0 else (if i < 2012 then
  0 else (if i < 2014 then
  (if i < 2013 then
  174 else 0) else 0))) else 0) else (if i < 2042 then
  (if i < 2035 then
  0 else (if i < 2038 then
  (if i < 2036 then
  0 else (if i < 2037 then
  0 else 100)) else 0)) else (if i < 2049 then
  0 else (if i < 2052 then
  (if i < 2050 then
  0 else (if i < 2051 then
  0 else 97)) else (if i < 2054 then
  (if i < 2053 then
  419 else 0) else 0))))) else (if i < 2082 then
  (if i < 2069 then
  (if i < 2062 then
  (if i < 2059 then
  0 else (if i < 2060 then
  0 else (if i < 2061 then
  0 else 111))) else 0) else (if i < 2075 then
  0 else (if i < 2078 then
  (if i < 2076 then
  112 else (if i < 2077 then
  199 else 0)) else 0))) else (if i < 2095 then
  (if i < 2088 then
  0 else (if i < 2091 then
  0 else (if i < 2093 then
  (if i < 2092 then
  0 else 124) else (if i < 2094 then
  318 else 0)))) else (if i < 2102 then
  0 else (if i < 2105 then
  (if i < 2103 then
  0 else (if i < 2104 then
  151 else 0)) else 0))))))) else (if i < 2320 then
  (if i < 2214 then
  (if i < 2161 then
  (if i < 2135 then
  (if i < 2122 then
  (if i < 2115 then
  0 else (if i < 2118 then
  (if i < 2116 then
  0 else (if i < 2117 then
  0 else 152)) else (if i < 2120 then
  (if i < 2119 then
  186 else 0) else 0))) else (if i < 2128 then
  0 else (if i < 2131 then
  0 else (if i < 2133 then
  0 else (if i < 2134 then
  0 else 164))))) else (if i < 2148 then
  0 else (if i < 2154 then
  (if i < 2151 then
  (if i < 2149 then
  0 else (if i < 2150 then
  213 else 0)) else 0) else 0))) else (if i < 2187 then
  (if i < 2174 then
  (if i < 2167 then
  0 else (if i < 2170 then
  0 else (if i < 2172 then
  (if i < 2171 then
  26 else 0) else 0))) else (if i < 2180 then
  0 else (if i < 2183 then
  0 else (if i < 2185 then
  (if i < 2184 then
  0 else 27) else (if i < 2186 then
  637 else 0))))) else (if i < 2200 then
  0 else (if i < 2207 then
  (if i < 2203 then
  0 else (if i < 2205 then
  (if i < 2204 then
  0 else 41) else 0)) else 0)))) else (if i < 2267 then
  (if i < 2240 then
  (if i < 2227 then
  (if i < 2220 then
  (if i < 2217 then
  0 else (if i < 2218 then
  0 else (if i < 2219 then
  42 else 226))) else (if i < 2223 then
  (if i < 2221 then
  0 else (if i < 2222 then
  136 else 0)) else 0)) else (if i < 2233 then
  0 else (if i < 2236 then
  (if i < 2234 then
  0 else (if i < 2235 then
  0 else 137)) else (if i < 2238 then
  (if i < 2237 then
  220 else 0) else 0)))) else (if i < 2253 then
  0 else (if i < 2260 then
  0 else (if i < 2263 then
  (if i < 2261 then
  0 else (if i < 2262 then
  98 else 408)) else 0)))) else (if i < 2293 then
  (if i < 2280 then
  (if i < 2273 then
  0 else (if i < 2276 then
  0 else (if i < 2278 then
  (if i < 2277 then
  225 else 0) else 0))) else (if i < 2286 then
  (if i < 2283 then
  0 else (if i < 2284 then
  0 else (if i < 2285 then
  0 else 113))) else (if i < 2289 then
  (if i < 2287 then
  400 else 0) else 0))) else (if i < 2306 then
  (if i < 2299 then
  0 else (if i < 2302 then
  (if i < 2300 then
  0 else (if i < 2301 then
  204 else 0)) else 0)) else (if i < 2313 then
  0 else (if i < 2316 then
  0 else (if i < 2318 then
  (if i < 2317 then
  0 else 336) else (if i < 2319 then
  125 else 0)))))))) else (if i < 2425 then
  (if i < 2372 then
  (if i < 2346 then
  (if i < 2333 then
  (if i < 2326 then
  0 else (if i < 2329 then
  (if i < 2327 then
  0 else (if i < 2328 then
  153 else 197)) else 0)) else (if i < 2339 then
  0 else (if i < 2342 then
  0 else (if i < 2344 then
  (if i < 2343 then
  193 else 0) else 0)))) else (if i < 2359 then
  0 else (if i < 2365 then
  (if i < 2362 then
  (if i < 2360 then
  203 else 0) else 0) else 0))) else (if i < 2398 then
  (if i < 2385 then
  (if i < 2378 then
  (if i < 2375 then
  (if i < 2373 then
  0 else (if i < 2374 then
  0 else 165)) else 0) else 0) else (if i < 2391 then
  0 else (if i < 2394 then
  0 else (if i < 2396 then
  (if i < 2395 then
  28 else 582) else 0)))) else (if i < 2411 then
  (if i < 2404 then
  0 else (if i < 2407 then
  0 else (if i < 2409 then
  0 else (if i < 2410 then
  642 else 0)))) else 0))) else (if i < 2478 then
  (if i < 2451 then
  (if i < 2438 then
  (if i < 2431 then
  (if i < 2428 then
  0 else (if i < 2429 then
  43 else (if i < 2430 then
  577 else 0))) else 0) else (if i < 2444 then
  (if i < 2441 then
  0 else (if i < 2442 then
  0 else (if i < 2443 then
  0 else 616))) else (if i < 2447 then
  (if i < 2445 then
  0 else (if i < 2446 then
  138 else 273)) else 0))) else (if i < 2464 then
  (if i < 2457 then
  0 else (if i < 2460 then
  0 else (if i < 2462 then
  (if i < 2461 then
  195 else 0) else 0))) else 0)) else (if i < 2504 then
  (if i < 2491 then
  (if i < 2484 then
  0 else (if i < 2487 then
  0 else (if i < 2489 then
  0 else (if i < 2490 then
  99 else 0)))) else (if i < 2497 then
  0 else (if i < 2500 then
  0 else (if i < 2502 then
  0 else (if i < 2503 then
  0 else 96))))) else (if i < 2517 then
  (if i < 2510 then
  (if i < 2507 then
  (if i < 2505 then
  433 else 0) else 0) else (if i < 2513 then
  0 else (if i < 2515 then
  (if i < 2514 then
  114 else 0) else 0))) else (if i < 2524 then
  0 else (if i < 2527 then
  0 else (if i < 2529 then
  (if i < 2528 then
  115 else 312) else 0))))))))) else (if i < 2953 then
  (if i < 2742 then
  (if i < 2636 then
  (if i < 2583 then
  (if i < 2557 then
  (if i < 2544 then
  0 else (if i < 2550 then
  (if i < 2547 then
  (if i < 2545 then
  21 else (if i < 2546 then
  179 else 0)) else 0) else (if i < 2553 then
  (if i < 2551 then
  0 else (if i < 2552 then
  139 else 0)) else 0))) else (if i < 2570 then
  (if i < 2563 then
  0 else (if i < 2566 then
  (if i < 2564 then
  0 else (if i < 2565 then
  0 else 140)) else (if i < 2568 then
  (if i < 2567 then
  277 else 0) else 0))) else 0)) else (if i < 2609 then
  (if i < 2596 then
  (if i < 2589 then
  (if i < 2586 then
  (if i < 2584 then
  154 else 0) else 0) else 0) else (if i < 2602 then
  (if i < 2599 then
  (if i < 2597 then
  0 else (if i < 2598 then
  155 else 211)) else 0) else 0)) else (if i < 2622 then
  (if i < 2615 then
  (if i < 2612 then
  0 else (if i < 2613 then
  0 else (if i < 2614 then
  0 else 166))) else 0) else (if i < 2629 then
  0 else (if i < 2632 then
  (if i < 2630 then
  173 else 0) else 0))))) else (if i < 2689 then
  (if i < 2662 then
  (if i < 2649 then
  0 else (if i < 2655 then
  (if i < 2652 then
  0 else (if i < 2653 then
  29 else 0)) else 0)) else (if i < 2675 then
  (if i < 2668 then
  (if i < 2665 then
  0 else (if i < 2666 then
  0 else (if i < 2667 then
  30 else 451))) else 0) else (if i < 2682 then
  (if i < 2678 then
  (if i < 2676 then
  0 else (if i < 2677 then
  44 else 0)) else 0) else 0))) else (if i < 2715 then
  (if i < 2702 then
  (if i < 2695 then
  (if i < 2692 then
  (if i < 2690 then
  0 else (if i < 2691 then
  45 else 580)) else 0) else 0) else (if i < 2708 then
  0 else (if i < 2711 then
  0 else (if i < 2713 then
  0 else (if i < 2714 then
  101 else 183))))) else (if i < 2728 then
  0 else (if i < 2735 then
  (if i < 2731 then
  (if i < 2729 then
  414 else 0) else 0) else (if i < 2738 then
  (if i < 2736 then
  0 else (if i < 2737 then
  0 else 116)) else (if i < 2740 then
  (if i < 2739 then
  178 else 0) else 0))))))) else (if i < 2847 then
  (if i < 2794 then
  (if i < 2768 then
  (if i < 2755 then
  (if i < 2748 then
  0 else (if i < 2751 then
  0 else (if i < 2753 then
  (if i < 2752 then
  0 else 331) else 0))) else 0) else (if i < 2781 then
  (if i < 2774 then
  (if i < 2771 then
  (if i < 2769 then
  0 else (if i < 2770 then
  456 else 127)) else 0) else (if i < 2777 then
  (if i < 2775 then
  0 else (if i < 2776 then
  141 else 208)) else 0)) else (if i < 2787 then
  0 else (if i < 2790 then
  0 else (if i < 2792 then
  (if i < 2791 then
  266 else 0) else 0))))) else (if i < 2820 then
  (if i < 2807 then
  0 else (if i < 2813 then
  (if i < 2810 then
  (if i < 2808 then
  25 else (if i < 2809 then
  232 else 0)) else 0) else 0)) else (if i < 2833 then
  (if i < 2826 then
  (if i < 2823 then
  (if i < 2821 then
  0 else (if i < 2822 then
  0 else 235)) else 0) else 0) else (if i < 2840 then
  (if i < 2836 then
  0 else (if i < 2838 then
  0 else (if i < 2839 then
  0 else 206))) else 0)))) else (if i < 2900 then
  (if i < 2873 then
  (if i < 2860 then
  (if i < 2853 then
  0 else (if i < 2856 then
  (if i < 2854 then
  0 else (if i < 2855 then
  167 else 0)) else 0)) else 0) else (if i < 2886 then
  (if i < 2879 then
  (if i < 2876 then
  0 else (if i < 2877 then
  31 else (if i < 2878 then
  558 else 0))) else 0) else (if i < 2893 then
  (if i < 2889 then
  0 else (if i < 2891 then
  0 else (if i < 2892 then
  614 else 0))) else 0))) else (if i < 2926 then
  (if i < 2913 then
  (if i < 2906 then
  (if i < 2903 then
  (if i < 2901 then
  46 else (if i < 2902 then
  603 else 0)) else 0) else 0) else (if i < 2919 then
  (if i < 2916 then
  (if i < 2914 then
  0 else (if i < 2915 then
  0 else 556)) else 0) else 0)) else (if i < 2939 then
  (if i < 2932 then
  (if i < 2929 then
  0 else (if i < 2930 then
  0 else (if i < 2931 then
  0 else 102))) else 0) else (if i < 2946 then
  (if i < 2942 then
  0 else (if i < 2944 then
  0 else (if i < 2945 then
  0 else 103))) else (if i < 2949 then
  (if i < 2947 then
  205 else 0) else 0))))))) else (if i < 3164 then
  (if i < 3058 then
  (if i < 3005 then
  (if i < 2979 then
  (if i < 2966 then
  (if i < 2959 then
  0 else (if i < 2962 then
  0 else (if i < 2964 then
  0 else (if i < 2965 then
  0 else 2)))) else 0) else (if i < 2992 then
  (if i < 2985 then
  (if i < 2982 then
  (if i < 2980 then
  118 else (if i < 2981 then
  182 else 0)) else 0) else 0) else (if i < 2998 then
  (if i < 2995 then
  0 else (if i < 2996 then
  0 else (if i < 2997 then
  128 else 301))) else 0))) else (if i < 3031 then
  (if i < 3018 then
  (if i < 3011 then
  (if i < 3008 then
  0 else (if i < 3009 then
  47 else 0)) else 0) else (if i < 3024 then
  (if i < 3021 then
  0 else (if i < 3022 then
  0 else (if i < 3023 then
  48 else 588))) else 0)) else (if i < 3044 then
  (if i < 3037 then
  (if i < 3034 then
  (if i < 3032 then
  142 else 0) else 0) else 0) else (if i < 3051 then
  (if i < 3047 then
  (if i < 3045 then
  0 else (if i < 3046 then
  143 else 210)) else 0) else 0)))) else (if i < 3111 then
  (if i < 3084 then
  (if i < 3071 then
  (if i < 3064 then
  (if i < 3061 then
  0 else (if i < 3062 then
  0 else (if i < 3063 then
  0 else 157))) else 0) else (if i < 3077 then
  0 else (if i < 3080 then
  (if i < 3078 then
  158 else (if i < 3079 then
  230 else 0)) else 0))) else (if i < 3097 then
  (if i < 3090 then
  0 else (if i < 3093 then
  0 else (if i < 3095 then
  (if i < 3094 then
  0 else 168) else 0))) else (if i < 3104 then
  0 else (if i < 3107 then
  0 else (if i < 3109 then
  0 else (if i < 3110 then
  207 else 0)))))) else (if i < 3137 then
  (if i < 3124 then
  0 else (if i < 3130 then
  0 else (if i < 3133 then
  0 else (if i < 3135 then
  (if i < 3134 then
  0 else 32) else 0)))) else (if i < 3150 then
  (if i < 3143 then
  0 else (if i < 3146 then
  0 else (if i < 3148 then
  0 else (if i < 3149 then
  33 else 634)))) else (if i < 3157 then
  (if i < 3153 then
  0 else (if i < 3155 then
  0 else (if i < 3156 then
  104 else 351))) else 0))))) else (if i < 3269 then
  (if i < 3216 then
  (if i < 3190 then
  (if i < 3177 then
  (if i < 3170 then
  0 else (if i < 3173 then
  (if i < 3171 then
  217 else 0) else 0)) else (if i < 3183 then
  0 else (if i < 3186 then
  0 else (if i < 3188 then
  0 else (if i < 3189 then
  0 else 94))))) else (if i < 3203 then
  (if i < 3196 then
  (if i < 3193 then
  (if i < 3191 then
  457 else 0) else 0) else 0) else (if i < 3209 then
  (if i < 3206 then
  (if i < 3204 then
  0 else (if i < 3205 then
  402 else 0)) else 0) else 0))) else (if i < 3242 then
  (if i < 3229 then
  (if i < 3222 then
  (if i < 3219 then
  0 else (if i < 3220 then
  0 else (if i < 3221 then
  0 else 295))) else (if i < 3225 then
  (if i < 3223 then
  129 else 0) else 0)) else (if i < 3235 then
  (if i < 3232 then
  0 else (if i < 3233 then
  49 else (if i < 3234 then
  244 else 0))) else 0)) else (if i < 3255 then
  (if i < 3248 then
  (if i < 3245 then
  0 else (if i < 3246 then
  0 else (if i < 3247 then
  0 else 190))) else 0) else (if i < 3262 then
  (if i < 3258 then
  (if i < 3256 then
  144 else (if i < 3257 then
  251 else 0)) else 0) else 0)))) else (if i < 3322 then
  (if i < 3295 then
  (if i < 3282 then
  (if i < 3275 then
  (if i < 3272 then
  (if i < 3270 then
  0 else (if i < 3271 then
  170 else 0)) else 0) else 0) else (if i < 3288 then
  (if i < 3285 then
  0 else (if i < 3286 then
  0 else (if i < 3287 then
  0 else 159))) else (if i < 3291 then
  (if i < 3289 then
  212 else 0) else 0))) else (if i < 3308 then
  (if i < 3301 then
  0 else (if i < 3304 then
  (if i < 3302 then
  0 else (if i < 3303 then
  202 else 0)) else 0)) else (if i < 3315 then
  0 else (if i < 3318 then
  0 else (if i < 3320 then
  (if i < 3319 then
  0 else 216) else 0))))) else (if i < 3348 then
  (if i < 3335 then
  (if i < 3328 then
  0 else (if i < 3331 then
  0 else (if i < 3333 then
  0 else (if i < 3334 then
  0 else 169)))) else 0) else (if i < 3361 then
  (if i < 3354 then
  0 else (if i < 3357 then
  0 else (if i < 3359 then
  (if i < 3358 then
  0 else 23) else (if i < 3360 then
  606 else 0)))) else (if i < 3368 then
  0 else (if i < 3371 then
  0 else (if i < 3373 then
  0 else (if i < 3374 then
  246 else 0))))))))))))

def witness : Box 15 := fun x y z => entries ((x.val*15+y.val)*15+z.val)

def lines (i : ℕ) : Line 15 :=
  (if i < 337 then
  (if i < 168 then
  (if i < 84 then
  (if i < 42 then
  (if i < 21 then
  (if i < 10 then
  (if i < 5 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (2,0,0)) else (if i < 3 then
  (2,13,2) else (if i < 4 then
  (1,4,1) else (0,1,4)))) else (if i < 7 then
  (if i < 6 then
  (2,4,2) else (1,0,4)) else (if i < 8 then
  (1,2,0) else (if i < 9 then
  (2,3,3) else (2,4,0))))) else (if i < 15 then
  (if i < 12 then
  (if i < 11 then
  (1,4,0) else (1,3,2)) else (if i < 13 then
  (0,7,7) else (if i < 14 then
  (0,1,0) else (0,2,2)))) else (if i < 18 then
  (if i < 16 then
  (1,8,6) else (if i < 17 then
  (0,7,9) else (1,2,4))) else (if i < 19 then
  (2,2,2) else (if i < 20 then
  (0,2,3) else (2,5,5)))))) else (if i < 31 then
  (if i < 26 then
  (if i < 23 then
  (if i < 22 then
  (1,11,9) else (0,5,5)) else (if i < 24 then
  (0,13,13) else (if i < 25 then
  (1,7,7) else (0,7,2)))) else (if i < 28 then
  (if i < 27 then
  (2,9,9) else (1,9,9)) else (if i < 29 then
  (0,9,9) else (if i < 30 then
  (2,11,11) else (1,11,11))))) else (if i < 36 then
  (if i < 33 then
  (if i < 32 then
  (0,11,11) else (2,13,13)) else (if i < 34 then
  (1,13,13) else (if i < 35 then
  (2,7,7) else (2,5,7)))) else (if i < 39 then
  (if i < 37 then
  (1,5,9) else (if i < 38 then
  (0,0,4) else (2,7,9))) else (if i < 40 then
  (1,7,11) else (if i < 41 then
  (1,0,7) else (2,9,11))))))) else (if i < 63 then
  (if i < 52 then
  (if i < 47 then
  (if i < 44 then
  (if i < 43 then
  (1,9,13) else (0,11,13)) else (if i < 45 then
  (2,11,13) else (if i < 46 then
  (1,11,5) else (0,13,5)))) else (if i < 49 then
  (if i < 48 then
  (2,13,5) else (1,13,7)) else (if i < 50 then
  (0,5,7) else (if i < 51 then
  (2,0,5) else (1,0,9))))) else (if i < 57 then
  (if i < 54 then
  (if i < 53 then
  (0,5,9) else (2,0,7)) else (if i < 55 then
  (1,0,11) else (if i < 56 then
  (0,7,11) else (2,0,9)))) else (if i < 60 then
  (if i < 58 then
  (1,0,13) else (if i < 59 then
  (0,9,13) else (2,0,11))) else (if i < 61 then
  (1,0,5) else (if i < 62 then
  (0,11,5) else (2,0,13)))))) else (if i < 73 then
  (if i < 68 then
  (if i < 65 then
  (if i < 64 then
  (0,9,11) else (0,13,7)) else (if i < 66 then
  (2,2,5) else (if i < 67 then
  (1,2,11) else (0,5,11)))) else (if i < 70 then
  (if i < 69 then
  (2,2,7) else (1,2,13)) else (if i < 71 then
  (0,7,13) else (if i < 72 then
  (2,2,9) else (1,2,5))))) else (if i < 78 then
  (if i < 75 then
  (if i < 74 then
  (0,9,5) else (2,2,11)) else (if i < 76 then
  (1,2,7) else (if i < 77 then
  (0,11,7) else (2,2,13)))) else (if i < 81 then
  (if i < 79 then
  (2,2,1) else (if i < 80 then
  (0,13,9) else (0,5,13))) else (if i < 82 then
  (0,6,14) else (if i < 83 then
  (0,7,5) else (0,8,6)))))))) else (if i < 126 then
  (if i < 105 then
  (if i < 94 then
  (if i < 89 then
  (if i < 86 then
  (if i < 85 then
  (0,9,7) else (0,10,8)) else (if i < 87 then
  (0,11,9) else (if i < 88 then
  (0,12,10) else (0,13,11)))) else (if i < 91 then
  (if i < 90 then
  (1,5,0) else (2,5,0)) else (if i < 92 then
  (1,5,7) else (if i < 93 then
  (0,0,7) else (2,7,0))))) else (if i < 99 then
  (if i < 96 then
  (if i < 95 then
  (0,2,9) else (0,0,9)) else (if i < 97 then
  (1,11,13) else (if i < 98 then
  (1,9,11) else (0,0,11)))) else (if i < 102 then
  (if i < 100 then
  (2,11,0) else (if i < 101 then
  (2,9,0) else (0,0,13))) else (if i < 103 then
  (2,13,0) else (if i < 104 then
  (1,13,5) else (0,0,5)))))) else (if i < 115 then
  (if i < 110 then
  (if i < 107 then
  (if i < 106 then
  (2,5,2) else (1,5,11)) else (if i < 108 then
  (0,2,11) else (if i < 109 then
  (2,7,2) else (1,7,13)))) else (if i < 112 then
  (if i < 111 then
  (0,2,13) else (2,9,2)) else (if i < 113 then
  (1,9,5) else (if i < 114 then
  (0,2,5) else (2,11,2))))) else (if i < 120 then
  (if i < 117 then
  (if i < 116 then
  (1,11,7) else (0,2,7)) else (if i < 118 then
  (1,2,9) else (if i < 119 then
  (1,13,9) else (1,7,9)))) else (if i < 123 then
  (if i < 121 then
  (1,5,13) else (if i < 122 then
  (1,6,14) else (1,7,2))) else (if i < 124 then
  (0,3,1) else (if i < 125 then
  (1,9,7) else (1,10,8))))))) else (if i < 147 then
  (if i < 136 then
  (if i < 131 then
  (if i < 128 then
  (if i < 127 then
  (1,5,5) else (1,12,10)) else (if i < 129 then
  (1,13,11) else (if i < 130 then
  (1,14,12) else (2,5,9)))) else (if i < 133 then
  (if i < 132 then
  (0,14,12) else (0,9,0)) else (if i < 134 then
  (2,7,11) else (if i < 135 then
  (1,7,0) else (0,11,0))))) else (if i < 141 then
  (if i < 138 then
  (if i < 137 then
  (2,9,13) else (1,9,0)) else (if i < 139 then
  (0,13,0) else (if i < 140 then
  (2,11,5) else (1,11,0)))) else (if i < 144 then
  (if i < 142 then
  (0,5,0) else (if i < 143 then
  (2,13,7) else (1,13,0))) else (if i < 145 then
  (0,7,0) else (if i < 146 then
  (2,5,11) else (1,5,2)))))) else (if i < 157 then
  (if i < 152 then
  (if i < 149 then
  (if i < 148 then
  (0,11,2) else (2,7,13)) else (if i < 150 then
  (1,7,5) else (if i < 151 then
  (0,13,2) else (2,9,5)))) else (if i < 154 then
  (if i < 153 then
  (1,9,2) else (0,5,2)) else (if i < 155 then
  (2,11,7) else (if i < 156 then
  (1,11,2) else (2,0,1))))) else (if i < 162 then
  (if i < 159 then
  (if i < 158 then
  (2,13,9) else (1,13,2)) else (if i < 160 then
  (0,9,2) else (if i < 161 then
  (2,5,13) else (2,6,14)))) else (if i < 165 then
  (if i < 163 then
  (2,7,5) else (if i < 164 then
  (2,8,6) else (2,9,7))) else (if i < 166 then
  (2,10,8) else (if i < 167 then
  (2,11,9) else (2,12,10))))))))) else (if i < 252 then
  (if i < 210 then
  (if i < 189 then
  (if i < 178 then
  (if i < 173 then
  (if i < 170 then
  (if i < 169 then
  (2,13,11) else (2,14,12)) else (if i < 171 then
  (2,14,8) else (if i < 172 then
  (1,8,12) else (0,10,14)))) else (if i < 175 then
  (if i < 174 then
  (2,11,10) else (2,8,14)) else (if i < 176 then
  (1,0,3) else (if i < 177 then
  (0,10,12) else (0,14,3))))) else (if i < 183 then
  (if i < 180 then
  (if i < 179 then
  (1,12,8) else (1,11,10)) else (if i < 181 then
  (0,3,14) else (if i < 182 then
  (1,7,6) else (0,3,10)))) else (if i < 186 then
  (if i < 184 then
  (1,12,14) else (if i < 185 then
  (1,13,10) else (0,14,10))) else (if i < 187 then
  (0,6,3) else (if i < 188 then
  (0,9,8) else (2,6,12)))))) else (if i < 199 then
  (if i < 194 then
  (if i < 191 then
  (if i < 190 then
  (0,10,1) else (2,14,6)) else (if i < 192 then
  (2,1,6) else (if i < 193 then
  (2,8,5) else (2,10,6)))) else (if i < 196 then
  (if i < 195 then
  (1,8,3) else (2,10,14)) else (if i < 197 then
  (0,4,6) else (if i < 198 then
  (1,10,3) else (2,5,14))))) else (if i < 204 then
  (if i < 201 then
  (if i < 200 then
  (0,3,6) else (2,11,4)) else (if i < 202 then
  (2,7,6) else (if i < 203 then
  (2,14,10) else (2,10,7)))) else (if i < 207 then
  (if i < 205 then
  (2,10,3) else (if i < 206 then
  (0,1,6) else (2,12,9))) else (if i < 208 then
  (2,13,12) else (if i < 209 then
  (1,12,1) else (0,9,12))))))) else (if i < 231 then
  (if i < 220 then
  (if i < 215 then
  (if i < 212 then
  (if i < 211 then
  (0,8,1) else (0,8,3)) else (if i < 213 then
  (1,14,3) else (if i < 214 then
  (2,9,8) else (1,7,12)))) else (if i < 217 then
  (if i < 216 then
  (2,7,10) else (2,14,11)) else (if i < 218 then
  (2,14,1) else (if i < 219 then
  (1,1,14) else (2,6,13))))) else (if i < 225 then
  (if i < 222 then
  (if i < 221 then
  (0,14,1) else (0,3,12)) else (if i < 223 then
  (2,6,3) else (if i < 224 then
  (0,12,8) else (0,14,8)))) else (if i < 228 then
  (if i < 226 then
  (2,10,1) else (if i < 227 then
  (0,12,14) else (0,8,12))) else (if i < 229 then
  (1,0,14) else (if i < 230 then
  (2,0,10) else (0,10,3)))))) else (if i < 241 then
  (if i < 236 then
  (if i < 233 then
  (if i < 232 then
  (2,3,10) else (1,12,3)) else (if i < 234 then
  (1,8,14) else (if i < 235 then
  (2,8,9) else (2,12,8)))) else (if i < 238 then
  (if i < 237 then
  (1,1,3) else (0,12,3)) else (if i < 239 then
  (0,6,7) else (if i < 240 then
  (1,14,7) else (1,8,5))))) else (if i < 246 then
  (if i < 243 then
  (if i < 242 then
  (0,8,8) else (0,6,9)) else (if i < 244 then
  (1,1,9) else (if i < 245 then
  (1,14,8) else (2,1,14)))) else (if i < 249 then
  (if i < 247 then
  (2,14,14) else (if i < 248 then
  (0,3,2) else (2,3,2))) else (if i < 250 then
  (2,1,1) else (if i < 251 then
  (2,3,0) else (1,14,1)))))))) else (if i < 294 then
  (if i < 273 then
  (if i < 262 then
  (if i < 257 then
  (if i < 254 then
  (if i < 253 then
  (1,3,4) else (0,2,4)) else (if i < 255 then
  (2,6,8) else (if i < 256 then
  (2,8,4) else (1,6,3)))) else (if i < 259 then
  (if i < 258 then
  (2,12,7) else (1,3,3)) else (if i < 260 then
  (0,0,3) else (if i < 261 then
  (1,12,2) else (1,1,2))))) else (if i < 267 then
  (if i < 264 then
  (if i < 263 then
  (1,2,10) else (2,8,12)) else (if i < 265 then
  (2,0,14) else (if i < 266 then
  (2,7,8) else (2,12,6)))) else (if i < 270 then
  (if i < 268 then
  (1,9,14) else (if i < 269 then
  (2,9,12) else (1,14,13))) else (if i < 271 then
  (1,6,9) else (if i < 272 then
  (2,4,9) else (1,4,8)))))) else (if i < 283 then
  (if i < 278 then
  (if i < 275 then
  (if i < 274 then
  (1,10,1) else (0,9,14)) else (if i < 276 then
  (1,7,8) else (if i < 277 then
  (2,1,9) else (0,6,1)))) else (if i < 280 then
  (if i < 279 then
  (2,5,10) else (0,14,13)) else (if i < 281 then
  (1,0,12) else (if i < 282 then
  (2,0,8) else (0,0,14))))) else (if i < 288 then
  (if i < 285 then
  (if i < 284 then
  (1,6,1) else (2,12,0)) else (if i < 286 then
  (0,14,7) else (if i < 287 then
  (1,0,8) else (1,8,1)))) else (if i < 291 then
  (if i < 289 then
  (1,7,14) else (if i < 290 then
  (2,7,3) else (0,8,9))) else (if i < 292 then
  (0,5,8) else (if i < 293 then
  (0,2,8) else (2,14,5))))))) else (if i < 315 then
  (if i < 304 then
  (if i < 299 then
  (if i < 296 then
  (if i < 295 then
  (2,12,2) else (1,14,11)) else (if i < 297 then
  (0,14,2) else (if i < 298 then
  (1,2,8) else (2,2,12)))) else (if i < 301 then
  (if i < 300 then
  (2,7,14) else (2,13,3)) else (if i < 302 then
  (1,13,12) else (if i < 303 then
  (2,2,14) else (0,10,5))))) else (if i < 309 then
  (if i < 306 then
  (if i < 305 then
  (1,3,5) else (0,12,1)) else (if i < 307 then
  (0,4,10) else (if i < 308 then
  (1,13,6) else (2,13,1)))) else (if i < 312 then
  (if i < 310 then
  (1,1,7) else (if i < 311 then
  (1,9,6) else (2,9,3))) else (if i < 313 then
  (0,3,8) else (if i < 314 then
  (0,8,0) else (1,14,0)))))) else (if i < 326 then
  (if i < 320 then
  (if i < 317 then
  (if i < 316 then
  (1,6,13) else (0,3,5)) else (if i < 318 then
  (1,10,5) else (if i < 319 then
  (1,9,8) else (1,5,1)))) else (if i < 323 then
  (if i < 321 then
  (0,1,5) else (if i < 322 then
  (1,14,5) else (0,1,11))) else (if i < 324 then
  (1,10,11) else (if i < 325 then
  (1,8,2) else (1,7,3))))) else (if i < 331 then
  (if i < 328 then
  (if i < 327 then
  (1,5,12) else (2,5,3)) else (if i < 329 then
  (0,3,11) else (if i < 330 then
  (1,6,11) else (2,7,4)))) else (if i < 334 then
  (if i < 332 then
  (2,12,3) else (if i < 333 then
  (0,14,0) else (1,10,0))) else (if i < 335 then
  (0,12,2) else (if i < 336 then
  (1,6,2) else (1,10,7)))))))))) else (if i < 506 then
  (if i < 421 then
  (if i < 379 then
  (if i < 358 then
  (if i < 347 then
  (if i < 342 then
  (if i < 339 then
  (if i < 338 then
  (1,9,3) else (2,9,6)) else (if i < 340 then
  (1,11,4) else (if i < 341 then
  (0,10,4) else (0,2,14)))) else (if i < 344 then
  (if i < 343 then
  (0,13,3) else (2,8,2)) else (if i < 345 then
  (2,8,13) else (if i < 346 then
  (0,6,2) else (1,10,2))))) else (if i < 352 then
  (if i < 349 then
  (if i < 348 then
  (0,5,1) else (0,5,3)) else (if i < 350 then
  (2,12,5) else (if i < 351 then
  (2,10,5) else (1,14,6)))) else (if i < 355 then
  (if i < 353 then
  (1,13,1) else (if i < 354 then
  (2,13,8) else (0,5,4))) else (if i < 356 then
  (1,8,4) else (if i < 357 then
  (1,9,1) else (2,9,14)))))) else (if i < 368 then
  (if i < 363 then
  (if i < 360 then
  (if i < 359 then
  (1,5,4) else (0,14,4)) else (if i < 361 then
  (0,10,2) else (if i < 362 then
  (1,14,2) else (1,5,14)))) else (if i < 365 then
  (if i < 364 then
  (1,7,4) else (0,6,4)) else (if i < 366 then
  (1,11,3) else (if i < 367 then
  (2,11,8) else (0,7,4))))) else (if i < 373 then
  (if i < 370 then
  (if i < 369 then
  (1,10,4) else (0,9,3)) else (if i < 371 then
  (2,1,3) else (if i < 372 then
  (2,14,9) else (0,9,4)))) else (if i < 376 then
  (if i < 374 then
  (1,12,4) else (if i < 375 then
  (2,8,1) else (1,13,4))) else (if i < 377 then
  (0,12,4) else (if i < 378 then
  (1,9,4) else (0,8,4))))))) else (if i < 400 then
  (if i < 389 then
  (if i < 384 then
  (if i < 381 then
  (if i < 380 then
  (0,13,4) else (1,6,4)) else (if i < 382 then
  (1,6,12) else (if i < 383 then
  (1,5,3) else (2,5,12)))) else (if i < 386 then
  (if i < 385 then
  (0,11,4) else (1,14,4)) else (if i < 387 then
  (0,7,3) else (if i < 388 then
  (1,13,3) else (2,13,10))))) else (if i < 394 then
  (if i < 391 then
  (if i < 390 then
  (0,4,5) else (0,8,2)) else (if i < 392 then
  (2,8,3) else (if i < 393 then
  (0,1,3) else (0,7,1)))) else (if i < 397 then
  (if i < 395 then
  (0,10,7) else (if i < 396 then
  (2,14,7) else (2,6,10))) else (if i < 398 then
  (0,12,0) else (if i < 399 then
  (1,8,0) else (2,6,1)))))) else (if i < 410 then
  (if i < 405 then
  (if i < 402 then
  (if i < 401 then
  (1,10,6) else (0,11,3)) else (if i < 403 then
  (2,14,3) else (if i < 404 then
  (2,6,11) else (0,14,11)))) else (if i < 407 then
  (if i < 406 then
  (0,1,10) else (0,6,0)) else (if i < 408 then
  (1,12,0) else (if i < 409 then
  (1,10,12) else (0,13,1))))) else (if i < 415 then
  (if i < 412 then
  (if i < 411 then
  (1,8,10) else (2,10,13)) else (if i < 413 then
  (2,1,12) else (if i < 414 then
  (0,9,1) else (2,12,1)))) else (if i < 418 then
  (if i < 416 then
  (2,6,9) else (if i < 417 then
  (1,11,1) else (2,11,6))) else (if i < 419 then
  (2,1,10) else (if i < 420 then
  (0,1,12) else (0,11,1)))))))) else (if i < 463 then
  (if i < 442 then
  (if i < 431 then
  (if i < 426 then
  (if i < 423 then
  (if i < 422 then
  (0,13,12) else (2,8,11)) else (if i < 424 then
  (0,4,11) else (if i < 425 then
  (2,14,4) else (2,3,8)))) else (if i < 428 then
  (if i < 427 then
  (1,11,8) else (2,11,3)) else (if i < 429 then
  (2,3,14) else (if i < 430 then
  (2,13,4) else (0,4,12))))) else (if i < 436 then
  (if i < 433 then
  (if i < 432 then
  (0,12,9) else (0,1,8)) else (if i < 434 then
  (0,1,14) else (if i < 435 then
  (1,3,14) else (0,4,13)))) else (if i < 439 then
  (if i < 437 then
  (2,6,4) else (if i < 438 then
  (1,1,10) else (1,7,1))) else (if i < 440 then
  (2,7,12) else (if i < 441 then
  (0,11,10) else (1,6,8)))))) else (if i < 452 then
  (if i < 447 then
  (if i < 444 then
  (if i < 443 then
  (2,9,4) else (0,4,8)) else (if i < 445 then
  (1,1,12) else (if i < 446 then
  (2,6,6) else (0,3,7)))) else (if i < 449 then
  (if i < 448 then
  (1,12,7) else (0,4,1)) else (if i < 450 then
  (0,2,0) else (if i < 451 then
  (1,1,8) else (0,12,12))))) else (if i < 457 then
  (if i < 454 then
  (if i < 453 then
  (1,0,1) else (0,0,6)) else (if i < 455 then
  (0,8,5) else (if i < 456 then
  (2,14,0) else (1,12,9)))) else (if i < 460 then
  (if i < 458 then
  (1,14,10) else (if i < 459 then
  (0,5,14) else (0,2,10))) else (if i < 461 then
  (0,4,7) else (if i < 462 then
  (2,10,4) else (1,1,0))))))) else (if i < 484 then
  (if i < 473 then
  (if i < 468 then
  (if i < 465 then
  (if i < 464 then
  (2,1,2) else (0,7,6)) else (if i < 466 then
  (2,2,4) else (if i < 467 then
  (1,2,1) else (1,6,5)))) else (if i < 470 then
  (if i < 469 then
  (2,3,12) else (1,8,9)) else (if i < 471 then
  (0,2,1) else (if i < 472 then
  (2,0,2) else (0,12,5))))) else (if i < 478 then
  (if i < 475 then
  (if i < 474 then
  (1,1,5) else (0,6,13)) else (if i < 476 then
  (0,10,13) else (if i < 477 then
  (1,1,13) else (0,4,9)))) else (if i < 481 then
  (if i < 479 then
  (1,4,7) else (if i < 480 then
  (2,4,10) else (1,11,12))) else (if i < 482 then
  (2,11,12) else (if i < 483 then
  (2,5,4) else (0,4,14)))))) else (if i < 495 then
  (if i < 489 then
  (if i < 486 then
  (if i < 485 then
  (1,3,10) else (0,10,0)) else (if i < 487 then
  (0,2,12) else (if i < 488 then
  (0,5,10) else (2,6,2)))) else (if i < 492 then
  (if i < 490 then
  (2,1,5) else (if i < 491 then
  (0,1,7) else (1,6,7))) else (if i < 493 then
  (1,4,11) else (if i < 494 then
  (0,1,9) else (0,8,13))))) else (if i < 500 then
  (if i < 497 then
  (if i < 496 then
  (1,3,13) else (1,14,9)) else (if i < 498 then
  (0,7,12) else (if i < 499 then
  (1,7,10) else (2,1,7)))) else (if i < 503 then
  (if i < 501 then
  (0,3,13) else (if i < 502 then
  (1,8,13) else (0,7,14))) else (if i < 504 then
  (0,0,10) else (if i < 505 then
  (2,3,7) else (2,8,0))))))))) else (if i < 590 then
  (if i < 548 then
  (if i < 527 then
  (if i < 516 then
  (if i < 511 then
  (if i < 508 then
  (if i < 507 then
  (2,10,0) else (1,3,9)) else (if i < 509 then
  (0,0,12) else (if i < 510 then
  (2,4,13) else (0,1,13)))) else (if i < 513 then
  (if i < 512 then
  (0,2,6) else (0,13,8)) else (if i < 514 then
  (2,10,2) else (if i < 515 then
  (2,1,13) else (1,12,13))))) else (if i < 521 then
  (if i < 518 then
  (if i < 517 then
  (2,9,1) else (1,4,9)) else (if i < 519 then
  (2,4,12) else (if i < 520 then
  (1,9,12) else (0,3,9)))) else (if i < 524 then
  (if i < 522 then
  (0,10,6) else (if i < 523 then
  (1,5,8) else (2,5,1))) else (if i < 525 then
  (2,7,1) else (if i < 526 then
  (0,6,10) else (2,4,11)))))) else (if i < 537 then
  (if i < 532 then
  (if i < 529 then
  (if i < 528 then
  (1,4,10) else (1,6,0)) else (if i < 530 then
  (2,11,1) else (if i < 531 then
  (2,3,6) else (0,0,8)))) else (if i < 534 then
  (if i < 533 then
  (1,11,14) else (2,6,0)) else (if i < 535 then
  (0,6,12) else (if i < 536 then
  (2,4,14) else (1,4,5))))) else (if i < 542 then
  (if i < 539 then
  (if i < 538 then
  (2,4,8) else (2,4,5)) else (if i < 540 then
  (1,4,14) else (if i < 541 then
  (1,3,12) else (1,3,8)))) else (if i < 545 then
  (if i < 543 then
  (0,6,6) else (if i < 544 then
  (0,12,7) else (1,3,7))) else (if i < 546 then
  (0,14,9) else (if i < 547 then
  (2,4,7) else (1,4,6))))))) else (if i < 569 then
  (if i < 558 then
  (if i < 553 then
  (if i < 550 then
  (if i < 549 then
  (1,3,6) else (0,0,1)) else (if i < 551 then
  (1,1,6) else (if i < 552 then
  (2,14,2) else (1,4,12)))) else (if i < 555 then
  (if i < 554 then
  (0,12,6) else (1,4,13)) else (if i < 556 then
  (2,4,6) else (if i < 557 then
  (2,12,14) else (2,1,4))))) else (if i < 563 then
  (if i < 560 then
  (if i < 559 then
  (1,12,12) else (1,6,6)) else (if i < 561 then
  (0,4,3) else (if i < 562 then
  (0,13,10) else (1,5,6)))) else (if i < 566 then
  (if i < 564 then
  (2,3,13) else (if i < 565 then
  (0,8,14) else (2,8,10))) else (if i < 567 then
  (2,8,8) else (if i < 568 then
  (2,4,3) else (2,1,8)))))) else (if i < 579 then
  (if i < 574 then
  (if i < 571 then
  (if i < 570 then
  (1,4,3) else (2,4,4)) else (if i < 572 then
  (0,6,5) else (if i < 573 then
  (1,4,4) else (0,3,4)))) else (if i < 576 then
  (if i < 575 then
  (0,4,4) else (1,0,10)) else (if i < 577 then
  (2,0,6) else (if i < 578 then
  (1,10,14) else (1,8,7))))) else (if i < 584 then
  (if i < 581 then
  (if i < 580 then
  (0,5,6) else (0,14,6)) else (if i < 582 then
  (2,6,5) else (if i < 583 then
  (1,10,10) else (2,12,4)))) else (if i < 587 then
  (if i < 585 then
  (2,2,0) else (if i < 586 then
  (0,0,2) else (2,1,0))) else (if i < 588 then
  (0,11,12) else (if i < 589 then
  (0,6,8) else (2,12,11)))))))) else (if i < 632 then
  (if i < 611 then
  (if i < 600 then
  (if i < 595 then
  (if i < 592 then
  (if i < 591 then
  (0,8,7) else (0,8,10)) else (if i < 593 then
  (1,2,6) else (if i < 594 then
  (2,2,10) else (1,1,4)))) else (if i < 597 then
  (if i < 596 then
  (1,4,2) else (0,6,11)) else (if i < 598 then
  (1,3,11) else (if i < 599 then
  (2,4,1) else (1,2,12))))) else (if i < 605 then
  (if i < 602 then
  (if i < 601 then
  (2,2,6) else (0,14,5)) else (if i < 603 then
  (1,12,5) else (if i < 604 then
  (1,12,6) else (0,10,11)))) else (if i < 608 then
  (if i < 606 then
  (0,5,12) else (if i < 607 then
  (1,14,14) else (2,3,5))) else (if i < 609 then
  (0,9,10) else (if i < 610 then
  (0,11,6) else (2,10,9)))))) else (if i < 621 then
  (if i < 616 then
  (if i < 613 then
  (if i < 612 then
  (2,1,11) else (1,0,6)) else (if i < 614 then
  (2,0,12) else (if i < 615 then
  (2,12,12) else (0,11,8)))) else (if i < 618 then
  (if i < 617 then
  (2,10,12) else (2,3,11)) else (if i < 619 then
  (0,11,14) else (if i < 620 then
  (0,9,6) else (2,10,11))))) else (if i < 626 then
  (if i < 623 then
  (if i < 622 then
  (2,3,9) else (0,8,11)) else (if i < 624 then
  (1,1,11) else (if i < 625 then
  (1,11,6) else (2,11,14)))) else (if i < 629 then
  (if i < 627 then
  (1,5,10) else (if i < 628 then
  (2,5,8) else (1,8,11))) else (if i < 630 then
  (2,14,13) else (if i < 631 then
  (1,3,0) else (1,8,8))))))) else (if i < 653 then
  (if i < 642 then
  (if i < 637 then
  (if i < 634 then
  (if i < 633 then
  (1,2,14) else (2,2,8)) else (if i < 635 then
  (0,14,14) else (if i < 636 then
  (1,13,8) else (2,13,6)))) else (if i < 639 then
  (if i < 638 then
  (0,10,10) else (0,13,14)) else (if i < 640 then
  (1,6,10) else (if i < 641 then
  (0,4,0) else (2,3,4))))) else (if i < 647 then
  (if i < 644 then
  (if i < 643 then
  (2,10,10) else (2,8,7)) else (if i < 645 then
  (0,12,11) else (if i < 646 then
  (1,12,11) else (1,2,3)))) else (if i < 650 then
  (if i < 648 then
  (0,13,6) else (if i < 649 then
  (1,3,1) else (2,12,13))) else (if i < 651 then
  (1,0,0) else (if i < 652 then
  (0,1,1) else (2,3,1)))))) else (if i < 664 then
  (if i < 658 then
  (if i < 655 then
  (if i < 654 then
  (2,2,3) else (0,3,3)) else (if i < 656 then
  (2,6,7) else (if i < 657 then
  (2,0,3) else (0,3,0)))) else (if i < 661 then
  (if i < 659 then
  (0,12,13) else (if i < 660 then
  (1,10,13) else (2,0,4))) else (if i < 662 then
  (1,0,2) else (if i < 663 then
  (1,2,2) else (1,9,10))))) else (if i < 669 then
  (if i < 666 then
  (if i < 665 then
  (2,9,10) else (0,7,8)) else (if i < 667 then
  (1,13,14) else (if i < 668 then
  (2,13,14) else (2,5,6)))) else (if i < 672 then
  (if i < 670 then
  (0,10,9) else (if i < 671 then
  (1,10,9) else (0,4,2))) else (if i < 673 then
  (1,1,1) else (if i < 674 then
  (0,1,2) else (0,7,10)))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 337 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*15^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 15, Exact C ∧ support C = 337) ∧
    (∀ C : Box 15, Exact C → 337 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal15
