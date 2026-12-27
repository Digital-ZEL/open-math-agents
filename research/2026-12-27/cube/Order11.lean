import Density

/- Independently check every cell and every line in a finite witness.
The data tables are values, with no external call during proof checking. -/
namespace NumberCube.Optimal11

def entries (i : ℕ) : ℕ :=
  (if i < 665 then
  (if i < 332 then
  (if i < 166 then
  (if i < 83 then
  (if i < 41 then
  (if i < 20 then
  (if i < 10 then
  (if i < 5 then
  (if i < 2 then
  0 else (if i < 3 then
  0 else (if i < 4 then
  0 else 91))) else (if i < 7 then
  (if i < 6 then
  134 else 0) else 0)) else (if i < 15 then
  (if i < 12 then
  (if i < 11 then
  0 else 68) else 0) else 0)) else (if i < 30 then
  (if i < 25 then
  (if i < 22 then
  (if i < 21 then
  34 else 0) else 0) else (if i < 27 then
  (if i < 26 then
  36 else 0) else 0)) else (if i < 35 then
  (if i < 32 then
  0 else (if i < 33 then
  204 else 0)) else (if i < 38 then
  (if i < 36 then
  0 else (if i < 37 then
  0 else 103)) else 0)))) else (if i < 62 then
  (if i < 51 then
  (if i < 46 then
  0 else (if i < 48 then
  (if i < 47 then
  29 else 0) else (if i < 49 then
  0 else (if i < 50 then
  0 else 208)))) else 0) else (if i < 72 then
  (if i < 67 then
  (if i < 64 then
  0 else (if i < 65 then
  99 else (if i < 66 then
  53 else 283))) else 0) else (if i < 77 then
  0 else (if i < 80 then
  (if i < 78 then
  0 else (if i < 79 then
  50 else 260)) else 0))))) else (if i < 124 then
  (if i < 103 then
  (if i < 93 then
  0 else (if i < 98 then
  (if i < 95 then
  (if i < 94 then
  0 else 67) else (if i < 96 then
  0 else (if i < 97 then
  211 else 0))) else 0)) else (if i < 113 then
  (if i < 108 then
  (if i < 105 then
  0 else (if i < 106 then
  0 else (if i < 107 then
  71 else 0))) else 0) else (if i < 118 then
  (if i < 115 then
  0 else (if i < 116 then
  0 else (if i < 117 then
  0 else 97))) else (if i < 121 then
  0 else (if i < 122 then
  0 else (if i < 123 then
  52 else 0)))))) else (if i < 145 then
  (if i < 134 then
  (if i < 129 then
  (if i < 126 then
  0 else (if i < 127 then
  0 else (if i < 128 then
  212 else 0))) else 0) else (if i < 139 then
  0 else (if i < 142 then
  (if i < 140 then
  202 else 0) else 0))) else (if i < 155 then
  (if i < 150 then
  (if i < 147 then
  0 else (if i < 148 then
  181 else 0)) else (if i < 152 then
  (if i < 151 then
  17 else 0) else 0)) else (if i < 160 then
  (if i < 157 then
  (if i < 156 then
  0 else 218) else 0) else (if i < 163 then
  0 else (if i < 164 then
  0 else (if i < 165 then
  0 else 206)))))))) else (if i < 249 then
  (if i < 207 then
  (if i < 186 then
  (if i < 176 then
  (if i < 171 then
  (if i < 168 then
  0 else (if i < 169 then
  33 else 0)) else 0) else (if i < 181 then
  (if i < 178 then
  (if i < 177 then
  76 else 0) else 0) else 0)) else (if i < 196 then
  (if i < 191 then
  0 else (if i < 193 then
  (if i < 192 then
  74 else 0) else (if i < 194 then
  0 else (if i < 195 then
  0 else 258)))) else 0)) else (if i < 228 then
  (if i < 217 then
  (if i < 212 then
  (if i < 209 then
  (if i < 208 then
  81 else 250) else 0) else 0) else (if i < 222 then
  (if i < 219 then
  (if i < 218 then
  32 else 0) else (if i < 220 then
  0 else (if i < 221 then
  0 else 242))) else (if i < 225 then
  0 else (if i < 226 then
  45 else 0)))) else (if i < 238 then
  (if i < 233 then
  0 else (if i < 235 then
  (if i < 234 then
  62 else 0) else (if i < 236 then
  0 else (if i < 237 then
  183 else 0)))) else (if i < 243 then
  0 else (if i < 246 then
  0 else (if i < 247 then
  0 else (if i < 248 then
  0 else 56))))))) else (if i < 290 then
  (if i < 269 then
  (if i < 259 then
  (if i < 254 then
  (if i < 251 then
  0 else (if i < 252 then
  0 else (if i < 253 then
  164 else 0))) else (if i < 256 then
  0 else (if i < 257 then
  0 else (if i < 258 then
  83 else 0)))) else (if i < 264 then
  (if i < 261 then
  0 else (if i < 262 then
  27 else 0)) else (if i < 266 then
  (if i < 265 then
  0 else 84) else 0))) else (if i < 279 then
  (if i < 274 then
  (if i < 271 then
  0 else (if i < 272 then
  0 else (if i < 273 then
  130 else 0))) else (if i < 276 then
  0 else (if i < 277 then
  0 else (if i < 278 then
  0 else 47)))) else (if i < 284 then
  0 else (if i < 287 then
  0 else (if i < 288 then
  0 else (if i < 289 then
  0 else 312)))))) else (if i < 311 then
  (if i < 300 then
  (if i < 295 then
  0 else (if i < 297 then
  0 else (if i < 298 then
  0 else (if i < 299 then
  0 else 43)))) else 0) else (if i < 321 then
  (if i < 316 then
  (if i < 313 then
  0 else (if i < 314 then
  80 else (if i < 315 then
  0 else 144))) else 0) else (if i < 326 then
  (if i < 323 then
  0 else (if i < 324 then
  0 else (if i < 325 then
  172 else 0))) else (if i < 329 then
  0 else (if i < 330 then
  0 else (if i < 331 then
  25 else 0))))))))) else (if i < 498 then
  (if i < 415 then
  (if i < 373 then
  (if i < 352 then
  (if i < 342 then
  (if i < 337 then
  0 else (if i < 339 then
  0 else (if i < 340 then
  234 else 0))) else (if i < 347 then
  (if i < 344 then
  (if i < 343 then
  0 else 93) else 0) else (if i < 349 then
  0 else (if i < 350 then
  0 else (if i < 351 then
  0 else 63))))) else (if i < 362 then
  (if i < 357 then
  (if i < 354 then
  (if i < 353 then
  0 else 200) else 0) else 0) else (if i < 367 then
  0 else (if i < 370 then
  0 else (if i < 371 then
  0 else (if i < 372 then
  233 else 0)))))) else (if i < 394 then
  (if i < 383 then
  (if i < 378 then
  (if i < 375 then
  0 else (if i < 376 then
  0 else (if i < 377 then
  42 else 0))) else 0) else (if i < 388 then
  (if i < 385 then
  (if i < 384 then
  0 else 184) else 0) else (if i < 391 then
  (if i < 389 then
  0 else (if i < 390 then
  0 else 24)) else 0))) else (if i < 404 then
  (if i < 399 then
  (if i < 396 then
  (if i < 395 then
  115 else 0) else 0) else (if i < 401 then
  (if i < 400 then
  127 else 1) else 0)) else (if i < 409 then
  (if i < 406 then
  0 else (if i < 407 then
  0 else (if i < 408 then
  0 else 169))) else 0)))) else (if i < 456 then
  (if i < 435 then
  (if i < 425 then
  (if i < 420 then
  0 else (if i < 422 then
  0 else (if i < 423 then
  0 else (if i < 424 then
  0 else 309)))) else (if i < 430 then
  (if i < 427 then
  (if i < 426 then
  38 else 0) else (if i < 428 then
  0 else (if i < 429 then
  0 else 20))) else 0)) else (if i < 445 then
  0 else (if i < 450 then
  (if i < 447 then
  (if i < 446 then
  0 else 51) else 0) else (if i < 453 then
  (if i < 451 then
  0 else (if i < 452 then
  0 else 69)) else (if i < 454 then
  286 else 0))))) else (if i < 477 then
  (if i < 466 then
  0 else (if i < 471 then
  (if i < 468 then
  0 else (if i < 469 then
  0 else (if i < 470 then
  0 else 60))) else (if i < 474 then
  (if i < 472 then
  0 else (if i < 473 then
  0 else 135)) else 0))) else (if i < 487 then
  (if i < 482 then
  0 else (if i < 484 then
  (if i < 483 then
  26 else 0) else 0)) else (if i < 492 then
  (if i < 489 then
  (if i < 488 then
  153 else 0) else 0) else (if i < 495 then
  (if i < 493 then
  0 else (if i < 494 then
  78 else 0)) else 0)))))) else (if i < 581 then
  (if i < 539 then
  (if i < 518 then
  (if i < 508 then
  (if i < 503 then
  (if i < 500 then
  0 else (if i < 501 then
  0 else (if i < 502 then
  0 else 61))) else (if i < 505 then
  0 else (if i < 506 then
  0 else (if i < 507 then
  35 else 0)))) else 0) else (if i < 528 then
  (if i < 523 then
  0 else (if i < 525 then
  (if i < 524 then
  64 else 0) else (if i < 526 then
  73 else 0))) else (if i < 533 then
  0 else (if i < 536 then
  0 else (if i < 537 then
  0 else (if i < 538 then
  0 else 23)))))) else (if i < 560 then
  (if i < 549 then
  (if i < 544 then
  (if i < 541 then
  (if i < 540 then
  281 else 0) else 0) else 0) else (if i < 554 then
  (if i < 551 then
  0 else (if i < 552 then
  49 else (if i < 553 then
  146 else 0))) else 0)) else (if i < 570 then
  (if i < 565 then
  0 else (if i < 567 then
  0 else (if i < 568 then
  0 else (if i < 569 then
  209 else 0)))) else (if i < 575 then
  0 else (if i < 578 then
  (if i < 576 then
  0 else (if i < 577 then
  95 else 55)) else 0))))) else (if i < 623 then
  (if i < 602 then
  (if i < 591 then
  (if i < 586 then
  0 else (if i < 588 then
  (if i < 587 then
  70 else 0) else 0)) else 0) else (if i < 612 then
  (if i < 607 then
  (if i < 604 then
  0 else (if i < 605 then
  327 else 0)) else (if i < 609 then
  (if i < 608 then
  163 else 0) else (if i < 610 then
  0 else (if i < 611 then
  13 else 0)))) else (if i < 617 then
  0 else (if i < 620 then
  0 else (if i < 621 then
  0 else (if i < 622 then
  0 else 187)))))) else (if i < 644 then
  (if i < 633 then
  0 else (if i < 638 then
  (if i < 635 then
  (if i < 634 then
  82 else 0) else 0) else (if i < 641 then
  (if i < 639 then
  10 else 0) else 0))) else (if i < 654 then
  (if i < 649 then
  (if i < 646 then
  0 else (if i < 647 then
  0 else (if i < 648 then
  96 else 0))) else 0) else (if i < 659 then
  (if i < 656 then
  0 else (if i < 657 then
  0 else (if i < 658 then
  87 else 0))) else 0))))))) else (if i < 998 then
  (if i < 831 then
  (if i < 748 then
  (if i < 706 then
  (if i < 685 then
  (if i < 675 then
  (if i < 670 then
  (if i < 667 then
  0 else (if i < 668 then
  0 else (if i < 669 then
  267 else 0))) else (if i < 672 then
  0 else (if i < 673 then
  0 else (if i < 674 then
  0 else 79)))) else (if i < 680 then
  0 else (if i < 682 then
  0 else (if i < 683 then
  0 else (if i < 684 then
  249 else 0))))) else (if i < 695 then
  (if i < 690 then
  (if i < 687 then
  0 else (if i < 688 then
  0 else (if i < 689 then
  0 else 92))) else 0) else (if i < 700 then
  (if i < 697 then
  (if i < 696 then
  0 else 114) else 0) else (if i < 703 then
  0 else (if i < 704 then
  0 else (if i < 705 then
  330 else 0)))))) else (if i < 727 then
  (if i < 716 then
  0 else (if i < 721 then
  (if i < 718 then
  0 else (if i < 719 then
  0 else (if i < 720 then
  302 else 0))) else (if i < 724 then
  0 else (if i < 725 then
  0 else (if i < 726 then
  15 else 0))))) else (if i < 737 then
  (if i < 732 then
  0 else (if i < 734 then
  (if i < 733 then
  0 else 37) else 0)) else (if i < 742 then
  0 else (if i < 745 then
  (if i < 743 then
  0 else (if i < 744 then
  9 else 0)) else 0))))) else (if i < 789 then
  (if i < 768 then
  (if i < 758 then
  (if i < 753 then
  (if i < 750 then
  (if i < 749 then
  318 else 0) else (if i < 751 then
  11 else 0)) else 0) else (if i < 763 then
  (if i < 760 then
  0 else (if i < 761 then
  305 else 0)) else 0)) else (if i < 778 then
  (if i < 773 then
  (if i < 770 then
  (if i < 769 then
  0 else 57) else (if i < 771 then
  0 else (if i < 772 then
  44 else 0))) else 0) else (if i < 783 then
  0 else (if i < 786 then
  0 else (if i < 787 then
  0 else (if i < 788 then
  0 else 105)))))) else (if i < 810 then
  (if i < 799 then
  0 else (if i < 804 then
  (if i < 801 then
  0 else (if i < 802 then
  54 else (if i < 803 then
  178 else 0))) else (if i < 807 then
  0 else (if i < 808 then
  0 else (if i < 809 then
  0 else 297))))) else (if i < 820 then
  (if i < 815 then
  0 else (if i < 817 then
  0 else (if i < 818 then
  18 else (if i < 819 then
  0 else 122)))) else 0)))) else (if i < 914 then
  (if i < 872 then
  (if i < 851 then
  (if i < 841 then
  (if i < 836 then
  (if i < 833 then
  0 else (if i < 834 then
  0 else (if i < 835 then
  190 else 0))) else (if i < 838 then
  0 else (if i < 839 then
  0 else (if i < 840 then
  0 else 12)))) else (if i < 846 then
  (if i < 843 then
  0 else (if i < 844 then
  0 else (if i < 845 then
  189 else 0))) else (if i < 848 then
  0 else (if i < 849 then
  0 else (if i < 850 then
  88 else 0))))) else (if i < 861 then
  0 else (if i < 866 then
  (if i < 863 then
  (if i < 862 then
  4 else 109) else 0) else (if i < 869 then
  0 else (if i < 870 then
  0 else (if i < 871 then
  0 else 159)))))) else (if i < 893 then
  (if i < 882 then
  0 else (if i < 887 then
  0 else (if i < 890 then
  (if i < 888 then
  0 else (if i < 889 then
  98 else 0)) else 0))) else (if i < 903 then
  (if i < 898 then
  0 else (if i < 900 then
  0 else (if i < 901 then
  0 else (if i < 902 then
  131 else 0)))) else (if i < 908 then
  0 else (if i < 911 then
  (if i < 909 then
  0 else (if i < 910 then
  0 else 21)) else 0))))) else (if i < 956 then
  (if i < 935 then
  (if i < 924 then
  (if i < 919 then
  (if i < 916 then
  (if i < 915 then
  116 else 0) else 0) else (if i < 921 then
  (if i < 920 then
  0 else 72) else 0)) else (if i < 929 then
  (if i < 926 then
  (if i < 925 then
  315 else 0) else 0) else (if i < 932 then
  (if i < 930 then
  8 else 0) else 0))) else (if i < 945 then
  0 else (if i < 950 then
  (if i < 947 then
  (if i < 946 then
  90 else 0) else 0) else (if i < 953 then
  (if i < 951 then
  0 else (if i < 952 then
  0 else 203)) else (if i < 954 then
  0 else (if i < 955 then
  0 else 89)))))) else (if i < 977 then
  (if i < 966 then
  (if i < 961 then
  (if i < 958 then
  0 else (if i < 959 then
  0 else (if i < 960 then
  0 else 182))) else (if i < 963 then
  0 else (if i < 964 then
  59 else 0))) else (if i < 971 then
  0 else (if i < 974 then
  0 else (if i < 975 then
  0 else (if i < 976 then
  0 else 75))))) else (if i < 987 then
  (if i < 982 then
  0 else (if i < 984 then
  0 else (if i < 985 then
  123 else 0))) else (if i < 992 then
  0 else (if i < 995 then
  (if i < 993 then
  0 else (if i < 994 then
  210 else 0)) else 0))))))) else (if i < 1164 then
  (if i < 1081 then
  (if i < 1039 then
  (if i < 1018 then
  (if i < 1008 then
  0 else (if i < 1013 then
  (if i < 1010 then
  0 else (if i < 1011 then
  5 else 0)) else (if i < 1015 then
  0 else (if i < 1016 then
  0 else (if i < 1017 then
  0 else 6))))) else (if i < 1028 then
  (if i < 1023 then
  (if i < 1020 then
  0 else (if i < 1021 then
  0 else (if i < 1022 then
  333 else 0))) else (if i < 1025 then
  (if i < 1024 then
  0 else 236) else (if i < 1026 then
  0 else (if i < 1027 then
  86 else 0)))) else (if i < 1033 then
  0 else (if i < 1036 then
  0 else (if i < 1037 then
  3 else 0))))) else (if i < 1060 then
  (if i < 1049 then
  (if i < 1044 then
  (if i < 1041 then
  (if i < 1040 then
  0 else 121) else 0) else (if i < 1046 then
  (if i < 1045 then
  0 else 19) else 0)) else (if i < 1054 then
  (if i < 1051 then
  0 else (if i < 1052 then
  0 else (if i < 1053 then
  0 else 229))) else 0)) else (if i < 1070 then
  (if i < 1065 then
  (if i < 1062 then
  (if i < 1061 then
  16 else 0) else 0) else (if i < 1067 then
  (if i < 1066 then
  0 else 256) else 0)) else (if i < 1075 then
  (if i < 1072 then
  0 else (if i < 1073 then
  0 else (if i < 1074 then
  0 else 151))) else 0)))) else (if i < 1122 then
  (if i < 1101 then
  (if i < 1091 then
  (if i < 1086 then
  (if i < 1083 then
  0 else (if i < 1084 then
  0 else (if i < 1085 then
  0 else 48))) else 0) else (if i < 1096 then
  0 else (if i < 1098 then
  (if i < 1097 then
  319 else 0) else 0))) else (if i < 1111 then
  (if i < 1106 then
  (if i < 1103 then
  0 else (if i < 1104 then
  0 else (if i < 1105 then
  0 else 39))) else 0) else (if i < 1116 then
  0 else (if i < 1119 then
  (if i < 1117 then
  0 else (if i < 1118 then
  254 else 0)) else 0)))) else (if i < 1143 then
  (if i < 1132 then
  (if i < 1127 then
  (if i < 1124 then
  0 else (if i < 1125 then
  58 else 0)) else (if i < 1129 then
  (if i < 1128 then
  285 else 0) else 0)) else (if i < 1137 then
  0 else (if i < 1140 then
  0 else (if i < 1141 then
  0 else (if i < 1142 then
  118 else 0))))) else (if i < 1153 then
  (if i < 1148 then
  (if i < 1145 then
  0 else (if i < 1146 then
  30 else 0)) else (if i < 1150 then
  (if i < 1149 then
  295 else 0) else 0)) else (if i < 1158 then
  0 else (if i < 1161 then
  0 else (if i < 1162 then
  46 else 0))))))) else (if i < 1247 then
  (if i < 1205 then
  (if i < 1184 then
  (if i < 1174 then
  0 else (if i < 1179 then
  (if i < 1176 then
  (if i < 1175 then
  0 else 230) else (if i < 1177 then
  41 else (if i < 1178 then
  100 else 0))) else 0)) else (if i < 1194 then
  (if i < 1189 then
  (if i < 1186 then
  (if i < 1185 then
  7 else 0) else 0) else (if i < 1191 then
  0 else (if i < 1192 then
  207 else (if i < 1193 then
  66 else 0)))) else 0)) else (if i < 1226 then
  (if i < 1215 then
  (if i < 1210 then
  (if i < 1207 then
  0 else (if i < 1208 then
  2 else 0)) else 0) else (if i < 1220 then
  (if i < 1217 then
  0 else (if i < 1218 then
  0 else (if i < 1219 then
  0 else 175))) else (if i < 1223 then
  (if i < 1221 then
  0 else (if i < 1222 then
  0 else 108)) else 0))) else (if i < 1236 then
  (if i < 1231 then
  0 else (if i < 1233 then
  (if i < 1232 then
  77 else 0) else 0)) else (if i < 1241 then
  (if i < 1238 then
  (if i < 1237 then
  0 else 313) else 0) else 0)))) else (if i < 1289 then
  (if i < 1268 then
  (if i < 1257 then
  (if i < 1252 then
  (if i < 1249 then
  0 else (if i < 1250 then
  94 else (if i < 1251 then
  85 else 0))) else 0) else (if i < 1262 then
  (if i < 1259 then
  (if i < 1258 then
  0 else 14) else (if i < 1260 then
  0 else (if i < 1261 then
  0 else 112))) else (if i < 1265 then
  0 else (if i < 1266 then
  0 else (if i < 1267 then
  0 else 117))))) else (if i < 1278 then
  (if i < 1273 then
  (if i < 1270 then
  0 else (if i < 1271 then
  31 else 0)) else 0) else (if i < 1283 then
  (if i < 1280 then
  (if i < 1279 then
  0 else 138) else 0) else 0))) else (if i < 1310 then
  (if i < 1299 then
  (if i < 1294 then
  (if i < 1291 then
  (if i < 1290 then
  0 else 28) else (if i < 1292 then
  307 else 0)) else 0) else (if i < 1304 then
  0 else (if i < 1307 then
  0 else (if i < 1308 then
  40 else (if i < 1309 then
  0 else 22))))) else (if i < 1320 then
  (if i < 1315 then
  0 else (if i < 1317 then
  0 else (if i < 1318 then
  298 else 0))) else (if i < 1325 then
  (if i < 1322 then
  (if i < 1321 then
  0 else 65) else 0) else 0))))))))

