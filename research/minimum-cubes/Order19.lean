import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal19

def entries (i : ℕ) : ℕ :=
  (if i < 3429 then
  (if i < 1714 then
  (if i < 857 then
  (if i < 428 then
  (if i < 214 then
  (if i < 107 then
  (if i < 53 then
  (if i < 26 then
  (if i < 13 then
  (if i < 6 then
  (if i < 3 then
  (if i < 1 then
  0 else (if i < 2 then
  0 else 1)) else 0) else 0) else (if i < 19 then
  0 else (if i < 22 then
  0 else (if i < 24 then
  (if i < 23 then
  259 else 0) else 0)))) else (if i < 39 then
  0 else (if i < 46 then
  (if i < 42 then
  (if i < 40 then
  946 else (if i < 41 then
  0 else 19)) else 0) else 0))) else (if i < 80 then
  (if i < 66 then
  (if i < 59 then
  (if i < 56 then
  0 else (if i < 57 then
  0 else (if i < 58 then
  934 else 0))) else (if i < 62 then
  (if i < 60 then
  0 else (if i < 61 then
  0 else 6)) else 0)) else (if i < 73 then
  0 else (if i < 76 then
  0 else (if i < 78 then
  0 else (if i < 79 then
  1062 else 0))))) else 0)) else (if i < 160 then
  (if i < 133 then
  (if i < 120 then
  (if i < 113 then
  (if i < 110 then
  (if i < 108 then
  0 else (if i < 109 then
  0 else 104)) else 0) else 0) else (if i < 126 then
  0 else (if i < 129 then
  (if i < 127 then
  0 else (if i < 128 then
  251 else 445)) else 0))) else (if i < 146 then
  0 else (if i < 153 then
  (if i < 149 then
  0 else (if i < 151 then
  (if i < 150 then
  107 else 0) else 0)) else 0))) else (if i < 187 then
  (if i < 173 then
  (if i < 166 then
  0 else (if i < 169 then
  (if i < 167 then
  0 else (if i < 168 then
  123 else 717)) else 0)) else 0) else (if i < 200 then
  (if i < 193 then
  (if i < 190 then
  (if i < 188 then
  0 else (if i < 189 then
  0 else 110)) else 0) else 0) else (if i < 207 then
  0 else (if i < 210 then
  (if i < 208 then
  111 else (if i < 209 then
  793 else 0)) else 0)))))) else (if i < 321 then
  (if i < 267 then
  (if i < 240 then
  (if i < 227 then
  (if i < 220 then
  (if i < 217 then
  (if i < 215 then
  0 else (if i < 216 then
  143 else 0)) else 0) else 0) else (if i < 233 then
  0 else (if i < 236 then
  (if i < 234 then
  114 else (if i < 235 then
  279 else 0)) else 0))) else (if i < 253 then
  0 else (if i < 260 then
  (if i < 256 then
  (if i < 254 then
  0 else (if i < 255 then
  0 else 116)) else 0) else 0))) else (if i < 294 then
  (if i < 280 then
  (if i < 273 then
  0 else (if i < 276 then
  (if i < 274 then
  117 else (if i < 275 then
  761 else 0)) else 0)) else 0) else (if i < 307 then
  (if i < 300 then
  (if i < 297 then
  (if i < 295 then
  0 else (if i < 296 then
  119 else 0)) else 0) else 0) else (if i < 314 then
  (if i < 310 then
  0 else (if i < 312 then
  0 else (if i < 313 then
  0 else 120))) else (if i < 317 then
  (if i < 315 then
  798 else 0) else 0))))) else (if i < 374 then
  (if i < 347 then
  (if i < 334 then
  0 else (if i < 340 then
  (if i < 337 then
  (if i < 335 then
  0 else (if i < 336 then
  122 else 0)) else 0) else 0)) else (if i < 360 then
  (if i < 353 then
  0 else (if i < 356 then
  (if i < 354 then
  108 else (if i < 355 then
  775 else 0)) else 0)) else (if i < 367 then
  (if i < 363 then
  (if i < 361 then
  0 else (if i < 362 then
  0 else 1036)) else (if i < 365 then
  0 else (if i < 366 then
  16 else 0))) else 0))) else (if i < 401 then
  (if i < 387 then
  (if i < 380 then
  0 else (if i < 383 then
  (if i < 381 then
  13 else 0) else (if i < 385 then
  (if i < 384 then
  817 else 0) else 0))) else (if i < 394 then
  0 else (if i < 397 then
  0 else (if i < 399 then
  0 else (if i < 400 then
  782 else 0))))) else (if i < 414 then
  (if i < 407 then
  (if i < 404 then
  (if i < 402 then
  14 else 0) else 0) else 0) else (if i < 421 then
  (if i < 417 then
  0 else (if i < 419 then
  0 else (if i < 420 then
  15 else 1066))) else 0)))))) else (if i < 642 then
  (if i < 535 then
  (if i < 481 then
  (if i < 454 then
  (if i < 441 then
  0 else (if i < 447 then
  (if i < 444 then
  (if i < 442 then
  788 else 0) else 0) else 0)) else (if i < 467 then
  0 else (if i < 474 then
  (if i < 470 then
  (if i < 468 then
  0 else (if i < 469 then
  0 else 106)) else (if i < 472 then
  (if i < 471 then
  826 else 0) else 0)) else 0))) else (if i < 508 then
  (if i < 494 then
  (if i < 487 then
  0 else (if i < 490 then
  (if i < 488 then
  0 else (if i < 489 then
  394 else 0)) else 0)) else 0) else (if i < 521 then
  (if i < 514 then
  (if i < 511 then
  (if i < 509 then
  0 else (if i < 510 then
  109 else 818)) else 0) else 0) else (if i < 528 then
  0 else (if i < 531 then
  (if i < 529 then
  773 else 0) else 0))))) else (if i < 588 then
  (if i < 561 then
  (if i < 548 then
  0 else (if i < 554 then
  (if i < 551 then
  (if i < 549 then
  0 else (if i < 550 then
  257 else 494)) else 0) else 0)) else (if i < 574 then
  (if i < 567 then
  0 else (if i < 570 then
  (if i < 568 then
  0 else (if i < 569 then
  455 else 0)) else 0)) else (if i < 581 then
  (if i < 577 then
  (if i < 575 then
  0 else (if i < 576 then
  115 else 485)) else 0) else 0))) else (if i < 615 then
  (if i < 601 then
  (if i < 594 then
  0 else (if i < 597 then
  (if i < 595 then
  778 else 0) else 0)) else 0) else (if i < 628 then
  (if i < 621 then
  (if i < 618 then
  (if i < 616 then
  118 else (if i < 617 then
  756 else 0)) else 0) else 0) else (if i < 635 then
  (if i < 631 then
  0 else (if i < 633 then
  0 else (if i < 634 then
  0 else 741))) else 0))))) else (if i < 749 then
  (if i < 695 then
  (if i < 668 then
  (if i < 655 then
  0 else (if i < 661 then
  (if i < 658 then
  (if i < 656 then
  121 else (if i < 657 then
  749 else 0)) else 0) else 0)) else (if i < 681 then
  (if i < 674 then
  0 else (if i < 677 then
  (if i < 675 then
  801 else 0) else 0)) else 0)) else (if i < 722 then
  (if i < 708 then
  (if i < 701 then
  (if i < 698 then
  (if i < 696 then
  187 else (if i < 697 then
  510 else 0)) else 0) else 0) else (if i < 715 then
  (if i < 711 then
  0 else (if i < 713 then
  0 else (if i < 714 then
  0 else 294))) else 0)) else (if i < 735 then
  (if i < 728 then
  (if i < 725 then
  (if i < 723 then
  0 else (if i < 724 then
  0 else 1057)) else 0) else 0) else (if i < 742 then
  0 else (if i < 745 then
  (if i < 743 then
  0 else (if i < 744 then
  2 else 0)) else 0))))) else (if i < 803 then
  (if i < 776 then
  (if i < 762 then
  (if i < 755 then
  0 else (if i < 758 then
  0 else (if i < 760 then
  0 else (if i < 761 then
  0 else 4)))) else 0) else (if i < 789 then
  (if i < 782 then
  (if i < 779 then
  0 else (if i < 780 then
  7 else 0)) else (if i < 785 then
  (if i < 783 then
  784 else 0) else 0)) else (if i < 796 then
  0 else (if i < 799 then
  0 else (if i < 801 then
  (if i < 800 then
  1007 else 0) else (if i < 802 then
  0 else 75)))))) else (if i < 830 then
  0 else (if i < 843 then
  (if i < 836 then
  (if i < 833 then
  0 else (if i < 834 then
  125 else 0)) else 0) else (if i < 850 then
  0 else (if i < 853 then
  (if i < 851 then
  0 else (if i < 852 then
  126 else 759)) else 0)))))))) else (if i < 1285 then
  (if i < 1071 then
  (if i < 964 then
  (if i < 910 then
  (if i < 883 then
  (if i < 870 then
  0 else (if i < 876 then
  (if i < 873 then
  0 else (if i < 874 then
  128 else 0)) else 0)) else (if i < 896 then
  (if i < 889 then
  0 else (if i < 892 then
  (if i < 890 then
  0 else (if i < 891 then
  0 else 129)) else (if i < 894 then
  (if i < 893 then
  347 else 0) else 0))) else (if i < 903 then
  (if i < 899 then
  0 else (if i < 901 then
  (if i < 900 then
  131 else 0) else 0)) else 0))) else (if i < 937 then
  (if i < 923 then
  (if i < 916 then
  0 else (if i < 919 then
  (if i < 917 then
  0 else (if i < 918 then
  132 else 335)) else 0)) else 0) else (if i < 950 then
  (if i < 943 then
  (if i < 940 then
  (if i < 938 then
  0 else (if i < 939 then
  0 else 183)) else 0) else 0) else (if i < 957 then
  0 else (if i < 960 then
  (if i < 958 then
  135 else (if i < 959 then
  543 else 0)) else 0))))) else (if i < 1017 then
  (if i < 990 then
  (if i < 977 then
  0 else (if i < 983 then
  (if i < 980 then
  (if i < 978 then
  0 else (if i < 979 then
  0 else 137)) else 0) else 0)) else (if i < 1003 then
  (if i < 996 then
  0 else (if i < 999 then
  (if i < 997 then
  0 else (if i < 998 then
  138 else 750)) else 0)) else 0)) else (if i < 1044 then
  (if i < 1030 then
  (if i < 1023 then
  (if i < 1020 then
  (if i < 1018 then
  0 else (if i < 1019 then
  0 else 140)) else 0) else 0) else (if i < 1037 then
  0 else (if i < 1040 then
  (if i < 1038 then
  141 else (if i < 1039 then
  735 else 0)) else 0))) else (if i < 1057 then
  0 else (if i < 1064 then
  (if i < 1060 then
  (if i < 1058 then
  0 else (if i < 1059 then
  0 else 113)) else 0) else 0))))) else (if i < 1178 then
  (if i < 1124 then
  (if i < 1097 then
  (if i < 1084 then
  (if i < 1077 then
  0 else (if i < 1080 then
  (if i < 1078 then
  144 else (if i < 1079 then
  725 else 0)) else 0)) else (if i < 1090 then
  (if i < 1087 then
  (if i < 1085 then
  0 else (if i < 1086 then
  0 else 1069)) else 0) else 0)) else (if i < 1110 then
  (if i < 1103 then
  0 else (if i < 1106 then
  (if i < 1104 then
  1050 else 0) else (if i < 1108 then
  (if i < 1107 then
  18 else 0) else 0))) else 0)) else (if i < 1151 then
  (if i < 1137 then
  (if i < 1130 then
  (if i < 1127 then
  (if i < 1125 then
  0 else (if i < 1126 then
  933 else 0)) else 0) else 0) else (if i < 1144 then
  (if i < 1140 then
  0 else (if i < 1142 then
  0 else (if i < 1143 then
  0 else 8))) else 0)) else (if i < 1164 then
  (if i < 1157 then
  0 else (if i < 1160 then
  (if i < 1158 then
  0 else (if i < 1159 then
  0 else 1034)) else (if i < 1162 then
  (if i < 1161 then
  0 else 11) else 0))) else 0))) else (if i < 1231 then
  (if i < 1204 then
  (if i < 1191 then
  0 else (if i < 1197 then
  (if i < 1194 then
  (if i < 1192 then
  0 else (if i < 1193 then
  0 else 127)) else (if i < 1195 then
  309 else 0)) else 0)) else (if i < 1217 then
  (if i < 1210 then
  0 else (if i < 1213 then
  (if i < 1211 then
  0 else (if i < 1212 then
  0 else 764)) else 0)) else 0)) else (if i < 1258 then
  (if i < 1244 then
  (if i < 1237 then
  (if i < 1234 then
  (if i < 1232 then
  0 else (if i < 1233 then
  0 else 130)) else (if i < 1235 then
  321 else 0)) else 0) else (if i < 1251 then
  0 else (if i < 1254 then
  (if i < 1252 then
  0 else (if i < 1253 then
  692 else 0)) else 0))) else (if i < 1271 then
  (if i < 1264 then
  (if i < 1261 then
  (if i < 1259 then
  0 else (if i < 1260 then
  133 else 295)) else 0) else 0) else (if i < 1278 then
  0 else (if i < 1281 then
  (if i < 1279 then
  273 else 0) else 0))))))) else (if i < 1499 then
  (if i < 1392 then
  (if i < 1338 then
  (if i < 1311 then
  (if i < 1298 then
  0 else (if i < 1304 then
  (if i < 1301 then
  (if i < 1299 then
  0 else (if i < 1300 then
  136 else 354)) else 0) else 0)) else (if i < 1324 then
  (if i < 1317 then
  0 else (if i < 1320 then
  (if i < 1318 then
  0 else (if i < 1319 then
  348 else 0)) else 0)) else 0)) else (if i < 1365 then
  (if i < 1351 then
  (if i < 1344 then
  (if i < 1341 then
  (if i < 1339 then
  0 else (if i < 1340 then
  139 else 706)) else 0) else 0) else (if i < 1358 then
  0 else (if i < 1361 then
  (if i < 1359 then
  742 else 0) else 0))) else (if i < 1378 then
  0 else (if i < 1385 then
  (if i < 1381 then
  (if i < 1379 then
  0 else (if i < 1380 then
  142 else 314)) else 0) else 0)))) else (if i < 1445 then
  (if i < 1418 then
  (if i < 1405 then
  (if i < 1398 then
  0 else (if i < 1401 then
  (if i < 1399 then
  710 else 0) else 0)) else 0) else (if i < 1431 then
  (if i < 1424 then
  (if i < 1421 then
  (if i < 1419 then
  0 else (if i < 1420 then
  145 else 703)) else 0) else 0) else (if i < 1438 then
  0 else (if i < 1441 then
  (if i < 1439 then
  721 else 0) else 0)))) else (if i < 1472 then
  (if i < 1458 then
  (if i < 1451 then
  (if i < 1448 then
  (if i < 1446 then
  0 else (if i < 1447 then
  0 else 9)) else 0) else 0) else (if i < 1465 then
  (if i < 1461 then
  0 else (if i < 1463 then
  0 else (if i < 1464 then
  0 else 3))) else (if i < 1468 then
  (if i < 1466 then
  1072 else 0) else 0))) else (if i < 1485 then
  0 else (if i < 1492 then
  (if i < 1488 then
  (if i < 1486 then
  0 else (if i < 1487 then
  5 else 0)) else 0) else 0))))) else (if i < 1606 then
  (if i < 1552 then
  (if i < 1525 then
  (if i < 1512 then
  (if i < 1505 then
  0 else (if i < 1508 then
  (if i < 1506 then
  1032 else 0) else 0)) else (if i < 1518 then
  0 else (if i < 1521 then
  (if i < 1519 then
  0 else (if i < 1520 then
  0 else 10)) else (if i < 1523 then
  0 else (if i < 1524 then
  1061 else 0))))) else 0) else (if i < 1579 then
  (if i < 1565 then
  (if i < 1558 then
  (if i < 1555 then
  0 else (if i < 1556 then
  0 else (if i < 1557 then
  146 else 651))) else 0) else (if i < 1572 then
  0 else (if i < 1575 then
  0 else (if i < 1577 then
  (if i < 1576 then
  673 else 184) else 0)))) else (if i < 1592 then
  (if i < 1585 then
  (if i < 1582 then
  0 else (if i < 1583 then
  148 else (if i < 1584 then
  623 else 0))) else 0) else (if i < 1599 then
  0 else (if i < 1602 then
  (if i < 1600 then
  0 else (if i < 1601 then
  0 else 398)) else (if i < 1604 then
  (if i < 1603 then
  149 else 0) else 0)))))) else (if i < 1660 then
  (if i < 1633 then
  (if i < 1619 then
  0 else (if i < 1626 then
  (if i < 1622 then
  0 else (if i < 1624 then
  (if i < 1623 then
  150 else 351) else 0)) else 0)) else (if i < 1646 then
  (if i < 1639 then
  0 else (if i < 1642 then
  (if i < 1640 then
  0 else (if i < 1641 then
  0 else 618)) else (if i < 1644 then
  (if i < 1643 then
  151 else 0) else 0))) else 0)) else (if i < 1687 then
  (if i < 1673 then
  (if i < 1666 then
  (if i < 1663 then
  (if i < 1661 then
  0 else (if i < 1662 then
  0 else 152)) else (if i < 1664 then
  675 else 0)) else 0) else (if i < 1680 then
  0 else (if i < 1683 then
  (if i < 1681 then
  0 else (if i < 1682 then
  660 else 153)) else 0))) else (if i < 1700 then
  0 else (if i < 1707 then
  (if i < 1703 then
  (if i < 1701 then
  0 else (if i < 1702 then
  0 else 154)) else (if i < 1705 then
  (if i < 1704 then
  648 else 0) else 0)) else 0)))))))) else (if i < 2571 then
  (if i < 2142 then
  (if i < 1928 then
  (if i < 1821 then
  (if i < 1767 then
  (if i < 1740 then
  (if i < 1727 then
  (if i < 1720 then
  0 else (if i < 1723 then
  (if i < 1721 then
  0 else (if i < 1722 then
  656 else 155)) else 0)) else 0) else (if i < 1753 then
  (if i < 1746 then
  (if i < 1743 then
  (if i < 1741 then
  0 else (if i < 1742 then
  0 else 177)) else (if i < 1744 then
  609 else 0)) else 0) else (if i < 1760 then
  0 else (if i < 1763 then
  (if i < 1761 then
  0 else (if i < 1762 then
  302 else 157)) else 0)))) else (if i < 1794 then
  (if i < 1780 then
  0 else (if i < 1787 then
  (if i < 1783 then
  (if i < 1781 then
  0 else (if i < 1782 then
  0 else 158)) else (if i < 1785 then
  (if i < 1784 then
  581 else 0) else 0)) else 0)) else (if i < 1807 then
  (if i < 1800 then
  0 else (if i < 1803 then
  (if i < 1801 then
  0 else (if i < 1802 then
  284 else 159)) else 0)) else (if i < 1814 then
  (if i < 1810 then
  0 else (if i < 1812 then
  0 else (if i < 1813 then
  0 else 160))) else 0)))) else (if i < 1874 then
  (if i < 1847 then
  (if i < 1834 then
  (if i < 1827 then
  0 else (if i < 1830 then
  0 else (if i < 1832 then
  (if i < 1831 then
  0 else 161) else (if i < 1833 then
  592 else 0)))) else 0) else (if i < 1860 then
  (if i < 1853 then
  0 else (if i < 1856 then
  (if i < 1854 then
  0 else (if i < 1855 then
  0 else 181)) else 0)) else (if i < 1867 then
  0 else (if i < 1870 then
  0 else (if i < 1872 then
  0 else (if i < 1873 then
  0 else 182)))))) else (if i < 1901 then
  (if i < 1887 then
  (if i < 1880 then
  (if i < 1877 then
  (if i < 1875 then
  458 else 0) else 0) else 0) else (if i < 1894 then
  0 else (if i < 1897 then
  (if i < 1895 then
  0 else (if i < 1896 then
  0 else 196)) else (if i < 1899 then
  (if i < 1898 then
  419 else 0) else 0)))) else (if i < 1914 then
  (if i < 1907 then
  (if i < 1904 then
  0 else (if i < 1905 then
  0 else (if i < 1906 then
  0 else 20))) else 0) else (if i < 1921 then
  0 else (if i < 1924 then
  0 else (if i < 1926 then
  (if i < 1925 then
  21 else 992) else 0))))))) else (if i < 2035 then
  (if i < 1981 then
  (if i < 1954 then
  (if i < 1941 then
  0 else (if i < 1947 then
  0 else (if i < 1950 then
  (if i < 1948 then
  0 else (if i < 1949 then
  41 else 0)) else 0))) else (if i < 1967 then
  (if i < 1960 then
  0 else (if i < 1963 then
  0 else (if i < 1965 then
  0 else (if i < 1966 then
  0 else 42)))) else (if i < 1974 then
  (if i < 1970 then
  (if i < 1968 then
  304 else 0) else 0) else 0))) else (if i < 2008 then
  (if i < 1994 then
  (if i < 1987 then
  0 else (if i < 1990 then
  0 else (if i < 1992 then
  (if i < 1991 then
  62 else 0) else 0))) else 0) else (if i < 2021 then
  (if i < 2014 then
  (if i < 2011 then
  (if i < 2009 then
  63 else (if i < 2010 then
  301 else 0)) else 0) else 0) else (if i < 2028 then
  0 else (if i < 2031 then
  0 else (if i < 2033 then
  (if i < 2032 then
  0 else 83) else 0)))))) else (if i < 2088 then
  (if i < 2061 then
  (if i < 2048 then
  0 else (if i < 2054 then
  (if i < 2051 then
  (if i < 2049 then
  0 else (if i < 2050 then
  0 else 84)) else (if i < 2052 then
  823 else (if i < 2053 then
  0 else 216))) else 0)) else (if i < 2074 then
  (if i < 2067 then
  0 else (if i < 2070 then
  0 else (if i < 2072 then
  (if i < 2071 then
  0 else 217) else (if i < 2073 then
  403 else 0)))) else 0)) else (if i < 2115 then
  (if i < 2101 then
  (if i < 2094 then
  (if i < 2091 then
  0 else (if i < 2092 then
  0 else (if i < 2093 then
  0 else 237))) else 0) else (if i < 2108 then
  0 else (if i < 2111 then
  0 else (if i < 2113 then
  (if i < 2112 then
  238 else 478) else 0)))) else (if i < 2128 then
  0 else (if i < 2135 then
  (if i < 2131 then
  0 else (if i < 2133 then
  (if i < 2132 then
  0 else 258) else 0)) else 0)))))) else (if i < 2356 then
  (if i < 2249 then
  (if i < 2195 then
  (if i < 2168 then
  (if i < 2155 then
  (if i < 2148 then
  0 else (if i < 2151 then
  0 else (if i < 2153 then
  (if i < 2152 then
  337 else 0) else 0))) else 0) else (if i < 2181 then
  (if i < 2174 then
  (if i < 2171 then
  0 else (if i < 2172 then
  0 else (if i < 2173 then
  0 else 162))) else (if i < 2177 then
  (if i < 2175 then
  290 else 0) else 0)) else (if i < 2188 then
  0 else (if i < 2191 then
  0 else (if i < 2193 then
  (if i < 2192 then
  0 else 601) else 0))))) else (if i < 2222 then
  (if i < 2208 then
  0 else (if i < 2215 then
  0 else (if i < 2218 then
  (if i < 2216 then
  200 else (if i < 2217 then
  527 else 0)) else 0))) else (if i < 2235 then
  (if i < 2228 then
  0 else (if i < 2231 then
  0 else (if i < 2233 then
  0 else (if i < 2234 then
  0 else 396)))) else 0))) else (if i < 2302 then
  (if i < 2275 then
  (if i < 2262 then
  (if i < 2255 then
  0 else (if i < 2258 then
  (if i < 2256 then
  0 else (if i < 2257 then
  0 else 409)) else (if i < 2260 then
  (if i < 2259 then
  203 else 0) else 0))) else (if i < 2268 then
  (if i < 2265 then
  0 else (if i < 2266 then
  0 else (if i < 2267 then
  22 else 787))) else 0)) else (if i < 2288 then
  (if i < 2281 then
  0 else (if i < 2284 then
  0 else (if i < 2286 then
  (if i < 2285 then
  0 else 307) else 0))) else 0)) else (if i < 2329 then
  (if i < 2315 then
  (if i < 2308 then
  0 else (if i < 2311 then
  (if i < 2309 then
  43 else (if i < 2310 then
  978 else 0)) else 0)) else (if i < 2322 then
  0 else (if i < 2325 then
  0 else (if i < 2327 then
  0 else (if i < 2328 then
  915 else 0))))) else (if i < 2342 then
  0 else (if i < 2349 then
  0 else (if i < 2352 then
  (if i < 2350 then
  0 else (if i < 2351 then
  64 else 277)) else 0)))))) else (if i < 2463 then
  (if i < 2409 then
  (if i < 2382 then
  (if i < 2369 then
  0 else (if i < 2375 then
  (if i < 2372 then
  (if i < 2370 then
  898 else 0) else 0) else 0)) else (if i < 2395 then
  (if i < 2388 then
  0 else (if i < 2391 then
  0 else (if i < 2393 then
  (if i < 2392 then
  0 else 85) else (if i < 2394 then
  327 else 0)))) else 0)) else (if i < 2436 then
  (if i < 2422 then
  (if i < 2415 then
  (if i < 2412 then
  (if i < 2410 then
  0 else (if i < 2411 then
  0 else 306)) else (if i < 2413 then
  0 else (if i < 2414 then
  218 else 334))) else 0) else (if i < 2429 then
  0 else (if i < 2432 then
  0 else (if i < 2434 then
  (if i < 2433 then
  362 else 0) else 0)))) else (if i < 2449 then
  0 else (if i < 2456 then
  (if i < 2452 then
  0 else (if i < 2454 then
  (if i < 2453 then
  0 else 239) else (if i < 2455 then
  468 else 0))) else 0)))) else (if i < 2517 then
  (if i < 2490 then
  (if i < 2476 then
  (if i < 2469 then
  0 else (if i < 2472 then
  0 else (if i < 2474 then
  (if i < 2473 then
  322 else 0) else 0))) else 0) else (if i < 2503 then
  (if i < 2496 then
  (if i < 2493 then
  0 else (if i < 2494 then
  536 else 0)) else 0) else (if i < 2510 then
  0 else (if i < 2513 then
  (if i < 2511 then
  0 else (if i < 2512 then
  0 else 12)) else 0)))) else (if i < 2544 then
  (if i < 2530 then
  0 else (if i < 2537 then
  0 else (if i < 2540 then
  (if i < 2538 then
  163 else 0) else 0))) else (if i < 2557 then
  (if i < 2550 then
  0 else (if i < 2553 then
  0 else (if i < 2555 then
  0 else (if i < 2556 then
  164 else 626)))) else 0)))))) else (if i < 3000 then
  (if i < 2785 then
  (if i < 2678 then
  (if i < 2624 then
  (if i < 2597 then
  (if i < 2584 then
  (if i < 2577 then
  0 else (if i < 2580 then
  (if i < 2578 then
  0 else (if i < 2579 then
  0 else 147)) else 0)) else 0) else (if i < 2610 then
  (if i < 2603 then
  (if i < 2600 then
  (if i < 2598 then
  95 else (if i < 2599 then
  340 else 0)) else 0) else 0) else (if i < 2617 then
  0 else (if i < 2620 then
  0 else (if i < 2622 then
  (if i < 2621 then
  204 else 367) else 0))))) else (if i < 2651 then
  (if i < 2637 then
  (if i < 2630 then
  (if i < 2627 then
  (if i < 2625 then
  0 else (if i < 2626 then
  0 else 260)) else 0) else 0) else (if i < 2644 then
  0 else (if i < 2647 then
  (if i < 2645 then
  0 else (if i < 2646 then
  427 else 0)) else 0))) else (if i < 2664 then
  0 else (if i < 2671 then
  (if i < 2667 then
  0 else (if i < 2669 then
  (if i < 2668 then
  0 else 23) else 0)) else 0)))) else (if i < 2731 then
  (if i < 2704 then
  (if i < 2691 then
  (if i < 2684 then
  0 else (if i < 2687 then
  (if i < 2685 then
  0 else (if i < 2686 then
  0 else 24)) else (if i < 2689 then
  (if i < 2688 then
  919 else 0) else 0))) else 0) else (if i < 2717 then
  (if i < 2710 then
  0 else (if i < 2713 then
  (if i < 2711 then
  44 else 0) else 0)) else (if i < 2724 then
  0 else (if i < 2727 then
  0 else (if i < 2729 then
  (if i < 2728 then
  0 else 45) else (if i < 2730 then
  908 else 0)))))) else (if i < 2758 then
  (if i < 2744 then
  0 else (if i < 2751 then
  0 else (if i < 2754 then
  (if i < 2752 then
  0 else (if i < 2753 then
  65 else 0)) else 0))) else (if i < 2771 then
  (if i < 2764 then
  0 else (if i < 2767 then
  0 else (if i < 2769 then
  0 else (if i < 2770 then
  0 else 66)))) else (if i < 2778 then
  (if i < 2774 then
  (if i < 2772 then
  323 else 0) else 0) else (if i < 2781 then
  (if i < 2779 then
  0 else (if i < 2780 then
  0 else 254)) else 0)))))) else (if i < 2892 then
  (if i < 2838 then
  (if i < 2811 then
  (if i < 2798 then
  0 else (if i < 2804 then
  (if i < 2801 then
  (if i < 2799 then
  87 else (if i < 2800 then
  470 else 0)) else 0) else 0)) else (if i < 2824 then
  (if i < 2817 then
  (if i < 2814 then
  (if i < 2812 then
  0 else (if i < 2813 then
  0 else 219)) else 0) else 0) else (if i < 2831 then
  0 else (if i < 2834 then
  (if i < 2832 then
  220 else (if i < 2833 then
  319 else 0)) else 0)))) else (if i < 2865 then
  (if i < 2851 then
  0 else (if i < 2858 then
  (if i < 2854 then
  (if i < 2852 then
  0 else (if i < 2853 then
  0 else 240)) else 0) else 0)) else (if i < 2878 then
  (if i < 2871 then
  0 else (if i < 2874 then
  (if i < 2872 then
  241 else (if i < 2873 then
  493 else 0)) else 0)) else 0))) else (if i < 2946 then
  (if i < 2919 then
  (if i < 2905 then
  (if i < 2898 then
  (if i < 2895 then
  0 else (if i < 2896 then
  0 else (if i < 2897 then
  0 else 165))) else (if i < 2901 then
  (if i < 2899 then
  300 else 0) else 0)) else (if i < 2912 then
  0 else (if i < 2915 then
  0 else (if i < 2917 then
  (if i < 2916 then
  0 else 418) else 0)))) else (if i < 2932 then
  0 else (if i < 2939 then
  0 else (if i < 2942 then
  (if i < 2940 then
  186 else (if i < 2941 then
  404 else 0)) else 0)))) else (if i < 2973 then
  (if i < 2959 then
  (if i < 2952 then
  0 else (if i < 2955 then
  0 else (if i < 2957 then
  0 else (if i < 2958 then
  0 else 313)))) else 0) else (if i < 2986 then
  (if i < 2979 then
  0 else (if i < 2982 then
  (if i < 2980 then
  0 else (if i < 2981 then
  0 else 461)) else (if i < 2984 then
  (if i < 2983 then
  205 else 0) else 0))) else (if i < 2993 then
  (if i < 2989 then
  (if i < 2987 then
  0 else (if i < 2988 then
  411 else 0)) else 0) else 0)))))) else (if i < 3214 then
  (if i < 3107 then
  (if i < 3053 then
  (if i < 3026 then
  (if i < 3013 then
  (if i < 3006 then
  0 else (if i < 3009 then
  (if i < 3007 then
  261 else 0) else 0)) else 0) else (if i < 3039 then
  (if i < 3032 then
  (if i < 3029 then
  (if i < 3027 then
  0 else (if i < 3028 then
  0 else 25)) else (if i < 3030 then
  1042 else 0)) else 0) else (if i < 3046 then
  0 else (if i < 3049 then
  (if i < 3047 then
  0 else (if i < 3048 then
  1003 else 0)) else 0)))) else (if i < 3080 then
  (if i < 3066 then
  0 else (if i < 3073 then
  (if i < 3069 then
  0 else (if i < 3071 then
  (if i < 3070 then
  0 else 46) else (if i < 3072 then
  785 else 0))) else 0)) else (if i < 3093 then
  (if i < 3086 then
  0 else (if i < 3089 then
  0 else (if i < 3091 then
  (if i < 3090 then
  985 else 0) else 0))) else 0))) else (if i < 3160 then
  (if i < 3133 then
  (if i < 3120 then
  (if i < 3113 then
  (if i < 3110 then
  0 else (if i < 3111 then
  0 else (if i < 3112 then
  0 else 67))) else (if i < 3116 then
  (if i < 3114 then
  777 else 0) else 0)) else (if i < 3126 then
  0 else (if i < 3129 then
  0 else (if i < 3131 then
  0 else (if i < 3132 then
  316 else 0))))) else (if i < 3146 then
  (if i < 3139 then
  0 else (if i < 3142 then
  (if i < 3140 then
  0 else (if i < 3141 then
  37 else 825)) else 0)) else (if i < 3153 then
  0 else (if i < 3156 then
  0 else (if i < 3158 then
  0 else (if i < 3159 then
  0 else 923)))))) else (if i < 3187 then
  (if i < 3173 then
  0 else (if i < 3180 then
  (if i < 3176 then
  (if i < 3174 then
  221 else (if i < 3175 then
  372 else 0)) else 0) else 0)) else (if i < 3200 then
  (if i < 3193 then
  (if i < 3190 then
  0 else (if i < 3191 then
  0 else (if i < 3192 then
  0 else 312))) else 0) else (if i < 3207 then
  0 else (if i < 3210 then
  0 else (if i < 3212 then
  0 else (if i < 3213 then
  0 else 242)))))))) else (if i < 3321 then
  (if i < 3267 then
  (if i < 3240 then
  (if i < 3227 then
  (if i < 3220 then
  (if i < 3217 then
  (if i < 3215 then
  281 else 0) else 0) else 0) else (if i < 3233 then
  (if i < 3230 then
  0 else (if i < 3231 then
  0 else (if i < 3232 then
  0 else 395))) else 0)) else (if i < 3253 then
  0 else (if i < 3260 then
  0 else (if i < 3263 then
  (if i < 3261 then
  0 else (if i < 3262 then
  166 else 0)) else 0)))) else (if i < 3294 then
  (if i < 3280 then
  (if i < 3273 then
  0 else (if i < 3276 then
  0 else (if i < 3278 then
  0 else (if i < 3279 then
  0 else 232)))) else (if i < 3287 then
  (if i < 3283 then
  (if i < 3281 then
  308 else 0) else 0) else 0)) else (if i < 3307 then
  (if i < 3300 then
  0 else (if i < 3303 then
  0 else (if i < 3305 then
  (if i < 3304 then
  124 else 0) else 0))) else 0))) else (if i < 3375 then
  (if i < 3348 then
  (if i < 3334 then
  (if i < 3327 then
  (if i < 3324 then
  (if i < 3322 then
  188 else (if i < 3323 then
  736 else 0)) else 0) else (if i < 3330 then
  0 else (if i < 3332 then
  (if i < 3331 then
  206 else 318) else 0))) else (if i < 3341 then
  0 else (if i < 3344 then
  0 else (if i < 3346 then
  0 else (if i < 3347 then
  0 else 243))))) else (if i < 3361 then
  0 else (if i < 3368 then
  (if i < 3364 then
  0 else (if i < 3366 then
  (if i < 3365 then
  0 else 244) else (if i < 3367 then
  438 else 0))) else 0))) else (if i < 3402 then
  (if i < 3388 then
  (if i < 3381 then
  0 else (if i < 3384 then
  0 else (if i < 3386 then
  0 else (if i < 3387 then
  262 else 0)))) else 0) else (if i < 3415 then
  (if i < 3408 then
  (if i < 3405 then
  0 else (if i < 3406 then
  423 else 0)) else 0) else 0)))))))) else (if i < 5144 then
  (if i < 4286 then
  (if i < 3857 then
  (if i < 3643 then
  (if i < 3536 then
  (if i < 3482 then
  (if i < 3455 then
  (if i < 3442 then
  (if i < 3435 then
  (if i < 3432 then
  (if i < 3430 then
  0 else (if i < 3431 then
  26 else 0)) else 0) else 0) else (if i < 3448 then
  0 else (if i < 3451 then
  (if i < 3449 then
  27 else (if i < 3450 then
  1029 else 0)) else 0))) else (if i < 3468 then
  0 else (if i < 3475 then
  (if i < 3471 then
  0 else (if i < 3473 then
  (if i < 3472 then
  0 else 47) else 0)) else 0))) else (if i < 3509 then
  (if i < 3495 then
  (if i < 3488 then
  0 else (if i < 3491 then
  (if i < 3489 then
  0 else (if i < 3490 then
  0 else 48)) else (if i < 3493 then
  (if i < 3492 then
  916 else 0) else 0))) else 0) else (if i < 3522 then
  (if i < 3515 then
  (if i < 3512 then
  0 else (if i < 3513 then
  0 else (if i < 3514 then
  0 else 68))) else 0) else (if i < 3529 then
  0 else (if i < 3532 then
  0 else (if i < 3534 then
  (if i < 3533 then
  69 else 929) else 0)))))) else (if i < 3589 then
  (if i < 3562 then
  (if i < 3549 then
  (if i < 3542 then
  0 else (if i < 3545 then
  (if i < 3543 then
  89 else 0) else 0)) else (if i < 3555 then
  0 else (if i < 3558 then
  0 else (if i < 3560 then
  0 else (if i < 3561 then
  90 else 757))))) else (if i < 3575 then
  (if i < 3568 then
  0 else (if i < 3571 then
  0 else (if i < 3573 then
  0 else (if i < 3574 then
  222 else 0)))) else 0)) else (if i < 3616 then
  (if i < 3602 then
  (if i < 3595 then
  (if i < 3592 then
  (if i < 3590 then
  0 else (if i < 3591 then
  0 else 223)) else (if i < 3593 then
  507 else 0)) else 0) else 0) else (if i < 3629 then
  (if i < 3622 then
  (if i < 3619 then
  0 else (if i < 3620 then
  0 else (if i < 3621 then
  0 else 168))) else (if i < 3625 then
  (if i < 3623 then
  360 else 0) else 0)) else (if i < 3636 then
  0 else (if i < 3639 then
  0 else (if i < 3641 then
  (if i < 3640 then
  0 else 324) else 0))))))) else (if i < 3750 then
  (if i < 3696 then
  (if i < 3669 then
  (if i < 3656 then
  0 else (if i < 3662 then
  0 else (if i < 3665 then
  (if i < 3663 then
  0 else (if i < 3664 then
  189 else 755)) else 0))) else (if i < 3682 then
  0 else (if i < 3689 then
  (if i < 3685 then
  (if i < 3683 then
  534 else 0) else 0) else (if i < 3692 then
  (if i < 3690 then
  0 else (if i < 3691 then
  0 else 477)) else (if i < 3694 then
  (if i < 3693 then
  207 else 0) else 0))))) else (if i < 3723 then
  (if i < 3709 then
  (if i < 3702 then
  0 else (if i < 3705 then
  0 else (if i < 3707 then
  0 else (if i < 3708 then
  245 else 384)))) else 0) else (if i < 3736 then
  (if i < 3729 then
  (if i < 3726 then
  0 else (if i < 3727 then
  432 else 0)) else 0) else (if i < 3743 then
  0 else (if i < 3746 then
  0 else (if i < 3748 then
  (if i < 3747 then
  0 else 417) else 0)))))) else (if i < 3803 then
  (if i < 3776 then
  (if i < 3763 then
  0 else (if i < 3769 then
  (if i < 3766 then
  0 else (if i < 3767 then
  263 else 0)) else 0)) else (if i < 3789 then
  0 else (if i < 3796 then
  (if i < 3792 then
  (if i < 3790 then
  0 else (if i < 3791 then
  28 else 1020)) else 0) else 0))) else (if i < 3830 then
  (if i < 3816 then
  (if i < 3809 then
  0 else (if i < 3812 then
  (if i < 3810 then
  987 else 0) else 0)) else 0) else (if i < 3843 then
  (if i < 3836 then
  (if i < 3833 then
  (if i < 3831 then
  0 else (if i < 3832 then
  0 else 49)) else (if i < 3834 then
  303 else 0)) else 0) else (if i < 3850 then
  0 else (if i < 3853 then
  (if i < 3851 then
  0 else (if i < 3852 then
  968 else 0)) else 0))))))) else (if i < 4071 then
  (if i < 3964 then
  (if i < 3910 then
  (if i < 3883 then
  (if i < 3870 then
  0 else (if i < 3876 then
  (if i < 3873 then
  0 else (if i < 3874 then
  0 else (if i < 3875 then
  70 else 926))) else 0)) else (if i < 3896 then
  (if i < 3889 then
  0 else (if i < 3892 then
  0 else (if i < 3894 then
  (if i < 3893 then
  0 else 900) else 0))) else (if i < 3903 then
  (if i < 3899 then
  0 else (if i < 3901 then
  0 else (if i < 3902 then
  0 else 91))) else (if i < 3906 then
  (if i < 3904 then
  497 else 0) else 0)))) else (if i < 3937 then
  (if i < 3923 then
  (if i < 3916 then
  0 else (if i < 3919 then
  0 else (if i < 3921 then
  0 else (if i < 3922 then
  889 else 0)))) else (if i < 3930 then
  0 else (if i < 3933 then
  0 else (if i < 3935 then
  (if i < 3934 then
  224 else 375) else 0)))) else (if i < 3950 then
  0 else (if i < 3957 then
  (if i < 3953 then
  (if i < 3951 then
  0 else (if i < 3952 then
  0 else 496)) else 0) else 0)))) else (if i < 4017 then
  (if i < 3990 then
  (if i < 3977 then
  0 else (if i < 3983 then
  0 else (if i < 3986 then
  (if i < 3984 then
  0 else (if i < 3985 then
  0 else 169)) else 0))) else (if i < 4003 then
  0 else (if i < 4010 then
  (if i < 4006 then
  (if i < 4004 then
  170 else (if i < 4005 then
  400 else 0)) else 0) else 0))) else (if i < 4044 then
  (if i < 4030 then
  (if i < 4023 then
  0 else (if i < 4026 then
  0 else (if i < 4028 then
  (if i < 4027 then
  0 else 190) else 0))) else 0) else (if i < 4057 then
  (if i < 4050 then
  (if i < 4047 then
  (if i < 4045 then
  0 else (if i < 4046 then
  191 else 541)) else 0) else (if i < 4053 then
  0 else (if i < 4055 then
  (if i < 4054 then
  0 else 208) else (if i < 4056 then
  441 else 0)))) else (if i < 4064 then
  0 else (if i < 4067 then
  0 else (if i < 4069 then
  (if i < 4068 then
  173 else 0) else 0))))))) else (if i < 4178 then
  (if i < 4124 then
  (if i < 4097 then
  (if i < 4084 then
  0 else (if i < 4090 then
  (if i < 4087 then
  (if i < 4085 then
  0 else (if i < 4086 then
  226 else 448)) else 0) else 0)) else (if i < 4110 then
  (if i < 4103 then
  0 else (if i < 4106 then
  0 else (if i < 4108 then
  (if i < 4107 then
  0 else 246) else 0))) else 0)) else (if i < 4151 then
  (if i < 4137 then
  (if i < 4130 then
  (if i < 4127 then
  (if i < 4125 then
  0 else (if i < 4126 then
  247 else 338)) else 0) else 0) else (if i < 4144 then
  0 else (if i < 4147 then
  (if i < 4145 then
  0 else (if i < 4146 then
  0 else 264)) else 0))) else (if i < 4164 then
  0 else (if i < 4171 then
  (if i < 4167 then
  (if i < 4165 then
  0 else (if i < 4166 then
  298 else 0)) else 0) else 0)))) else (if i < 4232 then
  (if i < 4205 then
  (if i < 4191 then
  0 else (if i < 4198 then
  (if i < 4194 then
  (if i < 4192 then
  0 else (if i < 4193 then
  29 else 0)) else 0) else 0)) else (if i < 4218 then
  (if i < 4211 then
  (if i < 4208 then
  0 else (if i < 4209 then
  0 else (if i < 4210 then
  0 else 30))) else (if i < 4214 then
  (if i < 4212 then
  993 else 0) else 0)) else 0)) else (if i < 4259 then
  (if i < 4245 then
  (if i < 4238 then
  (if i < 4235 then
  (if i < 4233 then
  0 else (if i < 4234 then
  0 else 50)) else 0) else 0) else (if i < 4252 then
  0 else (if i < 4255 then
  (if i < 4253 then
  51 else (if i < 4254 then
  315 else 0)) else 0))) else (if i < 4272 then
  (if i < 4265 then
  (if i < 4262 then
  0 else (if i < 4263 then
  71 else 0)) else 0) else (if i < 4279 then
  0 else (if i < 4282 then
  (if i < 4280 then
  0 else (if i < 4281 then
  72 else 905)) else 0)))))))) else (if i < 4715 then
  (if i < 4500 then
  (if i < 4393 then
  (if i < 4339 then
  (if i < 4312 then
  (if i < 4299 then
  0 else (if i < 4305 then
  (if i < 4302 then
  0 else (if i < 4303 then
  0 else (if i < 4304 then
  0 else 92))) else 0)) else (if i < 4325 then
  (if i < 4318 then
  0 else (if i < 4321 then
  0 else (if i < 4323 then
  (if i < 4322 then
  0 else 93) else (if i < 4324 then
  820 else 0)))) else 0)) else (if i < 4366 then
  (if i < 4352 then
  (if i < 4345 then
  0 else (if i < 4348 then
  (if i < 4346 then
  171 else (if i < 4347 then
  311 else 0)) else 0)) else (if i < 4359 then
  0 else (if i < 4362 then
  0 else (if i < 4364 then
  0 else (if i < 4365 then
  577 else 0))))) else (if i < 4379 then
  0 else (if i < 4386 then
  0 else (if i < 4389 then
  (if i < 4387 then
  0 else (if i < 4388 then
  192 else 553)) else 0))))) else (if i < 4446 then
  (if i < 4419 then
  (if i < 4406 then
  0 else (if i < 4412 then
  (if i < 4409 then
  (if i < 4407 then
  522 else 0) else 0) else (if i < 4415 then
  0 else (if i < 4417 then
  (if i < 4416 then
  433 else 209) else 0)))) else (if i < 4432 then
  (if i < 4425 then
  0 else (if i < 4428 then
  (if i < 4426 then
  0 else (if i < 4427 then
  0 else 227)) else (if i < 4430 then
  (if i < 4429 then
  531 else 0) else 0))) else 0)) else (if i < 4473 then
  (if i < 4459 then
  (if i < 4452 then
  (if i < 4449 then
  (if i < 4447 then
  431 else 0) else 0) else 0) else (if i < 4466 then
  0 else (if i < 4469 then
  (if i < 4467 then
  0 else (if i < 4468 then
  248 else 413)) else 0))) else (if i < 4486 then
  0 else (if i < 4493 then
  (if i < 4489 then
  (if i < 4487 then
  447 else 0) else 0) else 0))))) else (if i < 4607 then
  (if i < 4553 then
  (if i < 4526 then
  (if i < 4513 then
  (if i < 4506 then
  0 else (if i < 4509 then
  (if i < 4507 then
  0 else (if i < 4508 then
  342 else 0)) else 0)) else 0) else (if i < 4539 then
  (if i < 4532 then
  (if i < 4529 then
  (if i < 4527 then
  265 else 0) else 0) else 0) else (if i < 4546 then
  0 else (if i < 4549 then
  0 else (if i < 4551 then
  0 else (if i < 4552 then
  0 else 31)))))) else (if i < 4580 then
  (if i < 4566 then
  (if i < 4559 then
  (if i < 4556 then
  (if i < 4554 then
  1018 else 0) else 0) else 0) else (if i < 4573 then
  (if i < 4569 then
  0 else (if i < 4571 then
  0 else (if i < 4572 then
  325 else 0))) else 0)) else (if i < 4593 then
  0 else (if i < 4600 then
  (if i < 4596 then
  (if i < 4594 then
  0 else (if i < 4595 then
  52 else 956)) else 0) else 0)))) else (if i < 4661 then
  (if i < 4634 then
  (if i < 4620 then
  (if i < 4613 then
  0 else (if i < 4616 then
  (if i < 4614 then
  948 else 0) else 0)) else (if i < 4627 then
  (if i < 4623 then
  (if i < 4621 then
  0 else (if i < 4622 then
  0 else 73)) else (if i < 4625 then
  (if i < 4624 then
  911 else 0) else 0)) else 0)) else (if i < 4647 then
  (if i < 4640 then
  0 else (if i < 4643 then
  (if i < 4641 then
  0 else (if i < 4642 then
  760 else 0)) else 0)) else 0)) else (if i < 4688 then
  (if i < 4674 then
  (if i < 4667 then
  (if i < 4664 then
  0 else (if i < 4665 then
  94 else (if i < 4666 then
  276 else 0))) else 0) else (if i < 4681 then
  0 else (if i < 4684 then
  (if i < 4682 then
  0 else (if i < 4683 then
  0 else 861)) else 0))) else (if i < 4701 then
  0 else (if i < 4708 then
  0 else (if i < 4711 then
  (if i < 4709 then
  0 else (if i < 4710 then
  172 else 0)) else 0))))))) else (if i < 4929 then
  (if i < 4822 then
  (if i < 4768 then
  (if i < 4741 then
  (if i < 4728 then
  (if i < 4721 then
  0 else (if i < 4724 then
  0 else (if i < 4726 then
  0 else (if i < 4727 then
  0 else 225)))) else (if i < 4734 then
  (if i < 4731 then
  (if i < 4729 then
  292 else 0) else 0) else (if i < 4737 then
  0 else (if i < 4739 then
  (if i < 4738 then
  193 else 0) else 0)))) else (if i < 4754 then
  0 else (if i < 4761 then
  (if i < 4757 then
  (if i < 4755 then
  0 else (if i < 4756 then
  194 else 326)) else 0) else 0))) else (if i < 4795 then
  (if i < 4781 then
  (if i < 4774 then
  0 else (if i < 4777 then
  0 else (if i < 4779 then
  (if i < 4778 then
  0 else 210) else (if i < 4780 then
  414 else 0)))) else 0) else (if i < 4808 then
  (if i < 4801 then
  (if i < 4798 then
  0 else (if i < 4799 then
  0 else (if i < 4800 then
  0 else 185))) else 0) else (if i < 4815 then
  0 else (if i < 4818 then
  0 else (if i < 4820 then
  (if i < 4819 then
  96 else 754) else 0)))))) else (if i < 4875 then
  (if i < 4848 then
  (if i < 4835 then
  (if i < 4828 then
  (if i < 4825 then
  0 else (if i < 4826 then
  0 else (if i < 4827 then
  0 else 228))) else 0) else (if i < 4841 then
  0 else (if i < 4844 then
  0 else (if i < 4846 then
  (if i < 4845 then
  0 else 229) else (if i < 4847 then
  424 else 0))))) else (if i < 4861 then
  0 else (if i < 4868 then
  (if i < 4864 then
  0 else (if i < 4866 then
  0 else (if i < 4867 then
  0 else 249))) else 0))) else (if i < 4902 then
  (if i < 4888 then
  (if i < 4881 then
  0 else (if i < 4884 then
  0 else (if i < 4886 then
  (if i < 4885 then
  0 else 250) else (if i < 4887 then
  353 else 0)))) else 0) else (if i < 4915 then
  (if i < 4908 then
  (if i < 4905 then
  0 else (if i < 4906 then
  0 else (if i < 4907 then
  266 else 0))) else 0) else (if i < 4922 then
  0 else (if i < 4925 then
  0 else (if i < 4927 then
  (if i < 4926 then
  401 else 0) else 0))))))) else (if i < 5036 then
  (if i < 4982 then
  (if i < 4955 then
  (if i < 4942 then
  0 else (if i < 4948 then
  0 else (if i < 4951 then
  0 else (if i < 4953 then
  0 else (if i < 4954 then
  0 else 32))))) else (if i < 4968 then
  0 else (if i < 4975 then
  (if i < 4971 then
  0 else (if i < 4973 then
  (if i < 4972 then
  0 else 33) else (if i < 4974 then
  767 else 0))) else 0))) else (if i < 5009 then
  (if i < 4995 then
  0 else (if i < 5002 then
  (if i < 4998 then
  (if i < 4996 then
  0 else (if i < 4997 then
  202 else 0)) else 0) else 0)) else (if i < 5022 then
  (if i < 5015 then
  (if i < 5012 then
  0 else (if i < 5013 then
  0 else (if i < 5014 then
  0 else 54))) else (if i < 5018 then
  (if i < 5016 then
  371 else 0) else 0)) else (if i < 5029 then
  (if i < 5025 then
  (if i < 5023 then
  0 else (if i < 5024 then
  0 else 74)) else 0) else 0)))) else (if i < 5090 then
  (if i < 5063 then
  (if i < 5049 then
  (if i < 5042 then
  0 else (if i < 5045 then
  (if i < 5043 then
  17 else (if i < 5044 then
  928 else 0)) else 0)) else 0) else (if i < 5076 then
  (if i < 5069 then
  0 else (if i < 5072 then
  (if i < 5070 then
  174 else (if i < 5071 then
  415 else 0)) else 0)) else (if i < 5083 then
  0 else (if i < 5086 then
  0 else (if i < 5088 then
  0 else (if i < 5089 then
  385 else 0)))))) else (if i < 5117 then
  (if i < 5103 then
  (if i < 5096 then
  0 else (if i < 5099 then
  (if i < 5097 then
  0 else (if i < 5098 then
  195 else 296)) else 0)) else (if i < 5110 then
  0 else (if i < 5113 then
  0 else (if i < 5115 then
  0 else (if i < 5116 then
  0 else 439))))) else (if i < 5130 then
  0 else (if i < 5137 then
  0 else (if i < 5140 then
  (if i < 5138 then
  0 else (if i < 5139 then
  0 else 357)) else (if i < 5142 then
  (if i < 5141 then
  211 else 0) else 0)))))))))) else (if i < 6001 then
  (if i < 5572 then
  (if i < 5358 then
  (if i < 5251 then
  (if i < 5197 then
  (if i < 5170 then
  (if i < 5157 then
  0 else (if i < 5163 then
  (if i < 5160 then
  0 else (if i < 5161 then
  97 else (if i < 5162 then
  774 else 0))) else 0)) else (if i < 5183 then
  (if i < 5176 then
  0 else (if i < 5179 then
  0 else (if i < 5181 then
  (if i < 5180 then
  283 else 0) else 0))) else (if i < 5190 then
  (if i < 5186 then
  0 else (if i < 5188 then
  (if i < 5187 then
  0 else 230) else (if i < 5189 then
  288 else 0))) else 0))) else (if i < 5224 then
  (if i < 5210 then
  (if i < 5203 then
  0 else (if i < 5206 then
  0 else (if i < 5208 then
  (if i < 5207 then
  440 else 0) else 0))) else 0) else (if i < 5237 then
  (if i < 5230 then
  (if i < 5227 then
  0 else (if i < 5228 then
  105 else (if i < 5229 then
  469 else 0))) else 0) else (if i < 5244 then
  0 else (if i < 5247 then
  (if i < 5245 then
  0 else (if i < 5246 then
  0 else 530)) else 0))))) else (if i < 5304 then
  (if i < 5277 then
  (if i < 5264 then
  0 else (if i < 5270 then
  (if i < 5267 then
  0 else (if i < 5268 then
  397 else 0)) else 0)) else (if i < 5290 then
  (if i < 5283 then
  0 else (if i < 5286 then
  0 else (if i < 5288 then
  (if i < 5287 then
  267 else 0) else 0))) else 0)) else (if i < 5331 then
  (if i < 5317 then
  (if i < 5310 then
  0 else (if i < 5313 then
  0 else (if i < 5315 then
  (if i < 5314 then
  0 else 34) else (if i < 5316 then
  1009 else 0)))) else 0) else (if i < 5344 then
  (if i < 5337 then
  (if i < 5334 then
  (if i < 5332 then
  0 else (if i < 5333 then
  0 else 781)) else 0) else 0) else (if i < 5351 then
  0 else (if i < 5354 then
  0 else (if i < 5356 then
  0 else (if i < 5357 then
  55 else 509)))))))) else (if i < 5465 then
  (if i < 5411 then
  (if i < 5384 then
  (if i < 5371 then
  0 else (if i < 5377 then
  (if i < 5374 then
  0 else (if i < 5375 then
  0 else (if i < 5376 then
  289 else 0))) else 0)) else (if i < 5397 then
  (if i < 5390 then
  (if i < 5387 then
  (if i < 5385 then
  76 else (if i < 5386 then
  285 else 0)) else 0) else 0) else (if i < 5404 then
  (if i < 5400 then
  0 else (if i < 5402 then
  0 else (if i < 5403 then
  0 else 293))) else 0))) else (if i < 5438 then
  (if i < 5424 then
  0 else (if i < 5431 then
  0 else (if i < 5434 then
  (if i < 5432 then
  0 else (if i < 5433 then
  0 else 175)) else 0))) else (if i < 5451 then
  0 else (if i < 5458 then
  (if i < 5454 then
  (if i < 5452 then
  176 else (if i < 5453 then
  297 else 0)) else 0) else (if i < 5461 then
  0 else (if i < 5463 then
  (if i < 5462 then
  53 else 0) else 0)))))) else (if i < 5518 then
  (if i < 5491 then
  (if i < 5478 then
  0 else (if i < 5484 then
  (if i < 5481 then
  (if i < 5479 then
  0 else (if i < 5480 then
  197 else 867)) else 0) else 0)) else (if i < 5504 then
  (if i < 5497 then
  0 else (if i < 5500 then
  0 else (if i < 5502 then
  0 else (if i < 5503 then
  212 else 291)))) else 0)) else (if i < 5545 then
  (if i < 5531 then
  (if i < 5524 then
  (if i < 5521 then
  (if i < 5519 then
  0 else (if i < 5520 then
  0 else 77)) else 0) else 0) else (if i < 5538 then
  0 else (if i < 5541 then
  (if i < 5539 then
  78 else (if i < 5540 then
  895 else 0)) else 0))) else (if i < 5558 then
  0 else (if i < 5565 then
  (if i < 5561 then
  0 else (if i < 5563 then
  (if i < 5562 then
  0 else 98) else 0)) else 0)))))) else (if i < 5786 then
  (if i < 5679 then
  (if i < 5625 then
  (if i < 5598 then
  (if i < 5585 then
  (if i < 5578 then
  0 else (if i < 5581 then
  (if i < 5579 then
  0 else (if i < 5580 then
  0 else 201)) else (if i < 5583 then
  (if i < 5582 then
  407 else 0) else 0))) else (if i < 5591 then
  (if i < 5588 then
  (if i < 5586 then
  0 else (if i < 5587 then
  0 else 231)) else 0) else 0)) else (if i < 5611 then
  (if i < 5604 then
  0 else (if i < 5607 then
  (if i < 5605 then
  0 else (if i < 5606 then
  167 else 471)) else 0)) else 0)) else (if i < 5652 then
  (if i < 5638 then
  (if i < 5631 then
  (if i < 5628 then
  (if i < 5626 then
  0 else (if i < 5627 then
  0 else 252)) else 0) else 0) else (if i < 5645 then
  0 else (if i < 5648 then
  (if i < 5646 then
  253 else (if i < 5647 then
  437 else 0)) else 0))) else (if i < 5665 then
  0 else (if i < 5672 then
  (if i < 5668 then
  (if i < 5666 then
  0 else (if i < 5667 then
  268 else 0)) else 0) else 0)))) else (if i < 5732 then
  (if i < 5705 then
  (if i < 5692 then
  (if i < 5685 then
  0 else (if i < 5688 then
  (if i < 5686 then
  286 else 0) else 0)) else 0) else (if i < 5718 then
  (if i < 5711 then
  0 else (if i < 5714 then
  0 else (if i < 5716 then
  0 else (if i < 5717 then
  35 else 0)))) else 0)) else (if i < 5759 then
  (if i < 5745 then
  (if i < 5738 then
  (if i < 5735 then
  (if i < 5733 then
  0 else (if i < 5734 then
  0 else 36)) else (if i < 5736 then
  770 else 0)) else (if i < 5741 then
  0 else (if i < 5743 then
  0 else (if i < 5744 then
  0 else 56)))) else 0) else (if i < 5772 then
  (if i < 5765 then
  (if i < 5762 then
  0 else (if i < 5763 then
  57 else (if i < 5764 then
  317 else 0))) else 0) else 0)))) else (if i < 5893 then
  (if i < 5839 then
  (if i < 5812 then
  (if i < 5799 then
  (if i < 5792 then
  0 else (if i < 5795 then
  (if i < 5793 then
  0 else (if i < 5794 then
  156 else 698)) else 0)) else 0) else (if i < 5825 then
  (if i < 5818 then
  (if i < 5815 then
  (if i < 5813 then
  332 else 0) else 0) else (if i < 5821 then
  0 else (if i < 5823 then
  (if i < 5822 then
  198 else 856) else 0))) else 0)) else (if i < 5866 then
  (if i < 5852 then
  (if i < 5845 then
  (if i < 5842 then
  (if i < 5840 then
  0 else (if i < 5841 then
  446 else 0)) else 0) else 0) else (if i < 5859 then
  0 else (if i < 5862 then
  0 else (if i < 5864 then
  (if i < 5863 then
  0 else 299) else (if i < 5865 then
  213 else 0))))) else (if i < 5879 then
  0 else (if i < 5886 then
  (if i < 5882 then
  (if i < 5880 then
  0 else (if i < 5881 then
  79 else 776)) else 0) else 0)))) else (if i < 5947 then
  (if i < 5920 then
  (if i < 5906 then
  (if i < 5899 then
  0 else (if i < 5902 then
  (if i < 5900 then
  910 else 0) else 0)) else 0) else (if i < 5933 then
  (if i < 5926 then
  (if i < 5923 then
  (if i < 5921 then
  0 else (if i < 5922 then
  0 else 100)) else (if i < 5924 then
  849 else 0)) else 0) else (if i < 5940 then
  0 else (if i < 5943 then
  (if i < 5941 then
  0 else (if i < 5942 then
  498 else 0)) else 0)))) else (if i < 5974 then
  (if i < 5960 then
  (if i < 5953 then
  (if i < 5950 then
  (if i < 5948 then
  233 else (if i < 5949 then
  513 else 0)) else 0) else 0) else (if i < 5967 then
  (if i < 5963 then
  0 else (if i < 5965 then
  0 else (if i < 5966 then
  0 else 495))) else 0)) else (if i < 5987 then
  0 else (if i < 5994 then
  (if i < 5990 then
  (if i < 5988 then
  86 else (if i < 5989 then
  808 else 0)) else 0) else 0))))))) else (if i < 6430 then
  (if i < 6215 then
  (if i < 6108 then
  (if i < 6054 then
  (if i < 6027 then
  (if i < 6014 then
  (if i < 6007 then
  (if i < 6004 then
  0 else (if i < 6005 then
  0 else (if i < 6006 then
  0 else 358))) else 0) else 0) else (if i < 6040 then
  (if i < 6033 then
  (if i < 6030 then
  (if i < 6028 then
  378 else 0) else 0) else 0) else (if i < 6047 then
  (if i < 6043 then
  0 else (if i < 6045 then
  0 else (if i < 6046 then
  0 else 269))) else 0))) else (if i < 6081 then
  (if i < 6067 then
  0 else (if i < 6074 then
  0 else (if i < 6077 then
  (if i < 6075 then
  0 else (if i < 6076 then
  0 else 88)) else (if i < 6079 then
  (if i < 6078 then
  936 else 0) else 0)))) else (if i < 6094 then
  0 else (if i < 6101 then
  (if i < 6097 then
  (if i < 6095 then
  0 else (if i < 6096 then
  506 else 0)) else 0) else (if i < 6104 then
  0 else (if i < 6106 then
  (if i < 6105 then
  58 else 783) else 0)))))) else (if i < 6161 then
  (if i < 6134 then
  (if i < 6121 then
  0 else (if i < 6127 then
  (if i < 6124 then
  (if i < 6122 then
  0 else (if i < 6123 then
  0 else 779)) else 0) else 0)) else (if i < 6147 then
  (if i < 6140 then
  0 else (if i < 6143 then
  0 else (if i < 6145 then
  (if i < 6144 then
  178 else 0) else 0))) else 0)) else (if i < 6188 then
  (if i < 6174 then
  (if i < 6167 then
  (if i < 6164 then
  (if i < 6162 then
  179 else (if i < 6163 then
  336 else 0)) else 0) else 0) else (if i < 6181 then
  0 else (if i < 6184 then
  0 else (if i < 6186 then
  (if i < 6185 then
  0 else 199) else 0)))) else (if i < 6201 then
  0 else (if i < 6208 then
  (if i < 6204 then
  (if i < 6202 then
  0 else (if i < 6203 then
  0 else 134)) else (if i < 6206 then
  (if i < 6205 then
  287 else 0) else 0)) else 0))))) else (if i < 6322 then
  (if i < 6268 then
  (if i < 6241 then
  (if i < 6228 then
  (if i < 6221 then
  0 else (if i < 6224 then
  0 else (if i < 6226 then
  0 else (if i < 6227 then
  214 else 399)))) else (if i < 6234 then
  0 else (if i < 6237 then
  0 else (if i < 6239 then
  0 else (if i < 6240 then
  0 else 59))))) else (if i < 6254 then
  0 else (if i < 6261 then
  (if i < 6257 then
  0 else (if i < 6259 then
  (if i < 6258 then
  0 else 60) else (if i < 6260 then
  931 else 0))) else 0))) else (if i < 6295 then
  (if i < 6281 then
  0 else (if i < 6288 then
  (if i < 6284 then
  (if i < 6282 then
  0 else (if i < 6283 then
  80 else 0)) else 0) else 0)) else (if i < 6308 then
  (if i < 6301 then
  (if i < 6298 then
  0 else (if i < 6299 then
  0 else (if i < 6300 then
  0 else 81))) else (if i < 6304 then
  (if i < 6302 then
  886 else 0) else 0)) else 0))) else (if i < 6376 then
  (if i < 6349 then
  (if i < 6335 then
  (if i < 6328 then
  (if i < 6325 then
  (if i < 6323 then
  0 else (if i < 6324 then
  0 else 101)) else 0) else 0) else (if i < 6342 then
  0 else (if i < 6345 then
  (if i < 6343 then
  102 else (if i < 6344 then
  275 else 0)) else (if i < 6347 then
  0 else (if i < 6348 then
  234 else 0))))) else (if i < 6362 then
  0 else (if i < 6369 then
  (if i < 6365 then
  0 else (if i < 6367 then
  (if i < 6366 then
  235 else 420) else 0)) else 0))) else (if i < 6403 then
  (if i < 6389 then
  (if i < 6382 then
  0 else (if i < 6385 then
  0 else (if i < 6387 then
  0 else (if i < 6388 then
  255 else 0)))) else 0) else (if i < 6416 then
  (if i < 6409 then
  (if i < 6406 then
  (if i < 6404 then
  0 else (if i < 6405 then
  0 else 256)) else (if i < 6407 then
  320 else 0)) else 0) else (if i < 6423 then
  0 else (if i < 6426 then
  0 else (if i < 6428 then
  (if i < 6427 then
  270 else 0) else 0)))))))) else (if i < 6644 then
  (if i < 6537 then
  (if i < 6483 then
  (if i < 6456 then
  (if i < 6443 then
  0 else (if i < 6449 then
  (if i < 6446 then
  (if i < 6444 then
  0 else (if i < 6445 then
  0 else 274)) else 0) else 0)) else (if i < 6469 then
  0 else (if i < 6476 then
  0 else (if i < 6479 then
  (if i < 6477 then
  0 else (if i < 6478 then
  0 else 38)) else 0)))) else (if i < 6510 then
  (if i < 6496 then
  0 else (if i < 6503 then
  (if i < 6499 then
  (if i < 6497 then
  39 else (if i < 6498 then
  1001 else 0)) else 0) else (if i < 6506 then
  (if i < 6504 then
  180 else (if i < 6505 then
  282 else 0)) else 0))) else (if i < 6523 then
  (if i < 6516 then
  0 else (if i < 6519 then
  0 else (if i < 6521 then
  0 else (if i < 6522 then
  0 else 558)))) else 0))) else (if i < 6590 then
  (if i < 6563 then
  (if i < 6550 then
  (if i < 6543 then
  0 else (if i < 6546 then
  (if i < 6544 then
  0 else (if i < 6545 then
  0 else 99)) else (if i < 6548 then
  (if i < 6547 then
  330 else 0) else 0))) else 0) else (if i < 6576 then
  (if i < 6569 then
  (if i < 6566 then
  (if i < 6564 then
  0 else (if i < 6565 then
  765 else 0)) else 0) else 0) else (if i < 6583 then
  0 else (if i < 6586 then
  0 else (if i < 6588 then
  (if i < 6587 then
  0 else 416) else (if i < 6589 then
  215 else 0)))))) else (if i < 6617 then
  (if i < 6603 then
  (if i < 6596 then
  0 else (if i < 6599 then
  0 else (if i < 6601 then
  (if i < 6600 then
  0 else 61) else (if i < 6602 then
  272 else 0)))) else 0) else (if i < 6630 then
  (if i < 6623 then
  (if i < 6620 then
  (if i < 6618 then
  0 else (if i < 6619 then
  0 else 914)) else 0) else 0) else (if i < 6637 then
  0 else (if i < 6640 then
  0 else (if i < 6642 then
  0 else (if i < 6643 then
  82 else 901)))))))) else (if i < 6751 then
  (if i < 6697 then
  (if i < 6670 then
  (if i < 6657 then
  0 else (if i < 6663 then
  (if i < 6660 then
  0 else (if i < 6661 then
  0 else (if i < 6662 then
  305 else 0))) else 0)) else (if i < 6683 then
  0 else (if i < 6690 then
  (if i < 6686 then
  (if i < 6684 then
  0 else (if i < 6685 then
  103 else 834)) else 0) else 0))) else (if i < 6724 then
  (if i < 6710 then
  (if i < 6703 then
  0 else (if i < 6706 then
  (if i < 6704 then
  902 else 0) else (if i < 6708 then
  (if i < 6707 then
  0 else 236) else (if i < 6709 then
  457 else 0)))) else 0) else (if i < 6737 then
  (if i < 6730 then
  (if i < 6727 then
  (if i < 6725 then
  0 else (if i < 6726 then
  0 else 381)) else 0) else 0) else (if i < 6744 then
  0 else (if i < 6747 then
  0 else (if i < 6749 then
  (if i < 6748 then
  112 else 280) else 0)))))) else (if i < 6805 then
  (if i < 6778 then
  (if i < 6764 then
  0 else (if i < 6771 then
  (if i < 6767 then
  (if i < 6765 then
  0 else (if i < 6766 then
  0 else 453)) else 0) else 0)) else (if i < 6791 then
  (if i < 6784 then
  0 else (if i < 6787 then
  0 else (if i < 6789 then
  (if i < 6788 then
  430 else 0) else 0))) else 0)) else (if i < 6832 then
  (if i < 6818 then
  (if i < 6811 then
  (if i < 6808 then
  (if i < 6806 then
  0 else (if i < 6807 then
  271 else 0)) else 0) else 0) else 0) else (if i < 6845 then
  (if i < 6838 then
  0 else (if i < 6841 then
  (if i < 6839 then
  40 else (if i < 6840 then
  995 else 0)) else 0)) else (if i < 6852 then
  0 else (if i < 6855 then
  0 else (if i < 6857 then
  0 else (if i < 6858 then
  986 else 0)))))))))))))

