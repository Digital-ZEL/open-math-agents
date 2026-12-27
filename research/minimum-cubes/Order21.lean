import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal21

def entries (i : ℕ) : ℕ :=
  (if i < 4630 then
  (if i < 2315 then
  (if i < 1157 then
  (if i < 578 then
  (if i < 289 then
  (if i < 144 then
  (if i < 72 then
  (if i < 36 then
  (if i < 18 then
  (if i < 9 then
  (if i < 4 then
  (if i < 2 then
  0 else (if i < 3 then
  1 else 0)) else 0) else 0) else (if i < 27 then
  (if i < 22 then
  0 else (if i < 24 then
  0 else (if i < 25 then
  278 else 0))) else 0)) else (if i < 54 then
  (if i < 45 then
  (if i < 40 then
  0 else (if i < 42 then
  0 else (if i < 43 then
  0 else (if i < 44 then
  1257 else 0)))) else (if i < 49 then
  (if i < 47 then
  (if i < 46 then
  64 else 0) else 0) else 0)) else (if i < 63 then
  0 else (if i < 67 then
  (if i < 65 then
  (if i < 64 then
  1109 else 0) else 0) else (if i < 69 then
  (if i < 68 then
  6 else 0) else 0))))) else (if i < 108 then
  (if i < 90 then
  (if i < 81 then
  0 else (if i < 85 then
  0 else (if i < 87 then
  (if i < 86 then
  0 else 1026) else 0))) else 0) else (if i < 126 then
  (if i < 117 then
  0 else (if i < 121 then
  (if i < 119 then
  0 else (if i < 120 then
  140 else 0)) else 0)) else (if i < 135 then
  0 else (if i < 139 then
  0 else (if i < 141 then
  (if i < 140 then
  141 else 840) else 0)))))) else (if i < 216 then
  (if i < 180 then
  (if i < 162 then
  0 else (if i < 171 then
  (if i < 166 then
  (if i < 164 then
  (if i < 163 then
  0 else 143) else 0) else 0) else 0)) else (if i < 198 then
  (if i < 189 then
  (if i < 184 then
  (if i < 182 then
  0 else (if i < 183 then
  0 else 144)) else (if i < 186 then
  (if i < 185 then
  343 else 0) else 0)) else 0) else (if i < 207 then
  0 else (if i < 211 then
  (if i < 209 then
  (if i < 208 then
  206 else 0) else 0) else 0)))) else (if i < 252 then
  (if i < 234 then
  (if i < 225 then
  0 else (if i < 229 then
  (if i < 227 then
  0 else (if i < 228 then
  147 else 358)) else 0)) else (if i < 243 then
  0 else (if i < 247 then
  0 else (if i < 249 then
  0 else (if i < 250 then
  0 else (if i < 251 then
  0 else 149)))))) else (if i < 270 then
  0 else (if i < 279 then
  (if i < 274 then
  (if i < 272 then
  (if i < 271 then
  0 else 150) else (if i < 273 then
  442 else 0)) else 0) else (if i < 284 then
  (if i < 281 then
  (if i < 280 then
  152 else 0) else 0) else 0)))))) else (if i < 433 then
  (if i < 361 then
  (if i < 325 then
  (if i < 307 then
  (if i < 298 then
  0 else (if i < 302 then
  (if i < 300 then
  (if i < 299 then
  0 else 153) else (if i < 301 then
  483 else 0)) else 0)) else (if i < 316 then
  0 else (if i < 320 then
  0 else (if i < 322 then
  0 else (if i < 323 then
  0 else (if i < 324 then
  155 else 0)))))) else (if i < 343 then
  0 else (if i < 352 then
  (if i < 347 then
  (if i < 345 then
  (if i < 344 then
  156 else 894) else 0) else 0) else 0))) else (if i < 397 then
  (if i < 379 then
  (if i < 370 then
  (if i < 365 then
  0 else (if i < 367 then
  0 else (if i < 368 then
  158 else 0))) else 0) else (if i < 388 then
  (if i < 383 then
  0 else (if i < 385 then
  0 else (if i < 386 then
  0 else (if i < 387 then
  0 else 159)))) else (if i < 392 then
  (if i < 390 then
  (if i < 389 then
  742 else 0) else 0) else 0))) else (if i < 415 then
  (if i < 406 then
  0 else (if i < 410 then
  0 else (if i < 412 then
  (if i < 411 then
  0 else 161) else 0))) else (if i < 424 then
  0 else (if i < 428 then
  0 else (if i < 430 then
  0 else (if i < 431 then
  0 else (if i < 432 then
  162 else 825)))))))) else (if i < 505 then
  (if i < 469 then
  (if i < 451 then
  (if i < 442 then
  0 else (if i < 446 then
  (if i < 444 then
  (if i < 443 then
  1226 else 0) else (if i < 445 then
  0 else 16)) else 0)) else (if i < 460 then
  0 else (if i < 464 then
  (if i < 462 then
  0 else (if i < 463 then
  13 else 0)) else (if i < 466 then
  (if i < 465 then
  0 else 1042) else 0)))) else (if i < 487 then
  (if i < 478 then
  0 else (if i < 482 then
  0 else (if i < 484 then
  (if i < 483 then
  0 else 1120) else (if i < 485 then
  0 else (if i < 486 then
  14 else 0))))) else 0)) else (if i < 541 then
  (if i < 523 then
  (if i < 514 then
  (if i < 509 then
  (if i < 507 then
  (if i < 506 then
  15 else 928) else 0) else 0) else 0) else (if i < 532 then
  (if i < 527 then
  0 else (if i < 529 then
  0 else (if i < 530 then
  1156 else 0))) else 0)) else (if i < 559 then
  0 else (if i < 568 then
  (if i < 563 then
  (if i < 561 then
  (if i < 560 then
  142 else 881) else 0) else 0) else 0)))))) else (if i < 867 then
  (if i < 722 then
  (if i < 650 then
  (if i < 614 then
  (if i < 596 then
  (if i < 587 then
  (if i < 582 then
  (if i < 580 then
  0 else (if i < 581 then
  957 else 0)) else 0) else 0) else (if i < 605 then
  (if i < 600 then
  0 else (if i < 602 then
  0 else (if i < 603 then
  0 else (if i < 604 then
  145 else 888)))) else 0)) else (if i < 632 then
  (if i < 623 then
  0 else (if i < 627 then
  (if i < 625 then
  (if i < 624 then
  0 else 337) else 0) else 0)) else (if i < 641 then
  0 else (if i < 645 then
  0 else (if i < 647 then
  0 else (if i < 648 then
  148 else (if i < 649 then
  405 else 0))))))) else (if i < 686 then
  (if i < 668 then
  0 else (if i < 677 then
  (if i < 672 then
  (if i < 670 then
  (if i < 669 then
  870 else 0) else 0) else 0) else 0)) else (if i < 704 then
  (if i < 695 then
  (if i < 690 then
  0 else (if i < 692 then
  (if i < 691 then
  0 else 270) else (if i < 693 then
  684 else 0))) else 0) else (if i < 713 then
  (if i < 708 then
  0 else (if i < 710 then
  0 else (if i < 711 then
  0 else (if i < 712 then
  0 else 537)))) else (if i < 717 then
  0 else (if i < 719 then
  0 else (if i < 720 then
  154 else (if i < 721 then
  368 else 0)))))))) else (if i < 794 then
  (if i < 758 then
  (if i < 740 then
  0 else (if i < 749 then
  (if i < 744 then
  (if i < 742 then
  (if i < 741 then
  857 else 0) else 0) else 0) else 0)) else (if i < 776 then
  (if i < 767 then
  (if i < 762 then
  0 else (if i < 764 then
  (if i < 763 then
  0 else 157) else (if i < 765 then
  877 else 0))) else 0) else (if i < 785 then
  (if i < 780 then
  0 else (if i < 782 then
  0 else (if i < 783 then
  0 else (if i < 784 then
  0 else 868)))) else 0))) else (if i < 830 then
  (if i < 812 then
  (if i < 803 then
  0 else (if i < 807 then
  0 else (if i < 809 then
  (if i < 808 then
  160 else 468) else 0))) else (if i < 821 then
  0 else (if i < 825 then
  0 else (if i < 827 then
  0 else (if i < 828 then
  0 else (if i < 829 then
  420 else 0)))))) else (if i < 848 then
  0 else (if i < 857 then
  (if i < 852 then
  (if i < 850 then
  0 else (if i < 851 then
  0 else 179)) else (if i < 854 then
  (if i < 853 then
  829 else 0) else 0)) else 0))))) else (if i < 1012 then
  (if i < 939 then
  (if i < 903 then
  (if i < 885 then
  (if i < 876 then
  (if i < 871 then
  0 else (if i < 873 then
  (if i < 872 then
  0 else 835) else 0)) else (if i < 880 then
  0 else (if i < 882 then
  0 else (if i < 883 then
  0 else (if i < 884 then
  0 else 1110))))) else 0) else (if i < 921 then
  (if i < 912 then
  (if i < 907 then
  (if i < 905 then
  0 else (if i < 906 then
  2 else 0)) else 0) else 0) else (if i < 930 then
  (if i < 925 then
  0 else (if i < 927 then
  (if i < 926 then
  18 else 0) else 0)) else 0))) else (if i < 975 then
  (if i < 957 then
  (if i < 948 then
  (if i < 943 then
  0 else (if i < 945 then
  0 else (if i < 946 then
  7 else 0))) else (if i < 952 then
  (if i < 950 then
  (if i < 949 then
  1255 else 0) else 0) else 0)) else (if i < 966 then
  0 else (if i < 970 then
  (if i < 968 then
  (if i < 967 then
  0 else 913) else 0) else (if i < 972 then
  (if i < 971 then
  17 else 0) else 0)))) else (if i < 993 then
  0 else (if i < 1002 then
  0 else (if i < 1007 then
  (if i < 1004 then
  0 else (if i < 1005 then
  0 else (if i < 1006 then
  164 else 0))) else 0))))) else (if i < 1084 then
  (if i < 1048 then
  (if i < 1030 then
  (if i < 1021 then
  0 else (if i < 1025 then
  0 else (if i < 1027 then
  (if i < 1026 then
  165 else 349) else 0))) else 0) else (if i < 1066 then
  (if i < 1057 then
  (if i < 1052 then
  (if i < 1050 then
  (if i < 1049 then
  0 else 167) else 0) else 0) else 0) else (if i < 1075 then
  (if i < 1070 then
  (if i < 1068 then
  0 else (if i < 1069 then
  0 else 168)) else (if i < 1072 then
  (if i < 1071 then
  861 else 0) else 0)) else (if i < 1079 then
  (if i < 1077 then
  0 else (if i < 1078 then
  170 else 0)) else 0)))) else (if i < 1120 then
  (if i < 1102 then
  (if i < 1093 then
  0 else (if i < 1097 then
  0 else (if i < 1099 then
  (if i < 1098 then
  171 else 824) else 0))) else 0) else (if i < 1138 then
  (if i < 1129 then
  (if i < 1124 then
  (if i < 1122 then
  (if i < 1121 then
  0 else 173) else 0) else 0) else 0) else (if i < 1147 then
  (if i < 1142 then
  (if i < 1140 then
  0 else (if i < 1141 then
  0 else 174)) else (if i < 1144 then
  (if i < 1143 then
  710 else 0) else 0)) else 0))))))) else (if i < 1736 then
  (if i < 1446 then
  (if i < 1301 then
  (if i < 1229 then
  (if i < 1193 then
  (if i < 1175 then
  (if i < 1166 then
  (if i < 1161 then
  0 else (if i < 1163 then
  0 else (if i < 1164 then
  0 else (if i < 1165 then
  0 else 176)))) else 0) else (if i < 1184 then
  0 else (if i < 1188 then
  (if i < 1186 then
  (if i < 1185 then
  0 else 177) else (if i < 1187 then
  774 else 0)) else 0))) else (if i < 1211 then
  (if i < 1202 then
  0 else (if i < 1206 then
  0 else (if i < 1208 then
  0 else (if i < 1209 then
  0 else (if i < 1210 then
  111 else 0))))) else 0)) else (if i < 1265 then
  (if i < 1247 then
  (if i < 1238 then
  (if i < 1233 then
  (if i < 1231 then
  (if i < 1230 then
  180 else 414) else 0) else 0) else 0) else (if i < 1256 then
  (if i < 1251 then
  0 else (if i < 1253 then
  0 else (if i < 1254 then
  182 else 0))) else 0)) else (if i < 1283 then
  (if i < 1274 then
  (if i < 1269 then
  0 else (if i < 1271 then
  0 else (if i < 1272 then
  0 else (if i < 1273 then
  0 else 114)))) else (if i < 1278 then
  (if i < 1276 then
  (if i < 1275 then
  899 else 0) else 0) else 0)) else (if i < 1292 then
  0 else (if i < 1296 then
  0 else (if i < 1298 then
  (if i < 1297 then
  0 else 185) else 0)))))) else (if i < 1373 then
  (if i < 1337 then
  (if i < 1319 then
  (if i < 1310 then
  0 else (if i < 1314 then
  0 else (if i < 1316 then
  0 else (if i < 1317 then
  0 else (if i < 1318 then
  186 else 689))))) else (if i < 1328 then
  (if i < 1323 then
  0 else (if i < 1325 then
  0 else (if i < 1326 then
  0 else (if i < 1327 then
  1284 else 0)))) else 0)) else (if i < 1355 then
  (if i < 1346 then
  (if i < 1341 then
  0 else (if i < 1343 then
  0 else (if i < 1344 then
  0 else (if i < 1345 then
  0 else 1180)))) else (if i < 1350 then
  (if i < 1348 then
  0 else (if i < 1349 then
  4 else 0)) else 0)) else (if i < 1364 then
  0 else (if i < 1368 then
  0 else (if i < 1370 then
  (if i < 1369 then
  0 else 389) else 0))))) else (if i < 1409 then
  (if i < 1391 then
  (if i < 1382 then
  0 else (if i < 1386 then
  0 else (if i < 1388 then
  0 else (if i < 1389 then
  0 else (if i < 1390 then
  8 else 0))))) else (if i < 1400 then
  0 else (if i < 1404 then
  0 else (if i < 1406 then
  0 else (if i < 1407 then
  0 else (if i < 1408 then
  1067 else 0)))))) else (if i < 1427 then
  (if i < 1418 then
  (if i < 1413 then
  (if i < 1411 then
  (if i < 1410 then
  255 else 0) else 0) else 0) else 0) else (if i < 1436 then
  0 else (if i < 1441 then
  0 else (if i < 1443 then
  0 else (if i < 1444 then
  0 else (if i < 1445 then
  0 else 166))))))))) else (if i < 1591 then
  (if i < 1518 then
  (if i < 1482 then
  (if i < 1464 then
  (if i < 1455 then
  (if i < 1450 then
  (if i < 1448 then
  (if i < 1447 then
  838 else 0) else 0) else 0) else 0) else (if i < 1473 then
  (if i < 1468 then
  (if i < 1466 then
  0 else (if i < 1467 then
  804 else 0)) else 0) else 0)) else (if i < 1500 then
  (if i < 1491 then
  (if i < 1486 then
  0 else (if i < 1488 then
  0 else (if i < 1489 then
  0 else (if i < 1490 then
  169 else 430)))) else 0) else (if i < 1509 then
  0 else (if i < 1513 then
  (if i < 1511 then
  (if i < 1510 then
  0 else 808) else 0) else (if i < 1515 then
  0 else (if i < 1516 then
  0 else (if i < 1517 then
  0 else 172))))))) else (if i < 1554 then
  (if i < 1536 then
  (if i < 1527 then
  (if i < 1522 then
  (if i < 1520 then
  (if i < 1519 then
  401 else 0) else 0) else 0) else 0) else (if i < 1545 then
  (if i < 1540 then
  (if i < 1538 then
  0 else (if i < 1539 then
  800 else 0)) else 0) else 0)) else (if i < 1572 then
  (if i < 1563 then
  (if i < 1558 then
  0 else (if i < 1560 then
  0 else (if i < 1561 then
  0 else (if i < 1562 then
  175 else 766)))) else 0) else (if i < 1581 then
  0 else (if i < 1586 then
  (if i < 1583 then
  (if i < 1582 then
  0 else 539) else 0) else 0))))) else (if i < 1663 then
  (if i < 1627 then
  (if i < 1609 then
  (if i < 1600 then
  0 else (if i < 1604 then
  0 else (if i < 1606 then
  (if i < 1605 then
  0 else 178) else (if i < 1607 then
  492 else 0)))) else (if i < 1618 then
  0 else (if i < 1622 then
  0 else (if i < 1624 then
  0 else (if i < 1625 then
  0 else (if i < 1626 then
  0 else 352)))))) else (if i < 1645 then
  0 else (if i < 1654 then
  (if i < 1649 then
  0 else (if i < 1651 then
  (if i < 1650 then
  181 else 863) else 0)) else 0))) else (if i < 1699 then
  (if i < 1681 then
  (if i < 1672 then
  (if i < 1667 then
  0 else (if i < 1669 then
  0 else (if i < 1670 then
  0 else (if i < 1671 then
  819 else 0)))) else 0) else (if i < 1690 then
  0 else (if i < 1694 then
  (if i < 1692 then
  0 else (if i < 1693 then
  0 else 184)) else (if i < 1696 then
  (if i < 1695 then
  783 else 0) else 0)))) else (if i < 1717 then
  (if i < 1708 then
  0 else (if i < 1712 then
  0 else (if i < 1714 then
  0 else (if i < 1715 then
  905 else 0)))) else 0))))) else (if i < 2025 then
  (if i < 1880 then
  (if i < 1808 then
  (if i < 1772 then
  (if i < 1754 then
  (if i < 1745 then
  (if i < 1740 then
  (if i < 1738 then
  (if i < 1737 then
  0 else 187) else (if i < 1739 then
  760 else 0)) else 0) else 0) else (if i < 1763 then
  (if i < 1758 then
  0 else (if i < 1760 then
  (if i < 1759 then
  772 else 0) else 0)) else (if i < 1767 then
  0 else (if i < 1769 then
  (if i < 1768 then
  9 else 0) else 0)))) else (if i < 1790 then
  (if i < 1781 then
  0 else (if i < 1785 then
  0 else (if i < 1787 then
  (if i < 1786 then
  0 else 92) else (if i < 1788 then
  397 else 0)))) else 0)) else (if i < 1844 then
  (if i < 1826 then
  (if i < 1817 then
  (if i < 1812 then
  (if i < 1810 then
  0 else (if i < 1811 then
  5 else 0)) else 0) else 0) else (if i < 1835 then
  (if i < 1830 then
  0 else (if i < 1832 then
  (if i < 1831 then
  0 else 1108) else 0)) else 0)) else (if i < 1862 then
  (if i < 1853 then
  (if i < 1848 then
  0 else (if i < 1850 then
  (if i < 1849 then
  10 else 0) else (if i < 1851 then
  0 else (if i < 1852 then
  1237 else 0)))) else 0) else 0))) else (if i < 1952 then
  (if i < 1916 then
  (if i < 1898 then
  (if i < 1889 then
  (if i < 1884 then
  0 else (if i < 1886 then
  0 else (if i < 1887 then
  0 else (if i < 1888 then
  0 else 323)))) else (if i < 1893 then
  (if i < 1891 then
  (if i < 1890 then
  566 else 0) else 0) else 0)) else (if i < 1907 then
  0 else (if i < 1911 then
  (if i < 1909 then
  0 else (if i < 1910 then
  412 else 189)) else 0))) else (if i < 1934 then
  (if i < 1925 then
  (if i < 1920 then
  (if i < 1918 then
  (if i < 1917 then
  190 else 379) else 0) else 0) else 0) else (if i < 1943 then
  (if i < 1938 then
  (if i < 1936 then
  0 else (if i < 1937 then
  0 else 676)) else (if i < 1940 then
  (if i < 1939 then
  191 else 0) else 0)) else 0))) else (if i < 1988 then
  (if i < 1970 then
  (if i < 1961 then
  (if i < 1956 then
  0 else (if i < 1958 then
  0 else (if i < 1959 then
  0 else (if i < 1960 then
  0 else 192)))) else (if i < 1965 then
  (if i < 1963 then
  (if i < 1962 then
  455 else 0) else 0) else 0)) else (if i < 1979 then
  0 else (if i < 1983 then
  (if i < 1981 then
  0 else (if i < 1982 then
  763 else 193)) else 0))) else (if i < 2006 then
  (if i < 1997 then
  0 else (if i < 2001 then
  0 else (if i < 2003 then
  0 else (if i < 2004 then
  0 else (if i < 2005 then
  194 else 380))))) else 0)))) else (if i < 2170 then
  (if i < 2097 then
  (if i < 2061 then
  (if i < 2043 then
  (if i < 2034 then
  (if i < 2029 then
  (if i < 2027 then
  (if i < 2026 then
  732 else 195) else 0) else 0) else 0) else (if i < 2052 then
  (if i < 2047 then
  0 else (if i < 2049 then
  (if i < 2048 then
  0 else 196) else (if i < 2050 then
  386 else 0))) else 0)) else (if i < 2079 then
  (if i < 2070 then
  (if i < 2065 then
  0 else (if i < 2067 then
  0 else (if i < 2068 then
  0 else (if i < 2069 then
  0 else 496)))) else (if i < 2074 then
  (if i < 2072 then
  (if i < 2071 then
  197 else 0) else 0) else 0)) else (if i < 2088 then
  0 else (if i < 2092 then
  0 else (if i < 2094 then
  (if i < 2093 then
  198 else 345) else 0))))) else (if i < 2133 then
  (if i < 2115 then
  (if i < 2106 then
  0 else (if i < 2110 then
  0 else (if i < 2112 then
  0 else (if i < 2113 then
  0 else (if i < 2114 then
  736 else 199))))) else 0) else (if i < 2151 then
  (if i < 2142 then
  (if i < 2137 then
  (if i < 2135 then
  0 else (if i < 2136 then
  0 else 264)) else (if i < 2139 then
  (if i < 2138 then
  646 else 0) else 0)) else 0) else (if i < 2160 then
  (if i < 2155 then
  0 else (if i < 2157 then
  0 else (if i < 2158 then
  518 else (if i < 2159 then
  201 else 0)))) else 0)))) else (if i < 2242 then
  (if i < 2206 then
  (if i < 2188 then
  (if i < 2179 then
  0 else (if i < 2183 then
  (if i < 2181 then
  (if i < 2180 then
  0 else 202) else (if i < 2182 then
  720 else 0)) else 0)) else (if i < 2197 then
  0 else (if i < 2201 then
  0 else (if i < 2203 then
  (if i < 2202 then
  715 else 203) else 0)))) else (if i < 2224 then
  (if i < 2215 then
  0 else (if i < 2219 then
  (if i < 2217 then
  0 else (if i < 2218 then
  321 else 0)) else 0)) else (if i < 2233 then
  0 else (if i < 2237 then
  0 else (if i < 2239 then
  (if i < 2238 then
  205 else 404) else 0))))) else (if i < 2278 then
  (if i < 2260 then
  0 else (if i < 2269 then
  (if i < 2264 then
  (if i < 2262 then
  0 else (if i < 2263 then
  0 else 228)) else 0) else 0)) else (if i < 2296 then
  (if i < 2287 then
  (if i < 2282 then
  0 else (if i < 2284 then
  (if i < 2283 then
  0 else 229) else (if i < 2285 then
  521 else 0))) else 0) else (if i < 2305 then
  0 else (if i < 2310 then
  (if i < 2307 then
  0 else (if i < 2308 then
  0 else (if i < 2309 then
  252 else 362))) else 0))))))))) else (if i < 3472 then
  (if i < 2893 then
  (if i < 2604 then
  (if i < 2459 then
  (if i < 2387 then
  (if i < 2351 then
  (if i < 2333 then
  (if i < 2324 then
  (if i < 2319 then
  (if i < 2317 then
  (if i < 2316 then
  0 else 20) else 0) else 0) else 0) else (if i < 2342 then
  (if i < 2337 then
  (if i < 2335 then
  0 else (if i < 2336 then
  0 else 21)) else (if i < 2339 then
  (if i < 2338 then
  1240 else 0) else 0)) else 0)) else (if i < 2369 then
  (if i < 2360 then
  0 else (if i < 2364 then
  (if i < 2362 then
  0 else (if i < 2363 then
  146 else 0)) else 0)) else (if i < 2378 then
  0 else (if i < 2382 then
  0 else (if i < 2384 then
  (if i < 2383 then
  101 else 914) else 0))))) else (if i < 2423 then
  (if i < 2405 then
  0 else (if i < 2414 then
  (if i < 2409 then
  (if i < 2407 then
  0 else (if i < 2408 then
  0 else 68)) else 0) else 0)) else (if i < 2441 then
  (if i < 2432 then
  (if i < 2427 then
  0 else (if i < 2429 then
  (if i < 2428 then
  0 else 69) else (if i < 2430 then
  1138 else 0))) else 0) else (if i < 2450 then
  0 else (if i < 2454 then
  0 else (if i < 2456 then
  (if i < 2455 then
  3 else 0) else 0)))))) else (if i < 2531 then
  (if i < 2495 then
  (if i < 2477 then
  (if i < 2468 then
  0 else (if i < 2472 then
  0 else (if i < 2474 then
  0 else (if i < 2475 then
  93 else (if i < 2476 then
  1219 else 0))))) else (if i < 2486 then
  0 else (if i < 2490 then
  (if i < 2488 then
  (if i < 2487 then
  116 else 0) else 0) else 0))) else (if i < 2513 then
  (if i < 2504 then
  0 else (if i < 2508 then
  (if i < 2506 then
  0 else (if i < 2507 then
  117 else 416)) else 0)) else (if i < 2522 then
  (if i < 2517 then
  0 else (if i < 2519 then
  0 else (if i < 2520 then
  0 else (if i < 2521 then
  0 else 268)))) else 0))) else (if i < 2567 then
  (if i < 2549 then
  (if i < 2540 then
  0 else (if i < 2544 then
  (if i < 2542 then
  (if i < 2541 then
  0 else 269) else (if i < 2543 then
  471 else 0)) else 0)) else (if i < 2558 then
  0 else (if i < 2562 then
  0 else (if i < 2564 then
  0 else (if i < 2565 then
  0 else (if i < 2566 then
  102 else 0)))))) else (if i < 2585 then
  0 else (if i < 2594 then
  (if i < 2589 then
  (if i < 2587 then
  (if i < 2586 then
  293 else 406) else 0) else 0) else 0))))) else (if i < 2748 then
  (if i < 2676 then
  (if i < 2640 then
  (if i < 2622 then
  (if i < 2613 then
  (if i < 2608 then
  0 else (if i < 2610 then
  (if i < 2609 then
  316 else 0) else 0)) else 0) else (if i < 2631 then
  (if i < 2626 then
  0 else (if i < 2628 then
  0 else (if i < 2629 then
  0 else (if i < 2630 then
  988 else 0)))) else 0)) else (if i < 2658 then
  (if i < 2649 then
  0 else (if i < 2653 then
  0 else (if i < 2655 then
  0 else (if i < 2656 then
  0 else (if i < 2657 then
  0 else 44))))) else (if i < 2667 then
  (if i < 2662 then
  (if i < 2660 then
  (if i < 2659 then
  992 else 0) else 0) else 0) else 0))) else (if i < 2712 then
  (if i < 2694 then
  (if i < 2685 then
  (if i < 2680 then
  (if i < 2678 then
  0 else (if i < 2679 then
  920 else 0)) else 0) else 0) else (if i < 2703 then
  0 else (if i < 2707 then
  (if i < 2705 then
  (if i < 2704 then
  230 else 652) else 0) else 0))) else (if i < 2730 then
  (if i < 2721 then
  0 else (if i < 2725 then
  (if i < 2723 then
  0 else (if i < 2724 then
  0 else 623)) else 0)) else 0))) else (if i < 2820 then
  (if i < 2784 then
  (if i < 2766 then
  (if i < 2757 then
  (if i < 2752 then
  (if i < 2750 then
  (if i < 2749 then
  0 else 538) else (if i < 2751 then
  253 else 0)) else (if i < 2754 then
  0 else (if i < 2755 then
  0 else (if i < 2756 then
  0 else 22)))) else (if i < 2761 then
  (if i < 2759 then
  (if i < 2758 then
  1101 else 0) else 0) else 0)) else (if i < 2775 then
  0 else (if i < 2779 then
  (if i < 2777 then
  0 else (if i < 2778 then
  1265 else 0)) else 0))) else (if i < 2802 then
  0 else (if i < 2811 then
  (if i < 2806 then
  (if i < 2804 then
  (if i < 2803 then
  46 else 361) else 0) else 0) else 0))) else (if i < 2856 then
  (if i < 2838 then
  (if i < 2829 then
  (if i < 2824 then
  (if i < 2822 then
  0 else (if i < 2823 then
  0 else 1085)) else 0) else 0) else (if i < 2847 then
  0 else (if i < 2851 then
  (if i < 2849 then
  (if i < 2848 then
  0 else 70) else (if i < 2850 then
  1141 else 0)) else 0))) else (if i < 2874 then
  (if i < 2865 then
  0 else (if i < 2869 then
  0 else (if i < 2871 then
  (if i < 2870 then
  893 else 0) else 0))) else 0))))) else (if i < 3182 then
  (if i < 3037 then
  (if i < 2965 then
  (if i < 2929 then
  (if i < 2911 then
  (if i < 2902 then
  (if i < 2897 then
  (if i < 2895 then
  (if i < 2894 then
  0 else 94) else (if i < 2896 then
  1205 else 0)) else 0) else 0) else (if i < 2920 then
  (if i < 2915 then
  0 else (if i < 2917 then
  (if i < 2916 then
  385 else 0) else 0)) else (if i < 2924 then
  0 else (if i < 2926 then
  0 else (if i < 2927 then
  77 else (if i < 2928 then
  1122 else 0)))))) else (if i < 2947 then
  0 else (if i < 2956 then
  (if i < 2951 then
  (if i < 2949 then
  (if i < 2948 then
  1080 else 0) else 0) else 0) else (if i < 2960 then
  0 else (if i < 2962 then
  (if i < 2961 then
  0 else 151) else (if i < 2963 then
  644 else 0)))))) else (if i < 3001 then
  (if i < 2983 then
  (if i < 2974 then
  0 else (if i < 2978 then
  0 else (if i < 2980 then
  0 else (if i < 2981 then
  0 else (if i < 2982 then
  0 else 398))))) else 0) else (if i < 3019 then
  (if i < 3010 then
  (if i < 3005 then
  0 else (if i < 3007 then
  (if i < 3006 then
  328 else 567) else 0)) else 0) else (if i < 3028 then
  (if i < 3023 then
  0 else (if i < 3025 then
  0 else (if i < 3026 then
  0 else (if i < 3027 then
  453 else 0)))) else 0)))) else (if i < 3109 then
  (if i < 3073 then
  (if i < 3055 then
  (if i < 3046 then
  0 else (if i < 3050 then
  (if i < 3048 then
  0 else (if i < 3049 then
  0 else 975)) else 0)) else (if i < 3064 then
  0 else (if i < 3068 then
  0 else (if i < 3070 then
  0 else (if i < 3071 then
  71 else 0))))) else (if i < 3091 then
  0 else (if i < 3100 then
  0 else (if i < 3104 then
  (if i < 3102 then
  (if i < 3101 then
  0 else 207) else 0) else 0)))) else (if i < 3145 then
  (if i < 3127 then
  (if i < 3118 then
  0 else (if i < 3122 then
  (if i < 3120 then
  0 else (if i < 3121 then
  0 else 208)) else (if i < 3124 then
  (if i < 3123 then
  695 else 0) else 0))) else 0) else (if i < 3163 then
  (if i < 3154 then
  (if i < 3149 then
  (if i < 3147 then
  0 else (if i < 3148 then
  231 else 0)) else 0) else 0) else (if i < 3172 then
  (if i < 3167 then
  0 else (if i < 3169 then
  (if i < 3168 then
  232 else 476) else 0)) else (if i < 3177 then
  (if i < 3174 then
  0 else (if i < 3175 then
  0 else (if i < 3176 then
  0 else 254))) else (if i < 3179 then
  (if i < 3178 then
  921 else 0) else 0))))))) else (if i < 3327 then
  (if i < 3254 then
  (if i < 3218 then
  (if i < 3200 then
  (if i < 3191 then
  0 else (if i < 3195 then
  0 else (if i < 3197 then
  (if i < 3196 then
  0 else 318) else 0))) else (if i < 3209 then
  0 else (if i < 3213 then
  0 else (if i < 3215 then
  0 else (if i < 3216 then
  0 else (if i < 3217 then
  0 else 540)))))) else (if i < 3236 then
  0 else (if i < 3245 then
  (if i < 3240 then
  0 else (if i < 3242 then
  0 else (if i < 3243 then
  23 else 0))) else 0))) else (if i < 3290 then
  (if i < 3272 then
  (if i < 3263 then
  (if i < 3258 then
  0 else (if i < 3260 then
  0 else (if i < 3261 then
  0 else (if i < 3262 then
  0 else 24)))) else (if i < 3267 then
  (if i < 3265 then
  (if i < 3264 then
  1256 else 0) else 0) else 0)) else (if i < 3281 then
  0 else (if i < 3285 then
  0 else (if i < 3287 then
  0 else (if i < 3288 then
  0 else (if i < 3289 then
  47 else 0)))))) else (if i < 3308 then
  0 else (if i < 3317 then
  (if i < 3312 then
  (if i < 3310 then
  (if i < 3309 then
  48 else 1105) else 0) else 0) else 0)))) else (if i < 3399 then
  (if i < 3363 then
  (if i < 3345 then
  (if i < 3336 then
  (if i < 3331 then
  0 else (if i < 3333 then
  0 else (if i < 3334 then
  0 else (if i < 3335 then
  298 else 0)))) else 0) else (if i < 3354 then
  0 else (if i < 3358 then
  (if i < 3356 then
  (if i < 3355 then
  72 else 390) else 0) else 0))) else (if i < 3381 then
  (if i < 3372 then
  0 else (if i < 3376 then
  0 else (if i < 3378 then
  0 else (if i < 3379 then
  0 else (if i < 3380 then
  0 else 95))))) else 0)) else (if i < 3435 then
  (if i < 3417 then
  (if i < 3408 then
  (if i < 3403 then
  (if i < 3401 then
  (if i < 3400 then
  0 else 96) else (if i < 3402 then
  395 else 0)) else 0) else (if i < 3412 then
  0 else (if i < 3414 then
  (if i < 3413 then
  119 else 0) else 0))) else (if i < 3426 then
  0 else (if i < 3430 then
  0 else (if i < 3432 then
  0 else (if i < 3433 then
  120 else (if i < 3434 then
  365 else 0)))))) else (if i < 3453 then
  (if i < 3444 then
  0 else (if i < 3448 then
  (if i < 3446 then
  (if i < 3445 then
  0 else 271) else 0) else 0)) else (if i < 3462 then
  0 else (if i < 3467 then
  (if i < 3464 then
  0 else (if i < 3465 then
  0 else (if i < 3466 then
  45 else 1037))) else 0)))))))) else (if i < 4051 then
  (if i < 3761 then
  (if i < 3616 then
  (if i < 3544 then
  (if i < 3508 then
  (if i < 3490 then
  (if i < 3481 then
  0 else (if i < 3485 then
  0 else (if i < 3487 then
  0 else (if i < 3488 then
  0 else (if i < 3489 then
  0 else 91))))) else 0) else (if i < 3526 then
  (if i < 3517 then
  (if i < 3512 then
  (if i < 3510 then
  (if i < 3509 then
  0 else 296) else (if i < 3511 then
  1001 else 0)) else 0) else 0) else (if i < 3535 then
  0 else (if i < 3539 then
  0 else (if i < 3541 then
  0 else (if i < 3542 then
  209 else (if i < 3543 then
  338 else 0))))))) else (if i < 3580 then
  (if i < 3562 then
  0 else (if i < 3571 then
  (if i < 3566 then
  (if i < 3564 then
  (if i < 3563 then
  698 else 0) else 0) else 0) else 0)) else (if i < 3598 then
  (if i < 3589 then
  (if i < 3584 then
  0 else (if i < 3586 then
  0 else (if i < 3587 then
  0 else (if i < 3588 then
  233 else 608)))) else 0) else (if i < 3607 then
  0 else (if i < 3611 then
  (if i < 3609 then
  (if i < 3608 then
  0 else 598) else 0) else 0))))) else (if i < 3688 then
  (if i < 3652 then
  (if i < 3634 then
  (if i < 3625 then
  (if i < 3620 then
  (if i < 3618 then
  (if i < 3617 then
  0 else 978) else (if i < 3619 then
  11 else 0)) else 0) else 0) else (if i < 3643 then
  (if i < 3638 then
  (if i < 3636 then
  0 else (if i < 3637 then
  0 else 466)) else 0) else 0)) else (if i < 3670 then
  (if i < 3661 then
  (if i < 3656 then
  0 else (if i < 3658 then
  0 else (if i < 3659 then
  319 else 0))) else 0) else (if i < 3679 then
  0 else (if i < 3683 then
  (if i < 3681 then
  0 else (if i < 3682 then
  0 else 25)) else (if i < 3685 then
  (if i < 3684 then
  1245 else 0) else 0))))) else (if i < 3724 then
  (if i < 3706 then
  (if i < 3697 then
  0 else (if i < 3701 then
  0 else (if i < 3703 then
  0 else (if i < 3704 then
  1104 else 0)))) else 0) else (if i < 3742 then
  (if i < 3733 then
  (if i < 3728 then
  0 else (if i < 3730 then
  (if i < 3729 then
  49 else 366) else 0)) else 0) else (if i < 3751 then
  (if i < 3746 then
  0 else (if i < 3748 then
  0 else (if i < 3749 then
  0 else (if i < 3750 then
  425 else 0)))) else 0))))) else (if i < 3906 then
  (if i < 3833 then
  (if i < 3797 then
  (if i < 3779 then
  (if i < 3770 then
  0 else (if i < 3774 then
  0 else (if i < 3776 then
  (if i < 3775 then
  73 else 979) else 0))) else (if i < 3788 then
  0 else (if i < 3792 then
  0 else (if i < 3794 then
  0 else (if i < 3795 then
  0 else (if i < 3796 then
  1070 else 0)))))) else (if i < 3815 then
  0 else (if i < 3824 then
  (if i < 3819 then
  0 else (if i < 3821 then
  (if i < 3820 then
  0 else 97) else (if i < 3822 then
  372 else 0))) else 0))) else (if i < 3869 then
  (if i < 3851 then
  (if i < 3842 then
  (if i < 3837 then
  0 else (if i < 3839 then
  0 else (if i < 3840 then
  0 else (if i < 3841 then
  0 else 1074)))) else 0) else (if i < 3860 then
  (if i < 3855 then
  (if i < 3853 then
  (if i < 3852 then
  0 else 121) else (if i < 3854 then
  333 else 0)) else 0) else 0)) else (if i < 3887 then
  (if i < 3878 then
  (if i < 3873 then
  0 else (if i < 3875 then
  (if i < 3874 then
  1045 else 0) else 0)) else (if i < 3882 then
  0 else (if i < 3884 then
  0 else (if i < 3885 then
  0 else (if i < 3886 then
  273 else 408))))) else 0))) else (if i < 3978 then
  (if i < 3942 then
  (if i < 3924 then
  (if i < 3915 then
  (if i < 3910 then
  (if i < 3908 then
  (if i < 3907 then
  1012 else 0) else 0) else 0) else 0) else (if i < 3933 then
  (if i < 3928 then
  0 else (if i < 3930 then
  (if i < 3929 then
  0 else 297) else (if i < 3931 then
  627 else 0))) else 0)) else (if i < 3960 then
  (if i < 3951 then
  (if i < 3946 then
  0 else (if i < 3948 then
  0 else (if i < 3949 then
  0 else (if i < 3950 then
  0 else 335)))) else 0) else 0)) else (if i < 4014 then
  (if i < 3996 then
  (if i < 3987 then
  (if i < 3982 then
  0 else (if i < 3984 then
  0 else (if i < 3985 then
  0 else (if i < 3986 then
  210 else 0)))) else 0) else (if i < 4005 then
  0 else (if i < 4009 then
  (if i < 4007 then
  (if i < 4006 then
  211 else 451) else 0) else 0))) else (if i < 4032 then
  (if i < 4023 then
  0 else (if i < 4027 then
  0 else (if i < 4029 then
  0 else (if i < 4030 then
  0 else (if i < 4031 then
  0 else 234))))) else 0))))) else (if i < 4340 then
  (if i < 4195 then
  (if i < 4123 then
  (if i < 4087 then
  (if i < 4069 then
  (if i < 4060 then
  (if i < 4055 then
  (if i < 4053 then
  (if i < 4052 then
  235 else 350) else 0) else 0) else (if i < 4064 then
  (if i < 4062 then
  (if i < 4061 then
  256 else 519) else 0) else 0)) else (if i < 4078 then
  (if i < 4073 then
  0 else (if i < 4075 then
  0 else (if i < 4076 then
  0 else (if i < 4077 then
  0 else 317)))) else 0)) else (if i < 4105 then
  (if i < 4096 then
  0 else (if i < 4100 then
  (if i < 4098 then
  (if i < 4097 then
  0 else 299) else (if i < 4099 then
  556 else 0)) else 0)) else (if i < 4114 then
  0 else (if i < 4118 then
  0 else (if i < 4120 then
  0 else (if i < 4121 then
  320 else 0)))))) else (if i < 4159 then
  (if i < 4141 then
  0 else (if i < 4150 then
  (if i < 4145 then
  (if i < 4143 then
  (if i < 4142 then
  565 else 0) else 0) else 0) else 0)) else (if i < 4177 then
  (if i < 4168 then
  0 else (if i < 4172 then
  (if i < 4170 then
  (if i < 4169 then
  26 else 0) else 0) else 0)) else (if i < 4186 then
  0 else (if i < 4190 then
  (if i < 4188 then
  0 else (if i < 4189 then
  27 else 1217)) else 0))))) else (if i < 4267 then
  (if i < 4231 then
  (if i < 4213 then
  0 else (if i < 4222 then
  (if i < 4217 then
  (if i < 4215 then
  (if i < 4214 then
  0 else 50) else 0) else 0) else 0)) else (if i < 4249 then
  (if i < 4240 then
  (if i < 4235 then
  (if i < 4233 then
  0 else (if i < 4234 then
  0 else 51)) else (if i < 4237 then
  (if i < 4236 then
  1239 else 0) else 0)) else 0) else (if i < 4258 then
  0 else (if i < 4262 then
  (if i < 4260 then
  0 else (if i < 4261 then
  74 else 0)) else 0)))) else (if i < 4303 then
  (if i < 4285 then
  (if i < 4276 then
  0 else (if i < 4280 then
  0 else (if i < 4282 then
  (if i < 4281 then
  75 else 364) else 0))) else (if i < 4294 then
  (if i < 4289 then
  0 else (if i < 4291 then
  (if i < 4290 then
  0 else 98) else 0)) else 0)) else (if i < 4321 then
  (if i < 4312 then
  (if i < 4307 then
  0 else (if i < 4309 then
  0 else (if i < 4310 then
  0 else (if i < 4311 then
  99 else 1083)))) else 0) else (if i < 4330 then
  0 else (if i < 4335 then
  0 else (if i < 4337 then
  0 else (if i < 4338 then
  0 else (if i < 4339 then
  122 else 0))))))))) else (if i < 4485 then
  (if i < 4412 then
  (if i < 4376 then
  (if i < 4358 then
  0 else (if i < 4367 then
  (if i < 4362 then
  (if i < 4360 then
  (if i < 4359 then
  123 else 984) else 0) else 0) else (if i < 4371 then
  (if i < 4369 then
  0 else (if i < 4370 then
  274 else 0)) else 0))) else (if i < 4394 then
  (if i < 4385 then
  0 else (if i < 4389 then
  0 else (if i < 4391 then
  (if i < 4390 then
  275 else 527) else 0))) else 0)) else (if i < 4448 then
  (if i < 4430 then
  (if i < 4421 then
  0 else (if i < 4425 then
  0 else (if i < 4427 then
  (if i < 4426 then
  212 else 568) else 0))) else (if i < 4439 then
  0 else (if i < 4443 then
  0 else (if i < 4445 then
  0 else (if i < 4446 then
  0 else (if i < 4447 then
  638 else 0)))))) else (if i < 4466 then
  0 else (if i < 4475 then
  (if i < 4470 then
  0 else (if i < 4472 then
  (if i < 4471 then
  0 else 236) else (if i < 4473 then
  620 else 0))) else 0)))) else (if i < 4557 then
  (if i < 4521 then
  (if i < 4503 then
  (if i < 4494 then
  (if i < 4489 then
  0 else (if i < 4491 then
  0 else (if i < 4492 then
  0 else (if i < 4493 then
  643 else 0)))) else (if i < 4498 then
  0 else (if i < 4500 then
  0 else (if i < 4501 then
  0 else (if i < 4502 then
  497 else 257))))) else (if i < 4512 then
  0 else (if i < 4516 then
  0 else (if i < 4518 then
  (if i < 4517 then
  0 else 300) else (if i < 4519 then
  334 else 0))))) else (if i < 4539 then
  (if i < 4530 then
  0 else (if i < 4534 then
  0 else (if i < 4536 then
  0 else (if i < 4537 then
  0 else (if i < 4538 then
  0 else 383))))) else 0)) else (if i < 4593 then
  (if i < 4575 then
  (if i < 4566 then
  (if i < 4561 then
  0 else (if i < 4563 then
  (if i < 4562 then
  355 else 0) else 0)) else 0) else (if i < 4584 then
  (if i < 4579 then
  0 else (if i < 4581 then
  0 else (if i < 4582 then
  0 else (if i < 4583 then
  204 else 0)))) else 0)) else (if i < 4611 then
  (if i < 4602 then
  0 else (if i < 4606 then
  0 else (if i < 4608 then
  0 else (if i < 4609 then
  28 else (if i < 4610 then
  940 else 0))))) else (if i < 4620 then
  0 else (if i < 4625 then
  0 else (if i < 4627 then
  0 else (if i < 4628 then
  0 else (if i < 4629 then
  0 else 1221))))))))))))) else (if i < 6945 then
  (if i < 5787 then
  (if i < 5208 then
  (if i < 4919 then
  (if i < 4774 then
  (if i < 4702 then
  (if i < 4666 then
  (if i < 4648 then
  0 else (if i < 4657 then
  (if i < 4652 then
  0 else (if i < 4654 then
  0 else (if i < 4655 then
  52 else (if i < 4656 then
  369 else 0)))) else 0)) else (if i < 4684 then
  (if i < 4675 then
  0 else (if i < 4679 then
  (if i < 4677 then
  (if i < 4676 then
  1179 else 0) else 0) else 0)) else (if i < 4693 then
  0 else (if i < 4697 then
  0 else (if i < 4699 then
  0 else (if i < 4700 then
  0 else (if i < 4701 then
  76 else 1124))))))) else (if i < 4738 then
  (if i < 4720 then
  0 else (if i < 4729 then
  (if i < 4724 then
  (if i < 4722 then
  (if i < 4721 then
  0 else 1093) else 0) else 0) else (if i < 4733 then
  (if i < 4731 then
  (if i < 4730 then
  0 else 100) else (if i < 4732 then
  973 else 0)) else 0))) else (if i < 4756 then
  (if i < 4747 then
  0 else (if i < 4751 then
  0 else (if i < 4753 then
  (if i < 4752 then
  400 else 0) else 0))) else 0))) else (if i < 4846 then
  (if i < 4810 then
  (if i < 4792 then
  (if i < 4783 then
  (if i < 4778 then
  0 else (if i < 4780 then
  (if i < 4779 then
  124 else 898) else 0)) else 0) else (if i < 4801 then
  (if i < 4796 then
  0 else (if i < 4798 then
  0 else (if i < 4799 then
  0 else (if i < 4800 then
  431 else 0)))) else (if i < 4805 then
  0 else (if i < 4807 then
  0 else (if i < 4808 then
  0 else (if i < 4809 then
  0 else 276)))))) else (if i < 4828 then
  (if i < 4819 then
  (if i < 4814 then
  (if i < 4812 then
  (if i < 4811 then
  542 else 0) else 0) else 0) else 0) else (if i < 4837 then
  (if i < 4832 then
  (if i < 4830 then
  0 else (if i < 4831 then
  354 else 0)) else 0) else 0))) else (if i < 4882 then
  (if i < 4864 then
  0 else (if i < 4873 then
  (if i < 4868 then
  0 else (if i < 4870 then
  (if i < 4869 then
  0 else 213) else 0)) else 0)) else (if i < 4900 then
  (if i < 4891 then
  (if i < 4886 then
  0 else (if i < 4888 then
  0 else (if i < 4889 then
  0 else (if i < 4890 then
  214 else 391)))) else (if i < 4895 then
  0 else (if i < 4897 then
  0 else (if i < 4898 then
  0 else (if i < 4899 then
  0 else 237))))) else 0)))) else (if i < 5063 then
  (if i < 4991 then
  (if i < 4955 then
  (if i < 4937 then
  (if i < 4928 then
  (if i < 4923 then
  (if i < 4921 then
  (if i < 4920 then
  238 else 426) else 0) else 0) else 0) else (if i < 4946 then
  (if i < 4941 then
  0 else (if i < 4943 then
  0 else (if i < 4944 then
  0 else (if i < 4945 then
  258 else 427)))) else 0)) else (if i < 4973 then
  (if i < 4964 then
  (if i < 4959 then
  (if i < 4957 then
  0 else (if i < 4958 then
  277 else 0)) else 0) else 0) else (if i < 4982 then
  (if i < 4977 then
  0 else (if i < 4979 then
  (if i < 4978 then
  266 else 347) else 0)) else 0))) else (if i < 5027 then
  (if i < 5009 then
  (if i < 5000 then
  0 else (if i < 5004 then
  (if i < 5002 then
  (if i < 5001 then
  0 else 79) else 0) else 0)) else (if i < 5018 then
  0 else (if i < 5022 then
  (if i < 5020 then
  0 else (if i < 5021 then
  0 else 302)) else (if i < 5024 then
  (if i < 5023 then
  558 else 0) else 0)))) else (if i < 5045 then
  (if i < 5036 then
  0 else (if i < 5040 then
  0 else (if i < 5042 then
  0 else (if i < 5043 then
  0 else (if i < 5044 then
  0 else 322))))) else 0))) else (if i < 5135 then
  (if i < 5099 then
  (if i < 5081 then
  (if i < 5072 then
  (if i < 5067 then
  (if i < 5065 then
  0 else (if i < 5066 then
  470 else 0)) else 0) else 0) else (if i < 5090 then
  0 else (if i < 5094 then
  0 else (if i < 5096 then
  (if i < 5095 then
  113 else 0) else 0)))) else (if i < 5117 then
  (if i < 5108 then
  0 else (if i < 5112 then
  0 else (if i < 5114 then
  0 else (if i < 5115 then
  30 else (if i < 5116 then
  411 else 0))))) else 0)) else (if i < 5171 then
  (if i < 5153 then
  (if i < 5144 then
  (if i < 5139 then
  0 else (if i < 5141 then
  (if i < 5140 then
  0 else 53) else 0)) else 0) else (if i < 5162 then
  (if i < 5157 then
  0 else (if i < 5159 then
  0 else (if i < 5160 then
  0 else (if i < 5161 then
  54 else 1086)))) else 0)) else (if i < 5189 then
  (if i < 5180 then
  0 else (if i < 5184 then
  0 else (if i < 5186 then
  0 else (if i < 5187 then
  118 else 0)))) else (if i < 5198 then
  0 else (if i < 5203 then
  0 else (if i < 5205 then
  0 else (if i < 5206 then
  0 else (if i < 5207 then
  78 else 1151)))))))))) else (if i < 5497 then
  (if i < 5352 then
  (if i < 5280 then
  (if i < 5244 then
  (if i < 5226 then
  (if i < 5217 then
  (if i < 5212 then
  0 else (if i < 5214 then
  0 else (if i < 5215 then
  0 else (if i < 5216 then
  0 else 272)))) else 0) else (if i < 5235 then
  0 else (if i < 5239 then
  (if i < 5237 then
  (if i < 5236 then
  0 else 127) else (if i < 5238 then
  929 else 0)) else 0))) else (if i < 5262 then
  0 else (if i < 5271 then
  (if i < 5266 then
  (if i < 5264 then
  0 else (if i < 5265 then
  125 else 0)) else 0) else 0))) else (if i < 5316 then
  (if i < 5298 then
  (if i < 5289 then
  (if i < 5284 then
  0 else (if i < 5286 then
  (if i < 5285 then
  126 else 936) else 0)) else 0) else (if i < 5307 then
  0 else (if i < 5311 then
  (if i < 5309 then
  0 else (if i < 5310 then
  215 else 656)) else 0))) else (if i < 5334 then
  (if i < 5325 then
  0 else (if i < 5329 then
  0 else (if i < 5331 then
  (if i < 5330 then
  0 else 509) else 0))) else (if i < 5343 then
  (if i < 5338 then
  0 else (if i < 5340 then
  (if i < 5339 then
  0 else 239) else (if i < 5341 then
  402 else 0))) else 0)))) else (if i < 5424 then
  (if i < 5388 then
  (if i < 5370 then
  (if i < 5361 then
  (if i < 5356 then
  0 else (if i < 5358 then
  0 else (if i < 5359 then
  0 else (if i < 5360 then
  0 else 560)))) else 0) else (if i < 5379 then
  0 else (if i < 5383 then
  0 else (if i < 5385 then
  0 else (if i < 5386 then
  493 else (if i < 5387 then
  259 else 0)))))) else (if i < 5406 then
  (if i < 5397 then
  0 else (if i < 5401 then
  (if i < 5399 then
  (if i < 5398 then
  279 else 450) else 0) else 0)) else (if i < 5415 then
  0 else (if i < 5419 then
  (if i < 5417 then
  0 else (if i < 5418 then
  0 else 346)) else 0)))) else (if i < 5460 then
  (if i < 5442 then
  (if i < 5433 then
  0 else (if i < 5437 then
  0 else (if i < 5439 then
  0 else (if i < 5440 then
  0 else (if i < 5441 then
  0 else 303))))) else (if i < 5451 then
  (if i < 5446 then
  (if i < 5444 then
  (if i < 5443 then
  1016 else 0) else 0) else 0) else 0)) else (if i < 5478 then
  (if i < 5469 then
  (if i < 5464 then
  (if i < 5462 then
  0 else (if i < 5463 then
  388 else 0)) else 0) else 0) else (if i < 5487 then
  (if i < 5482 then
  0 else (if i < 5484 then
  0 else (if i < 5485 then
  0 else (if i < 5486 then
  375 else 0)))) else 0))))) else (if i < 5642 then
  (if i < 5569 then
  (if i < 5533 then
  (if i < 5515 then
  (if i < 5506 then
  0 else (if i < 5510 then
  (if i < 5508 then
  (if i < 5507 then
  65 else 0) else 0) else 0)) else 0) else (if i < 5551 then
  (if i < 5542 then
  (if i < 5537 then
  (if i < 5535 then
  (if i < 5534 then
  0 else 31) else (if i < 5536 then
  351 else 0)) else 0) else 0) else (if i < 5560 then
  (if i < 5555 then
  0 else (if i < 5557 then
  (if i < 5556 then
  1117 else 0) else 0)) else 0))) else (if i < 5605 then
  (if i < 5587 then
  (if i < 5578 then
  0 else (if i < 5582 then
  (if i < 5580 then
  0 else (if i < 5581 then
  55 else 1223)) else 0)) else (if i < 5596 then
  0 else (if i < 5600 then
  0 else (if i < 5602 then
  (if i < 5601 then
  0 else 1228) else 0)))) else (if i < 5623 then
  0 else (if i < 5632 then
  (if i < 5627 then
  (if i < 5625 then
  0 else (if i < 5626 then
  0 else 301)) else (if i < 5629 then
  (if i < 5628 then
  341 else 0) else 0)) else 0)))) else (if i < 5714 then
  (if i < 5678 then
  (if i < 5660 then
  (if i < 5651 then
  (if i < 5646 then
  0 else (if i < 5648 then
  (if i < 5647 then
  0 else 332) else 0)) else (if i < 5655 then
  0 else (if i < 5657 then
  (if i < 5656 then
  0 else 267) else (if i < 5658 then
  548 else 0)))) else (if i < 5669 then
  0 else (if i < 5673 then
  0 else (if i < 5675 then
  0 else (if i < 5676 then
  0 else (if i < 5677 then
  0 else 463)))))) else (if i < 5696 then
  0 else (if i < 5705 then
  (if i < 5700 then
  0 else (if i < 5702 then
  0 else (if i < 5703 then
  0 else (if i < 5704 then
  0 else 292)))) else (if i < 5709 then
  (if i < 5707 then
  (if i < 5706 then
  456 else 0) else 0) else 0)))) else (if i < 5750 then
  (if i < 5732 then
  (if i < 5723 then
  0 else (if i < 5727 then
  (if i < 5725 then
  0 else (if i < 5726 then
  495 else 0)) else 0)) else 0) else (if i < 5768 then
  (if i < 5759 then
  (if i < 5754 then
  (if i < 5752 then
  0 else (if i < 5753 then
  0 else 216)) else 0) else 0) else (if i < 5777 then
  (if i < 5772 then
  0 else (if i < 5774 then
  (if i < 5773 then
  0 else 217) else (if i < 5775 then
  680 else 0))) else (if i < 5782 then
  0 else (if i < 5784 then
  (if i < 5783 then
  0 else 39) else 0))))))))) else (if i < 6366 then
  (if i < 6076 then
  (if i < 5931 then
  (if i < 5859 then
  (if i < 5823 then
  (if i < 5805 then
  (if i < 5796 then
  0 else (if i < 5800 then
  0 else (if i < 5802 then
  0 else (if i < 5803 then
  0 else (if i < 5804 then
  241 else 433))))) else 0) else (if i < 5841 then
  (if i < 5832 then
  (if i < 5827 then
  0 else (if i < 5829 then
  (if i < 5828 then
  0 else 260) else (if i < 5830 then
  501 else 0))) else 0) else (if i < 5850 then
  0 else (if i < 5854 then
  0 else (if i < 5856 then
  (if i < 5855 then
  128 else 0) else 0))))) else (if i < 5895 then
  (if i < 5877 then
  (if i < 5868 then
  0 else (if i < 5872 then
  0 else (if i < 5874 then
  0 else (if i < 5875 then
  129 else (if i < 5876 then
  911 else 0))))) else (if i < 5886 then
  (if i < 5881 then
  0 else (if i < 5883 then
  (if i < 5882 then
  280 else 0) else 0)) else 0)) else (if i < 5913 then
  (if i < 5904 then
  (if i < 5899 then
  0 else (if i < 5901 then
  0 else (if i < 5902 then
  281 else (if i < 5903 then
  541 else 0)))) else 0) else (if i < 5922 then
  0 else (if i < 5926 then
  (if i < 5924 then
  0 else (if i < 5925 then
  0 else 135)) else 0))))) else (if i < 6003 then
  (if i < 5967 then
  (if i < 5949 then
  (if i < 5940 then
  0 else (if i < 5944 then
  0 else (if i < 5946 then
  (if i < 5945 then
  0 else 305) else (if i < 5947 then
  353 else 0)))) else 0) else (if i < 5985 then
  (if i < 5976 then
  (if i < 5971 then
  (if i < 5969 then
  (if i < 5968 then
  0 else 324) else 0) else 0) else 0) else (if i < 5994 then
  (if i < 5989 then
  0 else (if i < 5991 then
  (if i < 5990 then
  409 else 0) else 0)) else 0))) else (if i < 6039 then
  (if i < 6021 then
  (if i < 6012 then
  0 else (if i < 6016 then
  0 else (if i < 6018 then
  0 else (if i < 6019 then
  0 else (if i < 6020 then
  0 else 32))))) else 0) else (if i < 6057 then
  (if i < 6048 then
  (if i < 6043 then
  (if i < 6041 then
  (if i < 6040 then
  0 else 33) else (if i < 6042 then
  916 else 0)) else 0) else 0) else (if i < 6066 then
  0 else (if i < 6071 then
  (if i < 6068 then
  (if i < 6067 then
  56 else 0) else 0) else 0)))))) else (if i < 6221 then
  (if i < 6148 then
  (if i < 6112 then
  (if i < 6094 then
  (if i < 6085 then
  0 else (if i < 6089 then
  (if i < 6087 then
  (if i < 6086 then
  0 else 57) else (if i < 6088 then
  1202 else 0)) else 0)) else (if i < 6103 then
  (if i < 6098 then
  (if i < 6096 then
  0 else (if i < 6097 then
  80 else 0)) else 0) else 0)) else (if i < 6130 then
  (if i < 6121 then
  (if i < 6116 then
  0 else (if i < 6118 then
  (if i < 6117 then
  81 else 1069) else 0)) else 0) else (if i < 6139 then
  0 else (if i < 6143 then
  (if i < 6141 then
  0 else (if i < 6142 then
  0 else 104)) else 0)))) else (if i < 6184 then
  (if i < 6166 then
  (if i < 6157 then
  0 else (if i < 6161 then
  0 else (if i < 6163 then
  (if i < 6162 then
  0 else 105) else (if i < 6164 then
  340 else 0)))) else 0) else (if i < 6202 then
  (if i < 6193 then
  0 else (if i < 6197 then
  (if i < 6195 then
  (if i < 6194 then
  218 else 610) else 0) else 0)) else (if i < 6211 then
  0 else (if i < 6216 then
  (if i < 6213 then
  0 else (if i < 6214 then
  0 else (if i < 6215 then
  673 else 0))) else 0))))) else (if i < 6293 then
  (if i < 6257 then
  (if i < 6239 then
  (if i < 6230 then
  (if i < 6225 then
  (if i < 6223 then
  0 else (if i < 6224 then
  242 else 1063)) else 0) else 0) else (if i < 6248 then
  (if i < 6243 then
  0 else (if i < 6245 then
  (if i < 6244 then
  0 else 523) else 0)) else 0)) else (if i < 6275 then
  (if i < 6266 then
  0 else (if i < 6270 then
  (if i < 6268 then
  0 else (if i < 6269 then
  0 else 417)) else (if i < 6272 then
  (if i < 6271 then
  261 else 0) else 0))) else 0)) else (if i < 6329 then
  (if i < 6311 then
  (if i < 6302 then
  (if i < 6297 then
  (if i < 6295 then
  (if i < 6294 then
  0 else 130) else (if i < 6296 then
  938 else 0)) else 0) else 0) else (if i < 6320 then
  (if i < 6315 then
  0 else (if i < 6317 then
  (if i < 6316 then
  422 else 0) else 0)) else (if i < 6324 then
  (if i < 6322 then
  (if i < 6321 then
  0 else 282) else (if i < 6323 then
  377 else 0)) else 0))) else (if i < 6347 then
  (if i < 6338 then
  0 else (if i < 6342 then
  0 else (if i < 6344 then
  (if i < 6343 then
  384 else 0) else 0))) else (if i < 6356 then
  0 else (if i < 6361 then
  0 else (if i < 6363 then
  0 else (if i < 6364 then
  0 else (if i < 6365 then
  0 else 306)))))))))) else (if i < 6655 then
  (if i < 6510 then
  (if i < 6438 then
  (if i < 6402 then
  (if i < 6384 then
  (if i < 6375 then
  (if i < 6370 then
  (if i < 6368 then
  (if i < 6367 then
  919 else 0) else 0) else 0) else 0) else (if i < 6393 then
  (if i < 6388 then
  (if i < 6386 then
  0 else (if i < 6387 then
  432 else 0)) else 0) else 0)) else (if i < 6420 then
  (if i < 6411 then
  (if i < 6406 then
  0 else (if i < 6408 then
  0 else (if i < 6409 then
  0 else (if i < 6410 then
  446 else 0)))) else 0) else (if i < 6429 then
  0 else (if i < 6433 then
  (if i < 6431 then
  (if i < 6430 then
  0 else 325) else 0) else 0)))) else (if i < 6474 then
  (if i < 6456 then
  0 else (if i < 6465 then
  (if i < 6460 then
  0 else (if i < 6462 then
  (if i < 6461 then
  34 else 1266) else 0)) else 0)) else (if i < 6492 then
  (if i < 6483 then
  (if i < 6478 then
  0 else (if i < 6480 then
  0 else (if i < 6481 then
  0 else (if i < 6482 then
  1158 else 0)))) else 0) else (if i < 6501 then
  0 else (if i < 6505 then
  0 else (if i < 6507 then
  (if i < 6506 then
  0 else 58) else (if i < 6508 then
  1118 else 0))))))) else (if i < 6582 then
  (if i < 6546 then
  (if i < 6528 then
  (if i < 6519 then
  0 else (if i < 6523 then
  0 else (if i < 6525 then
  0 else (if i < 6526 then
  0 else (if i < 6527 then
  0 else 1216))))) else (if i < 6537 then
  (if i < 6532 then
  0 else (if i < 6534 then
  0 else (if i < 6535 then
  0 else (if i < 6536 then
  0 else 82)))) else (if i < 6541 then
  (if i < 6539 then
  (if i < 6538 then
  1103 else 0) else 0) else 0))) else (if i < 6564 then
  (if i < 6555 then
  0 else (if i < 6559 then
  (if i < 6557 then
  0 else (if i < 6558 then
  1132 else 0)) else 0)) else 0)) else (if i < 6618 then
  (if i < 6600 then
  (if i < 6591 then
  (if i < 6586 then
  (if i < 6584 then
  (if i < 6583 then
  106 else 1130) else 0) else 0) else 0) else (if i < 6609 then
  (if i < 6604 then
  (if i < 6602 then
  0 else (if i < 6603 then
  0 else 1084)) else 0) else 0)) else (if i < 6636 then
  (if i < 6627 then
  (if i < 6622 then
  (if i < 6620 then
  0 else (if i < 6621 then
  0 else 219)) else 0) else 0) else (if i < 6645 then
  (if i < 6640 then
  0 else (if i < 6642 then
  (if i < 6641 then
  0 else 220) else (if i < 6643 then
  367 else 0))) else 0))))) else (if i < 6800 then
  (if i < 6727 then
  (if i < 6691 then
  (if i < 6673 then
  (if i < 6664 then
  0 else (if i < 6668 then
  (if i < 6666 then
  0 else (if i < 6667 then
  0 else 243)) else 0)) else (if i < 6682 then
  0 else (if i < 6686 then
  0 else (if i < 6688 then
  (if i < 6687 then
  0 else 244) else (if i < 6689 then
  373 else 0))))) else (if i < 6709 then
  0 else (if i < 6718 then
  (if i < 6713 then
  (if i < 6711 then
  0 else (if i < 6712 then
  0 else 262)) else (if i < 6715 then
  (if i < 6714 then
  356 else 0) else 0)) else 0))) else (if i < 6763 then
  (if i < 6745 then
  (if i < 6736 then
  (if i < 6731 then
  0 else (if i < 6733 then
  (if i < 6732 then
  0 else 107) else 0)) else 0) else (if i < 6754 then
  (if i < 6749 then
  0 else (if i < 6751 then
  0 else (if i < 6752 then
  0 else (if i < 6753 then
  108 else 1038)))) else 0)) else (if i < 6781 then
  (if i < 6772 then
  0 else (if i < 6776 then
  0 else (if i < 6778 then
  0 else (if i < 6779 then
  0 else (if i < 6780 then
  0 else 131))))) else 0))) else (if i < 6872 then
  (if i < 6836 then
  (if i < 6818 then
  (if i < 6809 then
  (if i < 6804 then
  (if i < 6802 then
  (if i < 6801 then
  132 else 371) else 0) else (if i < 6806 then
  (if i < 6805 then
  0 else 283) else 0)) else 0) else (if i < 6827 then
  (if i < 6822 then
  0 else (if i < 6824 then
  0 else (if i < 6825 then
  0 else (if i < 6826 then
  284 else 510)))) else 0)) else (if i < 6854 then
  (if i < 6845 then
  0 else (if i < 6849 then
  0 else (if i < 6851 then
  (if i < 6850 then
  112 else 0) else 0))) else (if i < 6863 then
  0 else (if i < 6867 then
  0 else (if i < 6869 then
  0 else (if i < 6870 then
  308 else (if i < 6871 then
  465 else 0))))))) else (if i < 6908 then
  (if i < 6890 then
  0 else (if i < 6899 then
  (if i < 6894 then
  (if i < 6892 then
  0 else (if i < 6893 then
  326 else 0)) else 0) else 0)) else (if i < 6926 then
  (if i < 6917 then
  (if i < 6912 then
  0 else (if i < 6914 then
  (if i < 6913 then
  0 else 376) else 0)) else 0) else 0))))))) else (if i < 8103 then
  (if i < 7524 then
  (if i < 7234 then
  (if i < 7089 then
  (if i < 7017 then
  (if i < 6981 then
  (if i < 6963 then
  (if i < 6954 then
  (if i < 6949 then
  (if i < 6947 then
  (if i < 6946 then
  0 else 35) else 0) else 0) else 0) else (if i < 6972 then
  (if i < 6967 then
  (if i < 6965 then
  0 else (if i < 6966 then
  0 else 36)) else (if i < 6969 then
  (if i < 6968 then
  1267 else 0) else 0)) else 0)) else (if i < 6999 then
  (if i < 6990 then
  0 else (if i < 6994 then
  (if i < 6992 then
  0 else (if i < 6993 then
  59 else 0)) else 0)) else (if i < 7008 then
  0 else (if i < 7012 then
  0 else (if i < 7014 then
  (if i < 7013 then
  60 else 1144) else 0))))) else (if i < 7053 then
  (if i < 7035 then
  (if i < 7026 then
  (if i < 7021 then
  0 else (if i < 7023 then
  (if i < 7022 then
  0 else 83) else 0)) else 0) else (if i < 7044 then
  (if i < 7039 then
  0 else (if i < 7041 then
  0 else (if i < 7042 then
  0 else (if i < 7043 then
  84 else 1053)))) else 0)) else (if i < 7071 then
  (if i < 7062 then
  (if i < 7057 then
  0 else (if i < 7059 then
  0 else (if i < 7060 then
  0 else (if i < 7061 then
  0 else 221)))) else (if i < 7066 then
  (if i < 7064 then
  (if i < 7063 then
  381 else 0) else 0) else 0)) else (if i < 7080 then
  0 else (if i < 7084 then
  (if i < 7082 then
  0 else (if i < 7083 then
  429 else 0)) else 0))))) else (if i < 7161 then
  (if i < 7125 then
  (if i < 7107 then
  0 else (if i < 7116 then
  (if i < 7111 then
  (if i < 7109 then
  (if i < 7108 then
  245 else 603) else 0) else 0) else 0)) else (if i < 7143 then
  (if i < 7134 then
  (if i < 7129 then
  (if i < 7127 then
  0 else (if i < 7128 then
  0 else 344)) else 0) else 0) else (if i < 7152 then
  0 else (if i < 7156 then
  (if i < 7154 then
  (if i < 7153 then
  0 else 534) else (if i < 7155 then
  263 else 0)) else 0)))) else (if i < 7197 then
  (if i < 7179 then
  (if i < 7170 then
  0 else (if i < 7174 then
  (if i < 7172 then
  0 else (if i < 7173 then
  109 else 1087)) else 0)) else (if i < 7188 then
  0 else (if i < 7192 then
  0 else (if i < 7194 then
  (if i < 7193 then
  0 else 1051) else 0)))) else (if i < 7215 then
  0 else (if i < 7224 then
  (if i < 7219 then
  0 else (if i < 7221 then
  (if i < 7220 then
  0 else 133) else (if i < 7222 then
  872 else 0))) else 0))))) else (if i < 7379 then
  (if i < 7306 then
  (if i < 7270 then
  (if i < 7252 then
  (if i < 7243 then
  (if i < 7238 then
  0 else (if i < 7240 then
  0 else (if i < 7241 then
  0 else (if i < 7242 then
  946 else 0)))) else (if i < 7247 then
  (if i < 7245 then
  0 else (if i < 7246 then
  285 else 458)) else 0)) else (if i < 7261 then
  0 else (if i < 7265 then
  0 else (if i < 7267 then
  (if i < 7266 then
  0 else 460) else 0)))) else (if i < 7288 then
  0 else (if i < 7297 then
  (if i < 7292 then
  (if i < 7290 then
  (if i < 7289 then
  0 else 309) else (if i < 7291 then
  985 else 0)) else 0) else 0))) else (if i < 7342 then
  (if i < 7324 then
  (if i < 7315 then
  (if i < 7310 then
  0 else (if i < 7312 then
  (if i < 7311 then
  504 else 0) else 0)) else 0) else (if i < 7333 then
  0 else (if i < 7337 then
  (if i < 7335 then
  (if i < 7334 then
  378 else 0) else 0) else 0))) else (if i < 7360 then
  (if i < 7351 then
  0 else (if i < 7355 then
  (if i < 7353 then
  0 else (if i < 7354 then
  0 else 327)) else 0)) else 0))) else (if i < 7451 then
  (if i < 7415 then
  (if i < 7397 then
  (if i < 7388 then
  (if i < 7383 then
  0 else (if i < 7385 then
  0 else (if i < 7386 then
  0 else (if i < 7387 then
  37 else 1126)))) else 0) else (if i < 7406 then
  0 else (if i < 7410 then
  (if i < 7408 then
  (if i < 7407 then
  0 else 387) else 0) else 0))) else (if i < 7433 then
  (if i < 7424 then
  0 else (if i < 7428 then
  0 else (if i < 7430 then
  0 else (if i < 7431 then
  0 else (if i < 7432 then
  0 else 61))))) else (if i < 7442 then
  (if i < 7437 then
  (if i < 7435 then
  (if i < 7434 then
  1250 else 0) else 0) else 0) else 0))) else (if i < 7487 then
  (if i < 7469 then
  (if i < 7460 then
  (if i < 7455 then
  (if i < 7453 then
  0 else (if i < 7454 then
  1127 else 0)) else 0) else (if i < 7464 then
  (if i < 7462 then
  0 else (if i < 7463 then
  85 else 1135)) else 0)) else (if i < 7478 then
  0 else (if i < 7482 then
  0 else (if i < 7484 then
  (if i < 7483 then
  0 else 363) else 0)))) else (if i < 7505 then
  0 else (if i < 7514 then
  (if i < 7509 then
  (if i < 7507 then
  (if i < 7506 then
  222 else 0) else 0) else 0) else 0)))))) else (if i < 7813 then
  (if i < 7668 then
  (if i < 7596 then
  (if i < 7560 then
  (if i < 7542 then
  (if i < 7533 then
  (if i < 7528 then
  (if i < 7526 then
  (if i < 7525 then
  0 else 223) else (if i < 7527 then
  339 else 0)) else 0) else 0) else (if i < 7551 then
  0 else (if i < 7555 then
  (if i < 7553 then
  (if i < 7552 then
  246 else 0) else 0) else 0))) else (if i < 7578 then
  (if i < 7569 then
  0 else (if i < 7573 then
  (if i < 7571 then
  0 else (if i < 7572 then
  247 else 475)) else 0)) else 0)) else (if i < 7632 then
  (if i < 7614 then
  (if i < 7605 then
  (if i < 7600 then
  (if i < 7598 then
  (if i < 7597 then
  200 else 357) else 0) else 0) else (if i < 7609 then
  0 else (if i < 7611 then
  0 else (if i < 7612 then
  0 else (if i < 7613 then
  86 else 0))))) else 0) else (if i < 7650 then
  (if i < 7641 then
  (if i < 7636 then
  (if i < 7634 then
  (if i < 7633 then
  87 else 348) else 0) else 0) else 0) else (if i < 7659 then
  (if i < 7654 then
  0 else (if i < 7656 then
  0 else (if i < 7657 then
  0 else (if i < 7658 then
  0 else 110)))) else 0)))) else (if i < 7740 then
  (if i < 7704 then
  (if i < 7686 then
  (if i < 7677 then
  0 else (if i < 7681 then
  (if i < 7679 then
  (if i < 7678 then
  0 else 163) else (if i < 7680 then
  925 else 0)) else 0)) else 0) else (if i < 7722 then
  (if i < 7713 then
  (if i < 7708 then
  (if i < 7706 then
  0 else (if i < 7707 then
  134 else 0)) else 0) else 0) else (if i < 7731 then
  (if i < 7726 then
  0 else (if i < 7728 then
  (if i < 7727 then
  304 else 572) else (if i < 7729 then
  0 else (if i < 7730 then
  286 else 0)))) else 0))) else (if i < 7776 then
  (if i < 7758 then
  (if i < 7749 then
  0 else (if i < 7753 then
  (if i < 7751 then
  (if i < 7750 then
  251 else 517) else 0) else 0)) else (if i < 7767 then
  0 else (if i < 7771 then
  0 else (if i < 7773 then
  0 else (if i < 7774 then
  66 else 0))))) else (if i < 7794 then
  (if i < 7785 then
  0 else (if i < 7789 then
  0 else (if i < 7791 then
  0 else (if i < 7792 then
  0 else (if i < 7793 then
  0 else 311))))) else (if i < 7803 then
  (if i < 7798 then
  (if i < 7796 then
  (if i < 7795 then
  1006 else 0) else 0) else 0) else 0))))) else (if i < 7958 then
  (if i < 7885 then
  (if i < 7849 then
  (if i < 7831 then
  (if i < 7822 then
  (if i < 7817 then
  (if i < 7815 then
  0 else (if i < 7816 then
  0 else 294)) else 0) else 0) else (if i < 7840 then
  (if i < 7835 then
  0 else (if i < 7837 then
  0 else (if i < 7838 then
  418 else 0))) else 0)) else (if i < 7867 then
  0 else (if i < 7876 then
  (if i < 7871 then
  0 else (if i < 7873 then
  (if i < 7872 then
  0 else 38) else 0)) else 0))) else (if i < 7921 then
  (if i < 7903 then
  (if i < 7894 then
  (if i < 7889 then
  0 else (if i < 7891 then
  0 else (if i < 7892 then
  0 else (if i < 7893 then
  240 else 336)))) else (if i < 7898 then
  0 else (if i < 7900 then
  0 else (if i < 7901 then
  0 else (if i < 7902 then
  0 else 62))))) else 0) else (if i < 7939 then
  (if i < 7930 then
  (if i < 7925 then
  (if i < 7923 then
  (if i < 7922 then
  0 else 63) else (if i < 7924 then
  449 else 0)) else 0) else 0) else (if i < 7948 then
  (if i < 7943 then
  0 else (if i < 7945 then
  0 else (if i < 7946 then
  224 else (if i < 7947 then
  640 else 0)))) else 0)))) else (if i < 8030 then
  (if i < 7994 then
  (if i < 7976 then
  (if i < 7967 then
  (if i < 7962 then
  0 else (if i < 7964 then
  0 else (if i < 7965 then
  0 else (if i < 7966 then
  0 else 477)))) else 0) else (if i < 7985 then
  0 else (if i < 7989 then
  0 else (if i < 7991 then
  0 else (if i < 7992 then
  248 else (if i < 7993 then
  531 else 0)))))) else (if i < 8012 then
  0 else (if i < 8021 then
  (if i < 8016 then
  (if i < 8014 then
  (if i < 8013 then
  359 else 0) else 0) else 0) else 0))) else (if i < 8066 then
  (if i < 8048 then
  (if i < 8039 then
  (if i < 8034 then
  0 else (if i < 8036 then
  0 else (if i < 8037 then
  0 else (if i < 8038 then
  494 else 265)))) else 0) else (if i < 8057 then
  (if i < 8052 then
  0 else (if i < 8054 then
  (if i < 8053 then
  88 else 1076) else 0)) else 0)) else (if i < 8084 then
  (if i < 8075 then
  (if i < 8070 then
  0 else (if i < 8072 then
  0 else (if i < 8073 then
  0 else (if i < 8074 then
  1090 else 0)))) else 0) else (if i < 8093 then
  0 else (if i < 8098 then
  0 else (if i < 8100 then
  (if i < 8099 then
  307 else 1009) else 0))))))))) else (if i < 8682 then
  (if i < 8392 then
  (if i < 8247 then
  (if i < 8175 then
  (if i < 8139 then
  (if i < 8121 then
  (if i < 8112 then
  0 else (if i < 8116 then
  0 else (if i < 8118 then
  0 else (if i < 8119 then
  0 else (if i < 8120 then
  654 else 0))))) else 0) else (if i < 8157 then
  (if i < 8148 then
  (if i < 8143 then
  0 else (if i < 8145 then
  0 else (if i < 8146 then
  0 else (if i < 8147 then
  136 else 960)))) else 0) else (if i < 8166 then
  0 else (if i < 8170 then
  (if i < 8168 then
  (if i < 8167 then
  0 else 392) else (if i < 8169 then
  0 else 288)) else (if i < 8172 then
  (if i < 8171 then
  546 else 0) else 0))))) else (if i < 8211 then
  (if i < 8193 then
  (if i < 8184 then
  0 else (if i < 8188 then
  0 else (if i < 8190 then
  0 else (if i < 8191 then
  563 else 0)))) else 0) else (if i < 8229 then
  (if i < 8220 then
  (if i < 8215 then
  (if i < 8213 then
  0 else (if i < 8214 then
  312 else 998)) else 0) else 0) else (if i < 8238 then
  (if i < 8233 then
  0 else (if i < 8235 then
  (if i < 8234 then
  0 else 360) else 0)) else 0)))) else (if i < 8319 then
  (if i < 8283 then
  (if i < 8265 then
  (if i < 8256 then
  0 else (if i < 8260 then
  (if i < 8258 then
  (if i < 8257 then
  0 else 515) else 0) else 0)) else (if i < 8274 then
  0 else (if i < 8278 then
  0 else (if i < 8280 then
  (if i < 8279 then
  329 else 0) else 0)))) else (if i < 8301 then
  0 else (if i < 8310 then
  0 else (if i < 8314 then
  (if i < 8312 then
  0 else (if i < 8313 then
  40 else 1195)) else 0)))) else (if i < 8355 then
  (if i < 8337 then
  (if i < 8328 then
  0 else (if i < 8332 then
  0 else (if i < 8334 then
  (if i < 8333 then
  0 else 953) else 0))) else (if i < 8346 then
  (if i < 8341 then
  0 else (if i < 8343 then
  (if i < 8342 then
  0 else 19) else (if i < 8344 then
  1252 else 0))) else 0)) else (if i < 8373 then
  (if i < 8364 then
  (if i < 8359 then
  0 else (if i < 8361 then
  0 else (if i < 8362 then
  0 else (if i < 8363 then
  0 else 933)))) else 0) else (if i < 8382 then
  0 else (if i < 8387 then
  0 else (if i < 8389 then
  0 else (if i < 8390 then
  225 else 0)))))))) else (if i < 8537 then
  (if i < 8464 then
  (if i < 8428 then
  (if i < 8410 then
  (if i < 8401 then
  0 else (if i < 8405 then
  0 else (if i < 8407 then
  0 else (if i < 8408 then
  0 else (if i < 8409 then
  0 else 226))))) else (if i < 8419 then
  (if i < 8414 then
  (if i < 8412 then
  (if i < 8411 then
  370 else 0) else 0) else 0) else 0)) else (if i < 8446 then
  (if i < 8437 then
  (if i < 8432 then
  0 else (if i < 8434 then
  0 else (if i < 8435 then
  0 else (if i < 8436 then
  249 else 0)))) else 0) else (if i < 8455 then
  0 else (if i < 8459 then
  (if i < 8457 then
  (if i < 8456 then
  250 else 593) else 0) else 0)))) else (if i < 8500 then
  (if i < 8482 then
  (if i < 8473 then
  0 else (if i < 8477 then
  0 else (if i < 8479 then
  0 else (if i < 8480 then
  0 else (if i < 8481 then
  12 else 1212))))) else (if i < 8491 then
  0 else (if i < 8495 then
  (if i < 8493 then
  (if i < 8492 then
  0 else 188) else 0) else 0))) else (if i < 8518 then
  (if i < 8509 then
  0 else (if i < 8513 then
  (if i < 8511 then
  0 else (if i < 8512 then
  0 else 310)) else (if i < 8515 then
  (if i < 8514 then
  457 else 0) else 0))) else 0))) else (if i < 8609 then
  (if i < 8573 then
  (if i < 8555 then
  (if i < 8546 then
  (if i < 8541 then
  (if i < 8539 then
  (if i < 8538 then
  0 else 89) else 0) else 0) else 0) else (if i < 8564 then
  (if i < 8559 then
  (if i < 8557 then
  0 else (if i < 8558 then
  0 else 90)) else (if i < 8561 then
  (if i < 8560 then
  1065 else 0) else 0)) else 0)) else (if i < 8591 then
  (if i < 8582 then
  0 else (if i < 8586 then
  (if i < 8584 then
  0 else (if i < 8585 then
  29 else 0)) else 0)) else (if i < 8600 then
  0 else (if i < 8604 then
  0 else (if i < 8606 then
  (if i < 8605 then
  183 else 908) else 0))))) else (if i < 8645 then
  (if i < 8627 then
  (if i < 8618 then
  (if i < 8613 then
  0 else (if i < 8615 then
  0 else (if i < 8616 then
  0 else (if i < 8617 then
  137 else 0)))) else 0) else (if i < 8636 then
  0 else (if i < 8640 then
  (if i < 8638 then
  (if i < 8637 then
  138 else 845) else 0) else 0))) else (if i < 8663 then
  (if i < 8654 then
  (if i < 8649 then
  0 else (if i < 8651 then
  0 else (if i < 8652 then
  0 else (if i < 8653 then
  0 else 289)))) else 0) else (if i < 8672 then
  0 else (if i < 8677 then
  (if i < 8674 then
  (if i < 8673 then
  0 else 290) else (if i < 8675 then
  516 else 0)) else 0))))))) else (if i < 8971 then
  (if i < 8826 then
  (if i < 8754 then
  (if i < 8718 then
  (if i < 8700 then
  (if i < 8691 then
  0 else (if i < 8695 then
  0 else (if i < 8697 then
  0 else (if i < 8698 then
  313 else 0)))) else (if i < 8709 then
  0 else (if i < 8713 then
  0 else (if i < 8715 then
  0 else (if i < 8716 then
  0 else (if i < 8717 then
  0 else 314)))))) else (if i < 8736 then
  (if i < 8727 then
  (if i < 8722 then
  (if i < 8720 then
  (if i < 8719 then
  403 else 0) else 0) else 0) else 0) else (if i < 8745 then
  (if i < 8740 then
  0 else (if i < 8742 then
  (if i < 8741 then
  330 else 0) else 0)) else 0))) else (if i < 8790 then
  (if i < 8772 then
  (if i < 8763 then
  (if i < 8758 then
  0 else (if i < 8760 then
  0 else (if i < 8761 then
  0 else (if i < 8762 then
  480 else 0)))) else 0) else 0) else (if i < 8808 then
  (if i < 8799 then
  (if i < 8794 then
  0 else (if i < 8796 then
  0 else (if i < 8797 then
  0 else (if i < 8798 then
  0 else 41)))) else 0) else (if i < 8817 then
  0 else (if i < 8821 then
  (if i < 8819 then
  (if i < 8818 then
  0 else 42) else (if i < 8820 then
  1254 else 0)) else 0))))) else (if i < 8898 then
  (if i < 8862 then
  (if i < 8844 then
  (if i < 8835 then
  (if i < 8830 then
  (if i < 8828 then
  0 else (if i < 8829 then
  0 else 227)) else (if i < 8832 then
  (if i < 8831 then
  428 else 0) else 0)) else 0) else (if i < 8853 then
  (if i < 8848 then
  0 else (if i < 8850 then
  0 else (if i < 8851 then
  660 else 0))) else 0)) else (if i < 8880 then
  (if i < 8871 then
  0 else (if i < 8875 then
  0 else (if i < 8877 then
  (if i < 8876 then
  287 else 578) else 0))) else (if i < 8889 then
  0 else (if i < 8893 then
  0 else (if i < 8895 then
  0 else (if i < 8896 then
  0 else (if i < 8897 then
  536 else 0))))))) else (if i < 8934 then
  (if i < 8916 then
  0 else (if i < 8925 then
  (if i < 8920 then
  0 else (if i < 8922 then
  (if i < 8921 then
  0 else 1215) else (if i < 8923 then
  103 else 0))) else (if i < 8929 then
  0 else (if i < 8931 then
  0 else (if i < 8932 then
  0 else (if i < 8933 then
  67 else 1100)))))) else (if i < 8952 then
  0 else (if i < 8961 then
  (if i < 8956 then
  (if i < 8954 then
  (if i < 8953 then
  0 else 991) else 0) else 0) else 0))))) else (if i < 9116 then
  (if i < 9043 then
  (if i < 9007 then
  (if i < 8989 then
  (if i < 8980 then
  (if i < 8975 then
  0 else (if i < 8977 then
  0 else (if i < 8978 then
  0 else (if i < 8979 then
  295 else 461)))) else 0) else (if i < 8998 then
  0 else (if i < 9002 then
  (if i < 9000 then
  (if i < 8999 then
  0 else 436) else 0) else 0))) else (if i < 9025 then
  (if i < 9016 then
  0 else (if i < 9020 then
  0 else (if i < 9022 then
  0 else (if i < 9023 then
  0 else (if i < 9024 then
  0 else 115))))) else (if i < 9034 then
  (if i < 9029 then
  (if i < 9027 then
  (if i < 9026 then
  915 else 0) else 0) else 0) else 0))) else (if i < 9079 then
  (if i < 9061 then
  (if i < 9052 then
  (if i < 9047 then
  (if i < 9045 then
  0 else (if i < 9046 then
  892 else 0)) else 0) else (if i < 9056 then
  0 else (if i < 9058 then
  (if i < 9057 then
  139 else 904) else 0))) else (if i < 9070 then
  0 else (if i < 9074 then
  0 else (if i < 9076 then
  0 else (if i < 9077 then
  0 else (if i < 9078 then
  909 else 0)))))) else (if i < 9097 then
  (if i < 9088 then
  0 else (if i < 9092 then
  0 else (if i < 9094 then
  (if i < 9093 then
  0 else 291) else (if i < 9095 then
  437 else 0)))) else (if i < 9106 then
  0 else (if i < 9111 then
  0 else (if i < 9113 then
  0 else (if i < 9114 then
  0 else (if i < 9115 then
  498 else 0)))))))) else (if i < 9188 then
  (if i < 9152 then
  (if i < 9134 then
  0 else (if i < 9143 then
  (if i < 9138 then
  (if i < 9136 then
  0 else (if i < 9137 then
  0 else 315)) else (if i < 9140 then
  (if i < 9139 then
  396 else 0) else 0)) else 0)) else (if i < 9170 then
  (if i < 9161 then
  (if i < 9156 then
  0 else (if i < 9158 then
  0 else (if i < 9159 then
  443 else 0))) else 0) else (if i < 9179 then
  0 else (if i < 9183 then
  (if i < 9181 then
  0 else (if i < 9182 then
  506 else 0)) else 0)))) else (if i < 9224 then
  (if i < 9206 then
  (if i < 9197 then
  0 else (if i < 9201 then
  0 else (if i < 9203 then
  (if i < 9202 then
  0 else 331) else 0))) else 0) else (if i < 9242 then
  (if i < 9233 then
  0 else (if i < 9237 then
  0 else (if i < 9239 then
  (if i < 9238 then
  0 else 43) else (if i < 9240 then
  1210 else 0)))) else (if i < 9251 then
  0 else (if i < 9256 then
  0 else (if i < 9258 then
  0 else (if i < 9259 then
  0 else (if i < 9260 then
  1264 else 0))))))))))))))