def witness : Box 11 := fun x y z => entries ((x.val*11+y.val)*11+z.val)

def lines (i : ℕ) : Line 11 :=
  (if i < 181 then
  (if i < 90 then
  (if i < 45 then
  (if i < 22 then
  (if i < 11 then
  (if i < 5 then
  (if i < 2 then
  (if i < 1 then
  (0,0,0) else (1,3,4)) else (if i < 3 then
  (2,9,10) else (if i < 4 then
  (1,8,2) else (0,1,3)))) else (if i < 8 then
  (if i < 6 then
  (2,8,3) else (if i < 7 then
  (0,4,5) else (0,8,7))) else (if i < 9 then
  (1,7,5) else (if i < 10 then
  (2,6,1) else (0,3,0))))) else (if i < 16 then
  (if i < 13 then
  (if i < 12 then
  (1,6,2) else (1,6,4)) else (if i < 14 then
  (1,5,5) else (if i < 15 then
  (0,4,4) else (1,5,10)))) else (if i < 19 then
  (if i < 17 then
  (1,8,4) else (if i < 18 then
  (0,2,7) else (1,6,3))) else (if i < 20 then
  (1,8,0) else (if i < 21 then
  (2,3,6) else (2,7,5)))))) else (if i < 33 then
  (if i < 27 then
  (if i < 24 then
  (if i < 23 then
  (1,10,0) else (2,4,4)) else (if i < 25 then
  (1,3,5) else (if i < 26 then
  (1,2,0) else (0,10,9)))) else (if i < 30 then
  (if i < 28 then
  (0,1,8) else (if i < 29 then
  (0,7,3) else (0,4,2))) else (if i < 31 then
  (1,9,1) else (if i < 32 then
  (0,5,5) else (2,1,8))))) else (if i < 39 then
  (if i < 36 then
  (if i < 34 then
  (1,1,3) else (if i < 35 then
  (0,1,9) else (2,4,2))) else (if i < 37 then
  (1,0,3) else (if i < 38 then
  (2,6,0) else (1,3,7)))) else (if i < 42 then
  (if i < 40 then
  (2,9,1) else (if i < 41 then
  (2,10,8) else (1,9,10))) else (if i < 43 then
  (0,1,2) else (if i < 44 then
  (2,2,5) else (2,6,4))))))) else (if i < 67 then
  (if i < 56 then
  (if i < 50 then
  (if i < 47 then
  (if i < 46 then
  (0,9,5) else (2,9,6)) else (if i < 48 then
  (2,2,3) else (if i < 49 then
  (2,8,10) else (1,4,1)))) else (if i < 53 then
  (if i < 51 then
  (1,0,1) else (if i < 52 then
  (2,3,7) else (0,0,1))) else (if i < 54 then
  (0,5,10) else (if i < 55 then
  (0,6,9) else (1,4,5))))) else (if i < 61 then
  (if i < 58 then
  (if i < 57 then
  (1,2,6) else (0,3,10)) else (if i < 59 then
  (1,9,2) else (if i < 60 then
  (0,10,6) else (2,3,9)))) else (if i < 64 then
  (if i < 62 then
  (2,4,1) else (if i < 63 then
  (0,10,2) else (0,9,10))) else (if i < 65 then
  (1,4,6) else (if i < 66 then
  (2,10,10) else (0,9,4)))))) else (if i < 78 then
  (if i < 72 then
  (if i < 69 then
  (if i < 68 then
  (0,8,6) else (0,1,0)) else (if i < 70 then
  (0,8,1) else (if i < 71 then
  (2,4,9) else (2,0,9)))) else (if i < 75 then
  (if i < 73 then
  (1,7,7) else (if i < 74 then
  (1,4,8) else (0,6,4))) else (if i < 76 then
  (2,8,0) else (if i < 77 then
  (2,1,5) else (1,10,10))))) else (if i < 84 then
  (if i < 81 then
  (if i < 79 then
  (1,4,9) else (if i < 80 then
  (2,5,6) else (0,6,5))) else (if i < 82 then
  (1,1,9) else (if i < 83 then
  (2,5,2) else (1,2,4)))) else (if i < 87 then
  (if i < 85 then
  (0,2,1) else (if i < 86 then
  (0,3,7) else (0,5,3))) else (if i < 88 then
  (2,5,4) else (if i < 89 then
  (2,7,0) else (1,7,9)))))))) else (if i < 135 then
  (if i < 112 then
  (if i < 101 then
  (if i < 95 then
  (if i < 92 then
  (if i < 91 then
  (2,7,8) else (0,0,4)) else (if i < 93 then
  (1,5,7) else (if i < 94 then
  (0,9,2) else (1,10,6)))) else (if i < 98 then
  (if i < 96 then
  (1,4,4) else (if i < 97 then
  (1,5,9) else (2,0,10))) else (if i < 99 then
  (2,7,3) else (if i < 100 then
  (0,5,9) else (1,9,0))))) else (if i < 106 then
  (if i < 103 then
  (if i < 102 then
  (0,3,9) else (2,0,1)) else (if i < 104 then
  (2,0,3) else (if i < 105 then
  (0,3,4) else (2,6,5)))) else (if i < 109 then
  (if i < 107 then
  (2,5,3) else (if i < 108 then
  (2,9,8) else (0,1,1))) else (if i < 110 then
  (1,7,4) else (if i < 111 then
  (2,2,1) else (0,8,4)))))) else (if i < 123 then
  (if i < 117 then
  (if i < 114 then
  (if i < 113 then
  (0,4,7) else (2,7,1)) else (if i < 115 then
  (2,5,8) else (if i < 116 then
  (0,2,9) else (1,7,1)))) else (if i < 120 then
  (if i < 118 then
  (1,10,2) else (if i < 119 then
  (2,9,4) else (1,7,8))) else (if i < 121 then
  (1,9,8) else (if i < 122 then
  (1,8,6) else (1,6,5))))) else (if i < 129 then
  (if i < 126 then
  (if i < 124 then
  (2,8,1) else (if i < 125 then
  (2,8,6) else (0,8,0))) else (if i < 127 then
  (2,10,4) else (if i < 128 then
  (1,3,3) else (2,3,3)))) else (if i < 132 then
  (if i < 130 then
  (1,8,5) else (if i < 131 then
  (0,2,8) else (2,7,4))) else (if i < 133 then
  (0,8,3) else (if i < 134 then
  (1,0,9) else (1,0,5))))))) else (if i < 158 then
  (if i < 146 then
  (if i < 140 then
  (if i < 137 then
  (if i < 136 then
  (0,10,0) else (1,2,2)) else (if i < 138 then
  (2,4,3) else (if i < 139 then
  (2,10,6) else (2,3,2)))) else (if i < 143 then
  (if i < 141 then
  (2,6,8) else (if i < 142 then
  (1,3,9) else (1,6,7))) else (if i < 144 then
  (0,5,7) else (if i < 145 then
  (1,2,7) else (0,10,7))))) else (if i < 152 then
  (if i < 149 then
  (if i < 147 then
  (1,4,2) else (if i < 148 then
  (0,0,5) else (2,10,5))) else (if i < 150 then
  (0,6,2) else (if i < 151 then
  (2,4,8) else (2,8,9)))) else (if i < 155 then
  (if i < 153 then
  (2,0,5) else (if i < 154 then
  (0,0,3) else (0,4,10))) else (if i < 156 then
  (1,3,0) else (if i < 157 then
  (2,2,9) else (1,2,8)))))) else (if i < 169 then
  (if i < 163 then
  (if i < 160 then
  (if i < 159 then
  (0,3,6) else (2,7,2)) else (if i < 161 then
  (0,5,2) else (if i < 162 then
  (2,3,10) else (0,1,5)))) else (if i < 166 then
  (if i < 164 then
  (1,5,2) else (if i < 165 then
  (0,0,10) else (0,6,1))) else (if i < 167 then
  (1,10,3) else (if i < 168 then
  (0,6,6) else (1,0,7))))) else (if i < 175 then
  (if i < 172 then
  (if i < 170 then
  (2,3,4) else (if i < 171 then
  (0,2,2) else (0,3,8))) else (if i < 173 then
  (2,2,7) else (if i < 174 then
  (1,10,1) else (0,3,3)))) else (if i < 178 then
  (if i < 176 then
  (2,10,0) else (if i < 177 then
  (2,5,0) else (0,8,5))) else (if i < 179 then
  (0,6,10) else (if i < 180 then
  (2,10,3) else (0,7,5))))))))) else (if i < 272 then
  (if i < 226 then
  (if i < 203 then
  (if i < 192 then
  (if i < 186 then
  (if i < 183 then
  (if i < 182 then
  (0,2,4) else (0,10,3)) else (if i < 184 then
  (0,10,5) else (if i < 185 then
  (1,3,10) else (2,10,1)))) else (if i < 189 then
  (if i < 187 then
  (1,7,3) else (if i < 188 then
  (2,5,1) else (2,7,6))) else (if i < 190 then
  (1,6,8) else (if i < 191 then
  (2,6,9) else (0,10,8))))) else (if i < 197 then
  (if i < 194 then
  (if i < 193 then
  (0,1,4) else (1,5,3)) else (if i < 195 then
  (1,0,4) else (if i < 196 then
  (2,4,6) else (0,1,6)))) else (if i < 200 then
  (if i < 198 then
  (1,10,7) else (if i < 199 then
  (2,1,2) else (1,8,7))) else (if i < 201 then
  (2,2,10) else (if i < 202 then
  (2,6,10) else (2,1,1)))))) else (if i < 214 then
  (if i < 208 then
  (if i < 205 then
  (if i < 204 then
  (0,9,6) else (0,2,10)) else (if i < 206 then
  (0,4,8) else (if i < 207 then
  (0,4,0) else (1,9,3)))) else (if i < 211 then
  (if i < 209 then
  (0,4,6) else (if i < 210 then
  (2,4,7) else (2,8,2))) else (if i < 212 then
  (1,0,8) else (if i < 213 then
  (1,1,6) else (0,4,1))))) else (if i < 220 then
  (if i < 217 then
  (if i < 215 then
  (2,2,2) else (if i < 216 then
  (1,10,9) else (0,6,7))) else (if i < 218 then
  (0,6,3) else (if i < 219 then
  (2,1,3) else (1,1,7)))) else (if i < 223 then
  (if i < 221 then
  (2,2,0) else (if i < 222 then
  (1,7,10) else (0,9,7))) else (if i < 224 then
  (1,4,3) else (if i < 225 then
  (2,2,6) else (2,0,0))))))) else (if i < 249 then
  (if i < 237 then
  (if i < 231 then
  (if i < 228 then
  (if i < 227 then
  (2,3,1) else (1,2,10)) else (if i < 229 then
  (1,1,5) else (if i < 230 then
  (0,7,8) else (1,9,9)))) else (if i < 234 then
  (if i < 232 then
  (2,4,0) else (if i < 233 then
  (2,6,6) else (2,3,0))) else (if i < 235 then
  (1,2,9) else (if i < 236 then
  (1,6,10) else (1,8,1))))) else (if i < 243 then
  (if i < 240 then
  (if i < 238 then
  (2,0,4) else (if i < 239 then
  (1,3,1) else (2,1,4))) else (if i < 241 then
  (2,0,2) else (if i < 242 then
  (2,7,10) else (0,9,1)))) else (if i < 246 then
  (if i < 244 then
  (0,8,8) else (if i < 245 then
  (1,6,9) else (2,1,10))) else (if i < 247 then
  (0,2,3) else (if i < 248 then
  (1,7,2) else (2,8,7)))))) else (if i < 260 then
  (if i < 254 then
  (if i < 251 then
  (if i < 250 then
  (1,5,1) else (1,1,10)) else (if i < 252 then
  (0,0,2) else (if i < 253 then
  (1,2,5) else (0,0,9)))) else (if i < 257 then
  (if i < 255 then
  (2,9,2) else (if i < 256 then
  (1,1,4) else (1,8,10))) else (if i < 258 then
  (1,0,10) else (if i < 259 then
  (0,6,8) else (2,2,8))))) else (if i < 266 then
  (if i < 263 then
  (if i < 261 then
  (0,7,2) else (if i < 262 then
  (0,1,10) else (1,7,6))) else (if i < 264 then
  (0,1,7) else (if i < 265 then
  (2,1,0) else (0,10,1)))) else (if i < 269 then
  (if i < 267 then
  (0,5,1) else (if i < 268 then
  (2,5,5) else (0,0,6))) else (if i < 270 then
  (1,5,6) else (if i < 271 then
  (1,4,7) else (2,9,7)))))))) else (if i < 317 then
  (if i < 294 then
  (if i < 283 then
  (if i < 277 then
  (if i < 274 then
  (if i < 273 then
  (2,8,8) else (2,9,9)) else (if i < 275 then
  (0,8,9) else (if i < 276 then
  (1,0,6) else (0,3,2)))) else (if i < 280 then
  (if i < 278 then
  (0,9,3) else (if i < 279 then
  (2,0,8) else (0,9,9))) else (if i < 281 then
  (1,1,2) else (if i < 282 then
  (2,4,5) else (1,1,0))))) else (if i < 288 then
  (if i < 285 then
  (if i < 284 then
  (2,0,6) else (1,2,1)) else (if i < 286 then
  (0,3,5) else (if i < 287 then
  (0,8,2) else (2,1,9)))) else (if i < 291 then
  (if i < 289 then
  (0,5,8) else (if i < 290 then
  (1,0,2) else (1,1,8))) else (if i < 292 then
  (0,7,10) else (if i < 293 then
  (2,7,9) else (1,3,8)))))) else (if i < 305 then
  (if i < 299 then
  (if i < 296 then
  (if i < 295 then
  (1,1,1) else (0,5,4)) else (if i < 297 then
  (1,8,3) else (if i < 298 then
  (2,6,7) else (1,10,8)))) else (if i < 302 then
  (if i < 300 then
  (0,7,1) else (if i < 301 then
  (1,9,6) else (0,7,7))) else (if i < 303 then
  (1,5,4) else (if i < 304 then
  (0,6,0) else (1,8,8))))) else (if i < 311 then
  (if i < 308 then
  (if i < 306 then
  (0,3,1) else (if i < 307 then
  (1,6,6) else (0,7,4))) else (if i < 309 then
  (0,0,8) else (if i < 310 then
  (0,5,6) else (2,0,7)))) else (if i < 314 then
  (if i < 312 then
  (0,7,9) else (if i < 313 then
  (2,2,4) else (2,10,2))) else (if i < 315 then
  (0,10,4) else (if i < 316 then
  (1,7,0) else (1,4,0))))))) else (if i < 340 then
  (if i < 328 then
  (if i < 322 then
  (if i < 319 then
  (if i < 318 then
  (2,5,10) else (1,6,0)) else (if i < 320 then
  (2,9,0) else (if i < 321 then
  (2,10,9) else (1,10,4)))) else (if i < 325 then
  (if i < 323 then
  (2,8,5) else (if i < 324 then
  (2,7,7) else (1,9,5))) else (if i < 326 then
  (2,9,5) else (if i < 327 then
  (1,9,7) else (2,4,10))))) else (if i < 334 then
  (if i < 331 then
  (if i < 329 then
  (1,3,2) else (if i < 330 then
  (2,6,2) else (2,5,9))) else (if i < 332 then
  (2,1,7) else (if i < 333 then
  (2,1,6) else (0,4,9)))) else (if i < 337 then
  (if i < 335 then
  (0,7,0) else (if i < 336 then
  (2,10,7) else (0,2,6))) else (if i < 338 then
  (0,2,5) else (if i < 339 then
  (1,8,9) else (2,8,4)))))) else (if i < 351 then
  (if i < 345 then
  (if i < 342 then
  (if i < 341 then
  (1,5,0) else (2,5,7)) else (if i < 343 then
  (0,10,10) else (if i < 344 then
  (2,9,3) else (1,10,5)))) else (if i < 348 then
  (if i < 346 then
  (0,4,3) else (if i < 347 then
  (0,8,10) else (2,3,5))) else (if i < 349 then
  (0,7,6) else (if i < 350 then
  (1,6,1) else (1,4,10))))) else (if i < 357 then
  (if i < 354 then
  (if i < 352 then
  (1,0,0) else (if i < 353 then
  (0,9,0) else (0,2,0))) else (if i < 355 then
  (1,5,8) else (if i < 356 then
  (2,3,8) else (0,0,7)))) else (if i < 360 then
  (if i < 358 then
  (0,5,0) else (if i < 359 then
  (0,9,8) else (1,2,3))) else (if i < 361 then
  (1,3,6) else (if i < 362 then
  (1,9,4) else (2,6,3))))))))))

set_option maxHeartbeats 2000000 in
theorem verified : Exact witness ∧ support witness = 181 := by
  refine ⟨of_cover witness ?_, ?_⟩
  · have h : ∀ k : Fin (3*11^2), line witness (lines k.val) = k.val := by
      decide +kernel
    exact fun k => ⟨_, h k⟩
  · decide +kernel

theorem minimum :
    (∃ C : Box 11, Exact C ∧ support C = 181) ∧
    (∀ C : Box 11, Exact C → 181 ≤ support C) := by
  refine ⟨⟨witness, verified⟩, fun C h => ?_⟩
  have hh := lower _ _ h
  omega

end NumberCube.Optimal11