def witness : Box 19 := fun x y z => entries ((x.val*19+y.val)*19+z.val)

def lines (i : ℕ) : Line 19 :=
  (if i < 541 then
  (if i < 270 then
  (if i < 135 then
  (if i < 67 then
  (if i < 33 then
  (if i < 16 then
  (if i < 8 then
  (if i < 4 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (2,0,0)) else (if i < 3 then
  (2,2,1) else (1,4,1))) else (if i < 6 then
  (if i < 5 then
  (2,2,2) else (2,4,2)) else (if i < 7 then
  (1,0,4) else (1,2,0)))) else (if i < 12 then
  (if i < 10 then
  (if i < 9 then
  (2,3,3) else (2,4,0)) else (if i < 11 then
  (1,4,0) else (1,3,2))) else (if i < 14 then
  (if i < 13 then
  (2,6,18) else (0,1,0)) else (if i < 15 then
  (0,2,2) else (0,3,1))))) else (if i < 24 then
  (if i < 20 then
  (if i < 18 then
  (if i < 17 then
  (0,0,4) else (1,13,7)) else (if i < 19 then
  (0,1,4) else (0,2,3))) else (if i < 22 then
  (if i < 21 then
  (2,5,5) else (1,5,5)) else (if i < 23 then
  (0,5,5) else (2,7,7)))) else (if i < 28 then
  (if i < 26 then
  (if i < 25 then
  (1,7,7) else (0,7,7)) else (if i < 27 then
  (2,9,9) else (1,9,9))) else (if i < 30 then
  (if i < 29 then
  (0,9,9) else (2,11,11)) else (if i < 31 then
  (1,11,11) else (if i < 32 then
  (0,11,11) else (2,13,13))))))) else (if i < 50 then
  (if i < 41 then
  (if i < 37 then
  (if i < 35 then
  (if i < 34 then
  (1,13,13) else (0,13,13)) else (if i < 36 then
  (2,15,15) else (1,15,15))) else (if i < 39 then
  (if i < 38 then
  (0,13,5) else (2,17,17)) else (if i < 40 then
  (1,17,17) else (0,17,17)))) else (if i < 45 then
  (if i < 43 then
  (if i < 42 then
  (2,5,7) else (1,5,9)) else (if i < 44 then
  (0,7,9) else (2,7,9))) else (if i < 47 then
  (if i < 46 then
  (1,7,11) else (0,9,11)) else (if i < 48 then
  (2,9,11) else (if i < 49 then
  (1,9,13) else (0,11,13)))))) else (if i < 58 then
  (if i < 54 then
  (if i < 52 then
  (if i < 51 then
  (2,11,13) else (1,11,15)) else (if i < 53 then
  (0,13,15) else (2,15,2))) else (if i < 56 then
  (if i < 55 then
  (1,13,17) else (0,15,17)) else (if i < 57 then
  (2,15,17) else (1,15,5)))) else (if i < 62 then
  (if i < 60 then
  (if i < 59 then
  (0,17,5) else (2,17,5)) else (if i < 61 then
  (1,17,7) else (0,5,7))) else (if i < 64 then
  (if i < 63 then
  (2,5,9) else (1,5,13)) else (if i < 65 then
  (0,9,13) else (if i < 66 then
  (2,7,11) else (1,7,15)))))))) else (if i < 101 then
  (if i < 84 then
  (if i < 75 then
  (if i < 71 then
  (if i < 69 then
  (if i < 68 then
  (0,11,15) else (2,9,13)) else (if i < 70 then
  (1,9,17) else (0,13,17))) else (if i < 73 then
  (if i < 72 then
  (2,11,15) else (1,11,5)) else (if i < 74 then
  (0,15,5) else (2,13,17)))) else (if i < 79 then
  (if i < 77 then
  (if i < 76 then
  (1,2,4) else (0,17,7)) else (if i < 78 then
  (2,15,5) else (1,15,9))) else (if i < 81 then
  (if i < 80 then
  (0,5,9) else (2,17,7)) else (if i < 82 then
  (1,17,11) else (if i < 83 then
  (0,7,11) else (2,5,11)))))) else (if i < 92 then
  (if i < 88 then
  (if i < 86 then
  (if i < 85 then
  (1,5,17) else (0,11,17)) else (if i < 87 then
  (0,11,2) else (1,7,5))) else (if i < 90 then
  (if i < 89 then
  (0,15,15) else (2,9,15)) else (if i < 91 then
  (1,9,7) else (0,15,7)))) else (if i < 96 then
  (if i < 94 then
  (if i < 93 then
  (2,11,17) else (1,11,9)) else (if i < 95 then
  (0,17,9) else (1,7,13))) else (if i < 98 then
  (if i < 97 then
  (1,13,11) else (0,5,11)) else (if i < 99 then
  (2,15,7) else (if i < 100 then
  (0,2,9) else (0,7,13))))))) else (if i < 118 then
  (if i < 109 then
  (if i < 105 then
  (if i < 103 then
  (if i < 102 then
  (2,17,9) else (1,17,15)) else (if i < 104 then
  (0,9,15) else (2,0,5))) else (if i < 107 then
  (if i < 106 then
  (0,9,2) else (0,5,13)) else (if i < 108 then
  (2,0,7) else (1,0,11)))) else (if i < 113 then
  (if i < 111 then
  (if i < 110 then
  (0,7,15) else (2,0,9)) else (if i < 112 then
  (1,0,17) else (0,13,2))) else (if i < 115 then
  (if i < 114 then
  (2,2,17) else (1,0,5)) else (if i < 116 then
  (0,11,5) else (if i < 117 then
  (2,0,13) else (1,0,7)))))) else (if i < 126 then
  (if i < 122 then
  (if i < 120 then
  (if i < 119 then
  (0,13,7) else (2,0,15)) else (if i < 121 then
  (1,0,9) else (0,15,9))) else (if i < 124 then
  (if i < 123 then
  (2,0,17) else (1,0,15)) else (if i < 125 then
  (2,9,2) else (2,2,5)))) else (if i < 130 then
  (if i < 128 then
  (if i < 127 then
  (1,2,15) else (0,5,15)) else (if i < 129 then
  (2,2,7) else (1,2,17))) else (if i < 132 then
  (if i < 131 then
  (0,7,17) else (2,2,9)) else (if i < 133 then
  (1,2,5) else (if i < 134 then
  (0,9,5) else (1,17,9))))))))) else (if i < 202 then
  (if i < 168 then
  (if i < 151 then
  (if i < 143 then
  (if i < 139 then
  (if i < 137 then
  (if i < 136 then
  (1,2,7) else (0,11,7)) else (if i < 138 then
  (2,2,13) else (1,2,9))) else (if i < 141 then
  (if i < 140 then
  (0,13,9) else (2,2,15)) else (if i < 142 then
  (1,2,11) else (0,15,11)))) else (if i < 147 then
  (if i < 145 then
  (if i < 144 then
  (2,0,11) else (1,2,13)) else (if i < 146 then
  (0,17,13) else (0,5,17))) else (if i < 149 then
  (if i < 148 then
  (2,7,2) else (0,7,5)) else (if i < 150 then
  (0,8,6) else (0,9,7))))) else (if i < 159 then
  (if i < 155 then
  (if i < 153 then
  (if i < 152 then
  (0,10,8) else (0,11,9)) else (if i < 154 then
  (0,12,10) else (0,13,11))) else (if i < 157 then
  (if i < 156 then
  (0,14,12) else (0,0,17)) else (if i < 158 then
  (0,16,14) else (0,17,15)))) else (if i < 163 then
  (if i < 161 then
  (if i < 160 then
  (0,18,16) else (2,5,0)) else (if i < 162 then
  (1,5,7) else (0,0,7))) else (if i < 165 then
  (if i < 164 then
  (2,7,0) else (1,7,9)) else (if i < 166 then
  (0,0,9) else (if i < 167 then
  (2,9,0) else (1,15,0))))))) else (if i < 185 then
  (if i < 176 then
  (if i < 172 then
  (if i < 170 then
  (if i < 169 then
  (0,0,11) else (2,11,0)) else (if i < 171 then
  (1,11,13) else (0,0,13))) else (if i < 174 then
  (if i < 173 then
  (2,13,0) else (2,11,5)) else (if i < 175 then
  (0,0,15) else (2,15,0)))) else (if i < 180 then
  (if i < 178 then
  (if i < 177 then
  (1,15,17) else (0,15,13)) else (if i < 179 then
  (2,17,0) else (1,17,5))) else (if i < 182 then
  (if i < 181 then
  (0,0,5) else (2,5,2)) else (if i < 183 then
  (1,5,11) else (if i < 184 then
  (2,2,11) else (0,6,18)))))) else (if i < 193 then
  (if i < 189 then
  (if i < 187 then
  (if i < 186 then
  (2,13,5) else (0,2,13)) else (if i < 188 then
  (0,17,11) else (1,9,15))) else (if i < 191 then
  (if i < 190 then
  (0,2,15) else (2,11,2)) else (if i < 192 then
  (1,11,17) else (0,2,17)))) else (if i < 197 then
  (if i < 195 then
  (if i < 194 then
  (2,13,2) else (1,13,5)) else (if i < 196 then
  (0,2,5) else (1,5,15))) else (if i < 199 then
  (if i < 198 then
  (1,15,7) else (0,2,7)) else (if i < 200 then
  (2,17,2) else (if i < 201 then
  (0,2,11) else (1,15,13)))))))) else (if i < 236 then
  (if i < 219 then
  (if i < 210 then
  (if i < 206 then
  (if i < 204 then
  (if i < 203 then
  (2,13,15) else (1,6,16)) else (if i < 205 then
  (1,7,17) else (1,8,18))) else (if i < 208 then
  (if i < 207 then
  (1,9,5) else (1,10,6)) else (if i < 209 then
  (1,11,7) else (1,12,8)))) else (if i < 214 then
  (if i < 212 then
  (if i < 211 then
  (1,13,9) else (1,14,10)) else (if i < 213 then
  (1,15,11) else (1,16,12))) else (if i < 216 then
  (if i < 215 then
  (1,17,13) else (1,18,14)) else (if i < 217 then
  (2,5,13) else (if i < 218 then
  (1,5,0) else (0,13,0)))))) else (if i < 227 then
  (if i < 223 then
  (if i < 221 then
  (if i < 220 then
  (2,7,15) else (1,7,0)) else (if i < 222 then
  (0,15,0) else (2,9,17))) else (if i < 225 then
  (if i < 224 then
  (1,9,0) else (0,17,0)) else (if i < 226 then
  (1,13,15) else (1,11,0)))) else (if i < 231 then
  (if i < 229 then
  (if i < 228 then
  (0,5,0) else (2,13,7)) else (if i < 230 then
  (1,13,0) else (0,7,0))) else (if i < 233 then
  (if i < 232 then
  (2,15,9) else (1,9,11)) else (if i < 234 then
  (0,9,0) else (if i < 235 then
  (2,17,11) else (1,17,0))))))) else (if i < 253 then
  (if i < 244 then
  (if i < 240 then
  (if i < 238 then
  (if i < 237 then
  (0,11,0) else (2,5,15)) else (if i < 239 then
  (1,5,2) else (0,15,2))) else (if i < 242 then
  (if i < 241 then
  (2,7,17) else (1,7,2)) else (if i < 243 then
  (0,17,2) else (2,9,5)))) else (if i < 248 then
  (if i < 246 then
  (if i < 245 then
  (1,9,2) else (0,5,2)) else (if i < 247 then
  (2,11,7) else (1,11,2))) else (if i < 250 then
  (if i < 249 then
  (0,7,2) else (2,13,9)) else (if i < 251 then
  (1,13,2) else (if i < 252 then
  (1,0,13) else (2,15,11)))))) else (if i < 261 then
  (if i < 257 then
  (if i < 255 then
  (if i < 254 then
  (1,15,2) else (2,7,13)) else (if i < 256 then
  (2,17,13) else (1,17,2))) else (if i < 259 then
  (if i < 258 then
  (0,9,17) else (2,5,17)) else (if i < 260 then
  (2,0,1) else (2,7,5)))) else (if i < 265 then
  (if i < 263 then
  (if i < 262 then
  (2,8,6) else (2,9,7)) else (if i < 264 then
  (2,10,8) else (2,11,9))) else (if i < 267 then
  (if i < 266 then
  (2,12,10) else (2,13,11)) else (if i < 268 then
  (2,14,12) else (if i < 269 then
  (2,15,13) else (2,16,14)))))))))) else (if i < 405 then
  (if i < 337 then
  (if i < 303 then
  (if i < 286 then
  (if i < 278 then
  (if i < 274 then
  (if i < 272 then
  (if i < 271 then
  (2,17,15) else (2,18,16)) else (if i < 273 then
  (1,18,8) else (2,3,10))) else (if i < 276 then
  (if i < 275 then
  (2,17,16) else (0,10,16)) else (if i < 277 then
  (1,12,10) else (1,6,14)))) else (if i < 282 then
  (if i < 280 then
  (if i < 279 then
  (1,0,3) else (0,12,6)) else (if i < 281 then
  (1,18,3) else (1,8,3))) else (if i < 284 then
  (if i < 283 then
  (1,18,6) else (2,14,6)) else (if i < 285 then
  (0,18,15) else (1,14,8))))) else (if i < 294 then
  (if i < 290 then
  (if i < 288 then
  (if i < 287 then
  (2,15,14) else (0,3,10)) else (if i < 289 then
  (1,14,1) else (2,14,16))) else (if i < 292 then
  (if i < 291 then
  (1,6,8) else (1,15,12)) else (if i < 293 then
  (0,1,16) else (2,14,18)))) else (if i < 298 then
  (if i < 296 then
  (if i < 295 then
  (2,1,18) else (1,3,6)) else (if i < 297 then
  (1,14,6) else (0,1,18))) else (if i < 300 then
  (if i < 299 then
  (2,11,10) else (1,16,11)) else (if i < 301 then
  (1,8,10) else (if i < 302 then
  (0,10,14) else (0,16,13))))))) else (if i < 320 then
  (if i < 311 then
  (if i < 307 then
  (if i < 305 then
  (if i < 304 then
  (1,10,14) else (0,8,10)) else (if i < 306 then
  (2,18,8) else (2,6,12))) else (if i < 309 then
  (if i < 308 then
  (2,6,6) else (0,1,12)) else (if i < 310 then
  (1,3,16) else (0,18,7)))) else (if i < 315 then
  (if i < 313 then
  (if i < 312 then
  (1,12,14) else (2,8,16)) else (if i < 314 then
  (2,8,3) else (1,3,12))) else (if i < 317 then
  (if i < 316 then
  (0,14,16) else (2,8,12)) else (if i < 318 then
  (0,18,6) else (if i < 319 then
  (1,9,6) else (0,16,1)))))) else (if i < 328 then
  (if i < 324 then
  (if i < 322 then
  (if i < 321 then
  (0,14,3) else (1,3,18)) else (if i < 323 then
  (2,6,16) else (0,12,16))) else (if i < 326 then
  (if i < 325 then
  (2,10,1) else (2,12,12)) else (if i < 327 then
  (0,3,6) else (1,6,18)))) else (if i < 332 then
  (if i < 330 then
  (if i < 329 then
  (0,6,5) else (1,6,5)) else (if i < 331 then
  (1,18,10) else (0,5,8))) else (if i < 334 then
  (if i < 333 then
  (2,16,1) else (2,18,5)) else (if i < 335 then
  (1,6,1) else (if i < 336 then
  (0,10,6) else (0,1,6)))))))) else (if i < 371 then
  (if i < 354 then
  (if i < 345 then
  (if i < 341 then
  (if i < 339 then
  (if i < 338 then
  (2,5,18) else (0,8,3)) else (if i < 340 then
  (0,9,14) else (0,3,14))) else (if i < 343 then
  (if i < 342 then
  (2,6,9) else (2,12,9)) else (if i < 344 then
  (0,16,17) else (1,14,17)))) else (if i < 349 then
  (if i < 347 then
  (if i < 346 then
  (1,5,10) else (2,5,8)) else (if i < 348 then
  (0,8,18) else (2,3,12))) else (if i < 351 then
  (if i < 350 then
  (0,18,4) else (0,11,14)) else (if i < 352 then
  (0,9,8) else (if i < 353 then
  (2,10,11) else (0,10,3)))))) else (if i < 362 then
  (if i < 358 then
  (if i < 356 then
  (if i < 355 then
  (1,3,8) else (0,12,11)) else (if i < 357 then
  (1,12,11) else (1,14,9))) else (if i < 360 then
  (if i < 359 then
  (2,16,12) else (0,17,8)) else (if i < 361 then
  (1,10,12) else (2,14,17)))) else (if i < 366 then
  (if i < 364 then
  (if i < 363 then
  (2,6,14) else (1,5,14)) else (if i < 365 then
  (2,5,10) else (1,11,16))) else (if i < 368 then
  (if i < 367 then
  (2,11,14) else (1,7,18)) else (if i < 369 then
  (0,17,10) else (if i < 370 then
  (1,14,7) else (2,12,17))))))) else (if i < 388 then
  (if i < 379 then
  (if i < 375 then
  (if i < 373 then
  (if i < 372 then
  (0,16,18) else (1,8,1)) else (if i < 374 then
  (1,15,6) else (2,15,18))) else (if i < 377 then
  (if i < 376 then
  (1,10,1) else (1,17,16)) else (if i < 378 then
  (2,17,10) else (2,16,13)))) else (if i < 383 then
  (if i < 381 then
  (if i < 380 then
  (0,6,11) else (1,14,11)) else (if i < 382 then
  (2,18,12) else (0,12,15))) else (if i < 385 then
  (if i < 384 then
  (1,8,15) else (1,10,3)) else (if i < 386 then
  (2,14,1) else (if i < 387 then
  (0,8,11) else (1,18,11)))))) else (if i < 396 then
  (if i < 392 then
  (if i < 390 then
  (if i < 389 then
  (1,7,16) else (2,7,12)) else (if i < 391 then
  (0,12,17) else (1,6,17))) else (if i < 394 then
  (if i < 393 then
  (2,18,13) else (2,0,12)) else (if i < 395 then
  (2,1,6) else (2,8,18)))) else (if i < 400 then
  (if i < 398 then
  (if i < 397 then
  (2,6,3) else (2,14,11)) else (if i < 399 then
  (0,8,5) else (1,17,14))) else (if i < 402 then
  (if i < 401 then
  (0,1,14) else (2,13,12)) else (if i < 403 then
  (0,18,11) else (if i < 404 then
  (0,14,1) else (1,8,14))))))))) else (if i < 473 then
  (if i < 439 then
  (if i < 422 then
  (if i < 413 then
  (if i < 409 then
  (if i < 407 then
  (if i < 406 then
  (0,10,5) else (1,3,5)) else (if i < 408 then
  (0,8,14) else (0,3,13))) else (if i < 411 then
  (if i < 410 then
  (1,6,15) else (0,11,18)) else (if i < 412 then
  (2,8,5) else (2,6,11)))) else (if i < 417 then
  (if i < 415 then
  (if i < 414 then
  (1,12,3) else (1,13,10)) else (if i < 416 then
  (1,14,16) else (1,18,13))) else (if i < 419 then
  (if i < 418 then
  (2,10,7) else (2,8,1)) else (if i < 420 then
  (1,5,16) else (if i < 421 then
  (0,12,1) else (2,17,3)))))) else (if i < 430 then
  (if i < 426 then
  (if i < 424 then
  (if i < 423 then
  (1,0,6) else (2,9,8)) else (if i < 425 then
  (0,8,1) else (2,13,16))) else (if i < 428 then
  (if i < 427 then
  (0,9,6) else (2,7,6)) else (if i < 429 then
  (2,3,9) else (2,18,2)))) else (if i < 434 then
  (if i < 432 then
  (if i < 431 then
  (2,18,15) else (2,12,6)) else (if i < 433 then
  (2,10,6) else (1,12,7))) else (if i < 436 then
  (if i < 435 then
  (0,5,16) else (2,7,3)) else (if i < 437 then
  (2,3,5) else (if i < 438 then
  (0,12,3) else (0,6,3))))))) else (if i < 456 then
  (if i < 447 then
  (if i < 443 then
  (if i < 441 then
  (if i < 440 then
  (2,14,3) else (2,14,8)) else (if i < 442 then
  (1,11,8) else (1,4,15))) else (if i < 445 then
  (if i < 444 then
  (2,4,18) else (1,16,2)) else (if i < 446 then
  (0,6,14) else (2,16,3)))) else (if i < 451 then
  (if i < 449 then
  (if i < 448 then
  (2,12,8) else (0,6,1)) else (if i < 450 then
  (0,7,18) else (0,0,8))) else (if i < 453 then
  (if i < 452 then
  (2,3,7) else (2,6,0)) else (if i < 454 then
  (2,18,14) else (if i < 455 then
  (0,15,12) else (2,1,10)))))) else (if i < 464 then
  (if i < 460 then
  (if i < 458 then
  (if i < 457 then
  (2,3,15) else (1,18,1)) else (if i < 459 then
  (0,3,12) else (2,4,16))) else (if i < 462 then
  (if i < 461 then
  (0,0,6) else (1,8,17)) else (if i < 463 then
  (2,18,0) else (0,0,10)))) else (if i < 468 then
  (if i < 466 then
  (if i < 465 then
  (1,13,16) else (2,8,0)) else (if i < 467 then
  (1,2,6) else (2,2,10))) else (if i < 470 then
  (if i < 469 then
  (1,6,3) else (1,14,3)) else (if i < 471 then
  (0,14,6) else (if i < 472 then
  (0,10,1) else (1,15,18)))))))) else (if i < 507 then
  (if i < 490 then
  (if i < 481 then
  (if i < 477 then
  (if i < 475 then
  (if i < 474 then
  (2,15,1) else (1,9,12)) else (if i < 476 then
  (1,2,18) else (2,2,8))) else (if i < 479 then
  (if i < 478 then
  (1,10,5) else (0,16,3)) else (if i < 480 then
  (1,4,13) else (0,0,14)))) else (if i < 485 then
  (if i < 483 then
  (if i < 482 then
  (1,1,11) else (2,12,0)) else (if i < 484 then
  (0,12,7) else (1,3,7))) else (if i < 487 then
  (if i < 486 then
  (1,1,6) else (1,17,10)) else (if i < 488 then
  (1,7,14) else (if i < 489 then
  (1,16,17) else (0,2,6)))))) else (if i < 498 then
  (if i < 494 then
  (if i < 492 then
  (if i < 491 then
  (2,3,11) else (2,14,2)) else (if i < 493 then
  (1,10,11) else (0,18,3))) else (if i < 496 then
  (if i < 495 then
  (1,1,18) else (2,16,10)) else (if i < 497 then
  (2,10,18) else (1,10,8)))) else (if i < 502 then
  (if i < 500 then
  (if i < 499 then
  (2,16,8) else (1,8,13)) else (if i < 501 then
  (1,1,13) else (2,4,9))) else (if i < 504 then
  (if i < 503 then
  (1,4,8) else (2,15,4)) else (if i < 505 then
  (0,4,12) else (if i < 506 then
  (1,15,14) else (2,16,16))))))) else (if i < 524 then
  (if i < 515 then
  (if i < 511 then
  (if i < 509 then
  (if i < 508 then
  (0,18,1) else (0,1,17)) else (if i < 510 then
  (1,14,18) else (1,1,12))) else (if i < 513 then
  (if i < 512 then
  (0,4,11) else (2,16,4)) else (if i < 514 then
  (1,16,1) else (1,17,6)))) else (if i < 519 then
  (if i < 517 then
  (if i < 516 then
  (2,17,1) else (0,7,1)) else (if i < 518 then
  (2,13,1) else (2,14,7))) else (if i < 521 then
  (if i < 520 then
  (1,13,6) else (2,13,3)) else (if i < 522 then
  (0,17,3) else (if i < 523 then
  (2,12,3) else (2,8,17)))))) else (if i < 532 then
  (if i < 528 then
  (if i < 526 then
  (if i < 525 then
  (2,9,4) else (0,4,6)) else (if i < 527 then
  (0,0,12) else (1,6,12))) else (if i < 530 then
  (if i < 529 then
  (2,10,0) else (0,2,10)) else (if i < 531 then
  (2,14,10) else (1,12,1)))) else (if i < 536 then
  (if i < 534 then
  (if i < 533 then
  (0,16,0) else (1,8,0)) else (if i < 535 then
  (2,10,3) else (0,13,3))) else (if i < 538 then
  (if i < 537 then
  (2,6,17) else (0,11,8)) else (if i < 539 then
  (1,7,1) else (if i < 540 then
  (2,7,16) else (2,9,1))))))))))) else (if i < 812 then
  (if i < 676 then
  (if i < 608 then
  (if i < 574 then
  (if i < 557 then
  (if i < 549 then
  (if i < 545 then
  (if i < 543 then
  (if i < 542 then
  (0,3,18) else (0,16,15)) else (if i < 544 then
  (0,12,8) else (1,17,4))) else (if i < 547 then
  (if i < 546 then
  (0,16,4) else (1,4,5)) else (if i < 548 then
  (2,4,8) else (1,6,4)))) else (if i < 553 then
  (if i < 551 then
  (if i < 550 then
  (1,0,14) else (0,13,1)) else (if i < 552 then
  (0,2,14) else (2,6,13))) else (if i < 555 then
  (if i < 554 then
  (1,12,18) else (1,15,4)) else (if i < 556 then
  (0,14,4) else (0,1,11))))) else (if i < 565 then
  (if i < 561 then
  (if i < 559 then
  (if i < 558 then
  (2,7,14) else (2,18,1)) else (if i < 560 then
  (1,14,15) else (0,16,2))) else (if i < 563 then
  (if i < 562 then
  (1,6,2) else (1,11,4)) else (if i < 564 then
  (0,10,4) else (2,14,15)))) else (if i < 569 then
  (if i < 567 then
  (if i < 566 then
  (1,18,2) else (0,10,17)) else (if i < 568 then
  (0,4,9) else (2,14,4))) else (if i < 571 then
  (if i < 570 then
  (1,11,14) else (2,11,1)) else (if i < 572 then
  (2,7,4) else (if i < 573 then
  (0,4,18) else (1,13,18))))))) else (if i < 591 then
  (if i < 582 then
  (if i < 578 then
  (if i < 576 then
  (if i < 575 then
  (2,14,9) else (1,17,3)) else (if i < 577 then
  (2,17,14) else (2,12,1))) else (if i < 580 then
  (if i < 579 then
  (0,3,11) else (0,14,0)) else (if i < 581 then
  (1,6,0) else (0,17,16)))) else (if i < 586 then
  (if i < 584 then
  (if i < 583 then
  (0,1,9) else (1,8,9)) else (if i < 585 then
  (1,11,3) else (2,11,8))) else (if i < 588 then
  (if i < 587 then
  (0,15,8) else (0,0,16)) else (if i < 589 then
  (2,10,15) else (if i < 590 then
  (2,14,0) else (2,8,2)))))) else (if i < 599 then
  (if i < 595 then
  (if i < 593 then
  (if i < 592 then
  (0,15,1) else (0,1,8)) else (if i < 594 then
  (2,8,15) else (1,16,15))) else (if i < 597 then
  (if i < 596 then
  (1,5,4) else (1,6,11)) else (if i < 598 then
  (0,17,1) else (1,16,13)))) else (if i < 603 then
  (if i < 601 then
  (if i < 600 then
  (2,10,17) else (2,1,11)) else (if i < 602 then
  (2,6,1) else (1,13,3))) else (if i < 605 then
  (if i < 604 then
  (2,13,10) else (0,9,18)) else (if i < 606 then
  (0,4,15) else (if i < 607 then
  (0,9,4) else (1,12,4)))))))) else (if i < 642 then
  (if i < 625 then
  (if i < 616 then
  (if i < 612 then
  (if i < 610 then
  (if i < 609 then
  (2,15,8) else (0,15,14)) else (if i < 611 then
  (0,1,15) else (0,12,2))) else (if i < 614 then
  (if i < 613 then
  (2,6,4) else (2,17,4)) else (if i < 615 then
  (0,4,14) else (2,5,4)))) else (if i < 620 then
  (if i < 618 then
  (if i < 617 then
  (0,12,0) else (1,18,0)) else (if i < 619 then
  (0,10,7) else (1,5,1))) else (if i < 622 then
  (if i < 621 then
  (2,5,14) else (1,11,1)) else (if i < 623 then
  (0,4,16) else (if i < 624 then
  (0,7,6) else (2,13,4)))))) else (if i < 633 then
  (if i < 629 then
  (if i < 627 then
  (if i < 626 then
  (0,4,10) else (0,1,10)) else (if i < 628 then
  (0,5,3) else (0,11,6))) else (if i < 631 then
  (if i < 630 then
  (2,10,5) else (0,4,13)) else (if i < 632 then
  (2,18,4) else (0,17,12)))) else (if i < 637 then
  (if i < 635 then
  (if i < 634 then
  (0,3,5) else (1,14,5)) else (if i < 636 then
  (1,14,2) else (0,18,2))) else (if i < 639 then
  (if i < 638 then
  (1,8,2) else (2,15,10)) else (if i < 640 then
  (1,5,12) else (if i < 641 then
  (2,5,3) else (0,4,7))))))) else (if i < 659 then
  (if i < 650 then
  (if i < 646 then
  (if i < 644 then
  (if i < 643 then
  (2,12,4) else (0,3,7)) else (if i < 645 then
  (1,16,7) else (0,6,13))) else (if i < 648 then
  (if i < 647 then
  (0,13,4) else (1,16,4)) else (if i < 649 then
  (0,13,12) else (2,11,4)))) else (if i < 654 then
  (if i < 652 then
  (if i < 651 then
  (0,4,8) else (0,5,18)) else (if i < 653 then
  (1,13,1) else (2,13,8))) else (if i < 656 then
  (if i < 655 then
  (1,17,1) else (2,17,12)) else (if i < 657 then
  (0,14,11) else (if i < 658 then
  (0,6,0) else (1,12,0)))))) else (if i < 667 then
  (if i < 663 then
  (if i < 661 then
  (if i < 660 then
  (0,7,3) else (0,12,9)) else (if i < 662 then
  (2,12,7) else (0,10,0))) else (if i < 665 then
  (if i < 664 then
  (0,11,4) else (1,14,4)) else (if i < 666 then
  (0,4,17) else (2,8,4)))) else (if i < 671 then
  (if i < 669 then
  (if i < 668 then
  (1,13,4) else (0,12,4)) else (if i < 670 then
  (0,8,0) else (1,14,0))) else (if i < 673 then
  (if i < 672 then
  (0,5,4) else (1,8,4)) else (if i < 674 then
  (0,6,17) else (if i < 675 then
  (2,11,6) else (0,11,10))))))))) else (if i < 744 then
  (if i < 710 then
  (if i < 693 then
  (if i < 684 then
  (if i < 680 then
  (if i < 678 then
  (if i < 677 then
  (0,6,2) else (1,10,2)) else (if i < 679 then
  (2,2,12) else (0,7,4))) else (if i < 682 then
  (if i < 681 then
  (1,10,4) else (1,9,3)) else (if i < 683 then
  (2,9,6) else (0,4,5)))) else (if i < 688 then
  (if i < 686 then
  (if i < 685 then
  (2,10,4) else (1,9,4)) else (if i < 687 then
  (0,8,4) else (1,7,4))) else (if i < 690 then
  (if i < 689 then
  (0,6,4) else (1,15,3)) else (if i < 691 then
  (2,15,12) else (if i < 692 then
  (0,11,1) else (2,3,8)))))) else (if i < 701 then
  (if i < 697 then
  (if i < 695 then
  (if i < 694 then
  (2,18,11) else (0,8,2)) else (if i < 696 then
  (1,12,2) else (2,0,6))) else (if i < 699 then
  (if i < 698 then
  (2,1,17) else (1,16,18)) else (if i < 700 then
  (0,8,13) else (0,15,4)))) else (if i < 705 then
  (if i < 703 then
  (if i < 702 then
  (1,18,4) else (1,15,1)) else (if i < 704 then
  (1,3,14) else (0,5,1))) else (if i < 707 then
  (if i < 706 then
  (0,15,3) else (1,3,10)) else (if i < 708 then
  (2,6,15) else (if i < 709 then
  (0,2,12) else (0,14,2))))))) else (if i < 727 then
  (if i < 718 then
  (if i < 714 then
  (if i < 712 then
  (if i < 711 then
  (2,3,16) else (0,15,18)) else (if i < 713 then
  (1,1,17) else (0,3,17))) else (if i < 716 then
  (if i < 715 then
  (1,12,17) else (1,5,3)) else (if i < 717 then
  (2,5,16) else (0,8,16)))) else (if i < 722 then
  (if i < 720 then
  (if i < 719 then
  (0,9,3) else (0,18,0)) else (if i < 721 then
  (1,10,0) else (2,3,18))) else (if i < 724 then
  (if i < 723 then
  (0,3,15) else (1,10,15)) else (if i < 725 then
  (1,7,6) else (if i < 726 then
  (0,18,14) else (1,2,8)))))) else (if i < 735 then
  (if i < 731 then
  (if i < 729 then
  (if i < 728 then
  (2,6,2) else (1,16,0)) else (if i < 730 then
  (1,9,1) else (2,9,18))) else (if i < 733 then
  (if i < 732 then
  (1,11,18) else (2,11,3)) else (if i < 734 then
  (1,7,3) else (2,7,18)))) else (if i < 739 then
  (if i < 737 then
  (if i < 736 then
  (0,16,12) else (0,3,16)) else (if i < 738 then
  (0,1,5) else (1,18,5))) else (if i < 741 then
  (if i < 740 then
  (2,4,17) else (1,4,16)) else (if i < 742 then
  (2,1,14) else (if i < 743 then
  (2,3,14) else (0,2,18)))))))) else (if i < 778 then
  (if i < 761 then
  (if i < 752 then
  (if i < 748 then
  (if i < 746 then
  (if i < 745 then
  (0,9,1) else (2,12,2)) else (if i < 747 then
  (2,16,9) else (0,1,13))) else (if i < 750 then
  (if i < 749 then
  (1,12,13) else (1,1,10)) else (if i < 751 then
  (0,14,10) else (2,1,9)))) else (if i < 756 then
  (if i < 754 then
  (if i < 753 then
  (1,5,8) else (2,5,1)) else (if i < 755 then
  (0,6,12) else (1,10,16))) else (if i < 758 then
  (if i < 757 then
  (1,1,8) else (0,16,8)) else (if i < 759 then
  (2,12,5) else (if i < 760 then
  (0,6,16) else (2,12,16)))))) else (if i < 769 then
  (if i < 765 then
  (if i < 763 then
  (if i < 762 then
  (0,14,8) else (0,1,7)) else (if i < 764 then
  (1,6,7) else (2,3,6))) else (if i < 767 then
  (if i < 766 then
  (2,18,3) else (1,4,14)) else (if i < 768 then
  (0,14,14) else (1,4,7)))) else (if i < 773 then
  (if i < 771 then
  (if i < 770 then
  (2,4,10) else (0,16,16)) else (if i < 772 then
  (2,4,7) else (1,4,6))) else (if i < 775 then
  (if i < 774 then
  (2,1,8) else (1,14,12)) else (if i < 776 then
  (0,18,12) else (if i < 777 then
  (1,16,10) else (1,8,16))))))) else (if i < 795 then
  (if i < 786 then
  (if i < 782 then
  (if i < 780 then
  (if i < 779 then
  (2,1,12) else (2,16,18)) else (if i < 781 then
  (0,10,2) else (2,14,14))) else (if i < 784 then
  (if i < 783 then
  (0,2,0) else (1,16,6)) else (if i < 785 then
  (1,2,3) else (1,8,12)))) else (if i < 790 then
  (if i < 788 then
  (if i < 787 then
  (2,4,15) else (1,6,6)) else (if i < 789 then
  (2,1,4) else (1,7,10))) else (if i < 792 then
  (if i < 791 then
  (2,7,1) else (2,2,3)) else (if i < 793 then
  (0,3,3) else (if i < 794 then
  (0,10,18) else (0,17,4)))))) else (if i < 803 then
  (if i < 799 then
  (if i < 797 then
  (if i < 796 then
  (1,1,0) else (2,1,2)) else (if i < 798 then
  (2,4,5) else (0,16,10))) else (if i < 801 then
  (if i < 800 then
  (1,13,14) else (2,13,14)) else (if i < 802 then
  (2,1,16) else (2,4,13)))) else (if i < 807 then
  (if i < 805 then
  (if i < 804 then
  (1,4,12) else (1,1,4)) else (if i < 806 then
  (1,15,16) else (2,15,16))) else (if i < 809 then
  (if i < 808 then
  (0,5,6) else (1,16,3)) else (if i < 810 then
  (2,6,5) else (if i < 811 then
  (1,4,11) else (2,4,14)))))))))) else (if i < 947 then
  (if i < 879 then
  (if i < 845 then
  (if i < 828 then
  (if i < 820 then
  (if i < 816 then
  (if i < 814 then
  (if i < 813 then
  (1,4,9) else (2,4,12)) else (if i < 815 then
  (0,14,13) else (1,14,13))) else (if i < 818 then
  (if i < 817 then
  (0,17,14) else (1,1,3)) else (if i < 819 then
  (1,1,16) else (1,4,17)))) else (if i < 824 then
  (if i < 822 then
  (if i < 821 then
  (0,18,10) else (0,8,17)) else (if i < 823 then
  (1,3,17) else (0,12,18))) else (if i < 826 then
  (if i < 825 then
  (1,0,16) else (1,8,6)) else (if i < 827 then
  (1,1,14) else (2,4,11))))) else (if i < 836 then
  (if i < 832 then
  (if i < 830 then
  (if i < 829 then
  (1,4,10) else (0,9,12)) else (if i < 831 then
  (2,1,1) else (2,8,9))) else (if i < 834 then
  (if i < 833 then
  (0,16,5) else (1,12,5)) else (if i < 835 then
  (1,18,16) else (1,4,18)))) else (if i < 840 then
  (if i < 838 then
  (if i < 837 then
  (0,18,5) else (1,16,5)) else (if i < 839 then
  (1,2,14) else (0,17,6))) else (if i < 842 then
  (if i < 841 then
  (2,0,8) else (2,16,17)) else (if i < 843 then
  (0,11,16) else (if i < 844 then
  (0,13,10) else (2,8,11))))))) else (if i < 862 then
  (if i < 853 then
  (if i < 849 then
  (if i < 847 then
  (if i < 846 then
  (2,3,13) else (1,9,8)) else (if i < 848 then
  (2,9,16) else (2,3,17))) else (if i < 851 then
  (if i < 850 then
  (1,16,14) else (2,13,6)) else (if i < 852 then
  (0,16,11) else (1,3,11)))) else (if i < 857 then
  (if i < 855 then
  (if i < 854 then
  (0,5,10) else (2,16,0)) else (if i < 856 then
  (2,16,5) else (1,16,8))) else (if i < 859 then
  (if i < 858 then
  (2,4,6) else (0,14,7)) else (if i < 860 then
  (1,1,7) else (if i < 861 then
  (1,9,16) else (2,12,18)))))) else (if i < 870 then
  (if i < 866 then
  (if i < 864 then
  (if i < 863 then
  (2,8,13) else (0,4,4)) else (if i < 865 then
  (1,18,9) else (0,18,13))) else (if i < 868 then
  (if i < 867 then
  (1,3,13) else (0,3,8)) else (if i < 869 then
  (0,15,10) else (2,2,18)))) else (if i < 874 then
  (if i < 872 then
  (if i < 871 then
  (2,1,15) else (2,14,5)) else (if i < 873 then
  (0,13,8) else (0,0,18))) else (if i < 876 then
  (if i < 875 then
  (2,1,13) else (1,2,12)) else (if i < 877 then
  (2,2,16) else (if i < 878 then
  (1,0,8) else (2,0,14)))))))) else (if i < 913 then
  (if i < 896 then
  (if i < 887 then
  (if i < 883 then
  (if i < 881 then
  (if i < 880 then
  (0,2,16) else (0,14,9)) else (if i < 882 then
  (1,3,9) else (1,1,15))) else (if i < 885 then
  (if i < 884 then
  (2,0,18) else (1,2,16)) else (if i < 886 then
  (2,2,6) else (0,8,12)))) else (if i < 891 then
  (if i < 889 then
  (if i < 888 then
  (1,2,10) else (2,2,14)) else (if i < 890 then
  (2,10,16) else (0,6,15))) else (if i < 893 then
  (if i < 892 then
  (1,3,15) else (0,12,5)) else (if i < 894 then
  (1,1,5) else (if i < 895 then
  (2,16,11) else (0,6,10)))))) else (if i < 904 then
  (if i < 900 then
  (if i < 898 then
  (if i < 897 then
  (0,8,15) else (1,0,12)) else (if i < 899 then
  (2,6,10) else (0,3,9))) else (if i < 902 then
  (if i < 901 then
  (2,10,14) else (1,18,12)) else (if i < 903 then
  (2,18,10) else (1,0,18)))) else (if i < 908 then
  (if i < 906 then
  (if i < 905 then
  (2,0,10) else (0,16,6)) else (if i < 907 then
  (1,5,18) else (2,5,12))) else (if i < 910 then
  (if i < 909 then
  (0,10,12) else (0,2,8)) else (if i < 911 then
  (2,16,6) else (if i < 912 then
  (1,12,6) else (1,11,10))))))) else (if i < 930 then
  (if i < 921 then
  (if i < 917 then
  (if i < 915 then
  (if i < 914 then
  (2,11,18) else (2,18,6)) else (if i < 916 then
  (2,6,8) else (0,12,14))) else (if i < 919 then
  (if i < 918 then
  (1,0,10) else (2,0,16)) else (if i < 920 then
  (0,8,8) else (1,15,8)))) else (if i < 925 then
  (if i < 923 then
  (if i < 922 then
  (0,16,9) else (1,1,9)) else (if i < 924 then
  (2,8,14) else (2,9,3))) else (if i < 927 then
  (if i < 926 then
  (0,7,16) else (1,10,18)) else (if i < 928 then
  (2,1,7) else (if i < 929 then
  (0,18,8) else (0,14,18)))))) else (if i < 938 then
  (if i < 934 then
  (if i < 932 then
  (if i < 931 then
  (0,5,14) else (0,6,8)) else (if i < 933 then
  (2,1,5) else (2,3,2))) else (if i < 936 then
  (if i < 935 then
  (1,0,0) else (0,9,16)) else (if i < 937 then
  (1,16,16) else (2,18,9)))) else (if i < 942 then
  (if i < 940 then
  (if i < 939 then
  (0,2,4) else (1,13,12)) else (if i < 941 then
  (2,0,3) else (0,3,0))) else (if i < 944 then
  (if i < 943 then
  (1,7,8) else (2,7,8)) else (if i < 945 then
  (2,10,2) else (if i < 946 then
  (2,13,18) else (1,0,1))))))))) else (if i < 1015 then
  (if i < 981 then
  (if i < 964 then
  (if i < 955 then
  (if i < 951 then
  (if i < 949 then
  (if i < 948 then
  (0,7,14) else (2,12,14)) else (if i < 950 then
  (2,16,7) else (0,2,1))) else (if i < 953 then
  (if i < 952 then
  (1,3,4) else (1,7,12)) else (if i < 954 then
  (2,7,10) else (0,18,9)))) else (if i < 959 then
  (if i < 957 then
  (if i < 956 then
  (1,12,9) else (1,12,16)) else (if i < 958 then
  (0,8,9) else (1,6,9))) else (if i < 961 then
  (if i < 960 then
  (0,5,12) else (1,8,5)) else (if i < 962 then
  (0,10,13) else (if i < 963 then
  (1,6,13) else (1,9,14)))))) else (if i < 972 then
  (if i < 968 then
  (if i < 966 then
  (if i < 965 then
  (2,9,12) else (2,0,2)) else (if i < 967 then
  (1,17,12) else (2,17,8))) else (if i < 970 then
  (if i < 969 then
  (2,10,12) else (0,14,17)) else (if i < 971 then
  (1,10,17) else (0,15,16)))) else (if i < 976 then
  (if i < 974 then
  (if i < 973 then
  (1,15,10) else (2,15,6)) else (if i < 975 then
  (0,6,7) else (1,18,7))) else (if i < 978 then
  (if i < 977 then
  (1,11,6) else (2,11,16)) else (if i < 979 then
  (1,6,10) else (if i < 980 then
  (0,16,7) else (1,10,7))))))) else (if i < 998 then
  (if i < 989 then
  (if i < 985 then
  (if i < 983 then
  (if i < 982 then
  (0,7,12) else (0,15,6)) else (if i < 984 then
  (2,18,7) else (2,12,15))) else (if i < 987 then
  (if i < 986 then
  (2,8,10) else (2,18,18)) else (if i < 988 then
  (2,10,10) else (0,6,9)))) else (if i < 993 then
  (if i < 991 then
  (if i < 990 then
  (1,16,9) else (1,17,8)) else (if i < 992 then
  (2,17,6) else (0,6,6))) else (if i < 995 then
  (if i < 994 then
  (0,12,12) else (0,13,18)) else (if i < 996 then
  (1,18,18) else (if i < 997 then
  (2,10,13) else (1,9,18)))))) else (if i < 1006 then
  (if i < 1002 then
  (if i < 1000 then
  (if i < 999 then
  (2,9,14) else (0,14,15)) else (if i < 1001 then
  (1,12,15) else (0,18,18))) else (if i < 1004 then
  (if i < 1003 then
  (1,13,8) else (2,8,8)) else (if i < 1005 then
  (0,10,15) else (1,18,15)))) else (if i < 1010 then
  (if i < 1008 then
  (if i < 1007 then
  (0,13,16) else (0,4,1)) else (if i < 1009 then
  (2,12,13) else (1,14,14))) else (if i < 1012 then
  (if i < 1011 then
  (0,14,5) else (1,2,1)) else (if i < 1013 then
  (1,5,6) else (if i < 1014 then
  (2,5,6) else (0,10,9)))))))) else (if i < 1049 then
  (if i < 1032 then
  (if i < 1023 then
  (if i < 1019 then
  (if i < 1017 then
  (if i < 1016 then
  (1,10,9) else (0,12,13)) else (if i < 1018 then
  (1,10,13) else (1,12,12))) else (if i < 1021 then
  (if i < 1020 then
  (0,7,10) else (1,10,10)) else (if i < 1022 then
  (2,6,7) else (1,11,12)))) else (if i < 1027 then
  (if i < 1025 then
  (if i < 1024 then
  (2,11,12) else (2,16,15)) else (if i < 1026 then
  (0,18,17) else (1,18,17))) else (if i < 1029 then
  (if i < 1028 then
  (0,8,7) else (1,8,7)) else (if i < 1030 then
  (0,10,10) else (if i < 1031 then
  (0,10,11) else (1,8,11)))))) else (if i < 1040 then
  (if i < 1036 then
  (if i < 1034 then
  (if i < 1033 then
  (2,4,3) else (0,17,18)) else (if i < 1035 then
  (1,3,0) else (2,18,17))) else (if i < 1038 then
  (if i < 1037 then
  (0,0,1) else (1,4,4)) else (if i < 1039 then
  (0,3,4) else (1,17,18)))) else (if i < 1044 then
  (if i < 1042 then
  (if i < 1041 then
  (2,17,18) else (0,13,14)) else (if i < 1043 then
  (1,8,8) else (2,14,13))) else (if i < 1046 then
  (if i < 1045 then
  (0,4,0) else (2,3,4)) else (if i < 1047 then
  (0,9,10) else (if i < 1048 then
  (0,11,12) else (2,10,9))))))) else (if i < 1066 then
  (if i < 1057 then
  (if i < 1053 then
  (if i < 1051 then
  (if i < 1050 then
  (2,12,11) else (1,3,1)) else (if i < 1052 then
  (1,1,1) else (2,1,0))) else (if i < 1055 then
  (if i < 1054 then
  (0,1,1) else (2,16,2)) else (if i < 1056 then
  (1,9,10) else (2,9,10)))) else (if i < 1061 then
  (if i < 1059 then
  (if i < 1058 then
  (2,2,0) else (0,0,2)) else (if i < 1060 then
  (1,2,2) else (0,11,3))) else (if i < 1063 then
  (if i < 1062 then
  (0,4,3) else (2,0,4)) else (if i < 1064 then
  (1,0,2) else (if i < 1065 then
  (2,15,3) else (0,7,8)))))) else (if i < 1074 then
  (if i < 1070 then
  (if i < 1068 then
  (if i < 1067 then
  (0,3,2) else (2,8,7)) else (if i < 1069 then
  (2,3,1) else (2,3,0))) else (if i < 1072 then
  (if i < 1071 then
  (1,4,3) else (2,4,4)) else (if i < 1073 then
  (1,4,2) else (0,4,2)))) else (if i < 1078 then
  (if i < 1076 then
  (if i < 1075 then
  (0,1,2) else (2,4,1)) else (if i < 1077 then
  (0,1,3) else (1,3,3))) else (if i < 1080 then
  (if i < 1079 then
  (0,0,3) else (0,13,6)) else (if i < 1081 then
  (1,1,2) else (if i < 1082 then
  (2,1,3) else (2,2,4))))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 541 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*19^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 19, Exact C ∧ support C = 541) ∧
    (∀ C : Box 19, Exact C → 541 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal19