def witness : Box 21 := fun x y z => entries ((x.val*21+y.val)*21+z.val)

def lines (i : ℕ) : Line 21 :=
  (if i < 661 then
  (if i < 330 then
  (if i < 165 then
  (if i < 82 then
  (if i < 41 then
  (if i < 20 then
  (if i < 10 then
  (if i < 5 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (2,0,0)) else (if i < 3 then
  (2,2,1) else (if i < 4 then
  (2,5,11) else (0,1,4)))) else (if i < 7 then
  (if i < 6 then
  (2,4,2) else (1,0,4)) else (if i < 8 then
  (1,2,0) else (if i < 9 then
  (2,3,3) else (2,4,0))))) else (if i < 15 then
  (if i < 12 then
  (if i < 11 then
  (1,4,0) else (1,8,6)) else (if i < 13 then
  (1,19,17) else (if i < 14 then
  (0,1,0) else (0,2,2)))) else (if i < 17 then
  (if i < 16 then
  (0,3,1) else (0,0,4)) else (if i < 18 then
  (1,2,4) else (if i < 19 then
  (2,2,2) else (0,19,5)))))) else (if i < 30 then
  (if i < 25 then
  (if i < 22 then
  (if i < 21 then
  (2,5,5) else (1,5,5)) else (if i < 23 then
  (0,5,5) else (if i < 24 then
  (2,7,7) else (1,7,7)))) else (if i < 27 then
  (if i < 26 then
  (0,7,7) else (2,9,9)) else (if i < 28 then
  (1,9,9) else (if i < 29 then
  (0,9,9) else (2,19,9))))) else (if i < 35 then
  (if i < 32 then
  (if i < 31 then
  (1,11,11) else (0,11,11)) else (if i < 33 then
  (2,13,13) else (if i < 34 then
  (1,13,13) else (0,13,13)))) else (if i < 38 then
  (if i < 36 then
  (2,15,15) else (if i < 37 then
  (1,15,15) else (0,15,15))) else (if i < 39 then
  (2,17,17) else (if i < 40 then
  (2,13,2) else (0,17,17))))))) else (if i < 61 then
  (if i < 51 then
  (if i < 46 then
  (if i < 43 then
  (if i < 42 then
  (2,19,19) else (1,19,19)) else (if i < 44 then
  (0,19,19) else (if i < 45 then
  (0,0,11) else (1,7,0)))) else (if i < 48 then
  (if i < 47 then
  (0,7,9) else (2,7,9)) else (if i < 49 then
  (1,7,11) else (if i < 50 then
  (0,9,11) else (2,9,11))))) else (if i < 56 then
  (if i < 53 then
  (if i < 52 then
  (1,9,13) else (0,11,13)) else (if i < 54 then
  (2,11,13) else (if i < 55 then
  (1,11,15) else (0,13,15)))) else (if i < 58 then
  (if i < 57 then
  (2,13,15) else (1,13,17)) else (if i < 59 then
  (0,15,17) else (if i < 60 then
  (2,15,17) else (1,15,19)))))) else (if i < 71 then
  (if i < 66 then
  (if i < 63 then
  (if i < 62 then
  (0,17,19) else (2,17,19)) else (if i < 64 then
  (1,17,5) else (if i < 65 then
  (0,2,3) else (2,12,10)))) else (if i < 68 then
  (if i < 67 then
  (2,17,13) else (0,5,7)) else (if i < 69 then
  (2,5,9) else (if i < 70 then
  (1,5,13) else (0,9,13))))) else (if i < 76 then
  (if i < 73 then
  (if i < 72 then
  (2,6,20) else (1,7,15)) else (if i < 74 then
  (0,11,15) else (if i < 75 then
  (2,9,13) else (1,9,17)))) else (if i < 79 then
  (if i < 77 then
  (0,13,17) else (if i < 78 then
  (0,13,7) else (1,11,19))) else (if i < 80 then
  (2,11,7) else (if i < 81 then
  (2,13,17) else (1,13,5)))))))) else (if i < 123 then
  (if i < 102 then
  (if i < 92 then
  (if i < 87 then
  (if i < 84 then
  (if i < 83 then
  (0,17,5) else (2,15,19)) else (if i < 85 then
  (1,15,7) else (if i < 86 then
  (0,19,7) else (2,17,5)))) else (if i < 89 then
  (if i < 88 then
  (1,17,9) else (0,5,9)) else (if i < 90 then
  (2,19,7) else (if i < 91 then
  (1,19,11) else (2,7,19))))) else (if i < 97 then
  (if i < 94 then
  (if i < 93 then
  (1,4,1) else (1,5,17)) else (if i < 95 then
  (0,11,17) else (if i < 96 then
  (2,7,13) else (1,7,19)))) else (if i < 99 then
  (if i < 98 then
  (0,13,19) else (2,9,15)) else (if i < 100 then
  (1,9,5) else (if i < 101 then
  (0,15,5) else (1,5,9)))))) else (if i < 112 then
  (if i < 107 then
  (if i < 104 then
  (if i < 103 then
  (2,5,17) else (1,20,18)) else (if i < 105 then
  (2,13,19) else (if i < 106 then
  (1,13,9) else (0,19,9)))) else (if i < 109 then
  (if i < 108 then
  (2,15,5) else (1,15,11)) else (if i < 110 then
  (0,5,11) else (if i < 111 then
  (2,17,7) else (2,2,15))))) else (if i < 117 then
  (if i < 114 then
  (if i < 113 then
  (2,15,11) else (2,11,11)) else (if i < 115 then
  (1,2,13) else (if i < 116 then
  (0,9,15) else (2,5,13)))) else (if i < 120 then
  (if i < 118 then
  (1,5,7) else (if i < 119 then
  (2,11,15) else (2,7,15))) else (if i < 121 then
  (1,7,9) else (if i < 122 then
  (0,15,9) else (2,9,17))))))) else (if i < 144 then
  (if i < 133 then
  (if i < 128 then
  (if i < 125 then
  (if i < 124 then
  (1,9,11) else (0,17,11)) else (if i < 126 then
  (2,11,19) else (if i < 127 then
  (1,11,13) else (1,11,7)))) else (if i < 130 then
  (if i < 129 then
  (2,13,5) else (1,13,15)) else (if i < 131 then
  (0,5,15) else (if i < 132 then
  (2,15,7) else (1,15,17))))) else (if i < 138 then
  (if i < 135 then
  (if i < 134 then
  (0,7,17) else (2,17,9)) else (if i < 136 then
  (2,13,9) else (if i < 137 then
  (0,9,19) else (2,19,11)))) else (if i < 141 then
  (if i < 139 then
  (1,19,5) else (if i < 140 then
  (0,11,5) else (2,0,5))) else (if i < 142 then
  (1,0,13) else (if i < 143 then
  (0,5,13) else (2,0,7)))))) else (if i < 154 then
  (if i < 149 then
  (if i < 146 then
  (if i < 145 then
  (1,0,15) else (0,7,15)) else (if i < 147 then
  (2,5,7) else (if i < 148 then
  (1,0,17) else (0,9,17)))) else (if i < 151 then
  (if i < 150 then
  (2,0,11) else (1,0,19)) else (if i < 152 then
  (0,15,0) else (if i < 153 then
  (2,0,13) else (1,0,5))))) else (if i < 159 then
  (if i < 156 then
  (if i < 155 then
  (0,13,5) else (2,0,15)) else (if i < 157 then
  (1,0,7) else (if i < 158 then
  (0,15,7) else (2,0,17)))) else (if i < 162 then
  (if i < 160 then
  (1,0,9) else (if i < 161 then
  (0,17,9) else (2,0,19))) else (if i < 163 then
  (1,0,11) else (if i < 164 then
  (1,17,13) else (2,2,5))))))))) else (if i < 247 then
  (if i < 206 then
  (if i < 185 then
  (if i < 175 then
  (if i < 170 then
  (if i < 167 then
  (if i < 166 then
  (1,2,17) else (0,5,17)) else (if i < 168 then
  (2,2,7) else (if i < 169 then
  (1,2,19) else (0,7,19)))) else (if i < 172 then
  (if i < 171 then
  (2,2,9) else (1,2,5)) else (if i < 173 then
  (0,9,5) else (if i < 174 then
  (2,2,11) else (1,2,7))))) else (if i < 180 then
  (if i < 177 then
  (if i < 176 then
  (0,11,7) else (2,2,13)) else (if i < 178 then
  (1,2,9) else (if i < 179 then
  (0,13,9) else (0,19,11)))) else (if i < 182 then
  (if i < 181 then
  (1,2,11) else (0,15,11)) else (if i < 183 then
  (2,2,17) else (if i < 184 then
  (1,19,15) else (0,17,13)))))) else (if i < 195 then
  (if i < 190 then
  (if i < 187 then
  (if i < 186 then
  (2,2,19) else (1,2,15)) else (if i < 188 then
  (0,19,15) else (if i < 189 then
  (2,19,5) else (0,6,20)))) else (if i < 192 then
  (if i < 191 then
  (0,7,5) else (0,8,6)) else (if i < 193 then
  (0,9,7) else (if i < 194 then
  (0,10,8) else (0,11,9))))) else (if i < 200 then
  (if i < 197 then
  (if i < 196 then
  (0,12,10) else (0,13,11)) else (if i < 198 then
  (0,14,12) else (if i < 199 then
  (0,15,13) else (0,16,14)))) else (if i < 203 then
  (if i < 201 then
  (1,17,15) else (if i < 202 then
  (0,18,16) else (0,19,17))) else (if i < 204 then
  (0,20,18) else (if i < 205 then
  (2,10,8) else (1,5,11))))))) else (if i < 226 then
  (if i < 216 then
  (if i < 211 then
  (if i < 208 then
  (if i < 207 then
  (2,0,9) else (2,7,0)) else (if i < 209 then
  (1,7,13) else (if i < 210 then
  (0,0,13) else (2,9,0)))) else (if i < 213 then
  (if i < 212 then
  (1,9,15) else (0,0,15)) else (if i < 214 then
  (2,11,0) else (if i < 215 then
  (1,11,17) else (0,0,17))))) else (if i < 221 then
  (if i < 218 then
  (if i < 217 then
  (2,13,0) else (1,13,19)) else (if i < 219 then
  (0,0,19) else (if i < 220 then
  (2,15,0) else (1,15,5)))) else (if i < 223 then
  (if i < 222 then
  (0,0,5) else (2,17,0)) else (if i < 224 then
  (1,17,7) else (if i < 225 then
  (0,0,7) else (2,19,0)))))) else (if i < 236 then
  (if i < 231 then
  (if i < 228 then
  (if i < 227 then
  (1,19,9) else (0,0,9)) else (if i < 229 then
  (2,5,2) else (if i < 230 then
  (1,5,15) else (0,2,15)))) else (if i < 233 then
  (if i < 232 then
  (2,7,2) else (1,7,17)) else (if i < 234 then
  (0,2,17) else (if i < 235 then
  (2,9,2) else (1,9,19))))) else (if i < 241 then
  (if i < 238 then
  (if i < 237 then
  (0,2,19) else (2,11,2)) else (if i < 239 then
  (1,11,5) else (if i < 240 then
  (0,2,5) else (1,17,17)))) else (if i < 244 then
  (if i < 242 then
  (1,13,7) else (if i < 243 then
  (0,2,7) else (2,15,2))) else (if i < 245 then
  (1,15,9) else (if i < 246 then
  (0,2,9) else (2,17,2)))))))) else (if i < 288 then
  (if i < 267 then
  (if i < 257 then
  (if i < 252 then
  (if i < 249 then
  (if i < 248 then
  (1,17,11) else (0,2,11)) else (if i < 250 then
  (2,19,2) else (if i < 251 then
  (1,19,13) else (1,17,0)))) else (if i < 254 then
  (if i < 253 then
  (1,5,19) else (1,6,20)) else (if i < 255 then
  (1,7,5) else (if i < 256 then
  (1,3,2) else (1,9,7))))) else (if i < 262 then
  (if i < 259 then
  (if i < 258 then
  (1,10,8) else (1,11,9)) else (if i < 260 then
  (1,12,10) else (if i < 261 then
  (1,13,11) else (1,14,12)))) else (if i < 264 then
  (if i < 263 then
  (1,15,13) else (1,16,14)) else (if i < 265 then
  (0,17,15) else (if i < 266 then
  (1,18,16) else (1,11,0)))))) else (if i < 277 then
  (if i < 272 then
  (if i < 269 then
  (if i < 268 then
  (0,17,7) else (2,5,15)) else (if i < 270 then
  (1,5,0) else (if i < 271 then
  (0,11,19) else (2,7,17)))) else (if i < 274 then
  (if i < 273 then
  (2,11,17) else (0,17,0)) else (if i < 275 then
  (2,9,19) else (if i < 276 then
  (1,9,0) else (0,19,0))))) else (if i < 282 then
  (if i < 279 then
  (if i < 278 then
  (2,11,5) else (2,0,1)) else (if i < 280 then
  (0,5,0) else (if i < 281 then
  (2,13,7) else (1,13,0)))) else (if i < 285 then
  (if i < 283 then
  (0,7,0) else (if i < 284 then
  (2,15,9) else (1,15,0))) else (if i < 286 then
  (0,9,0) else (if i < 287 then
  (2,17,11) else (0,2,13))))))) else (if i < 309 then
  (if i < 298 then
  (if i < 293 then
  (if i < 290 then
  (if i < 289 then
  (0,11,0) else (2,19,13)) else (if i < 291 then
  (1,19,0) else (if i < 292 then
  (0,13,0) else (0,19,13)))) else (if i < 295 then
  (if i < 294 then
  (1,5,2) else (2,17,15)) else (if i < 296 then
  (0,7,11) else (if i < 297 then
  (1,7,2) else (0,19,2))))) else (if i < 303 then
  (if i < 300 then
  (if i < 299 then
  (2,7,11) else (1,9,2)) else (if i < 301 then
  (0,5,2) else (if i < 302 then
  (0,15,19) else (1,11,2)))) else (if i < 306 then
  (if i < 304 then
  (0,7,2) else (if i < 305 then
  (1,17,19) else (1,13,2))) else (if i < 307 then
  (0,9,2) else (if i < 308 then
  (0,7,13) else (1,15,2)))))) else (if i < 319 then
  (if i < 314 then
  (if i < 311 then
  (if i < 310 then
  (0,11,2) else (1,19,7)) else (if i < 312 then
  (1,17,2) else (if i < 313 then
  (0,13,2) else (2,19,15)))) else (if i < 316 then
  (if i < 315 then
  (1,19,2) else (0,15,2)) else (if i < 317 then
  (2,5,19) else (if i < 318 then
  (2,9,5) else (2,7,5))))) else (if i < 324 then
  (if i < 321 then
  (if i < 320 then
  (2,8,6) else (2,9,7)) else (if i < 322 then
  (2,5,0) else (if i < 323 then
  (2,11,9) else (0,5,19)))) else (if i < 327 then
  (if i < 325 then
  (2,13,11) else (if i < 326 then
  (2,14,12) else (2,15,13))) else (if i < 328 then
  (2,16,14) else (if i < 329 then
  (0,17,2) else (2,18,16)))))))))) else (if i < 495 then
  (if i < 412 then
  (if i < 371 then
  (if i < 350 then
  (if i < 340 then
  (if i < 335 then
  (if i < 332 then
  (if i < 331 then
  (2,19,17) else (2,20,18)) else (if i < 333 then
  (2,12,16) else (if i < 334 then
  (1,8,10) else (1,10,3)))) else (if i < 337 then
  (if i < 336 then
  (2,8,20) else (0,18,18)) else (if i < 338 then
  (2,1,8) else (if i < 339 then
  (1,8,14) else (0,1,8))))) else (if i < 345 then
  (if i < 342 then
  (if i < 341 then
  (0,20,10) else (1,12,20)) else (if i < 343 then
  (1,0,3) else (if i < 344 then
  (0,8,16) else (2,16,3)))) else (if i < 347 then
  (if i < 346 then
  (0,15,14) else (2,12,6)) else (if i < 348 then
  (0,6,1) else (if i < 349 then
  (0,6,10) else (0,6,18)))))) else (if i < 360 then
  (if i < 355 then
  (if i < 352 then
  (if i < 351 then
  (0,3,20) else (1,12,12)) else (if i < 353 then
  (2,3,14) else (if i < 354 then
  (0,10,3) else (2,10,20)))) else (if i < 357 then
  (if i < 356 then
  (2,10,7) else (1,15,14)) else (if i < 358 then
  (1,17,16) else (if i < 359 then
  (0,10,18) else (2,18,3))))) else (if i < 365 then
  (if i < 362 then
  (if i < 361 then
  (2,18,14) else (1,6,10)) else (if i < 363 then
  (1,5,20) else (if i < 364 then
  (2,16,20) else (0,14,18)))) else (if i < 368 then
  (if i < 366 then
  (0,16,10) else (if i < 367 then
  (1,8,12) else (0,1,6))) else (if i < 369 then
  (1,1,6) else (if i < 370 then
  (1,10,14) else (0,1,10))))))) else (if i < 391 then
  (if i < 381 then
  (if i < 376 then
  (if i < 373 then
  (if i < 372 then
  (0,8,18) else (1,8,20)) else (if i < 374 then
  (0,3,10) else (if i < 375 then
  (1,17,18) else (2,12,9)))) else (if i < 378 then
  (if i < 377 then
  (2,15,14) else (1,14,1)) else (if i < 379 then
  (2,16,13) else (if i < 380 then
  (0,7,6) else (0,11,10))))) else (if i < 386 then
  (if i < 383 then
  (if i < 382 then
  (1,16,6) else (2,12,11)) else (if i < 384 then
  (2,10,6) else (if i < 385 then
  (2,14,8) else (2,6,12)))) else (if i < 388 then
  (if i < 387 then
  (0,13,12) else (2,16,16)) else (if i < 389 then
  (2,12,8) else (if i < 390 then
  (2,3,2) else (0,12,16)))))) else (if i < 401 then
  (if i < 396 then
  (if i < 393 then
  (if i < 392 then
  (0,1,18) else (2,18,10)) else (if i < 394 then
  (1,3,4) else (if i < 395 then
  (0,2,4) else (0,14,20)))) else (if i < 398 then
  (if i < 397 then
  (1,20,3) else (1,4,2)) else (if i < 399 then
  (2,6,16) else (if i < 400 then
  (0,1,2) else (2,10,16))))) else (if i < 406 then
  (if i < 403 then
  (if i < 402 then
  (1,3,6) else (1,12,6)) else (if i < 404 then
  (0,16,3) else (if i < 405 then
  (0,1,12) else (1,1,18)))) else (if i < 409 then
  (if i < 407 then
  (0,18,3) else (if i < 408 then
  (2,6,7) else (1,8,1))) else (if i < 410 then
  (2,13,12) else (if i < 411 then
  (0,16,19) else (0,12,12)))))))) else (if i < 453 then
  (if i < 432 then
  (if i < 422 then
  (if i < 417 then
  (if i < 414 then
  (if i < 413 then
  (0,6,19) else (0,9,12)) else (if i < 415 then
  (0,16,12) else (if i < 416 then
  (2,8,9) else (0,14,8)))) else (if i < 419 then
  (if i < 418 then
  (1,14,11) else (2,17,16)) else (if i < 420 then
  (0,11,14) else (if i < 421 then
  (2,1,18) else (2,10,11))))) else (if i < 427 then
  (if i < 424 then
  (if i < 423 then
  (2,14,6) else (0,16,15)) else (if i < 425 then
  (1,16,15) else (if i < 426 then
  (2,8,10) else (0,3,6)))) else (if i < 429 then
  (if i < 428 then
  (1,11,10) else (1,20,10)) else (if i < 430 then
  (2,16,1) else (if i < 431 then
  (1,3,20) else (2,10,18)))))) else (if i < 442 then
  (if i < 437 then
  (if i < 434 then
  (if i < 433 then
  (2,14,10) else (0,3,8)) else (if i < 435 then
  (1,17,10) else (if i < 436 then
  (2,17,6) else (2,20,8)))) else (if i < 439 then
  (if i < 438 then
  (1,20,1) else (1,9,18)) else (if i < 440 then
  (2,9,14) else (if i < 441 then
  (1,12,4) else (2,11,12))))) else (if i < 447 then
  (if i < 444 then
  (if i < 443 then
  (0,12,20) else (2,20,16)) else (if i < 445 then
  (1,13,10) else (if i < 446 then
  (2,13,20) else (2,14,11)))) else (if i < 450 then
  (if i < 448 then
  (0,20,7) else (if i < 449 then
  (1,16,7) else (0,20,6))) else (if i < 451 then
  (1,12,1) else (if i < 452 then
  (0,1,16) else (0,15,10))))))) else (if i < 474 then
  (if i < 463 then
  (if i < 458 then
  (if i < 455 then
  (if i < 454 then
  (2,6,18) else (2,8,15)) else (if i < 456 then
  (0,9,8) else (if i < 457 then
  (1,12,14) else (0,6,8)))) else (if i < 460 then
  (if i < 459 then
  (1,16,1) else (0,15,20)) else (if i < 461 then
  (2,16,10) else (if i < 462 then
  (1,20,12) else (2,7,12))))) else (if i < 468 then
  (if i < 465 then
  (if i < 464 then
  (2,12,18) else (0,11,12)) else (if i < 466 then
  (0,12,3) else (if i < 467 then
  (2,8,5) else (0,13,20)))) else (if i < 471 then
  (if i < 469 then
  (1,1,10) else (if i < 470 then
  (2,8,13) else (2,11,10))) else (if i < 472 then
  (0,16,1) else (if i < 473 then
  (1,13,8) else (0,10,11)))))) else (if i < 484 then
  (if i < 479 then
  (if i < 476 then
  (if i < 475 then
  (1,8,11) else (0,3,12)) else (if i < 477 then
  (0,3,18) else (if i < 478 then
  (2,18,1) else (0,12,17)))) else (if i < 481 then
  (if i < 480 then
  (1,6,17) else (2,19,18)) else (if i < 482 then
  (0,8,15) else (if i < 483 then
  (1,1,15) else (0,14,6))))) else (if i < 489 then
  (if i < 486 then
  (if i < 485 then
  (1,7,10) else (2,7,16)) else (if i < 487 then
  (1,0,16) else (if i < 488 then
  (2,0,8) else (1,13,3)))) else (if i < 492 then
  (if i < 490 then
  (2,4,1) else (if i < 491 then
  (1,7,20) else (2,7,14))) else (if i < 493 then
  (1,3,10) else (if i < 494 then
  (1,12,9) else (1,18,15))))))))) else (if i < 578 then
  (if i < 536 then
  (if i < 515 then
  (if i < 505 then
  (if i < 500 then
  (if i < 497 then
  (if i < 496 then
  (2,12,20) else (0,14,11)) else (if i < 498 then
  (1,10,7) else (if i < 499 then
  (2,20,14) else (0,16,5)))) else (if i < 502 then
  (if i < 501 then
  (1,10,5) else (1,13,12)) else (if i < 503 then
  (1,15,18) else (if i < 504 then
  (2,15,8) else (2,16,12))))) else (if i < 510 then
  (if i < 507 then
  (if i < 506 then
  (2,0,10) else (2,20,17)) else (if i < 508 then
  (0,7,10) else (if i < 509 then
  (1,5,3) else (2,12,1)))) else (if i < 512 then
  (if i < 511 then
  (0,10,1) else (1,17,6)) else (if i < 513 then
  (2,17,20) else (if i < 514 then
  (1,2,18) else (2,2,6)))))) else (if i < 525 then
  (if i < 520 then
  (if i < 517 then
  (if i < 516 then
  (2,18,15) else (0,14,1)) else (if i < 518 then
  (0,12,1) else (if i < 519 then
  (0,18,15) else (1,9,8)))) else (if i < 522 then
  (if i < 521 then
  (0,13,6) else (0,3,16)) else (if i < 523 then
  (2,1,13) else (if i < 524 then
  (2,14,3) else (1,11,12))))) else (if i < 530 then
  (if i < 527 then
  (if i < 526 then
  (1,2,12) else (0,8,11)) else (if i < 528 then
  (0,20,1) else (if i < 529 then
  (1,18,19) else (0,14,9)))) else (if i < 533 then
  (if i < 531 then
  (1,3,9) else (if i < 532 then
  (1,18,12) else (1,5,8))) else (if i < 534 then
  (2,5,14) else (if i < 535 then
  (1,16,13) else (0,10,4))))))) else (if i < 557 then
  (if i < 546 then
  (if i < 541 then
  (if i < 538 then
  (if i < 537 then
  (2,20,3) else (2,1,12)) else (if i < 539 then
  (1,6,19) else (if i < 540 then
  (2,3,12) else (2,7,6)))) else (if i < 543 then
  (if i < 542 then
  (0,8,1) else (1,10,1)) else (if i < 544 then
  (2,4,15) else (if i < 545 then
  (1,4,14) else (0,0,14))))) else (if i < 551 then
  (if i < 548 then
  (if i < 547 then
  (1,18,1) else (2,8,0)) else (if i < 549 then
  (1,12,8) else (if i < 550 then
  (1,6,0) else (0,7,12)))) else (if i < 554 then
  (if i < 552 then
  (0,6,15) else (if i < 553 then
  (1,14,15) else (2,1,9))) else (if i < 555 then
  (0,18,11) else (if i < 556 then
  (1,10,11) else (0,6,3)))))) else (if i < 567 then
  (if i < 562 then
  (if i < 559 then
  (if i < 558 then
  (2,17,4) else (0,8,3)) else (if i < 560 then
  (1,10,4) else (if i < 561 then
  (2,12,3) else (1,17,8)))) else (if i < 564 then
  (if i < 563 then
  (2,17,1) else (2,18,12)) else (if i < 565 then
  (1,0,18) else (if i < 566 then
  (2,9,8) else (0,5,20))))) else (if i < 572 then
  (if i < 569 then
  (if i < 568 then
  (1,6,3) else (1,10,16)) else (if i < 570 then
  (2,4,7) else (if i < 571 then
  (1,4,6) else (0,9,6)))) else (if i < 575 then
  (if i < 573 then
  (0,10,20) else (if i < 574 then
  (2,3,9) else (2,4,11))) else (if i < 576 then
  (1,4,10) else (if i < 577 then
  (2,17,18) else (1,15,3)))))))) else (if i < 619 then
  (if i < 598 then
  (if i < 588 then
  (if i < 583 then
  (if i < 580 then
  (if i < 579 then
  (1,20,14) else (0,18,9)) else (if i < 581 then
  (1,1,9) else (if i < 582 then
  (0,19,14) else (2,4,13)))) else (if i < 585 then
  (if i < 584 then
  (1,4,12) else (1,9,20)) else (if i < 586 then
  (2,9,3) else (if i < 587 then
  (1,15,6) else (2,15,1))))) else (if i < 593 then
  (if i < 590 then
  (if i < 589 then
  (0,3,9) else (1,16,9)) else (if i < 591 then
  (0,18,7) else (if i < 592 then
  (1,0,20) else (2,0,12)))) else (if i < 595 then
  (if i < 594 then
  (0,3,14) else (2,2,16)) else (if i < 596 then
  (1,19,10) else (if i < 597 then
  (2,19,1) else (0,7,20)))))) else (if i < 608 then
  (if i < 603 then
  (if i < 600 then
  (if i < 599 then
  (2,8,3) else (2,3,7)) else (if i < 601 then
  (0,0,6) else (if i < 602 then
  (2,4,6) else (2,16,0)))) else (if i < 605 then
  (if i < 604 then
  (1,16,10) else (1,11,18)) else (if i < 606 then
  (2,11,1) else (if i < 607 then
  (0,3,11) else (1,18,11))))) else (if i < 613 then
  (if i < 610 then
  (if i < 609 then
  (1,8,18) else (2,5,1)) else (if i < 611 then
  (1,14,20) else (if i < 612 then
  (0,9,18) else (0,6,0)))) else (if i < 616 then
  (if i < 614 then
  (2,11,6) else (if i < 615 then
  (2,5,4) else (0,4,20))) else (if i < 617 then
  (1,15,10) else (if i < 618 then
  (2,15,3) else (2,15,4))))))) else (if i < 640 then
  (if i < 629 then
  (if i < 624 then
  (if i < 621 then
  (if i < 620 then
  (0,4,14) else (1,10,20)) else (if i < 622 then
  (0,20,13) else (if i < 623 then
  (0,4,16) else (2,6,3)))) else (if i < 626 then
  (if i < 625 then
  (1,11,1) else (1,12,0)) else (if i < 627 then
  (0,17,10) else (if i < 628 then
  (1,8,3) else (2,1,17))))) else (if i < 634 then
  (if i < 631 then
  (if i < 630 then
  (0,20,0) else (1,10,0)) else (if i < 632 then
  (0,20,2) else (if i < 633 then
  (1,8,2) else (1,12,19)))) else (if i < 637 then
  (if i < 635 then
  (2,10,5) else (if i < 636 then
  (1,0,6) else (2,0,14))) else (if i < 638 then
  (1,11,3) else (if i < 639 then
  (2,10,1) else (0,2,6)))))) else (if i < 650 then
  (if i < 645 then
  (if i < 642 then
  (if i < 641 then
  (1,18,8) else (2,12,2)) else (if i < 643 then
  (2,12,15) else (if i < 644 then
  (2,10,3) else (1,6,1)))) else (if i < 647 then
  (if i < 646 then
  (1,19,8) else (0,17,16)) else (if i < 648 then
  (2,4,9) else (if i < 649 then
  (1,4,8) else (0,1,5))))) else (if i < 655 then
  (if i < 652 then
  (if i < 651 then
  (1,16,5) else (0,5,3)) else (if i < 653 then
  (1,6,16) else (if i < 654 then
  (0,0,10) else (2,18,8)))) else (if i < 658 then
  (if i < 656 then
  (2,20,0) else (if i < 657 then
  (1,12,18) else (0,7,1))) else (if i < 659 then
  (2,13,10) else (if i < 660 then
  (2,14,7) else (2,20,1))))))))))) else (if i < 992 then
  (if i < 826 then
  (if i < 743 then
  (if i < 702 then
  (if i < 681 then
  (if i < 671 then
  (if i < 666 then
  (if i < 663 then
  (if i < 662 then
  (1,9,16) else (2,9,1)) else (if i < 664 then
  (1,11,6) else (if i < 665 then
  (2,11,3) else (0,8,0)))) else (if i < 668 then
  (if i < 667 then
  (1,14,0) else (0,16,0)) else (if i < 669 then
  (0,13,10) else (if i < 670 then
  (0,17,3) else (2,3,13))))) else (if i < 676 then
  (if i < 673 then
  (if i < 672 then
  (0,14,2) else (1,18,2)) else (if i < 674 then
  (2,14,1) else (if i < 675 then
  (2,13,3) else (0,7,4)))) else (if i < 678 then
  (if i < 677 then
  (0,8,5) else (0,4,11)) else (if i < 679 then
  (2,14,4) else (if i < 680 then
  (0,17,1) else (0,1,20)))))) else (if i < 691 then
  (if i < 686 then
  (if i < 683 then
  (if i < 682 then
  (2,8,17) else (0,6,2)) else (if i < 684 then
  (1,10,2) else (if i < 685 then
  (1,1,20) else (2,11,4)))) else (if i < 688 then
  (if i < 687 then
  (0,4,10) else (0,12,19)) else (if i < 689 then
  (1,7,16) else (if i < 690 then
  (0,20,16) else (0,8,2))))) else (if i < 696 then
  (if i < 693 then
  (if i < 692 then
  (1,12,2) else (1,4,11)) else (if i < 694 then
  (2,4,14) else (if i < 695 then
  (0,4,15) else (0,1,14)))) else (if i < 699 then
  (if i < 697 then
  (0,10,19) else (if i < 698 then
  (0,9,4) else (2,8,1))) else (if i < 700 then
  (2,5,18) else (if i < 701 then
  (0,1,7) else (1,18,7))))))) else (if i < 722 then
  (if i < 712 then
  (if i < 707 then
  (if i < 704 then
  (if i < 703 then
  (1,15,4) else (0,14,4)) else (if i < 705 then
  (0,13,4) else (if i < 706 then
  (1,16,4) else (1,17,20)))) else (if i < 709 then
  (if i < 708 then
  (1,7,18) else (2,7,3)) else (if i < 710 then
  (0,15,3) else (if i < 711 then
  (0,12,8) else (2,20,15))))) else (if i < 717 then
  (if i < 714 then
  (if i < 713 then
  (1,17,4) else (0,12,7)) else (if i < 715 then
  (1,3,7) else (if i < 716 then
  (0,20,17) else (1,19,3)))) else (if i < 719 then
  (if i < 718 then
  (2,19,16) else (0,19,3)) else (if i < 720 then
  (2,4,18) else (if i < 721 then
  (0,19,18) else (1,17,12)))))) else (if i < 732 then
  (if i < 727 then
  (if i < 724 then
  (if i < 723 then
  (2,17,3) else (0,1,17)) else (if i < 725 then
  (1,12,17) else (if i < 726 then
  (1,5,12) else (0,13,1)))) else (if i < 729 then
  (if i < 728 then
  (0,5,1) else (2,20,13)) else (if i < 730 then
  (2,12,5) else (if i < 731 then
  (1,12,7) else (1,20,11))))) else (if i < 737 then
  (if i < 734 then
  (if i < 733 then
  (0,12,9) else (1,13,4)) else (if i < 735 then
  (0,12,4) else (if i < 736 then
  (1,4,19) else (0,16,13)))) else (if i < 740 then
  (if i < 738 then
  (0,10,2) else (if i < 739 then
  (1,14,2) else (1,5,1))) else (if i < 741 then
  (2,5,16) else (if i < 742 then
  (0,9,1) else (0,18,10)))))))) else (if i < 784 then
  (if i < 763 then
  (if i < 753 then
  (if i < 748 then
  (if i < 745 then
  (if i < 744 then
  (2,16,9) else (0,10,0)) else (if i < 746 then
  (1,16,0) else (if i < 747 then
  (0,18,2) else (0,16,4)))) else (if i < 750 then
  (if i < 749 then
  (2,12,19) else (1,5,16)) else (if i < 751 then
  (2,5,3) else (if i < 752 then
  (0,4,9) else (2,12,4))))) else (if i < 758 then
  (if i < 755 then
  (if i < 754 then
  (0,4,7) else (2,10,4)) else (if i < 756 then
  (1,4,20) else (if i < 757 then
  (2,20,7) else (0,16,2)))) else (if i < 760 then
  (if i < 759 then
  (1,20,2) else (2,18,4)) else (if i < 761 then
  (1,3,16) else (if i < 762 then
  (2,13,4) else (0,4,12)))))) else (if i < 773 then
  (if i < 768 then
  (if i < 765 then
  (if i < 764 then
  (0,10,7) else (0,3,7)) else (if i < 766 then
  (1,14,7) else (if i < 767 then
  (1,3,8) else (2,19,6)))) else (if i < 770 then
  (if i < 769 then
  (2,17,12) else (0,8,4)) else (if i < 771 then
  (0,11,4) else (if i < 772 then
  (1,14,4) else (2,3,20))))) else (if i < 778 then
  (if i < 775 then
  (if i < 774 then
  (2,15,12) else (0,14,10)) else (if i < 776 then
  (2,9,4) else (if i < 777 then
  (0,4,8) else (0,2,12)))) else (if i < 781 then
  (if i < 779 then
  (0,0,16) else (if i < 780 then
  (2,18,2) else (2,10,0))) else (if i < 782 then
  (1,6,2) else (if i < 783 then
  (1,4,15) else (1,3,14))))))) else (if i < 805 then
  (if i < 794 then
  (if i < 789 then
  (if i < 786 then
  (if i < 785 then
  (0,5,4) else (1,8,4)) else (if i < 787 then
  (0,3,13) else (if i < 788 then
  (1,12,13) else (0,14,0)))) else (if i < 791 then
  (if i < 790 then
  (1,20,0) else (0,4,19)) else (if i < 792 then
  (2,6,4) else (if i < 793 then
  (1,11,4) else (1,15,1))))) else (if i < 799 then
  (if i < 796 then
  (if i < 795 then
  (2,15,10) else (2,6,15)) else (if i < 797 then
  (0,4,13) else (if i < 798 then
  (2,16,4) else (0,3,5)))) else (if i < 802 then
  (if i < 800 then
  (1,12,5) else (if i < 801 then
  (2,3,10) else (1,9,1))) else (if i < 803 then
  (2,9,20) else (if i < 804 then
  (1,17,1) else (2,3,6)))))) else (if i < 815 then
  (if i < 810 then
  (if i < 807 then
  (if i < 806 then
  (1,19,1) else (2,19,14)) else (if i < 808 then
  (1,1,19) else (if i < 809 then
  (2,3,8) else (0,15,4)))) else (if i < 812 then
  (if i < 811 then
  (1,19,4) else (0,18,4)) else (if i < 813 then
  (0,12,2) else (if i < 814 then
  (1,16,2) else (0,12,0))))) else (if i < 820 then
  (if i < 817 then
  (if i < 816 then
  (2,12,17) else (0,19,1)) else (if i < 818 then
  (0,8,13) else (if i < 819 then
  (2,10,19) else (2,3,16)))) else (if i < 823 then
  (if i < 821 then
  (0,17,8) else (if i < 822 then
  (1,13,1) else (2,13,8))) else (if i < 824 then
  (1,20,13) else (if i < 825 then
  (0,10,6) else (0,20,12))))))))) else (if i < 909 then
  (if i < 867 then
  (if i < 846 then
  (if i < 836 then
  (if i < 831 then
  (if i < 828 then
  (if i < 827 then
  (0,0,20) else (0,2,14)) else (if i < 829 then
  (2,14,0) else (if i < 830 then
  (1,1,12) else (0,3,17)))) else (if i < 833 then
  (if i < 832 then
  (1,8,17) else (0,11,1)) else (if i < 834 then
  (0,11,20) else (if i < 835 then
  (2,18,11) else (2,1,20))))) else (if i < 841 then
  (if i < 838 then
  (if i < 837 then
  (0,17,4) else (1,20,4)) else (if i < 839 then
  (1,3,18) else (if i < 840 then
  (0,2,18) else (0,6,14)))) else (if i < 843 then
  (if i < 842 then
  (2,8,2) else (1,19,14)) else (if i < 844 then
  (2,19,3) else (if i < 845 then
  (1,18,4) else (0,12,6)))))) else (if i < 856 then
  (if i < 851 then
  (if i < 848 then
  (if i < 847 then
  (0,2,10) else (1,4,16)) else (if i < 849 then
  (2,16,2) else (if i < 850 then
  (0,1,15) else (1,10,15)))) else (if i < 853 then
  (if i < 852 then
  (1,18,0) else (0,3,15)) else (if i < 854 then
  (1,6,15) else (if i < 855 then
  (0,2,20) else (2,9,6))))) else (if i < 861 then
  (if i < 858 then
  (if i < 857 then
  (2,10,2) else (2,1,14)) else (if i < 859 then
  (1,7,4) else (if i < 860 then
  (0,6,4) else (2,11,8)))) else (if i < 864 then
  (if i < 862 then
  (0,8,20) else (if i < 863 then
  (0,0,8) else (1,3,12))) else (if i < 865 then
  (2,18,0) else (if i < 866 then
  (2,20,2) else (1,4,5))))))) else (if i < 888 then
  (if i < 877 then
  (if i < 872 then
  (if i < 869 then
  (if i < 868 then
  (2,4,8) else (2,1,16)) else (if i < 870 then
  (0,0,18) else (if i < 871 then
  (2,1,10) else (2,12,0)))) else (if i < 874 then
  (if i < 873 then
  (1,16,18) else (1,9,3)) else (if i < 875 then
  (1,2,16) else (if i < 876 then
  (2,2,20) else (2,17,10))))) else (if i < 882 then
  (if i < 879 then
  (if i < 878 then
  (1,1,8) else (0,3,19)) else (if i < 880 then
  (1,10,19) else (if i < 881 then
  (0,2,16) else (1,1,14)))) else (if i < 885 then
  (if i < 883 then
  (2,6,2) else (if i < 884 then
  (1,2,8) else (2,2,12))) else (if i < 886 then
  (1,9,4) else (if i < 887 then
  (0,1,9) else (1,20,9)))))) else (if i < 898 then
  (if i < 893 then
  (if i < 890 then
  (if i < 889 then
  (1,1,16) else (2,4,5)) else (if i < 891 then
  (0,1,19) else (if i < 892 then
  (1,14,19) else (2,20,10)))) else (if i < 895 then
  (if i < 894 then
  (2,6,10) else (0,16,8)) else (if i < 896 then
  (2,6,17) else (if i < 897 then
  (1,13,20) else (2,13,1))))) else (if i < 903 then
  (if i < 900 then
  (if i < 899 then
  (1,10,12) else (0,18,14)) else (if i < 901 then
  (1,0,10) else (if i < 902 then
  (2,0,18) else (1,7,14)))) else (if i < 906 then
  (if i < 904 then
  (2,7,1) else (if i < 905 then
  (1,20,6) else (2,3,18))) else (if i < 907 then
  (0,1,13) else (if i < 908 then
  (1,8,13) else (0,10,16)))))))) else (if i < 950 then
  (if i < 929 then
  (if i < 919 then
  (if i < 914 then
  (if i < 911 then
  (if i < 910 then
  (2,20,12) else (2,4,17)) else (if i < 912 then
  (0,6,16) else (if i < 913 then
  (0,15,1) else (0,4,1)))) else (if i < 916 then
  (if i < 915 then
  (0,8,10) else (1,20,16)) else (if i < 917 then
  (0,14,14) else (if i < 918 then
  (1,4,17) else (2,4,20))))) else (if i < 924 then
  (if i < 921 then
  (if i < 920 then
  (1,14,3) else (2,6,1)) else (if i < 922 then
  (1,7,6) else (if i < 923 then
  (2,4,19) else (1,4,18)))) else (if i < 926 then
  (if i < 925 then
  (2,8,19) else (0,8,14)) else (if i < 927 then
  (1,4,9) else (if i < 928 then
  (2,4,12) else (0,3,2)))))) else (if i < 939 then
  (if i < 934 then
  (if i < 931 then
  (if i < 930 then
  (0,18,8) else (2,2,4)) else (if i < 932 then
  (1,2,1) else (if i < 933 then
  (0,4,6) else (2,18,20)))) else (if i < 936 then
  (if i < 935 then
  (1,4,13) else (2,4,16)) else (if i < 937 then
  (0,20,14) else (if i < 938 then
  (1,19,16) else (1,14,16))))) else (if i < 944 then
  (if i < 941 then
  (if i < 940 then
  (0,11,8) else (1,10,10)) else (if i < 942 then
  (2,3,11) else (if i < 943 then
  (1,1,2) else (2,1,3)))) else (if i < 947 then
  (if i < 945 then
  (0,9,16) else (if i < 946 then
  (0,19,16) else (2,16,8))) else (if i < 948 then
  (2,3,19) else (if i < 949 then
  (1,13,14) else (2,13,14))))))) else (if i < 971 then
  (if i < 960 then
  (if i < 955 then
  (if i < 952 then
  (if i < 951 then
  (1,2,10) else (2,2,14)) else (if i < 953 then
  (1,18,5) else (if i < 954 then
  (2,18,18) else (2,1,11)))) else (if i < 957 then
  (if i < 956 then
  (1,4,7) else (2,4,10)) else (if i < 958 then
  (2,1,6) else (if i < 959 then
  (0,20,15) else (1,3,15))))) else (if i < 965 then
  (if i < 962 then
  (if i < 961 then
  (1,18,20) else (1,18,13)) else (if i < 963 then
  (0,10,13) else (if i < 964 then
  (1,6,13) else (1,6,11)))) else (if i < 968 then
  (if i < 966 then
  (0,17,14) else (if i < 967 then
  (0,9,10) else (2,3,17))) else (if i < 969 then
  (2,10,9) else (if i < 970 then
  (0,6,17) else (1,3,17)))))) else (if i < 981 then
  (if i < 976 then
  (if i < 973 then
  (if i < 972 then
  (0,10,5) else (1,3,5)) else (if i < 974 then
  (1,10,6) else (if i < 975 then
  (0,15,12) else (2,6,19)))) else (if i < 978 then
  (if i < 977 then
  (0,8,19) else (1,3,19)) else (if i < 979 then
  (1,8,5) else (if i < 980 then
  (1,8,16) else (1,0,14))))) else (if i < 986 then
  (if i < 983 then
  (if i < 982 then
  (2,0,6) else (1,19,6)) else (if i < 984 then
  (2,19,12) else (if i < 985 then
  (0,18,12) else (1,16,3)))) else (if i < 989 then
  (if i < 987 then
  (1,0,12) else (if i < 988 then
  (2,0,20) else (2,5,20))) else (if i < 990 then
  (2,8,4) else (if i < 991 then
  (0,19,12) else (2,20,6)))))))))) else (if i < 1157 then
  (if i < 1074 then
  (if i < 1033 then
  (if i < 1012 then
  (if i < 1002 then
  (if i < 997 then
  (if i < 994 then
  (if i < 993 then
  (1,6,12) else (1,18,17)) else (if i < 995 then
  (1,2,6) else (if i < 996 then
  (2,2,10) else (0,20,5)))) else (if i < 999 then
  (if i < 998 then
  (0,20,11) else (1,18,3)) else (if i < 1000 then
  (0,16,11) else (if i < 1001 then
  (1,3,11) else (0,20,3))))) else (if i < 1007 then
  (if i < 1004 then
  (if i < 1003 then
  (0,5,18) else (0,7,18)) else (if i < 1005 then
  (2,3,5) else (if i < 1006 then
  (2,16,7) else (0,14,3)))) else (if i < 1009 then
  (if i < 1008 then
  (1,20,15) else (2,1,19)) else (if i < 1010 then
  (1,18,14) else (if i < 1011 then
  (0,14,5) else (1,1,5)))))) else (if i < 1022 then
  (if i < 1017 then
  (if i < 1014 then
  (if i < 1013 then
  (2,8,18) else (2,2,18)) else (if i < 1015 then
  (1,1,11) else (if i < 1016 then
  (2,5,8) else (1,12,3)))) else (if i < 1019 then
  (if i < 1018 then
  (0,10,17) else (1,1,17)) else (if i < 1020 then
  (0,18,13) else (if i < 1021 then
  (0,17,12) else (0,5,14))))) else (if i < 1027 then
  (if i < 1024 then
  (if i < 1023 then
  (2,10,17) else (2,1,5)) else (if i < 1025 then
  (0,16,7) else (if i < 1026 then
  (1,1,7) else (2,0,4)))) else (if i < 1030 then
  (if i < 1028 then
  (1,0,2) else (if i < 1029 then
  (1,2,20) else (2,2,8))) else (if i < 1031 then
  (2,20,9) else (if i < 1032 then
  (0,7,16) else (0,15,8))))))) else (if i < 1053 then
  (if i < 1043 then
  (if i < 1038 then
  (if i < 1035 then
  (if i < 1034 then
  (2,1,7) else (2,1,15)) else (if i < 1036 then
  (1,17,14) else (if i < 1037 then
  (2,6,0) else (0,18,1)))) else (if i < 1040 then
  (if i < 1039 then
  (0,6,12) else (1,13,16)) else (if i < 1041 then
  (2,13,6) else (if i < 1042 then
  (0,11,6) else (1,1,3))))) else (if i < 1048 then
  (if i < 1045 then
  (if i < 1044 then
  (2,20,11) else (2,3,15)) else (if i < 1046 then
  (2,8,16) else (if i < 1047 then
  (1,6,4) else (0,12,5)))) else (if i < 1050 then
  (if i < 1049 then
  (1,20,5) else (1,0,8)) else (if i < 1051 then
  (2,0,16) else (if i < 1052 then
  (2,16,6) else (2,8,11)))))) else (if i < 1063 then
  (if i < 1058 then
  (if i < 1055 then
  (if i < 1054 then
  (0,20,8) else (0,9,3)) else (if i < 1056 then
  (2,1,1) else (if i < 1057 then
  (2,11,18) else (0,18,0)))) else (if i < 1060 then
  (if i < 1059 then
  (1,20,7) else (0,20,4)) else (if i < 1061 then
  (1,5,10) else (if i < 1062 then
  (1,11,14) else (2,11,20))))) else (if i < 1068 then
  (if i < 1065 then
  (if i < 1064 then
  (1,14,8) else (0,13,3)) else (if i < 1066 then
  (0,8,12) else (if i < 1067 then
  (0,5,16) else (1,3,0)))) else (if i < 1071 then
  (if i < 1069 then
  (2,14,5) else (if i < 1070 then
  (0,18,6) else (2,8,12))) else (if i < 1072 then
  (0,15,6) else (if i < 1073 then
  (1,17,3) else (2,10,15)))))))) else (if i < 1115 then
  (if i < 1094 then
  (if i < 1084 then
  (if i < 1079 then
  (if i < 1076 then
  (if i < 1075 then
  (2,8,14) else (0,10,15)) else (if i < 1077 then
  (1,18,10) else (if i < 1078 then
  (0,4,0) else (0,8,17)))) else (if i < 1081 then
  (if i < 1080 then
  (1,16,17) else (2,6,14)) else (if i < 1082 then
  (1,2,14) else (if i < 1083 then
  (2,7,18) else (0,16,6))))) else (if i < 1089 then
  (if i < 1086 then
  (if i < 1085 then
  (2,14,20) else (2,6,8)) else (if i < 1087 then
  (0,14,16) else (if i < 1088 then
  (1,16,12) else (2,17,8)))) else (if i < 1091 then
  (if i < 1090 then
  (1,3,13) else (2,18,6)) else (if i < 1092 then
  (2,19,10) else (if i < 1093 then
  (1,7,3) else (2,10,14)))))) else (if i < 1104 then
  (if i < 1099 then
  (if i < 1096 then
  (if i < 1095 then
  (0,9,20) else (0,7,3)) else (if i < 1097 then
  (2,18,9) else (if i < 1098 then
  (0,11,3) else (0,6,13)))) else (if i < 1101 then
  (if i < 1100 then
  (1,1,13) else (1,20,8)) else (if i < 1102 then
  (1,6,6) else (if i < 1103 then
  (0,2,8) else (1,14,6))))) else (if i < 1109 then
  (if i < 1106 then
  (if i < 1105 then
  (2,8,8) else (0,10,12)) else (if i < 1107 then
  (1,9,12) else (if i < 1108 then
  (2,9,18) else (2,4,3)))) else (if i < 1112 then
  (if i < 1110 then
  (1,0,0) else (if i < 1111 then
  (2,2,0) else (0,0,2))) else (if i < 1113 then
  (1,2,2) else (if i < 1114 then
  (1,4,4) else (0,3,4))))))) else (if i < 1136 then
  (if i < 1125 then
  (if i < 1120 then
  (if i < 1117 then
  (if i < 1116 then
  (2,0,3) else (0,3,0)) else (if i < 1118 then
  (2,12,12) else (if i < 1119 then
  (1,14,18) else (0,7,14)))) else (if i < 1122 then
  (if i < 1121 then
  (0,2,0) else (0,5,6)) else (if i < 1123 then
  (1,6,8) else (if i < 1124 then
  (2,6,5) else (1,10,18))))) else (if i < 1130 then
  (if i < 1127 then
  (if i < 1126 then
  (0,1,11) else (1,16,16)) else (if i < 1128 then
  (2,16,18) else (if i < 1129 then
  (0,8,7) else (1,8,7)))) else (if i < 1133 then
  (if i < 1131 then
  (1,14,10) else (if i < 1132 then
  (1,6,9) else (2,14,18))) else (if i < 1134 then
  (1,1,0) else (if i < 1135 then
  (2,1,2) else (1,16,8)))))) else (if i < 1146 then
  (if i < 1141 then
  (if i < 1138 then
  (if i < 1137 then
  (1,15,8) else (2,15,20)) else (if i < 1139 then
  (0,10,14) else (if i < 1140 then
  (1,11,16) else (2,11,14)))) else (if i < 1143 then
  (if i < 1142 then
  (1,6,14) else (0,12,15)) else (if i < 1144 then
  (1,8,15) else (if i < 1145 then
  (0,18,20) else (1,15,12))))) else (if i < 1151 then
  (if i < 1148 then
  (if i < 1147 then
  (2,15,6) else (0,12,11)) else (if i < 1149 then
  (1,12,11) else (if i < 1150 then
  (1,13,6) else (2,13,18)))) else (if i < 1154 then
  (if i < 1152 then
  (0,16,20) else (if i < 1153 then
  (1,7,12) else (2,7,10))) else (if i < 1155 then
  (1,19,12) else (if i < 1156 then
  (2,19,8) else (2,1,4))))))))) else (if i < 1240 then
  (if i < 1198 then
  (if i < 1177 then
  (if i < 1167 then
  (if i < 1162 then
  (if i < 1159 then
  (if i < 1158 then
  (1,6,7) else (2,14,14)) else (if i < 1160 then
  (0,6,11) else (if i < 1161 then
  (1,16,11) else (0,15,16)))) else (if i < 1164 then
  (if i < 1163 then
  (0,5,10) else (2,16,15)) else (if i < 1165 then
  (2,18,5) else (if i < 1166 then
  (0,16,9) else (1,8,9))))) else (if i < 1172 then
  (if i < 1169 then
  (if i < 1168 then
  (2,20,5) else (0,14,17)) else (if i < 1170 then
  (1,10,17) else (if i < 1171 then
  (0,14,19) else (1,8,19)))) else (if i < 1174 then
  (if i < 1173 then
  (1,1,4) else (0,4,4)) else (if i < 1175 then
  (0,15,18) else (if i < 1176 then
  (2,7,4) else (2,14,15)))))) else (if i < 1187 then
  (if i < 1182 then
  (if i < 1179 then
  (if i < 1178 then
  (0,6,9) else (1,18,9)) else (if i < 1180 then
  (2,10,12) else (if i < 1181 then
  (1,3,1) else (1,9,6)))) else (if i < 1184 then
  (if i < 1183 then
  (2,9,16) else (0,17,6)) else (if i < 1185 then
  (2,3,1) else (if i < 1186 then
  (2,14,17) else (0,8,9))))) else (if i < 1192 then
  (if i < 1189 then
  (if i < 1188 then
  (0,18,19) else (1,16,19)) else (if i < 1190 then
  (0,20,9) else (if i < 1191 then
  (1,14,9) else (0,14,13)))) else (if i < 1195 then
  (if i < 1193 then
  (1,14,13) else (if i < 1194 then
  (0,18,17) else (0,5,12))) else (if i < 1196 then
  (1,18,18) else (if i < 1197 then
  (2,16,5) else (0,14,7))))))) else (if i < 1219 then
  (if i < 1208 then
  (if i < 1203 then
  (if i < 1200 then
  (if i < 1199 then
  (0,13,18) else (2,6,13)) else (if i < 1201 then
  (2,10,13) else (if i < 1202 then
  (1,11,8) else (0,16,18)))) else (if i < 1205 then
  (if i < 1204 then
  (1,15,20) else (2,15,18)) else (if i < 1206 then
  (1,6,18) else (if i < 1207 then
  (1,5,14) else (2,5,10))))) else (if i < 1213 then
  (if i < 1210 then
  (if i < 1209 then
  (0,11,18) else (0,9,14)) else (if i < 1211 then
  (1,20,20) else (if i < 1212 then
  (2,6,9) else (1,19,18)))) else (if i < 1216 then
  (if i < 1214 then
  (0,18,5) else (if i < 1215 then
  (1,14,5) else (1,20,17))) else (if i < 1217 then
  (2,14,16) else (if i < 1218 then
  (0,10,10) else (0,19,8)))))) else (if i < 1229 then
  (if i < 1224 then
  (if i < 1221 then
  (if i < 1220 then
  (0,12,18) else (2,16,19)) else (if i < 1222 then
  (2,10,10) else (if i < 1223 then
  (1,5,18) else (1,12,16)))) else (if i < 1226 then
  (if i < 1225 then
  (2,19,4) else (2,14,9)) else (if i < 1227 then
  (0,0,1) else (if i < 1228 then
  (0,4,17) else (2,12,14))))) else (if i < 1234 then
  (if i < 1231 then
  (if i < 1230 then
  (2,11,16) else (0,12,13)) else (if i < 1232 then
  (1,10,13) else (if i < 1233 then
  (0,4,5) else (0,17,18)))) else (if i < 1237 then
  (if i < 1235 then
  (0,19,10) else (if i < 1236 then
  (2,18,17) else (2,14,19))) else (if i < 1238 then
  (0,4,3) else (if i < 1239 then
  (0,13,8) else (0,12,14)))))))) else (if i < 1281 then
  (if i < 1260 then
  (if i < 1250 then
  (if i < 1245 then
  (if i < 1242 then
  (if i < 1241 then
  (0,6,6) else (1,1,1)) else (if i < 1243 then
  (2,1,0) else (if i < 1244 then
  (1,9,10) else (2,9,10)))) else (if i < 1247 then
  (if i < 1246 then
  (1,8,8) else (1,4,3)) else (if i < 1248 then
  (2,4,4) else (if i < 1249 then
  (0,10,9) else (1,10,9))))) else (if i < 1255 then
  (if i < 1252 then
  (if i < 1251 then
  (1,16,20) else (0,19,20)) else (if i < 1253 then
  (1,18,6) else (if i < 1254 then
  (2,20,19) else (0,20,20)))) else (if i < 1257 then
  (if i < 1256 then
  (1,2,3) else (0,8,8)) else (if i < 1258 then
  (1,0,1) else (if i < 1259 then
  (1,13,18) else (2,13,16)))))) else (if i < 1270 then
  (if i < 1265 then
  (if i < 1262 then
  (if i < 1261 then
  (1,5,6) else (2,5,6)) else (if i < 1263 then
  (2,2,3) else (if i < 1264 then
  (0,3,3) else (2,20,20)))) else (if i < 1267 then
  (if i < 1266 then
  (2,6,6) else (1,14,14)) else (if i < 1268 then
  (0,16,16) else (if i < 1269 then
  (0,7,8) else (1,11,20))))) else (if i < 1275 then
  (if i < 1272 then
  (if i < 1271 then
  (2,8,7) else (2,18,19)) else (if i < 1273 then
  (0,1,1) else (if i < 1274 then
  (0,16,17) else (1,14,17)))) else (if i < 1278 then
  (if i < 1276 then
  (0,2,1) else (if i < 1277 then
  (0,13,16) else (0,11,16))) else (if i < 1279 then
  (2,12,13) else (if i < 1280 then
  (1,7,8) else (2,7,8))))))) else (if i < 1302 then
  (if i < 1291 then
  (if i < 1286 then
  (if i < 1283 then
  (if i < 1282 then
  (0,4,2) else (0,14,15)) else (if i < 1284 then
  (1,12,15) else (if i < 1285 then
  (2,3,0) else (1,8,0)))) else (if i < 1288 then
  (if i < 1287 then
  (0,6,5) else (1,6,5)) else (if i < 1289 then
  (0,5,8) else (if i < 1290 then
  (1,9,14) else (2,9,12))))) else (if i < 1296 then
  (if i < 1293 then
  (if i < 1292 then
  (0,19,4) else (1,3,3)) else (if i < 1294 then
  (0,0,3) else (if i < 1295 then
  (2,16,11) else (1,19,20)))) else (if i < 1299 then
  (if i < 1297 then
  (2,19,20) else (if i < 1298 then
  (2,7,20) else (0,13,14))) else (if i < 1300 then
  (2,6,11) else (if i < 1301 then
  (2,14,13) else (0,6,7)))))) else (if i < 1312 then
  (if i < 1307 then
  (if i < 1304 then
  (if i < 1303 then
  (1,15,16) else (2,15,16)) else (if i < 1305 then
  (1,5,4) else (if i < 1306 then
  (2,14,2) else (0,20,19)))) else (if i < 1309 then
  (if i < 1308 then
  (1,20,19) else (1,7,1)) else (if i < 1310 then
  (0,17,20) else (if i < 1311 then
  (2,18,13) else (2,16,17))))) else (if i < 1317 then
  (if i < 1314 then
  (if i < 1313 then
  (2,5,12) else (0,0,12)) else (if i < 1315 then
  (0,19,6) else (if i < 1316 then
  (0,4,18) else (2,18,7)))) else (if i < 1320 then
  (if i < 1318 then
  (2,17,14) else (if i < 1319 then
  (2,20,4) else (2,12,7))) else (if i < 1321 then
  (0,1,3) else (if i < 1322 then
  (2,0,2) else (2,3,4))))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 661 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*21^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 21, Exact C ∧ support C = 661) ∧
    (∀ C : Box 21, Exact C → 661 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal21
