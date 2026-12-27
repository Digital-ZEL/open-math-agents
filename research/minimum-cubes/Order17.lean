import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal17

def entries (i : ℕ) : ℕ :=
  (if i < 2456 then
  (if i < 1228 then
  (if i < 614 then
  (if i < 307 then
  (if i < 153 then
  (if i < 76 then
  (if i < 38 then
  (if i < 19 then
  (if i < 9 then
  (if i < 4 then
  (if i < 2 then
  0 else (if i < 3 then
  1 else 0)) else 0) else 0) else (if i < 28 then
  (if i < 23 then
  (if i < 21 then
  (if i < 20 then
  0 else 216) else 0) else 0) else (if i < 33 then
  0 else (if i < 35 then
  0 else (if i < 36 then
  847 else (if i < 37 then
  0 else 19)))))) else (if i < 57 then
  (if i < 47 then
  0 else (if i < 52 then
  (if i < 49 then
  0 else (if i < 50 then
  0 else (if i < 51 then
  0 else 856))) else (if i < 54 then
  0 else (if i < 55 then
  0 else (if i < 56 then
  6 else 0))))) else (if i < 66 then
  0 else (if i < 71 then
  (if i < 68 then
  0 else (if i < 69 then
  0 else (if i < 70 then
  0 else 849))) else 0)))) else (if i < 114 then
  (if i < 95 then
  0 else (if i < 104 then
  (if i < 99 then
  (if i < 97 then
  0 else (if i < 98 then
  74 else 0)) else 0) else (if i < 109 then
  0 else (if i < 111 then
  0 else (if i < 112 then
  0 else (if i < 113 then
  0 else 174)))))) else (if i < 133 then
  (if i < 123 then
  (if i < 118 then
  (if i < 116 then
  (if i < 115 then
  677 else 0) else 0) else 0) else 0) else (if i < 143 then
  (if i < 138 then
  (if i < 135 then
  (if i < 134 then
  77 else 0) else 0) else 0) else (if i < 148 then
  0 else (if i < 150 then
  (if i < 149 then
  0 else 78) else (if i < 151 then
  638 else 0))))))) else (if i < 230 then
  (if i < 191 then
  (if i < 172 then
  (if i < 162 then
  0 else (if i < 167 then
  0 else (if i < 169 then
  0 else (if i < 170 then
  80 else 0)))) else (if i < 181 then
  0 else (if i < 186 then
  (if i < 183 then
  0 else (if i < 184 then
  0 else (if i < 185 then
  0 else 81))) else (if i < 188 then
  (if i < 187 then
  644 else 0) else 0)))) else (if i < 210 then
  (if i < 200 then
  (if i < 195 then
  (if i < 193 then
  0 else (if i < 194 then
  83 else 0)) else 0) else (if i < 205 then
  0 else (if i < 207 then
  0 else (if i < 208 then
  0 else (if i < 209 then
  0 else 84))))) else (if i < 220 then
  (if i < 215 then
  (if i < 212 then
  (if i < 211 then
  541 else 0) else 0) else 0) else (if i < 225 then
  0 else (if i < 227 then
  0 else (if i < 228 then
  0 else (if i < 229 then
  0 else 86))))))) else (if i < 268 then
  (if i < 249 then
  (if i < 239 then
  0 else (if i < 244 then
  0 else (if i < 246 then
  (if i < 245 then
  0 else 33) else (if i < 247 then
  246 else 0)))) else (if i < 258 then
  0 else (if i < 263 then
  0 else (if i < 265 then
  0 else (if i < 266 then
  89 else 0))))) else (if i < 287 then
  (if i < 277 then
  0 else (if i < 282 then
  (if i < 279 then
  0 else (if i < 280 then
  0 else (if i < 281 then
  0 else 90))) else (if i < 284 then
  (if i < 283 then
  623 else 0) else 0))) else (if i < 297 then
  (if i < 292 then
  (if i < 289 then
  0 else (if i < 290 then
  0 else (if i < 291 then
  837 else 0))) else (if i < 294 then
  (if i < 293 then
  0 else 16) else 0)) else (if i < 302 then
  0 else (if i < 304 then
  0 else (if i < 305 then
  0 else (if i < 306 then
  0 else 13))))))))) else (if i < 460 then
  (if i < 383 then
  (if i < 345 then
  (if i < 326 then
  (if i < 316 then
  (if i < 311 then
  (if i < 309 then
  0 else (if i < 310 then
  364 else 0)) else 0) else (if i < 321 then
  0 else (if i < 323 then
  0 else (if i < 324 then
  577 else (if i < 325 then
  0 else 14))))) else (if i < 335 then
  0 else (if i < 340 then
  0 else (if i < 342 then
  (if i < 341 then
  0 else 15) else (if i < 343 then
  572 else 0))))) else (if i < 364 then
  (if i < 354 then
  0 else (if i < 359 then
  0 else (if i < 361 then
  0 else (if i < 362 then
  818 else 0)))) else 0)) else (if i < 421 then
  (if i < 402 then
  (if i < 392 then
  (if i < 387 then
  (if i < 385 then
  0 else (if i < 386 then
  76 else 268)) else 0) else 0) else (if i < 411 then
  (if i < 406 then
  (if i < 404 then
  (if i < 403 then
  347 else 0) else 0) else 0) else 0)) else (if i < 440 then
  (if i < 430 then
  (if i < 425 then
  (if i < 423 then
  (if i < 422 then
  79 else 566) else 0) else 0) else (if i < 435 then
  0 else (if i < 437 then
  0 else (if i < 438 then
  0 else (if i < 439 then
  706 else 0))))) else (if i < 450 then
  0 else (if i < 455 then
  0 else (if i < 457 then
  0 else (if i < 458 then
  82 else (if i < 459 then
  568 else 0)))))))) else (if i < 537 then
  (if i < 498 then
  (if i < 479 then
  (if i < 469 then
  0 else (if i < 474 then
  0 else (if i < 476 then
  (if i < 475 then
  512 else 0) else 0))) else (if i < 488 then
  (if i < 483 then
  (if i < 481 then
  0 else (if i < 482 then
  85 else 554)) else 0) else 0)) else (if i < 517 then
  (if i < 507 then
  (if i < 502 then
  (if i < 500 then
  (if i < 499 then
  567 else 0) else 0) else 0) else 0) else (if i < 527 then
  (if i < 522 then
  (if i < 519 then
  (if i < 518 then
  88 else 236) else 0) else 0) else (if i < 532 then
  0 else (if i < 534 then
  0 else (if i < 535 then
  231 else 0)))))) else (if i < 575 then
  (if i < 556 then
  (if i < 546 then
  0 else (if i < 551 then
  0 else (if i < 553 then
  0 else (if i < 554 then
  71 else (if i < 555 then
  663 else 0))))) else (if i < 565 then
  0 else (if i < 570 then
  0 else (if i < 572 then
  (if i < 571 then
  244 else 0) else 0)))) else (if i < 594 then
  (if i < 584 then
  (if i < 579 then
  0 else (if i < 581 then
  (if i < 580 then
  0 else 786) else 0)) else 0) else (if i < 604 then
  (if i < 599 then
  (if i < 596 then
  0 else (if i < 597 then
  0 else (if i < 598 then
  2 else 0))) else 0) else (if i < 609 then
  0 else (if i < 611 then
  0 else (if i < 612 then
  0 else (if i < 613 then
  0 else 18)))))))))) else (if i < 921 then
  (if i < 767 then
  (if i < 690 then
  (if i < 652 then
  (if i < 633 then
  (if i < 623 then
  0 else (if i < 628 then
  0 else (if i < 630 then
  (if i < 629 then
  0 else 7) else (if i < 631 then
  0 else (if i < 632 then
  0 else 582))))) else (if i < 642 then
  0 else (if i < 647 then
  0 else (if i < 649 then
  (if i < 648 then
  841 else 0) else (if i < 650 then
  0 else (if i < 651 then
  17 else 0)))))) else (if i < 671 then
  0 else (if i < 680 then
  (if i < 675 then
  0 else (if i < 677 then
  0 else (if i < 678 then
  92 else 0))) else 0))) else (if i < 728 then
  (if i < 709 then
  (if i < 699 then
  (if i < 694 then
  (if i < 692 then
  0 else (if i < 693 then
  0 else 93)) else (if i < 696 then
  (if i < 695 then
  243 else 0) else 0)) else 0) else (if i < 718 then
  (if i < 713 then
  0 else (if i < 715 then
  (if i < 714 then
  95 else 0) else 0)) else 0)) else (if i < 747 then
  (if i < 737 then
  (if i < 732 then
  (if i < 730 then
  (if i < 729 then
  0 else 96) else (if i < 731 then
  300 else 0)) else 0) else (if i < 742 then
  (if i < 739 then
  (if i < 738 then
  98 else 0) else 0) else 0)) else (if i < 757 then
  (if i < 752 then
  0 else (if i < 754 then
  (if i < 753 then
  0 else 99) else (if i < 755 then
  253 else 0))) else 0)))) else (if i < 844 then
  (if i < 805 then
  (if i < 786 then
  (if i < 776 then
  (if i < 771 then
  0 else (if i < 773 then
  0 else (if i < 774 then
  101 else 0))) else 0) else (if i < 795 then
  (if i < 790 then
  (if i < 788 then
  0 else (if i < 789 then
  0 else 102)) else (if i < 792 then
  (if i < 791 then
  532 else 0) else 0)) else 0)) else (if i < 824 then
  (if i < 814 then
  (if i < 809 then
  0 else (if i < 811 then
  (if i < 810 then
  104 else 0) else 0)) else 0) else (if i < 834 then
  (if i < 829 then
  (if i < 826 then
  (if i < 825 then
  0 else 105) else (if i < 827 then
  271 else 0)) else 0) else 0))) else (if i < 882 then
  (if i < 863 then
  (if i < 853 then
  (if i < 848 then
  (if i < 846 then
  (if i < 845 then
  0 else 107) else 0) else 0) else (if i < 858 then
  0 else (if i < 860 then
  0 else (if i < 861 then
  0 else (if i < 862 then
  108 else 610))))) else (if i < 872 then
  (if i < 867 then
  0 else (if i < 869 then
  0 else (if i < 870 then
  0 else (if i < 871 then
  738 else 0)))) else 0)) else (if i < 901 then
  (if i < 891 then
  (if i < 886 then
  (if i < 884 then
  0 else (if i < 885 then
  0 else 356)) else (if i < 888 then
  0 else (if i < 889 then
  4 else 0))) else 0) else (if i < 911 then
  (if i < 906 then
  (if i < 903 then
  0 else (if i < 904 then
  0 else (if i < 905 then
  0 else 791))) else 0) else 0))))) else (if i < 1074 then
  (if i < 997 then
  (if i < 959 then
  (if i < 940 then
  (if i < 930 then
  (if i < 925 then
  (if i < 923 then
  (if i < 922 then
  110 else 0) else 0) else 0) else (if i < 935 then
  0 else (if i < 937 then
  (if i < 936 then
  833 else 0) else (if i < 938 then
  11 else 0)))) else 0) else (if i < 978 then
  (if i < 968 then
  (if i < 963 then
  0 else (if i < 965 then
  0 else (if i < 966 then
  94 else (if i < 967 then
  222 else 0)))) else 0) else (if i < 987 then
  (if i < 982 then
  0 else (if i < 984 then
  (if i < 983 then
  525 else 0) else 0)) else 0))) else (if i < 1035 then
  (if i < 1016 then
  (if i < 1006 then
  (if i < 1001 then
  0 else (if i < 1003 then
  (if i < 1002 then
  43 else 642) else 0)) else 0) else (if i < 1025 then
  (if i < 1020 then
  (if i < 1018 then
  0 else (if i < 1019 then
  765 else 0)) else 0) else (if i < 1030 then
  (if i < 1027 then
  (if i < 1026 then
  100 else 571) else 0) else 0))) else (if i < 1054 then
  (if i < 1044 then
  (if i < 1039 then
  0 else (if i < 1041 then
  0 else (if i < 1042 then
  0 else (if i < 1043 then
  304 else 0)))) else 0) else (if i < 1064 then
  (if i < 1059 then
  0 else (if i < 1061 then
  0 else (if i < 1062 then
  103 else (if i < 1063 then
  230 else 0)))) else 0)))) else (if i < 1151 then
  (if i < 1112 then
  (if i < 1093 then
  (if i < 1083 then
  (if i < 1078 then
  0 else (if i < 1080 then
  (if i < 1079 then
  553 else 0) else 0)) else 0) else (if i < 1102 then
  (if i < 1097 then
  0 else (if i < 1099 then
  (if i < 1098 then
  106 else 280) else 0)) else 0)) else (if i < 1131 then
  (if i < 1121 then
  (if i < 1116 then
  (if i < 1114 then
  0 else (if i < 1115 then
  575 else 0)) else 0) else 0) else (if i < 1141 then
  (if i < 1136 then
  (if i < 1133 then
  0 else (if i < 1134 then
  109 else (if i < 1135 then
  326 else 0))) else 0) else (if i < 1146 then
  0 else (if i < 1148 then
  0 else (if i < 1149 then
  0 else (if i < 1150 then
  0 else 632))))))) else (if i < 1189 then
  (if i < 1170 then
  (if i < 1160 then
  (if i < 1155 then
  0 else (if i < 1157 then
  0 else (if i < 1158 then
  0 else (if i < 1159 then
  0 else 9)))) else 0) else (if i < 1179 then
  (if i < 1174 then
  0 else (if i < 1176 then
  (if i < 1175 then
  3 else 581) else 0)) else 0)) else (if i < 1208 then
  (if i < 1198 then
  (if i < 1193 then
  0 else (if i < 1195 then
  (if i < 1194 then
  0 else 5) else 0)) else 0) else (if i < 1218 then
  (if i < 1213 then
  (if i < 1210 then
  0 else (if i < 1211 then
  0 else (if i < 1212 then
  826 else 0))) else 0) else (if i < 1223 then
  0 else (if i < 1225 then
  (if i < 1224 then
  0 else 10) else (if i < 1226 then
  0 else (if i < 1227 then
  0 else 836))))))))))) else (if i < 1842 then
  (if i < 1535 then
  (if i < 1381 then
  (if i < 1304 then
  (if i < 1266 then
  (if i < 1247 then
  0 else (if i < 1256 then
  0 else (if i < 1261 then
  (if i < 1258 then
  (if i < 1257 then
  8 else 731) else 0) else 0))) else (if i < 1285 then
  (if i < 1275 then
  (if i < 1270 then
  0 else (if i < 1272 then
  0 else (if i < 1273 then
  0 else (if i < 1274 then
  728 else 111)))) else (if i < 1280 then
  0 else (if i < 1282 then
  (if i < 1281 then
  112 else 614) else 0))) else (if i < 1294 then
  0 else (if i < 1299 then
  (if i < 1296 then
  0 else (if i < 1297 then
  0 else (if i < 1298 then
  261 else 157))) else 0)))) else (if i < 1342 then
  (if i < 1323 then
  (if i < 1313 then
  0 else (if i < 1318 then
  (if i < 1315 then
  0 else (if i < 1316 then
  0 else (if i < 1317 then
  114 else 595))) else 0)) else (if i < 1332 then
  0 else (if i < 1337 then
  (if i < 1334 then
  (if i < 1333 then
  0 else 561) else (if i < 1335 then
  115 else 0)) else 0))) else (if i < 1361 then
  (if i < 1351 then
  0 else (if i < 1356 then
  (if i < 1353 then
  (if i < 1352 then
  0 else 116) else (if i < 1354 then
  223 else 0)) else 0)) else (if i < 1371 then
  (if i < 1366 then
  0 else (if i < 1368 then
  0 else (if i < 1369 then
  0 else (if i < 1370 then
  605 else 117)))) else 0)))) else (if i < 1458 then
  (if i < 1419 then
  (if i < 1400 then
  (if i < 1390 then
  (if i < 1385 then
  0 else (if i < 1387 then
  0 else (if i < 1388 then
  0 else (if i < 1389 then
  118 else 543)))) else 0) else (if i < 1409 then
  (if i < 1404 then
  0 else (if i < 1406 then
  (if i < 1405 then
  0 else 247) else (if i < 1407 then
  119 else 0))) else 0)) else (if i < 1438 then
  (if i < 1428 then
  (if i < 1423 then
  0 else (if i < 1425 then
  (if i < 1424 then
  0 else 120) else (if i < 1426 then
  552 else 0))) else 0) else (if i < 1448 then
  (if i < 1443 then
  (if i < 1440 then
  0 else (if i < 1441 then
  0 else (if i < 1442 then
  306 else 121))) else 0) else (if i < 1453 then
  0 else (if i < 1455 then
  (if i < 1454 then
  122 else 0) else 0))))) else (if i < 1496 then
  (if i < 1477 then
  (if i < 1467 then
  0 else (if i < 1472 then
  (if i < 1469 then
  0 else (if i < 1470 then
  123 else (if i < 1471 then
  506 else 0))) else 0)) else (if i < 1486 then
  0 else (if i < 1491 then
  0 else (if i < 1493 then
  (if i < 1492 then
  140 else 0) else 0)))) else (if i < 1515 then
  (if i < 1505 then
  0 else (if i < 1510 then
  (if i < 1507 then
  0 else (if i < 1508 then
  66 else (if i < 1509 then
  608 else 0))) else 0)) else (if i < 1525 then
  0 else (if i < 1530 then
  (if i < 1527 then
  0 else (if i < 1528 then
  0 else (if i < 1529 then
  158 else 387))) else 0)))))) else (if i < 1688 then
  (if i < 1611 then
  (if i < 1573 then
  (if i < 1554 then
  (if i < 1544 then
  (if i < 1539 then
  (if i < 1537 then
  (if i < 1536 then
  0 else 20) else 0) else 0) else (if i < 1549 then
  0 else (if i < 1551 then
  0 else (if i < 1552 then
  0 else (if i < 1553 then
  21 else 807))))) else 0) else (if i < 1592 then
  (if i < 1582 then
  (if i < 1577 then
  (if i < 1575 then
  (if i < 1574 then
  0 else 131) else 0) else 0) else (if i < 1587 then
  0 else (if i < 1589 then
  0 else (if i < 1590 then
  0 else (if i < 1591 then
  39 else 355))))) else 0)) else (if i < 1649 then
  (if i < 1630 then
  (if i < 1620 then
  (if i < 1615 then
  (if i < 1613 then
  (if i < 1612 then
  0 else 56) else 0) else 0) else (if i < 1625 then
  0 else (if i < 1627 then
  0 else (if i < 1628 then
  0 else (if i < 1629 then
  57 else 574))))) else (if i < 1639 then
  (if i < 1634 then
  (if i < 1632 then
  0 else (if i < 1633 then
  0 else 189)) else 0) else 0)) else (if i < 1668 then
  (if i < 1658 then
  (if i < 1653 then
  (if i < 1651 then
  (if i < 1650 then
  171 else 219) else 0) else 0) else 0) else (if i < 1678 then
  (if i < 1673 then
  (if i < 1670 then
  (if i < 1669 then
  0 else 188) else 0) else 0) else (if i < 1683 then
  0 else (if i < 1685 then
  0 else (if i < 1686 then
  170 else (if i < 1687 then
  345 else 0)))))))) else (if i < 1765 then
  (if i < 1726 then
  (if i < 1707 then
  (if i < 1697 then
  0 else (if i < 1702 then
  0 else (if i < 1704 then
  0 else (if i < 1705 then
  206 else 0)))) else (if i < 1716 then
  0 else (if i < 1721 then
  0 else (if i < 1723 then
  (if i < 1722 then
  303 else 0) else 0)))) else (if i < 1745 then
  (if i < 1735 then
  0 else (if i < 1740 then
  0 else (if i < 1742 then
  (if i < 1741 then
  0 else 124) else (if i < 1743 then
  256 else 0)))) else (if i < 1755 then
  0 else (if i < 1760 then
  (if i < 1757 then
  0 else (if i < 1758 then
  0 else (if i < 1759 then
  565 else 0))) else 0)))) else (if i < 1803 then
  (if i < 1784 then
  (if i < 1774 then
  0 else (if i < 1779 then
  0 else (if i < 1781 then
  (if i < 1780 then
  142 else 558) else 0))) else (if i < 1793 then
  0 else (if i < 1798 then
  (if i < 1795 then
  0 else (if i < 1796 then
  0 else (if i < 1797 then
  627 else 0))) else 0))) else (if i < 1822 then
  (if i < 1812 then
  0 else (if i < 1817 then
  0 else (if i < 1819 then
  (if i < 1818 then
  298 else 159) else 0))) else (if i < 1832 then
  (if i < 1827 then
  (if i < 1824 then
  0 else (if i < 1825 then
  22 else (if i < 1826 then
  799 else 0))) else 0) else (if i < 1837 then
  0 else (if i < 1839 then
  0 else (if i < 1840 then
  0 else (if i < 1841 then
  0 else 579)))))))))) else (if i < 2149 then
  (if i < 1995 then
  (if i < 1918 then
  (if i < 1880 then
  (if i < 1861 then
  0 else (if i < 1870 then
  (if i < 1865 then
  (if i < 1863 then
  (if i < 1862 then
  0 else 40) else (if i < 1864 then
  576 else 0)) else 0) else (if i < 1875 then
  0 else (if i < 1877 then
  0 else (if i < 1878 then
  0 else (if i < 1879 then
  0 else 762)))))) else (if i < 1899 then
  0 else (if i < 1908 then
  (if i < 1903 then
  (if i < 1901 then
  (if i < 1900 then
  0 else 58) else (if i < 1902 then
  708 else 0)) else 0) else (if i < 1913 then
  0 else (if i < 1915 then
  0 else (if i < 1916 then
  0 else (if i < 1917 then
  0 else 578))))))) else (if i < 1956 then
  (if i < 1937 then
  (if i < 1927 then
  (if i < 1922 then
  (if i < 1920 then
  0 else (if i < 1921 then
  0 else 209)) else (if i < 1924 then
  (if i < 1923 then
  249 else 0) else 0)) else 0) else (if i < 1946 then
  (if i < 1941 then
  (if i < 1939 then
  (if i < 1938 then
  0 else 251) else 0) else 0) else 0)) else (if i < 1975 then
  (if i < 1965 then
  (if i < 1960 then
  (if i < 1958 then
  (if i < 1957 then
  0 else 190) else (if i < 1959 then
  226 else 0)) else 0) else (if i < 1970 then
  0 else (if i < 1972 then
  0 else (if i < 1973 then
  0 else (if i < 1974 then
  0 else 309))))) else (if i < 1985 then
  0 else (if i < 1990 then
  0 else (if i < 1992 then
  0 else (if i < 1993 then
  0 else (if i < 1994 then
  278 else 0)))))))) else (if i < 2072 then
  (if i < 2033 then
  (if i < 2014 then
  (if i < 2004 then
  0 else (if i < 2009 then
  0 else (if i < 2011 then
  (if i < 2010 then
  0 else 207) else 0))) else 0) else (if i < 2052 then
  (if i < 2042 then
  (if i < 2037 then
  (if i < 2035 then
  (if i < 2034 then
  125 else 0) else 0) else 0) else (if i < 2047 then
  0 else (if i < 2049 then
  0 else (if i < 2050 then
  126 else (if i < 2051 then
  263 else 0))))) else (if i < 2062 then
  0 else (if i < 2067 then
  0 else (if i < 2069 then
  0 else (if i < 2070 then
  0 else (if i < 2071 then
  0 else 143))))))) else (if i < 2110 then
  (if i < 2091 then
  (if i < 2081 then
  0 else (if i < 2086 then
  0 else (if i < 2088 then
  (if i < 2087 then
  0 else 144) else (if i < 2089 then
  407 else 0)))) else (if i < 2100 then
  (if i < 2095 then
  0 else (if i < 2097 then
  (if i < 2096 then
  0 else 160) else (if i < 2098 then
  399 else 0))) else 0)) else (if i < 2129 then
  (if i < 2119 then
  (if i < 2114 then
  (if i < 2112 then
  0 else (if i < 2113 then
  208 else 0)) else 0) else 0) else (if i < 2139 then
  (if i < 2134 then
  (if i < 2131 then
  (if i < 2130 then
  341 else 0) else 0) else 0) else 0))))) else (if i < 2302 then
  (if i < 2225 then
  (if i < 2187 then
  (if i < 2168 then
  (if i < 2158 then
  (if i < 2153 then
  (if i < 2151 then
  (if i < 2150 then
  0 else 23) else 0) else 0) else (if i < 2163 then
  0 else (if i < 2165 then
  0 else (if i < 2166 then
  0 else (if i < 2167 then
  24 else 793))))) else 0) else (if i < 2206 then
  (if i < 2196 then
  (if i < 2191 then
  (if i < 2189 then
  (if i < 2188 then
  0 else 27) else 0) else 0) else (if i < 2201 then
  0 else (if i < 2203 then
  0 else (if i < 2204 then
  0 else (if i < 2205 then
  42 else 245))))) else 0)) else (if i < 2263 then
  (if i < 2244 then
  (if i < 2234 then
  (if i < 2229 then
  (if i < 2227 then
  (if i < 2226 then
  0 else 59) else 0) else 0) else (if i < 2239 then
  0 else (if i < 2241 then
  0 else (if i < 2242 then
  0 else (if i < 2243 then
  60 else 599))))) else (if i < 2253 then
  (if i < 2248 then
  (if i < 2246 then
  (if i < 2245 then
  0 else 173) else 0) else 0) else (if i < 2258 then
  0 else (if i < 2260 then
  0 else (if i < 2261 then
  0 else (if i < 2262 then
  75 else 607)))))) else (if i < 2282 then
  (if i < 2272 then
  0 else (if i < 2277 then
  0 else (if i < 2279 then
  0 else (if i < 2280 then
  0 else (if i < 2281 then
  0 else 191))))) else (if i < 2292 then
  0 else (if i < 2297 then
  0 else (if i < 2299 then
  (if i < 2298 then
  192 else 254) else 0)))))) else (if i < 2379 then
  (if i < 2340 then
  (if i < 2321 then
  0 else (if i < 2330 then
  (if i < 2325 then
  (if i < 2323 then
  (if i < 2322 then
  127 else 221) else 0) else 0) else (if i < 2335 then
  0 else (if i < 2337 then
  0 else (if i < 2338 then
  0 else (if i < 2339 then
  540 else 0)))))) else (if i < 2359 then
  0 else (if i < 2369 then
  (if i < 2364 then
  (if i < 2361 then
  (if i < 2360 then
  145 else 461) else 0) else 0) else (if i < 2374 then
  0 else (if i < 2376 then
  0 else (if i < 2377 then
  520 else 0)))))) else (if i < 2417 then
  (if i < 2398 then
  (if i < 2388 then
  (if i < 2383 then
  0 else (if i < 2385 then
  0 else (if i < 2386 then
  237 else (if i < 2387 then
  161 else 0)))) else 0) else (if i < 2407 then
  (if i < 2402 then
  (if i < 2400 then
  0 else (if i < 2401 then
  0 else 270)) else 0) else 0)) else (if i < 2436 then
  (if i < 2426 then
  (if i < 2421 then
  (if i < 2419 then
  (if i < 2418 then
  0 else 172) else 0) else 0) else 0) else (if i < 2446 then
  (if i < 2441 then
  (if i < 2438 then
  0 else (if i < 2439 then
  25 else (if i < 2440 then
  815 else 0))) else 0) else (if i < 2451 then
  0 else (if i < 2453 then
  0 else (if i < 2454 then
  0 else (if i < 2455 then
  0 else 805)))))))))))) else (if i < 3684 then
  (if i < 3070 then
  (if i < 2763 then
  (if i < 2609 then
  (if i < 2532 then
  (if i < 2494 then
  (if i < 2475 then
  0 else (if i < 2484 then
  (if i < 2479 then
  (if i < 2477 then
  (if i < 2476 then
  0 else 97) else (if i < 2478 then
  767 else 0)) else 0) else (if i < 2489 then
  0 else (if i < 2491 then
  0 else (if i < 2492 then
  0 else (if i < 2493 then
  0 else 657)))))) else (if i < 2513 then
  0 else (if i < 2522 then
  (if i < 2517 then
  (if i < 2515 then
  (if i < 2514 then
  0 else 61) else (if i < 2516 then
  702 else 0)) else 0) else (if i < 2527 then
  0 else (if i < 2529 then
  0 else (if i < 2530 then
  0 else (if i < 2531 then
  0 else 697))))))) else (if i < 2570 then
  (if i < 2551 then
  (if i < 2541 then
  (if i < 2536 then
  (if i < 2534 then
  (if i < 2533 then
  0 else 175) else (if i < 2535 then
  353 else 0)) else 0) else (if i < 2546 then
  0 else (if i < 2548 then
  0 else (if i < 2549 then
  0 else (if i < 2550 then
  0 else 372))))) else (if i < 2560 then
  0 else (if i < 2565 then
  0 else (if i < 2567 then
  0 else (if i < 2568 then
  0 else (if i < 2569 then
  0 else 68)))))) else (if i < 2589 then
  (if i < 2579 then
  (if i < 2574 then
  (if i < 2572 then
  (if i < 2571 then
  323 else 0) else 0) else 0) else (if i < 2584 then
  0 else (if i < 2586 then
  0 else (if i < 2587 then
  585 else 0)))) else 0))) else (if i < 2686 then
  (if i < 2647 then
  (if i < 2628 then
  (if i < 2618 then
  (if i < 2613 then
  0 else (if i < 2615 then
  (if i < 2614 then
  128 else 0) else 0)) else 0) else (if i < 2637 then
  (if i < 2632 then
  (if i < 2630 then
  (if i < 2629 then
  0 else 129) else (if i < 2631 then
  562 else 0)) else 0) else 0)) else (if i < 2666 then
  (if i < 2656 then
  (if i < 2651 then
  0 else (if i < 2653 then
  (if i < 2652 then
  146 else 0) else 0)) else 0) else (if i < 2676 then
  (if i < 2671 then
  (if i < 2668 then
  (if i < 2667 then
  0 else 147) else (if i < 2669 then
  349 else 0)) else 0) else (if i < 2681 then
  (if i < 2678 then
  (if i < 2677 then
  162 else 329) else 0) else 0)))) else (if i < 2724 then
  (if i < 2705 then
  (if i < 2695 then
  (if i < 2690 then
  (if i < 2688 then
  0 else (if i < 2689 then
  0 else 194)) else 0) else 0) else (if i < 2714 then
  (if i < 2709 then
  (if i < 2707 then
  (if i < 2706 then
  195 else 218) else 0) else 0) else 0)) else (if i < 2743 then
  (if i < 2733 then
  (if i < 2728 then
  (if i < 2726 then
  (if i < 2725 then
  63 else 0) else 0) else 0) else (if i < 2738 then
  0 else (if i < 2740 then
  0 else (if i < 2741 then
  0 else (if i < 2742 then
  320 else 0))))) else 0)))) else (if i < 2916 then
  (if i < 2839 then
  (if i < 2801 then
  (if i < 2782 then
  (if i < 2772 then
  (if i < 2767 then
  (if i < 2765 then
  (if i < 2764 then
  0 else 198) else 0) else 0) else (if i < 2777 then
  0 else (if i < 2779 then
  0 else (if i < 2780 then
  0 else (if i < 2781 then
  41 else 313))))) else 0) else (if i < 2820 then
  (if i < 2810 then
  (if i < 2805 then
  (if i < 2803 then
  (if i < 2802 then
  0 else 44) else 0) else 0) else (if i < 2815 then
  0 else (if i < 2817 then
  0 else (if i < 2818 then
  0 else (if i < 2819 then
  45 else 711))))) else (if i < 2829 then
  (if i < 2824 then
  0 else (if i < 2826 then
  0 else (if i < 2827 then
  0 else (if i < 2828 then
  0 else 62)))) else 0))) else (if i < 2877 then
  (if i < 2858 then
  (if i < 2848 then
  (if i < 2843 then
  0 else (if i < 2845 then
  (if i < 2844 then
  0 else 210) else (if i < 2846 then
  317 else 0))) else (if i < 2853 then
  0 else (if i < 2855 then
  0 else (if i < 2856 then
  0 else (if i < 2857 then
  0 else 176))))) else (if i < 2867 then
  0 else (if i < 2872 then
  0 else (if i < 2874 then
  (if i < 2873 then
  0 else 177) else (if i < 2875 then
  286 else 0))))) else (if i < 2896 then
  0 else (if i < 2906 then
  (if i < 2901 then
  0 else (if i < 2903 then
  (if i < 2902 then
  130 else 468) else 0)) else 0)))) else (if i < 2993 then
  (if i < 2954 then
  (if i < 2935 then
  (if i < 2925 then
  (if i < 2920 then
  (if i < 2918 then
  0 else (if i < 2919 then
  311 else 0)) else 0) else 0) else (if i < 2944 then
  (if i < 2939 then
  0 else (if i < 2941 then
  (if i < 2940 then
  148 else 557) else 0)) else 0)) else (if i < 2973 then
  (if i < 2963 then
  (if i < 2958 then
  (if i < 2956 then
  0 else (if i < 2957 then
  465 else 0)) else 0) else (if i < 2968 then
  (if i < 2965 then
  0 else (if i < 2966 then
  367 else (if i < 2967 then
  163 else 0))) else 0)) else (if i < 2983 then
  (if i < 2978 then
  (if i < 2975 then
  0 else (if i < 2976 then
  0 else (if i < 2977 then
  0 else 196))) else (if i < 2980 then
  (if i < 2979 then
  307 else 0) else 0)) else 0))) else (if i < 3031 then
  (if i < 3012 then
  (if i < 3002 then
  (if i < 2997 then
  (if i < 2995 then
  (if i < 2994 then
  0 else 321) else 0) else 0) else 0) else (if i < 3021 then
  (if i < 3016 then
  (if i < 3014 then
  (if i < 3013 then
  0 else 308) else 0) else 0) else (if i < 3026 then
  0 else (if i < 3028 then
  0 else (if i < 3029 then
  0 else (if i < 3030 then
  0 else 211)))))) else (if i < 3050 then
  0 else (if i < 3060 then
  (if i < 3055 then
  (if i < 3052 then
  0 else (if i < 3053 then
  28 else (if i < 3054 then
  238 else 0))) else 0) else (if i < 3065 then
  0 else (if i < 3067 then
  0 else (if i < 3068 then
  0 else (if i < 3069 then
  0 else 772)))))))))) else (if i < 3377 then
  (if i < 3223 then
  (if i < 3146 then
  (if i < 3108 then
  (if i < 3089 then
  0 else (if i < 3098 then
  (if i < 3093 then
  (if i < 3091 then
  (if i < 3090 then
  0 else 46) else (if i < 3092 then
  779 else 0)) else 0) else (if i < 3103 then
  0 else (if i < 3105 then
  0 else (if i < 3106 then
  0 else (if i < 3107 then
  0 else 312)))))) else (if i < 3127 then
  (if i < 3117 then
  (if i < 3112 then
  0 else (if i < 3114 then
  0 else (if i < 3115 then
  0 else (if i < 3116 then
  0 else 64)))) else (if i < 3122 then
  (if i < 3119 then
  (if i < 3118 then
  232 else 0) else 0) else 0)) else (if i < 3136 then
  (if i < 3131 then
  0 else (if i < 3133 then
  0 else (if i < 3134 then
  220 else 0))) else (if i < 3141 then
  0 else (if i < 3143 then
  0 else (if i < 3144 then
  0 else (if i < 3145 then
  0 else 178))))))) else (if i < 3184 then
  (if i < 3165 then
  (if i < 3155 then
  (if i < 3150 then
  (if i < 3148 then
  (if i < 3147 then
  273 else 0) else 0) else 0) else (if i < 3160 then
  0 else (if i < 3162 then
  0 else (if i < 3163 then
  299 else 0)))) else 0) else (if i < 3203 then
  (if i < 3193 then
  0 else (if i < 3198 then
  (if i < 3195 then
  (if i < 3194 then
  38 else 0) else 0) else 0)) else (if i < 3213 then
  (if i < 3208 then
  0 else (if i < 3210 then
  (if i < 3209 then
  0 else 132) else (if i < 3211 then
  588 else 0))) else (if i < 3218 then
  0 else (if i < 3220 then
  (if i < 3219 then
  0 else 149) else 0)))))) else (if i < 3300 then
  (if i < 3261 then
  (if i < 3242 then
  (if i < 3232 then
  0 else (if i < 3237 then
  (if i < 3234 then
  0 else (if i < 3235 then
  0 else (if i < 3236 then
  150 else 252))) else 0)) else (if i < 3251 then
  0 else (if i < 3256 then
  0 else (if i < 3258 then
  (if i < 3257 then
  165 else 374) else 0)))) else (if i < 3280 then
  (if i < 3270 then
  (if i < 3265 then
  0 else (if i < 3267 then
  (if i < 3266 then
  179 else 0) else 0)) else 0) else (if i < 3290 then
  (if i < 3285 then
  (if i < 3282 then
  (if i < 3281 then
  0 else 180) else (if i < 3283 then
  301 else 0)) else 0) else 0))) else (if i < 3338 then
  (if i < 3319 then
  (if i < 3309 then
  (if i < 3304 then
  (if i < 3302 then
  (if i < 3301 then
  0 else 197) else 0) else 0) else (if i < 3314 then
  0 else (if i < 3316 then
  0 else (if i < 3317 then
  0 else (if i < 3318 then
  26 else 660))))) else (if i < 3328 then
  0 else (if i < 3333 then
  0 else (if i < 3335 then
  0 else (if i < 3336 then
  0 else (if i < 3337 then
  212 else 0)))))) else (if i < 3357 then
  (if i < 3347 then
  0 else (if i < 3352 then
  0 else (if i < 3354 then
  (if i < 3353 then
  0 else 292) else 0))) else 0)))) else (if i < 3530 then
  (if i < 3453 then
  (if i < 3415 then
  (if i < 3396 then
  (if i < 3386 then
  (if i < 3381 then
  (if i < 3379 then
  (if i < 3378 then
  0 else 29) else 0) else 0) else (if i < 3391 then
  0 else (if i < 3393 then
  0 else (if i < 3394 then
  0 else (if i < 3395 then
  30 else 714))))) else 0) else (if i < 3434 then
  (if i < 3424 then
  (if i < 3419 then
  (if i < 3417 then
  (if i < 3416 then
  0 else 47) else 0) else 0) else (if i < 3429 then
  0 else (if i < 3431 then
  0 else (if i < 3432 then
  0 else (if i < 3433 then
  48 else 742))))) else (if i < 3443 then
  (if i < 3438 then
  0 else (if i < 3440 then
  0 else (if i < 3441 then
  0 else (if i < 3442 then
  0 else 65)))) else 0))) else (if i < 3491 then
  (if i < 3472 then
  (if i < 3462 then
  (if i < 3457 then
  0 else (if i < 3459 then
  (if i < 3458 then
  0 else 141) else (if i < 3460 then
  228 else 0))) else 0) else (if i < 3481 then
  0 else (if i < 3486 then
  (if i < 3483 then
  (if i < 3482 then
  133 else 602) else 0) else 0))) else (if i < 3510 then
  (if i < 3500 then
  (if i < 3495 then
  0 else (if i < 3497 then
  0 else (if i < 3498 then
  0 else (if i < 3499 then
  597 else 0)))) else (if i < 3505 then
  0 else (if i < 3507 then
  0 else (if i < 3508 then
  151 else (if i < 3509 then
  260 else 0))))) else (if i < 3520 then
  0 else (if i < 3525 then
  (if i < 3522 then
  0 else (if i < 3523 then
  0 else (if i < 3524 then
  0 else 419))) else 0))))) else (if i < 3607 then
  (if i < 3568 then
  (if i < 3549 then
  (if i < 3539 then
  0 else (if i < 3544 then
  0 else (if i < 3546 then
  (if i < 3545 then
  0 else 370) else (if i < 3547 then
  164 else 0)))) else (if i < 3558 then
  (if i < 3553 then
  0 else (if i < 3555 then
  (if i < 3554 then
  181 else 343) else 0)) else 0)) else (if i < 3587 then
  (if i < 3577 then
  (if i < 3572 then
  (if i < 3570 then
  0 else (if i < 3571 then
  274 else 0)) else 0) else 0) else (if i < 3597 then
  (if i < 3592 then
  (if i < 3589 then
  0 else (if i < 3590 then
  199 else (if i < 3591 then
  267 else 0))) else 0) else (if i < 3602 then
  0 else (if i < 3604 then
  0 else (if i < 3605 then
  0 else (if i < 3606 then
  0 else 615))))))) else (if i < 3645 then
  (if i < 3626 then
  (if i < 3616 then
  0 else (if i < 3621 then
  0 else (if i < 3623 then
  0 else (if i < 3624 then
  0 else (if i < 3625 then
  0 else 295))))) else (if i < 3635 then
  0 else (if i < 3640 then
  0 else (if i < 3642 then
  0 else (if i < 3643 then
  213 else 0))))) else (if i < 3664 then
  0 else (if i < 3674 then
  (if i < 3669 then
  (if i < 3666 then
  0 else (if i < 3667 then
  31 else (if i < 3668 then
  781 else 0))) else 0) else (if i < 3679 then
  0 else (if i < 3681 then
  0 else (if i < 3682 then
  0 else (if i < 3683 then
  0 else 824))))))))))) else (if i < 4298 then
  (if i < 3991 then
  (if i < 3837 then
  (if i < 3760 then
  (if i < 3722 then
  (if i < 3703 then
  0 else (if i < 3712 then
  (if i < 3707 then
  (if i < 3705 then
  (if i < 3704 then
  0 else 49) else (if i < 3706 then
  242 else 0)) else 0) else (if i < 3717 then
  0 else (if i < 3719 then
  0 else (if i < 3720 then
  0 else (if i < 3721 then
  0 else 573)))))) else (if i < 3741 then
  (if i < 3731 then
  (if i < 3726 then
  0 else (if i < 3728 then
  0 else (if i < 3729 then
  0 else (if i < 3730 then
  0 else 67)))) else (if i < 3736 then
  (if i < 3733 then
  (if i < 3732 then
  603 else 0) else 0) else 0)) else (if i < 3750 then
  (if i < 3745 then
  0 else (if i < 3747 then
  0 else (if i < 3748 then
  318 else 0))) else 0))) else (if i < 3798 then
  (if i < 3779 then
  (if i < 3769 then
  0 else (if i < 3774 then
  (if i < 3771 then
  0 else (if i < 3772 then
  0 else (if i < 3773 then
  0 else 134))) else 0)) else (if i < 3788 then
  0 else (if i < 3793 then
  (if i < 3790 then
  (if i < 3789 then
  0 else 135) else (if i < 3791 then
  544 else 0)) else 0))) else (if i < 3817 then
  (if i < 3807 then
  (if i < 3802 then
  (if i < 3800 then
  (if i < 3799 then
  0 else 152) else 0) else 0) else (if i < 3812 then
  0 else (if i < 3814 then
  0 else (if i < 3815 then
  0 else (if i < 3816 then
  153 else 229))))) else (if i < 3827 then
  0 else (if i < 3832 then
  0 else (if i < 3834 then
  0 else (if i < 3835 then
  0 else (if i < 3836 then
  0 else 166)))))))) else (if i < 3914 then
  (if i < 3875 then
  (if i < 3856 then
  (if i < 3846 then
  (if i < 3841 then
  (if i < 3839 then
  (if i < 3838 then
  265 else 0) else 0) else 0) else (if i < 3851 then
  0 else (if i < 3853 then
  (if i < 3852 then
  0 else 193) else 0))) else (if i < 3865 then
  0 else (if i < 3870 then
  (if i < 3867 then
  0 else (if i < 3868 then
  0 else (if i < 3869 then
  69 else 241))) else 0))) else (if i < 3894 then
  (if i < 3884 then
  (if i < 3879 then
  (if i < 3877 then
  0 else (if i < 3878 then
  182 else 0)) else 0) else (if i < 3889 then
  0 else (if i < 3891 then
  0 else (if i < 3892 then
  0 else (if i < 3893 then
  0 else 183))))) else (if i < 3904 then
  (if i < 3899 then
  (if i < 3896 then
  (if i < 3895 then
  305 else 0) else 0) else 0) else (if i < 3909 then
  0 else (if i < 3911 then
  0 else (if i < 3912 then
  0 else (if i < 3913 then
  0 else 200))))))) else (if i < 3952 then
  (if i < 3933 then
  (if i < 3923 then
  0 else (if i < 3928 then
  0 else (if i < 3930 then
  (if i < 3929 then
  0 else 201) else (if i < 3931 then
  224 else 0)))) else (if i < 3942 then
  0 else (if i < 3947 then
  0 else (if i < 3949 then
  (if i < 3948 then
  0 else 214) else 0)))) else (if i < 3971 then
  (if i < 3961 then
  0 else (if i < 3966 then
  (if i < 3963 then
  0 else (if i < 3964 then
  0 else (if i < 3965 then
  0 else 275))) else 0)) else 0)))) else (if i < 4144 then
  (if i < 4067 then
  (if i < 4029 then
  (if i < 4010 then
  (if i < 4000 then
  (if i < 3995 then
  (if i < 3993 then
  (if i < 3992 then
  0 else 32) else 0) else 0) else (if i < 4005 then
  0 else (if i < 4007 then
  0 else (if i < 4008 then
  0 else (if i < 4009 then
  87 else 617))))) else (if i < 4019 then
  (if i < 4014 then
  0 else (if i < 4016 then
  0 else (if i < 4017 then
  0 else (if i < 4018 then
  0 else 50)))) else 0)) else (if i < 4048 then
  (if i < 4038 then
  (if i < 4033 then
  0 else (if i < 4035 then
  (if i < 4034 then
  0 else 51) else (if i < 4036 then
  732 else 0))) else 0) else (if i < 4057 then
  0 else (if i < 4062 then
  (if i < 4059 then
  0 else (if i < 4060 then
  0 else (if i < 4061 then
  0 else 136))) else (if i < 4064 then
  (if i < 4063 then
  227 else 0) else 0))))) else (if i < 4105 then
  (if i < 4086 then
  (if i < 4076 then
  0 else (if i < 4081 then
  (if i < 4078 then
  0 else (if i < 4079 then
  548 else 0)) else 0)) else (if i < 4095 then
  (if i < 4090 then
  (if i < 4088 then
  (if i < 4087 then
  0 else 154) else (if i < 4089 then
  285 else 0)) else 0) else (if i < 4100 then
  0 else (if i < 4102 then
  0 else (if i < 4103 then
  0 else (if i < 4104 then
  0 else 410)))))) else (if i < 4124 then
  0 else (if i < 4134 then
  (if i < 4129 then
  (if i < 4126 then
  (if i < 4125 then
  0 else 262) else (if i < 4127 then
  167 else 0)) else 0) else (if i < 4139 then
  0 else (if i < 4141 then
  (if i < 4140 then
  0 else 70) else (if i < 4142 then
  330 else 0))))))) else (if i < 4221 then
  (if i < 4182 then
  (if i < 4163 then
  (if i < 4153 then
  0 else (if i < 4158 then
  (if i < 4155 then
  0 else (if i < 4156 then
  0 else (if i < 4157 then
  0 else 258))) else 0)) else (if i < 4172 then
  (if i < 4167 then
  (if i < 4165 then
  0 else (if i < 4166 then
  184 else 233)) else 0) else 0)) else (if i < 4201 then
  (if i < 4191 then
  (if i < 4186 then
  (if i < 4184 then
  (if i < 4183 then
  269 else 0) else 0) else 0) else 0) else (if i < 4211 then
  (if i < 4206 then
  (if i < 4203 then
  (if i < 4202 then
  202 else 248) else 0) else 0) else (if i < 4216 then
  0 else (if i < 4218 then
  0 else (if i < 4219 then
  281 else 0)))))) else (if i < 4259 then
  (if i < 4240 then
  (if i < 4230 then
  0 else (if i < 4235 then
  0 else (if i < 4237 then
  0 else (if i < 4238 then
  283 else 0)))) else (if i < 4249 then
  0 else (if i < 4254 then
  0 else (if i < 4256 then
  (if i < 4255 then
  215 else 0) else 0)))) else (if i < 4278 then
  0 else (if i < 4288 then
  (if i < 4283 then
  (if i < 4280 then
  0 else (if i < 4281 then
  34 else (if i < 4282 then
  225 else 0))) else 0) else (if i < 4293 then
  0 else (if i < 4295 then
  0 else (if i < 4296 then
  0 else (if i < 4297 then
  0 else 719)))))))))) else (if i < 4605 then
  (if i < 4451 then
  (if i < 4374 then
  (if i < 4336 then
  (if i < 4317 then
  (if i < 4307 then
  (if i < 4302 then
  0 else (if i < 4304 then
  0 else (if i < 4305 then
  0 else (if i < 4306 then
  0 else 52)))) else (if i < 4312 then
  (if i < 4309 then
  (if i < 4308 then
  770 else 0) else 0) else 0)) else (if i < 4326 then
  (if i < 4321 then
  0 else (if i < 4323 then
  0 else (if i < 4324 then
  746 else 0))) else 0)) else (if i < 4355 then
  (if i < 4345 then
  (if i < 4340 then
  0 else (if i < 4342 then
  (if i < 4341 then
  0 else 137) else 0)) else 0) else (if i < 4364 then
  (if i < 4359 then
  (if i < 4357 then
  0 else (if i < 4358 then
  138 else 255)) else 0) else 0))) else (if i < 4412 then
  (if i < 4393 then
  (if i < 4383 then
  (if i < 4378 then
  0 else (if i < 4380 then
  (if i < 4379 then
  0 else 155) else 0)) else 0) else (if i < 4402 then
  (if i < 4397 then
  (if i < 4395 then
  0 else (if i < 4396 then
  156 else 250)) else 0) else 0)) else (if i < 4431 then
  (if i < 4421 then
  (if i < 4416 then
  0 else (if i < 4418 then
  (if i < 4417 then
  168 else 368) else 0)) else (if i < 4426 then
  0 else (if i < 4428 then
  0 else (if i < 4429 then
  53 else 0)))) else (if i < 4441 then
  0 else (if i < 4446 then
  (if i < 4443 then
  0 else (if i < 4444 then
  0 else (if i < 4445 then
  54 else 696))) else 0))))) else (if i < 4528 then
  (if i < 4489 then
  (if i < 4470 then
  (if i < 4460 then
  0 else (if i < 4465 then
  0 else (if i < 4467 then
  (if i < 4466 then
  0 else 91) else 0))) else (if i < 4479 then
  0 else (if i < 4484 then
  (if i < 4481 then
  0 else (if i < 4482 then
  0 else (if i < 4483 then
  72 else 701))) else 0))) else (if i < 4508 then
  (if i < 4498 then
  (if i < 4493 then
  (if i < 4491 then
  (if i < 4490 then
  185 else 0) else 0) else 0) else (if i < 4503 then
  0 else (if i < 4505 then
  0 else (if i < 4506 then
  186 else (if i < 4507 then
  288 else 0))))) else (if i < 4518 then
  0 else (if i < 4523 then
  0 else (if i < 4525 then
  0 else (if i < 4526 then
  203 else 0)))))) else (if i < 4566 then
  (if i < 4547 then
  (if i < 4537 then
  0 else (if i < 4542 then
  (if i < 4539 then
  0 else (if i < 4540 then
  0 else (if i < 4541 then
  0 else 204))) else (if i < 4544 then
  (if i < 4543 then
  290 else 0) else 0))) else (if i < 4556 then
  0 else (if i < 4561 then
  (if i < 4558 then
  0 else (if i < 4559 then
  0 else (if i < 4560 then
  0 else 12))) else 0))) else (if i < 4585 then
  (if i < 4575 then
  0 else (if i < 4580 then
  (if i < 4577 then
  0 else (if i < 4578 then
  325 else 0)) else 0)) else 0)))) else (if i < 4759 then
  (if i < 4682 then
  (if i < 4643 then
  (if i < 4624 then
  (if i < 4614 then
  (if i < 4609 then
  (if i < 4607 then
  (if i < 4606 then
  0 else 35) else 0) else 0) else (if i < 4619 then
  0 else (if i < 4621 then
  0 else (if i < 4622 then
  0 else (if i < 4623 then
  36 else 768))))) else (if i < 4633 then
  (if i < 4628 then
  0 else (if i < 4630 then
  (if i < 4629 then
  0 else 139) else (if i < 4631 then
  472 else 0))) else 0)) else (if i < 4662 then
  (if i < 4652 then
  (if i < 4647 then
  (if i < 4645 then
  0 else (if i < 4646 then
  0 else 556)) else 0) else 0) else (if i < 4672 then
  (if i < 4667 then
  0 else (if i < 4669 then
  (if i < 4668 then
  113 else 620) else 0)) else 0))) else (if i < 4720 then
  (if i < 4701 then
  (if i < 4691 then
  (if i < 4686 then
  (if i < 4684 then
  0 else (if i < 4685 then
  362 else 0)) else 0) else 0) else (if i < 4710 then
  (if i < 4705 then
  0 else (if i < 4707 then
  (if i < 4706 then
  302 else 169) else 0)) else (if i < 4715 then
  0 else (if i < 4717 then
  (if i < 4716 then
  0 else 55) else (if i < 4718 then
  723 else 0))))) else (if i < 4739 then
  (if i < 4729 then
  0 else (if i < 4734 then
  (if i < 4731 then
  0 else (if i < 4732 then
  0 else (if i < 4733 then
  0 else 592))) else 0)) else (if i < 4749 then
  0 else (if i < 4754 then
  0 else (if i < 4756 then
  (if i < 4755 then
  73 else 654) else 0)))))) else (if i < 4836 then
  (if i < 4797 then
  (if i < 4778 then
  (if i < 4768 then
  0 else (if i < 4773 then
  (if i < 4770 then
  0 else (if i < 4771 then
  0 else (if i < 4772 then
  687 else 0))) else (if i < 4775 then
  0 else (if i < 4776 then
  0 else (if i < 4777 then
  0 else 187))))) else (if i < 4787 then
  (if i < 4782 then
  (if i < 4780 then
  (if i < 4779 then
  282 else 0) else 0) else 0) else (if i < 4792 then
  0 else (if i < 4794 then
  0 else (if i < 4795 then
  234 else 0))))) else (if i < 4816 then
  (if i < 4806 then
  0 else (if i < 4811 then
  0 else (if i < 4813 then
  0 else (if i < 4814 then
  205 else (if i < 4815 then
  297 else 0))))) else (if i < 4826 then
  0 else (if i < 4831 then
  (if i < 4828 then
  0 else (if i < 4829 then
  0 else (if i < 4830 then
  0 else 239))) else 0)))) else (if i < 4874 then
  (if i < 4855 then
  (if i < 4845 then
  0 else (if i < 4850 then
  (if i < 4847 then
  0 else (if i < 4848 then
  0 else (if i < 4849 then
  0 else 338))) else 0)) else (if i < 4864 then
  0 else (if i < 4869 then
  (if i < 4866 then
  0 else (if i < 4867 then
  217 else 0)) else 0))) else (if i < 4893 then
  0 else (if i < 4903 then
  (if i < 4898 then
  (if i < 4895 then
  (if i < 4894 then
  0 else 37) else (if i < 4896 then
  774 else 0)) else 0) else (if i < 4908 then
  0 else (if i < 4910 then
  0 else (if i < 4911 then
  0 else (if i < 4912 then
  240 else 0)))))))))))))

def witness : Box 17 := fun x y z => entries ((x.val*17+y.val)*17+z.val)

def lines (i : ℕ) : Line 17 :=
  (if i < 433 then
  (if i < 216 then
  (if i < 108 then
  (if i < 54 then
  (if i < 27 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  (0,0,0) else (if i < 2 then
  (2,0,0) else (2,2,1))) else (if i < 4 then
  (1,4,1) else (if i < 5 then
  (0,1,4) else (2,4,2)))) else (if i < 9 then
  (if i < 7 then
  (1,0,4) else (if i < 8 then
  (1,2,0) else (0,5,15))) else (if i < 11 then
  (if i < 10 then
  (2,4,0) else (1,4,0)) else (if i < 12 then
  (1,3,2) else (2,15,13))))) else (if i < 20 then
  (if i < 16 then
  (if i < 14 then
  (0,1,0) else (if i < 15 then
  (0,2,2) else (0,3,1))) else (if i < 18 then
  (if i < 17 then
  (0,0,4) else (1,2,4)) else (if i < 19 then
  (2,2,2) else (0,2,3)))) else (if i < 23 then
  (if i < 21 then
  (2,5,5) else (if i < 22 then
  (1,5,5) else (0,5,5))) else (if i < 25 then
  (if i < 24 then
  (2,7,7) else (1,7,7)) else (if i < 26 then
  (0,7,7) else (1,11,2)))))) else (if i < 40 then
  (if i < 33 then
  (if i < 30 then
  (if i < 28 then
  (2,7,9) else (if i < 29 then
  (0,9,9) else (2,11,11))) else (if i < 31 then
  (1,11,11) else (if i < 32 then
  (0,11,11) else (2,13,13)))) else (if i < 36 then
  (if i < 34 then
  (1,0,7) else (if i < 35 then
  (0,13,13) else (2,15,15))) else (if i < 38 then
  (if i < 37 then
  (1,15,15) else (0,15,15)) else (if i < 39 then
  (2,11,0) else (1,5,9))))) else (if i < 47 then
  (if i < 43 then
  (if i < 41 then
  (0,7,9) else (if i < 42 then
  (1,9,9) else (1,7,11))) else (if i < 45 then
  (if i < 44 then
  (0,7,15) else (2,9,11)) else (if i < 46 then
  (1,9,13) else (0,11,13)))) else (if i < 50 then
  (if i < 48 then
  (2,11,13) else (if i < 49 then
  (1,11,15) else (0,13,15))) else (if i < 52 then
  (if i < 51 then
  (2,13,15) else (1,13,5)) else (if i < 53 then
  (0,15,5) else (2,15,5))))))) else (if i < 81 then
  (if i < 67 then
  (if i < 60 then
  (if i < 57 then
  (if i < 55 then
  (1,15,7) else (if i < 56 then
  (0,5,7) else (2,5,9))) else (if i < 58 then
  (1,5,13) else (if i < 59 then
  (0,9,13) else (2,7,11)))) else (if i < 63 then
  (if i < 61 then
  (1,7,15) else (if i < 62 then
  (0,11,15) else (2,9,13))) else (if i < 65 then
  (if i < 64 then
  (2,9,7) else (0,13,5)) else (if i < 66 then
  (2,11,15) else (1,5,11))))) else (if i < 74 then
  (if i < 70 then
  (if i < 68 then
  (0,15,7) else (if i < 69 then
  (0,15,2) else (1,13,9))) else (if i < 72 then
  (if i < 71 then
  (0,5,9) else (0,15,9)) else (if i < 73 then
  (1,15,11) else (0,7,11)))) else (if i < 77 then
  (if i < 75 then
  (2,0,5) else (if i < 76 then
  (1,7,0) else (0,5,11))) else (if i < 79 then
  (if i < 78 then
  (2,0,7) else (1,0,13)) else (if i < 80 then
  (0,7,13) else (2,0,9)))))) else (if i < 94 then
  (if i < 87 then
  (if i < 84 then
  (if i < 82 then
  (1,0,15) else (if i < 83 then
  (0,9,15) else (2,0,11))) else (if i < 85 then
  (1,0,5) else (if i < 86 then
  (0,11,5) else (2,0,13)))) else (if i < 90 then
  (if i < 88 then
  (1,13,13) else (if i < 89 then
  (0,13,7) else (2,0,15))) else (if i < 92 then
  (if i < 91 then
  (1,0,9) else (2,15,7)) else (if i < 93 then
  (2,2,5) else (1,2,13))))) else (if i < 101 then
  (if i < 97 then
  (if i < 95 then
  (0,5,13) else (if i < 96 then
  (2,2,7) else (1,2,15))) else (if i < 99 then
  (if i < 98 then
  (0,9,11) else (2,2,9)) else (if i < 100 then
  (1,2,5) else (0,9,5)))) else (if i < 104 then
  (if i < 102 then
  (2,2,11) else (if i < 103 then
  (1,2,7) else (0,11,7))) else (if i < 106 then
  (if i < 105 then
  (2,2,13) else (1,2,9)) else (if i < 107 then
  (0,13,9) else (2,2,15)))))))) else (if i < 162 then
  (if i < 135 then
  (if i < 121 then
  (if i < 114 then
  (if i < 111 then
  (if i < 109 then
  (1,2,11) else (if i < 110 then
  (0,15,11) else (2,3,3))) else (if i < 112 then
  (0,6,16) else (if i < 113 then
  (0,7,5) else (0,2,9)))) else (if i < 117 then
  (if i < 115 then
  (0,9,7) else (if i < 116 then
  (0,10,8) else (0,11,9))) else (if i < 119 then
  (if i < 118 then
  (0,12,10) else (0,13,11)) else (if i < 120 then
  (0,14,12) else (0,15,13))))) else (if i < 128 then
  (if i < 124 then
  (if i < 122 then
  (0,16,14) else (if i < 123 then
  (2,5,0) else (1,5,7))) else (if i < 126 then
  (if i < 125 then
  (0,0,7) else (2,7,0)) else (if i < 127 then
  (1,7,9) else (0,0,9)))) else (if i < 131 then
  (if i < 129 then
  (2,9,0) else (if i < 130 then
  (1,9,11) else (0,0,11))) else (if i < 133 then
  (if i < 132 then
  (2,5,7) else (1,11,13)) else (if i < 134 then
  (0,0,13) else (2,13,0)))))) else (if i < 148 then
  (if i < 141 then
  (if i < 138 then
  (if i < 136 then
  (1,13,15) else (if i < 137 then
  (0,0,15) else (2,15,0))) else (if i < 139 then
  (1,15,5) else (if i < 140 then
  (0,0,5) else (2,5,2)))) else (if i < 144 then
  (if i < 142 then
  (1,11,7) else (if i < 143 then
  (0,2,11) else (2,7,2))) else (if i < 146 then
  (if i < 145 then
  (1,7,13) else (0,2,13)) else (if i < 147 then
  (2,9,2) else (1,9,15))))) else (if i < 155 then
  (if i < 151 then
  (if i < 149 then
  (0,2,15) else (if i < 150 then
  (2,11,2) else (1,11,5))) else (if i < 153 then
  (if i < 152 then
  (0,2,5) else (2,13,2)) else (if i < 154 then
  (1,13,7) else (0,2,7)))) else (if i < 158 then
  (if i < 156 then
  (2,15,2) else (if i < 157 then
  (1,15,9) else (0,8,6))) else (if i < 160 then
  (if i < 159 then
  (1,5,15) else (1,6,16)) else (if i < 161 then
  (1,7,5) else (1,8,6))))))) else (if i < 189 then
  (if i < 175 then
  (if i < 168 then
  (if i < 165 then
  (if i < 163 then
  (1,9,7) else (if i < 164 then
  (1,10,8) else (1,12,10))) else (if i < 166 then
  (1,11,9) else (if i < 167 then
  (1,13,11) else (1,14,12)))) else (if i < 171 then
  (if i < 169 then
  (1,15,13) else (if i < 170 then
  (1,16,14) else (1,5,2))) else (if i < 173 then
  (if i < 172 then
  (1,5,0) else (2,8,6)) else (if i < 174 then
  (2,7,13) else (1,0,11))))) else (if i < 182 then
  (if i < 178 then
  (if i < 176 then
  (0,13,0) else (if i < 177 then
  (2,9,15) else (1,9,0))) else (if i < 180 then
  (if i < 179 then
  (0,15,0) else (2,11,5)) else (if i < 181 then
  (1,11,0) else (0,5,0)))) else (if i < 185 then
  (if i < 183 then
  (2,13,7) else (if i < 184 then
  (1,13,0) else (0,7,0))) else (if i < 187 then
  (if i < 186 then
  (2,15,9) else (1,15,0)) else (if i < 188 then
  (0,9,0) else (2,5,13)))))) else (if i < 202 then
  (if i < 195 then
  (if i < 192 then
  (if i < 190 then
  (2,5,11) else (if i < 191 then
  (0,13,2) else (2,7,15))) else (if i < 193 then
  (1,7,2) else (if i < 194 then
  (2,13,5) else (2,9,5)))) else (if i < 198 then
  (if i < 196 then
  (1,9,2) else (if i < 197 then
  (0,5,2) else (2,11,7))) else (if i < 200 then
  (if i < 199 then
  (2,9,9) else (0,7,2)) else (if i < 201 then
  (2,13,9) else (1,13,2))))) else (if i < 209 then
  (if i < 205 then
  (if i < 203 then
  (0,9,2) else (if i < 204 then
  (2,15,11) else (1,15,2))) else (if i < 207 then
  (if i < 206 then
  (0,11,2) else (2,5,15)) else (if i < 208 then
  (2,6,16) else (2,7,5)))) else (if i < 212 then
  (if i < 210 then
  (0,11,0) else (if i < 211 then
  (1,9,5) else (2,10,8))) else (if i < 214 then
  (if i < 213 then
  (2,11,9) else (2,12,10)) else (if i < 215 then
  (2,13,11) else (2,14,12))))))))) else (if i < 324 then
  (if i < 270 then
  (if i < 243 then
  (if i < 229 then
  (if i < 222 then
  (if i < 219 then
  (if i < 217 then
  (2,0,1) else (if i < 218 then
  (2,16,14) else (0,6,3))) else (if i < 220 then
  (0,12,1) else (if i < 221 then
  (2,10,14) else (1,8,10)))) else (if i < 225 then
  (if i < 223 then
  (1,3,14) else (if i < 224 then
  (0,11,10) else (0,10,3))) else (if i < 227 then
  (if i < 226 then
  (1,14,14) else (1,6,3)) else (if i < 228 then
  (1,14,16) else (0,16,8))))) else (if i < 236 then
  (if i < 232 then
  (if i < 230 then
  (0,3,8) else (if i < 231 then
  (1,3,8) else (2,1,14))) else (if i < 234 then
  (if i < 233 then
  (1,10,6) else (1,14,1)) else (if i < 235 then
  (2,16,10) else (1,0,3)))) else (if i < 239 then
  (if i < 237 then
  (1,1,8) else (if i < 238 then
  (1,8,5) else (1,10,10))) else (if i < 241 then
  (if i < 240 then
  (2,16,12) else (2,16,16)) else (if i < 242 then
  (0,6,10) else (1,12,16)))))) else (if i < 256 then
  (if i < 249 then
  (if i < 246 then
  (if i < 244 then
  (0,6,14) else (if i < 245 then
  (2,1,16) else (0,10,12))) else (if i < 247 then
  (0,14,8) else (if i < 248 then
  (0,14,11) else (1,14,3)))) else (if i < 252 then
  (if i < 250 then
  (1,6,1) else (if i < 251 then
  (0,3,10) else (2,6,12))) else (if i < 254 then
  (if i < 253 then
  (0,3,6) else (0,10,6)) else (if i < 255 then
  (0,16,3) else (0,1,6))))) else (if i < 263 then
  (if i < 259 then
  (if i < 257 then
  (1,6,8) else (if i < 258 then
  (0,13,14) else (2,14,6))) else (if i < 261 then
  (if i < 260 then
  (2,14,13) else (1,12,6)) else (if i < 262 then
  (0,8,5) else (1,14,11)))) else (if i < 266 then
  (if i < 264 then
  (0,1,10) else (if i < 265 then
  (0,14,7) else (1,13,12))) else (if i < 268 then
  (if i < 267 then
  (2,10,9) else (1,12,3)) else (if i < 269 then
  (1,1,12) else (2,14,8))))))) else (if i < 297 then
  (if i < 283 then
  (if i < 276 then
  (if i < 273 then
  (if i < 271 then
  (2,8,5) else (if i < 272 then
  (0,14,10) else (1,7,12))) else (if i < 274 then
  (1,10,1) else (if i < 275 then
  (2,12,6) else (2,13,12)))) else (if i < 279 then
  (if i < 277 then
  (0,16,15) else (if i < 278 then
  (1,16,15) else (2,6,15))) else (if i < 281 then
  (if i < 280 then
  (2,0,14) else (1,3,10)) else (if i < 282 then
  (2,14,10) else (1,16,1))))) else (if i < 290 then
  (if i < 286 then
  (if i < 284 then
  (2,14,11) else (if i < 285 then
  (1,10,5) else (1,14,8))) else (if i < 288 then
  (if i < 287 then
  (0,16,1) else (2,7,10)) else (if i < 289 then
  (0,10,1) else (0,13,16)))) else (if i < 293 then
  (if i < 291 then
  (0,12,3) else (if i < 292 then
  (2,12,13) else (2,11,10))) else (if i < 295 then
  (if i < 294 then
  (1,11,8) else (0,13,6)) else (if i < 296 then
  (2,12,9) else (2,10,13)))))) else (if i < 310 then
  (if i < 303 then
  (if i < 300 then
  (if i < 298 then
  (1,16,3) else (if i < 299 then
  (1,6,15) else (2,10,16))) else (if i < 301 then
  (0,8,16) else (if i < 302 then
  (0,6,1) else (1,16,13)))) else (if i < 306 then
  (if i < 304 then
  (2,5,16) else (if i < 305 then
  (2,3,10) else (0,8,1))) else (if i < 308 then
  (if i < 307 then
  (0,16,13) else (1,10,3)) else (if i < 309 then
  (2,10,7) else (2,6,14))))) else (if i < 317 then
  (if i < 313 then
  (if i < 311 then
  (2,13,6) else (if i < 312 then
  (2,10,1) else (2,10,12))) else (if i < 315 then
  (if i < 314 then
  (0,10,10) else (0,5,14)) else (if i < 316 then
  (1,1,9) else (2,3,5)))) else (if i < 320 then
  (if i < 318 then
  (0,14,6) else (if i < 319 then
  (2,12,16) else (1,1,7))) else (if i < 322 then
  (if i < 321 then
  (2,9,8) else (2,10,6)) else (if i < 323 then
  (0,13,8) else (1,8,3)))))))) else (if i < 378 then
  (if i < 351 then
  (if i < 337 then
  (if i < 330 then
  (if i < 327 then
  (if i < 325 then
  (2,1,13) else (if i < 326 then
  (2,15,14) else (1,3,12))) else (if i < 328 then
  (0,6,9) else (if i < 329 then
  (1,14,9) else (1,9,8)))) else (if i < 333 then
  (if i < 331 then
  (1,14,10) else (if i < 332 then
  (0,11,8) else (1,0,8))) else (if i < 335 then
  (if i < 334 then
  (2,3,11) else (0,16,9)) else (if i < 336 then
  (1,2,14) else (2,2,6))))) else (if i < 344 then
  (if i < 340 then
  (if i < 338 then
  (1,15,4) else (if i < 339 then
  (2,16,13) else (2,4,11))) else (if i < 342 then
  (if i < 341 then
  (1,4,10) else (2,7,6)) else (if i < 343 then
  (0,5,12) else (1,12,1)))) else (if i < 347 then
  (if i < 345 then
  (2,1,5) else (if i < 346 then
  (0,14,3) else (0,0,10))) else (if i < 349 then
  (if i < 348 then
  (2,1,6) else (2,8,0)) else (if i < 350 then
  (0,3,16) else (0,13,4)))))) else (if i < 364 then
  (if i < 357 then
  (if i < 354 then
  (if i < 352 then
  (1,2,6) else (if i < 353 then
  (2,2,10) else (1,8,1))) else (if i < 355 then
  (2,9,10) else (if i < 356 then
  (0,8,10) else (1,3,1)))) else (if i < 360 then
  (if i < 358 then
  (0,12,13) else (if i < 359 then
  (1,10,13) else (0,1,1))) else (if i < 362 then
  (if i < 361 then
  (2,3,1) else (0,0,16)) else (if i < 363 then
  (2,16,3) else (2,14,0))))) else (if i < 371 then
  (if i < 367 then
  (if i < 365 then
  (1,1,3) else (if i < 366 then
  (1,4,11) else (2,4,14))) else (if i < 369 then
  (if i < 368 then
  (1,10,7) else (1,15,14)) else (if i < 370 then
  (2,11,16) else (1,12,9)))) else (if i < 374 then
  (if i < 372 then
  (0,7,4) else (if i < 373 then
  (2,8,14) else (1,4,5))) else (if i < 376 then
  (if i < 375 then
  (1,11,10) else (1,2,10)) else (if i < 377 then
  (2,2,14) else (2,1,1))))))) else (if i < 405 then
  (if i < 391 then
  (if i < 384 then
  (if i < 381 then
  (if i < 379 then
  (0,0,8) else (if i < 380 then
  (1,9,6) else (2,6,0))) else (if i < 382 then
  (1,13,8) else (if i < 383 then
  (2,13,3) else (1,9,4)))) else (if i < 387 then
  (if i < 385 then
  (0,13,10) else (if i < 386 then
  (1,12,7) else (2,3,13))) else (if i < 389 then
  (if i < 388 then
  (1,5,16) else (1,7,10)) else (if i < 390 then
  (2,7,1) else (2,5,12))))) else (if i < 398 then
  (if i < 394 then
  (if i < 392 then
  (2,8,15) else (if i < 393 then
  (1,15,6) else (2,15,1))) else (if i < 396 then
  (if i < 395 then
  (2,5,8) else (1,2,16)) else (if i < 397 then
  (2,2,8) else (0,4,5)))) else (if i < 401 then
  (if i < 399 then
  (2,8,4) else (if i < 400 then
  (1,7,6) else (2,14,5))) else (if i < 403 then
  (if i < 402 then
  (1,11,6) else (2,11,3)) else (if i < 404 then
  (0,10,5) else (1,3,5)))))) else (if i < 419 then
  (if i < 412 then
  (if i < 408 then
  (if i < 406 then
  (1,15,10) else (if i < 407 then
  (2,15,3) else (0,3,14))) else (if i < 410 then
  (if i < 409 then
  (1,5,1) else (0,2,6)) else (if i < 411 then
  (2,14,3) else (2,12,2)))) else (if i < 415 then
  (if i < 413 then
  (1,9,3) else (if i < 414 then
  (2,9,6) else (0,13,3))) else (if i < 417 then
  (if i < 416 then
  (0,7,1) else (2,6,13)) else (if i < 418 then
  (2,14,7) else (2,4,8))))) else (if i < 426 then
  (if i < 422 then
  (if i < 420 then
  (2,12,3) else (if i < 421 then
  (0,10,0) else (1,16,0))) else (if i < 424 then
  (if i < 423 then
  (0,12,0) else (1,1,11)) else (if i < 425 then
  (1,13,3) else (2,13,10)))) else (if i < 429 then
  (if i < 427 then
  (1,4,13) else (if i < 428 then
  (2,4,16) else (0,4,11))) else (if i < 431 then
  (if i < 430 then
  (2,14,4) else (0,14,5)) else (if i < 432 then
  (2,13,4) else (0,4,12)))))))))) else (if i < 650 then
  (if i < 541 then
  (if i < 487 then
  (if i < 460 then
  (if i < 446 then
  (if i < 439 then
  (if i < 436 then
  (if i < 434 then
  (0,15,12) else (if i < 435 then
  (1,13,10) else (2,3,15))) else (if i < 437 then
  (0,9,10) else (if i < 438 then
  (0,2,8) else (0,11,1)))) else (if i < 442 then
  (if i < 440 then
  (2,14,2) else (if i < 441 then
  (0,1,11) else (1,10,11))) else (if i < 444 then
  (if i < 443 then
  (1,8,4) else (0,12,2)) else (if i < 445 then
  (1,16,2) else (1,7,3))))) else (if i < 453 then
  (if i < 449 then
  (if i < 447 then
  (2,7,16) else (if i < 448 then
  (0,14,0) else (0,9,3))) else (if i < 451 then
  (if i < 450 then
  (0,15,1) else (2,14,9)) else (if i < 452 then
  (2,10,15) else (0,8,0)))) else (if i < 456 then
  (if i < 454 then
  (1,14,0) else (if i < 455 then
  (0,6,0) else (1,12,0))) else (if i < 458 then
  (if i < 457 then
  (0,4,15) else (2,6,4)) else (if i < 459 then
  (2,6,11) else (0,16,7)))))) else (if i < 473 then
  (if i < 466 then
  (if i < 463 then
  (if i < 461 then
  (1,6,0) else (if i < 462 then
  (1,8,14) else (1,9,1))) else (if i < 464 then
  (2,9,16) else (if i < 465 then
  (0,7,3) else (2,10,3)))) else (if i < 469 then
  (if i < 467 then
  (2,12,7) else (if i < 468 then
  (0,9,1) else (1,10,12))) else (if i < 471 then
  (if i < 470 then
  (2,16,9) else (0,4,13)) else (if i < 472 then
  (2,16,4) else (1,16,6))))) else (if i < 480 then
  (if i < 476 then
  (if i < 474 then
  (1,15,1) else (if i < 475 then
  (2,15,10) else (1,16,9))) else (if i < 478 then
  (if i < 477 then
  (0,16,0) else (1,10,0)) else (if i < 479 then
  (0,5,4) else (0,14,2)))) else (if i < 483 then
  (if i < 481 then
  (1,11,1) else (if i < 482 then
  (2,11,6) else (0,10,2))) else (if i < 485 then
  (if i < 484 then
  (1,14,2) else (0,15,4)) else (if i < 486 then
  (1,6,4) else (1,5,10))))))) else (if i < 514 then
  (if i < 500 then
  (if i < 493 then
  (if i < 490 then
  (if i < 488 then
  (1,13,1) else (if i < 489 then
  (2,13,8) else (1,13,4))) else (if i < 491 then
  (0,12,4) else (if i < 492 then
  (2,9,4) else (0,4,8)))) else (if i < 496 then
  (if i < 494 then
  (1,15,3) else (if i < 495 then
  (2,15,12) else (1,9,16))) else (if i < 498 then
  (if i < 497 then
  (2,9,3) else (0,11,4)) else (if i < 499 then
  (1,14,4) else (1,6,2))))) else (if i < 507 then
  (if i < 503 then
  (if i < 501 then
  (0,11,3) else (if i < 502 then
  (0,5,3) else (2,16,11))) else (if i < 505 then
  (if i < 504 then
  (2,10,5) else (1,11,4)) else (if i < 506 then
  (0,10,4) else (0,1,8)))) else (if i < 510 then
  (if i < 508 then
  (0,9,4) else (if i < 509 then
  (1,12,4) else (1,5,4))) else (if i < 512 then
  (if i < 511 then
  (0,16,4) else (1,9,10)) else (if i < 513 then
  (2,1,10) else (0,6,4)))))) else (if i < 527 then
  (if i < 520 then
  (if i < 517 then
  (if i < 515 then
  (0,15,3) else (if i < 516 then
  (2,5,14) else (0,6,2))) else (if i < 518 then
  (1,10,2) else (if i < 519 then
  (0,3,9) else (1,10,4)))) else (if i < 523 then
  (if i < 521 then
  (2,8,3) else (if i < 522 then
  (0,6,11) else (0,5,1))) else (if i < 525 then
  (if i < 524 then
  (0,5,10) else (2,12,5)) else (if i < 526 then
  (2,3,6) else (0,13,1))))) else (if i < 534 then
  (if i < 530 then
  (if i < 528 then
  (2,9,14) else (if i < 529 then
  (2,8,13) else (0,4,7))) else (if i < 532 then
  (if i < 531 then
  (2,10,4) else (0,8,4)) else (if i < 533 then
  (0,12,8) else (1,5,3)))) else (if i < 537 then
  (if i < 535 then
  (2,12,4) else (if i < 536 then
  (0,4,9) else (2,15,4))) else (if i < 539 then
  (if i < 538 then
  (0,4,14) else (0,4,10)) else (if i < 540 then
  (2,11,4) else (2,8,1)))))))) else (if i < 595 then
  (if i < 568 then
  (if i < 554 then
  (if i < 547 then
  (if i < 544 then
  (if i < 542 then
  (0,12,6) else (if i < 543 then
  (0,14,4) else (0,13,12))) else (if i < 545 then
  (0,1,16) else (if i < 546 then
  (2,5,4) else (0,4,16)))) else (if i < 550 then
  (if i < 548 then
  (1,8,0) else (if i < 549 then
  (2,14,1) else (1,7,4))) else (if i < 552 then
  (if i < 551 then
  (1,7,14) else (2,7,3)) else (if i < 553 then
  (0,15,14) else (2,3,12))))) else (if i < 561 then
  (if i < 557 then
  (if i < 555 then
  (1,1,6) else (if i < 556 then
  (1,16,4) else (2,16,1))) else (if i < 559 then
  (if i < 558 then
  (1,10,16) else (1,6,12)) else (if i < 560 then
  (2,7,4) else (0,4,6)))) else (if i < 564 then
  (if i < 562 then
  (0,10,7) else (if i < 563 then
  (0,1,12) else (0,3,7))) else (if i < 566 then
  (if i < 565 then
  (1,14,7) else (2,6,1)) else (if i < 567 then
  (1,1,14) else (2,1,12)))))) else (if i < 581 then
  (if i < 574 then
  (if i < 571 then
  (if i < 569 then
  (1,1,16) else (if i < 570 then
  (0,3,5) else (1,12,5))) else (if i < 572 then
  (1,3,6) else (if i < 573 then
  (0,3,2) else (2,12,14)))) else (if i < 577 then
  (if i < 575 then
  (0,10,14) else (if i < 576 then
  (2,3,14) else (1,6,10))) else (if i < 579 then
  (if i < 578 then
  (0,2,0) else (2,6,10)) else (if i < 580 then
  (2,6,6) else (0,1,3))))) else (if i < 588 then
  (if i < 584 then
  (if i < 582 then
  (1,4,2) else (if i < 583 then
  (1,2,3) else (0,1,2))) else (if i < 586 then
  (if i < 585 then
  (2,4,1) else (2,8,16)) else (if i < 587 then
  (1,1,2) else (2,1,3)))) else (if i < 591 then
  (if i < 589 then
  (0,1,14) else (if i < 590 then
  (2,2,3) else (1,1,0))) else (if i < 593 then
  (if i < 592 then
  (2,1,2) else (2,16,6)) else (if i < 594 then
  (0,10,15) else (1,1,15))))))) else (if i < 622 then
  (if i < 608 then
  (if i < 601 then
  (if i < 598 then
  (if i < 596 then
  (0,9,8) else (if i < 597 then
  (0,0,12) else (2,12,1))) else (if i < 599 then
  (2,10,0) else (if i < 600 then
  (0,12,16) else (0,6,5)))) else (if i < 604 then
  (if i < 602 then
  (1,6,5) else (if i < 603 then
  (1,12,14) else (1,12,8))) else (if i < 606 then
  (if i < 605 then
  (0,2,14) else (0,12,9)) else (if i < 607 then
  (2,8,2) else (0,14,1))))) else (if i < 615 then
  (if i < 611 then
  (if i < 609 then
  (0,3,12) else (if i < 610 then
  (0,0,6) else (0,16,12))) else (if i < 613 then
  (if i < 612 then
  (2,16,0) else (0,3,15)) else (if i < 614 then
  (1,10,15) else (0,7,6)))) else (if i < 618 then
  (if i < 616 then
  (2,12,8) else (if i < 617 then
  (2,6,7) else (0,14,14))) else (if i < 620 then
  (if i < 619 then
  (0,6,13) else (1,3,13)) else (if i < 621 then
  (1,16,10) else (0,14,15)))))) else (if i < 636 then
  (if i < 629 then
  (if i < 625 then
  (if i < 623 then
  (1,12,15) else (if i < 624 then
  (0,16,10) else (1,0,6))) else (if i < 627 then
  (if i < 626 then
  (2,0,12) else (1,11,14)) else (if i < 628 then
  (2,6,3) else (1,5,8)))) else (if i < 632 then
  (if i < 630 then
  (2,5,1) else (if i < 631 then
  (1,5,14) else (2,5,10))) else (if i < 634 then
  (if i < 633 then
  (2,3,16) else (1,2,8)) else (if i < 635 then
  (2,2,12) else (0,10,13))))) else (if i < 643 then
  (if i < 639 then
  (if i < 637 then
  (1,6,13) else (if i < 638 then
  (0,11,6) else (0,8,14))) else (if i < 641 then
  (if i < 640 then
  (2,1,11) else (0,0,14)) else (if i < 642 then
  (0,8,2) else (1,3,16)))) else (if i < 646 then
  (if i < 644 then
  (0,7,14) else (if i < 645 then
  (0,10,16) else (2,1,7))) else (if i < 648 then
  (if i < 647 then
  (0,6,7) else (1,16,7)) else (if i < 649 then
  (0,9,16) else (1,13,14))))))))) else (if i < 758 then
  (if i < 704 then
  (if i < 677 then
  (if i < 663 then
  (if i < 656 then
  (if i < 653 then
  (if i < 651 then
  (2,1,9) else (if i < 652 then
  (0,12,5) else (1,1,5))) else (if i < 654 then
  (1,8,2) else (if i < 655 then
  (1,16,12) else (0,12,7)))) else (if i < 659 then
  (if i < 657 then
  (1,3,7) else (if i < 658 then
  (2,8,10) else (1,7,16))) else (if i < 661 then
  (if i < 660 then
  (2,7,12) else (0,8,3)) else (if i < 662 then
  (2,4,13) else (1,4,12))))) else (if i < 670 then
  (if i < 666 then
  (if i < 664 then
  (1,1,10) else (if i < 665 then
  (0,3,13) else (1,8,13))) else (if i < 668 then
  (if i < 667 then
  (0,1,9) else (1,8,9)) else (if i < 669 then
  (0,15,8) else (0,9,6)))) else (if i < 673 then
  (if i < 671 then
  (2,12,15) else (if i < 672 then
  (2,3,9) else (2,4,15))) else (if i < 675 then
  (if i < 674 then
  (1,4,14) else (2,5,3)) else (if i < 676 then
  (1,4,7) else (2,4,10)))))) else (if i < 690 then
  (if i < 683 then
  (if i < 680 then
  (if i < 678 then
  (0,6,12) else (if i < 679 then
  (1,13,16) else (2,13,1))) else (if i < 681 then
  (0,14,9) else (if i < 682 then
  (1,3,9) else (2,7,14)))) else (if i < 686 then
  (if i < 684 then
  (0,1,15) else (if i < 685 then
  (1,14,15) else (2,3,7))) else (if i < 688 then
  (if i < 687 then
  (2,11,8) else (2,16,8)) else (if i < 689 then
  (0,1,7) else (1,6,7))))) else (if i < 697 then
  (if i < 693 then
  (if i < 691 then
  (1,9,12) else (if i < 692 then
  (2,9,1) else (0,3,3))) else (if i < 695 then
  (if i < 694 then
  (0,3,11) else (0,1,5)) else (if i < 696 then
  (1,16,5) else (0,6,8)))) else (if i < 700 then
  (if i < 698 then
  (2,8,12) else (if i < 699 then
  (0,2,12) else (0,10,11))) else (if i < 702 then
  (if i < 701 then
  (2,6,2) else (0,8,12)) else (if i < 703 then
  (1,8,16) else (0,2,16))))))) else (if i < 731 then
  (if i < 717 then
  (if i < 710 then
  (if i < 707 then
  (if i < 705 then
  (2,13,14) else (if i < 706 then
  (2,10,2) else (2,1,8))) else (if i < 708 then
  (0,7,10) else (if i < 709 then
  (1,6,14) else (2,4,9)))) else (if i < 713 then
  (if i < 711 then
  (1,4,8) else (if i < 712 then
  (0,12,14) else (1,0,10))) else (if i < 715 then
  (if i < 714 then
  (2,0,16) else (0,12,12)) else (if i < 716 then
  (1,0,14) else (2,0,8))))) else (if i < 724 then
  (if i < 720 then
  (if i < 718 then
  (1,2,12) else (if i < 719 then
  (2,2,16) else (2,14,14))) else (if i < 722 then
  (if i < 721 then
  (2,11,1) else (1,4,9)) else (if i < 723 then
  (2,4,12) else (1,16,8)))) else (if i < 727 then
  (if i < 725 then
  (1,0,16) else (if i < 726 then
  (2,0,10) else (2,4,7))) else (if i < 729 then
  (if i < 728 then
  (2,16,7) else (0,6,15)) else (if i < 730 then
  (0,1,13) else (1,12,13)))))) else (if i < 744 then
  (if i < 737 then
  (if i < 734 then
  (if i < 732 then
  (0,5,16) else (if i < 733 then
  (0,16,6) else (2,16,2))) else (if i < 735 then
  (2,1,15) else (if i < 736 then
  (2,12,0) else (1,4,15)))) else (if i < 740 then
  (if i < 738 then
  (0,7,16) else (if i < 739 then
  (2,3,0) else (2,4,5))) else (if i < 742 then
  (if i < 741 then
  (0,16,11) else (1,3,11)) else (if i < 743 then
  (0,14,16) else (1,11,12))))) else (if i < 751 then
  (if i < 747 then
  (if i < 745 then
  (2,11,12) else (if i < 746 then
  (0,7,12) else (2,14,16))) else (if i < 749 then
  (if i < 748 then
  (0,0,3) else (1,5,12)) else (if i < 750 then
  (1,15,8) else (2,15,6)))) else (if i < 754 then
  (if i < 752 then
  (1,0,12) else (if i < 753 then
  (0,15,10) else (1,14,13))) else (if i < 756 then
  (if i < 755 then
  (1,8,11) else (1,9,14)) else (if i < 757 then
  (2,9,12) else (0,12,15)))))))) else (if i < 812 then
  (if i < 785 then
  (if i < 771 then
  (if i < 764 then
  (if i < 761 then
  (if i < 759 then
  (1,8,15) else (if i < 760 then
  (0,8,11) else (1,16,11))) else (if i < 762 then
  (0,11,16) else (if i < 763 then
  (2,6,8) else (2,8,11)))) else (if i < 767 then
  (if i < 765 then
  (0,9,14) else (if i < 766 then
  (2,3,8) else (2,6,9))) else (if i < 769 then
  (if i < 768 then
  (1,8,12) else (0,16,16)) else (if i < 770 then
  (1,6,11) else (1,14,6))))) else (if i < 778 then
  (if i < 774 then
  (if i < 772 then
  (1,4,6) else (if i < 773 then
  (2,10,10) else (2,15,8))) else (if i < 776 then
  (if i < 775 then
  (1,16,16) else (0,2,10)) else (if i < 777 then
  (0,5,8) else (0,16,2)))) else (if i < 781 then
  (if i < 779 then
  (2,16,5) else (if i < 780 then
  (1,10,14) else (1,7,1))) else (if i < 783 then
  (if i < 782 then
  (1,12,12) else (1,13,6)) else (if i < 784 then
  (2,13,16) else (0,8,13)))))) else (if i < 798 then
  (if i < 791 then
  (if i < 788 then
  (if i < 786 then
  (1,1,13) else (if i < 787 then
  (2,2,0) else (0,0,2))) else (if i < 789 then
  (1,2,2) else (if i < 790 then
  (1,11,16) else (2,11,14)))) else (if i < 794 then
  (if i < 792 then
  (2,3,2) else (if i < 793 then
  (1,15,12) else (0,8,8))) else (if i < 796 then
  (if i < 795 then
  (0,9,12) else (1,3,4)) else (if i < 797 then
  (0,2,4) else (0,16,5))))) else (if i < 805 then
  (if i < 801 then
  (if i < 799 then
  (1,14,5) else (if i < 800 then
  (1,6,6) else (1,10,9))) else (if i < 803 then
  (if i < 802 then
  (0,8,9) else (1,6,9)) else (if i < 804 then
  (1,15,16) else (2,15,16)))) else (if i < 808 then
  (if i < 806 then
  (2,8,8) else (if i < 807 then
  (0,14,13) else (0,6,6))) else (if i < 810 then
  (if i < 809 then
  (1,3,15) else (0,15,16)) else (if i < 811 then
  (0,11,12) else (2,16,15))))))) else (if i < 839 then
  (if i < 825 then
  (if i < 818 then
  (if i < 815 then
  (if i < 813 then
  (2,12,11) else (if i < 814 then
  (0,10,9) else (1,12,2))) else (if i < 816 then
  (1,8,8) else (if i < 817 then
  (1,7,8) else (2,7,8)))) else (if i < 821 then
  (if i < 819 then
  (2,1,4) else (if i < 820 then
  (0,5,6) else (0,15,6))) else (if i < 823 then
  (if i < 822 then
  (2,6,5) else (2,14,15)) else (if i < 824 then
  (0,11,14) else (2,12,12))))) else (if i < 832 then
  (if i < 828 then
  (if i < 826 then
  (2,10,11) else (if i < 827 then
  (2,4,3) else (1,5,6))) else (if i < 830 then
  (if i < 829 then
  (2,5,6) else (0,8,7)) else (if i < 831 then
  (1,8,7) else (1,4,4)))) else (if i < 835 then
  (if i < 833 then
  (0,3,4) else (if i < 834 then
  (1,3,0) else (1,1,4))) else (if i < 837 then
  (if i < 836 then
  (0,4,4) else (0,4,3)) else (if i < 838 then
  (0,0,1) else (0,7,8)))))) else (if i < 853 then
  (if i < 846 then
  (if i < 842 then
  (if i < 840 then
  (2,4,6) else (if i < 841 then
  (2,8,7) else (0,4,1))) else (if i < 844 then
  (if i < 843 then
  (1,4,16) else (0,4,0)) else (if i < 845 then
  (2,3,4) else (1,4,3)))) else (if i < 849 then
  (if i < 847 then
  (2,4,4) else (if i < 848 then
  (1,0,1) else (1,3,3))) else (if i < 851 then
  (if i < 850 then
  (2,0,4) else (1,0,2)) else (if i < 852 then
  (2,0,6) else (1,1,1))))) else (if i < 860 then
  (if i < 856 then
  (if i < 854 then
  (2,1,0) else (if i < 855 then
  (0,12,11) else (1,12,11))) else (if i < 858 then
  (if i < 857 then
  (1,0,0) else (1,11,3)) else (if i < 859 then
  (2,2,4) else (1,2,1)))) else (if i < 863 then
  (if i < 861 then
  (0,4,2) else (if i < 862 then
  (0,8,15) else (2,0,3))) else (if i < 865 then
  (if i < 864 then
  (0,3,0) else (2,8,9)) else (if i < 866 then
  (0,2,1) else (2,0,2)))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 433 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*17^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 17, Exact C ∧ support C = 433) ∧
    (∀ C : Box 17, Exact C → 433 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal17
