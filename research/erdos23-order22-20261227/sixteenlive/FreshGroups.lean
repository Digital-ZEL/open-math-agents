import SixteenRoots
import MergeKeys
namespace FreshGroups
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def g0 : KeyGroups.Group := (293064992556107, SixteenLeaf1x0.keys)
theorem link0 : SixteenLeaf1x0.rows.map Prod.fst = g0.2 := SixteenLeaf1x0.linked
theorem ok0 : KeyGroups.fits g0 = true := by decide +kernel
def g1 : KeyGroups.Group := (4814213319427147, SixteenLeaf0x0.keys)
theorem link1 : SixteenLeaf0x0.rows.map Prod.fst = g1.2 := SixteenLeaf0x0.linked
theorem ok1 : KeyGroups.fits g1 = true := by decide +kernel
def g2 : KeyGroups.Group := (5930226211554379, SixteenLeaf3x0.keys)
theorem link2 : SixteenLeaf3x0.rows.map Prod.fst = g2.2 := SixteenLeaf3x0.linked
theorem ok2 : KeyGroups.fits g2 = true := by decide +kernel
def g3 : KeyGroups.Group := (14939615899616331, SixteenLeaf2x0.keys)
theorem link3 : SixteenLeaf2x0.rows.map Prod.fst = g3.2 := SixteenLeaf2x0.linked
theorem ok3 : KeyGroups.fits g3 = true := by decide +kernel
def g4 : KeyGroups.Group := (293044589471138891, SixteenLeaf0x1.keys)
theorem link4 : SixteenLeaf0x1.rows.map Prod.fst = g4.2 := SixteenLeaf0x1.linked
theorem ok4 : KeyGroups.fits g4 = true := by decide +kernel
def g5 : KeyGroups.Group := (294160602363266123, SixteenLeaf3x1.keys)
theorem link5 : SixteenLeaf3x1.rows.map Prod.fst = g5.2 := SixteenLeaf3x1.linked
theorem ok5 : KeyGroups.fits g5 = true := by decide +kernel
def g6 : KeyGroups.Group := (303169992051328075, SixteenLeaf2x1.keys)
theorem link6 : SixteenLeaf2x1.rows.map Prod.fst = g6.2 := SixteenLeaf2x1.linked
theorem ok6 : KeyGroups.fits g6 = true := by decide +kernel
def g7 : KeyGroups.Group := (576753817295979595, SixteenLeaf1x1.keys)
theorem link7 : SixteenLeaf1x1.rows.map Prod.fst = g7.2 := SixteenLeaf1x1.linked
theorem ok7 : KeyGroups.fits g7 = true := by decide +kernel
def g8 : KeyGroups.Group := (581274965622850635, SixteenLeaf0x2.keys)
theorem link8 : SixteenLeaf0x2.rows.map Prod.fst = g8.2 := SixteenLeaf0x2.linked
theorem ok8 : KeyGroups.fits g8 = true := by decide +kernel
def g9 : KeyGroups.Group := (582390978514977867, SixteenLeaf3x2.keys)
theorem link9 : SixteenLeaf3x2.rows.map Prod.fst = g9.2 := SixteenLeaf3x2.linked
theorem ok9 : KeyGroups.fits g9 = true := by decide +kernel
def g10 : KeyGroups.Group := (591400368203039819, SixteenLeaf2x2.keys)
theorem link10 : SixteenLeaf2x2.rows.map Prod.fst = g10.2 := SixteenLeaf2x2.linked
theorem ok10 : KeyGroups.fits g10 = true := by decide +kernel
def g11 : KeyGroups.Group := (1153214569599403083, SixteenLeaf1x2.keys)
theorem link11 : SixteenLeaf1x2.rows.map Prod.fst = g11.2 := SixteenLeaf1x2.linked
theorem ok11 : KeyGroups.fits g11 = true := by decide +kernel
def g12 : KeyGroups.Group := (1157735717926274123, SixteenLeaf0x3.keys)
theorem link12 : SixteenLeaf0x3.rows.map Prod.fst = g12.2 := SixteenLeaf0x3.linked
theorem ok12 : KeyGroups.fits g12 = true := by decide +kernel
def g13 : KeyGroups.Group := (1167861120506463307, SixteenLeaf2x3.keys)
theorem link13 : SixteenLeaf2x3.rows.map Prod.fst = g13.2 := SixteenLeaf2x3.linked
theorem ok13 : KeyGroups.fits g13 = true := by decide +kernel
def g14 : KeyGroups.Group := (1729675321902826571, SixteenLeaf1x3.keys)
theorem link14 : SixteenLeaf1x3.rows.map Prod.fst = g14.2 := SixteenLeaf1x3.linked
theorem ok14 : KeyGroups.fits g14 = true := by decide +kernel
def g15 : KeyGroups.Group := (1734196470229697611, SixteenLeaf0x4.keys)
theorem link15 : SixteenLeaf0x4.rows.map Prod.fst = g15.2 := SixteenLeaf0x4.linked
theorem ok15 : KeyGroups.fits g15 = true := by decide +kernel
def g16 : KeyGroups.Group := (1735312483121824843, SixteenLeaf3x3.keys)
theorem link16 : SixteenLeaf3x3.rows.map Prod.fst = g16.2 := SixteenLeaf3x3.linked
theorem ok16 : KeyGroups.fits g16 = true := by decide +kernel
def g17 : KeyGroups.Group := (1744321872809886795, SixteenLeaf2x4.keys)
theorem link17 : SixteenLeaf2x4.rows.map Prod.fst = g17.2 := SixteenLeaf2x4.linked
theorem ok17 : KeyGroups.fits g17 = true := by decide +kernel
def g18 : KeyGroups.Group := (2306136074206250059, SixteenLeaf1x4.keys)
theorem link18 : SixteenLeaf1x4.rows.map Prod.fst = g18.2 := SixteenLeaf1x4.linked
theorem ok18 : KeyGroups.fits g18 = true := by decide +kernel
def g19 : KeyGroups.Group := (2310657222533121099, SixteenLeaf0x5.keys)
theorem link19 : SixteenLeaf0x5.rows.map Prod.fst = g19.2 := SixteenLeaf0x5.linked
theorem ok19 : KeyGroups.fits g19 = true := by decide +kernel
def g20 : KeyGroups.Group := (2311773235425248331, SixteenLeaf3x4.keys)
theorem link20 : SixteenLeaf3x4.rows.map Prod.fst = g20.2 := SixteenLeaf3x4.linked
theorem ok20 : KeyGroups.fits g20 = true := by decide +kernel
def g21 : KeyGroups.Group := (2320782625113310283, SixteenLeaf2x5.keys)
theorem link21 : SixteenLeaf2x5.rows.map Prod.fst = g21.2 := SixteenLeaf2x5.linked
theorem ok21 : KeyGroups.fits g21 = true := by decide +kernel
def g22 : KeyGroups.Group := (2882596826509673547, SixteenLeaf1x5.keys)
theorem link22 : SixteenLeaf1x5.rows.map Prod.fst = g22.2 := SixteenLeaf1x5.linked
theorem ok22 : KeyGroups.fits g22 = true := by decide +kernel
def g23 : KeyGroups.Group := (2887117974836544587, SixteenLeaf0x6.keys)
theorem link23 : SixteenLeaf0x6.rows.map Prod.fst = g23.2 := SixteenLeaf0x6.linked
theorem ok23 : KeyGroups.fits g23 = true := by decide +kernel
def g24 : KeyGroups.Group := (2888233987728671819, SixteenLeaf3x5.keys)
theorem link24 : SixteenLeaf3x5.rows.map Prod.fst = g24.2 := SixteenLeaf3x5.linked
theorem ok24 : KeyGroups.fits g24 = true := by decide +kernel
def g25 : KeyGroups.Group := (2897243377416733771, SixteenLeaf2x6.keys)
theorem link25 : SixteenLeaf2x6.rows.map Prod.fst = g25.2 := SixteenLeaf2x6.linked
theorem ok25 : KeyGroups.fits g25 = true := by decide +kernel
def g26 : KeyGroups.Group := (3459057578813097035, SixteenLeaf1x6.keys)
theorem link26 : SixteenLeaf1x6.rows.map Prod.fst = g26.2 := SixteenLeaf1x6.linked
theorem ok26 : KeyGroups.fits g26 = true := by decide +kernel
def g27 : KeyGroups.Group := (3463578727139968075, SixteenLeaf0x7.keys)
theorem link27 : SixteenLeaf0x7.rows.map Prod.fst = g27.2 := SixteenLeaf0x7.linked
theorem ok27 : KeyGroups.fits g27 = true := by decide +kernel
def g28 : KeyGroups.Group := (3473704129720157259, SixteenLeaf2x7.keys)
theorem link28 : SixteenLeaf2x7.rows.map Prod.fst = g28.2 := SixteenLeaf2x7.linked
theorem ok28 : KeyGroups.fits g28 = true := by decide +kernel
def g29 : KeyGroups.Group := (4035518331116520523, SixteenLeaf1x7.keys)
theorem link29 : SixteenLeaf1x7.rows.map Prod.fst = g29.2 := SixteenLeaf1x7.linked
theorem ok29 : KeyGroups.fits g29 = true := by decide +kernel
def g30 : KeyGroups.Group := (4040039479443391563, SixteenLeaf0x8.keys)
theorem link30 : SixteenLeaf0x8.rows.map Prod.fst = g30.2 := SixteenLeaf0x8.linked
theorem ok30 : KeyGroups.fits g30 = true := by decide +kernel
def g31 : KeyGroups.Group := (4041155492335518795, SixteenLeaf3x6.keys)
theorem link31 : SixteenLeaf3x6.rows.map Prod.fst = g31.2 := SixteenLeaf3x6.linked
theorem ok31 : KeyGroups.fits g31 = true := by decide +kernel
def g32 : KeyGroups.Group := (4050164882023580747, SixteenLeaf2x8.keys)
theorem link32 : SixteenLeaf2x8.rows.map Prod.fst = g32.2 := SixteenLeaf2x8.linked
theorem ok32 : KeyGroups.fits g32 = true := by decide +kernel
def g33 : KeyGroups.Group := (4617616244638942283, SixteenLeaf3x7.keys)
theorem link33 : SixteenLeaf3x7.rows.map Prod.fst = g33.2 := SixteenLeaf3x7.linked
theorem ok33 : KeyGroups.fits g33 = true := by decide +kernel
def g34 : KeyGroups.Group := (4626625634327004235, SixteenLeaf2x9.keys)
theorem link34 : SixteenLeaf2x9.rows.map Prod.fst = g34.2 := SixteenLeaf2x9.linked
theorem ok34 : KeyGroups.fits g34 = true := by decide +kernel
def g35 : KeyGroups.Group := (4905846620790654027, SixteenLeaf3x8.keys)
theorem link35 : SixteenLeaf3x8.rows.map Prod.fst = g35.2 := SixteenLeaf3x8.linked
theorem ok35 : KeyGroups.fits g35 = true := by decide +kernel
def g36 : KeyGroups.Group := (4914856010478715979, SixteenLeaf2x10.keys)
theorem link36 : SixteenLeaf2x10.rows.map Prod.fst = g36.2 := SixteenLeaf2x10.linked
theorem ok36 : KeyGroups.fits g36 = true := by decide +kernel
def g37 : KeyGroups.Group := (5779547138933851211, SixteenLeaf2x11.keys)
theorem link37 : SixteenLeaf2x11.rows.map Prod.fst = g37.2 := SixteenLeaf2x11.linked
theorem ok37 : KeyGroups.fits g37 = true := by decide +kernel
def g38 : KeyGroups.Group := (6923459253852636235, SixteenLeaf3x9.keys)
theorem link38 : SixteenLeaf3x9.rows.map Prod.fst = g38.2 := SixteenLeaf3x9.linked
theorem ok38 : KeyGroups.fits g38 = true := by decide +kernel
def g39 : KeyGroups.Group := (9223665101847331915, SixteenLeaf1x8.keys)
theorem link39 : SixteenLeaf1x8.rows.map Prod.fst = g39.2 := SixteenLeaf1x8.linked
theorem ok39 : KeyGroups.fits g39 = true := by decide +kernel
def g40 : KeyGroups.Group := (9238311652754392139, SixteenLeaf2x12.keys)
theorem link40 : SixteenLeaf2x12.rows.map Prod.fst = g40.2 := SixteenLeaf2x12.linked
theorem ok40 : KeyGroups.fits g40 = true := by decide +kernel
def g41 : KeyGroups.Group := (9516416626325914699, SixteenLeaf0x9.keys)
theorem link41 : SixteenLeaf0x9.rows.map Prod.fst = g41.2 := SixteenLeaf0x9.linked
theorem ok41 : KeyGroups.fits g41 = true := by decide +kernel
def g42 : KeyGroups.Group := (9526542028906103883, SixteenLeaf2x13.keys)
theorem link42 : SixteenLeaf2x13.rows.map Prod.fst = g42.2 := SixteenLeaf2x13.linked
theorem ok42 : KeyGroups.fits g42 = true := by decide +kernel
def g43 : KeyGroups.Group := (9800125854150755403, SixteenLeaf1x9.keys)
theorem link43 : SixteenLeaf1x9.rows.map Prod.fst = g43.2 := SixteenLeaf1x9.linked
theorem ok43 : KeyGroups.fits g43 = true := by decide +kernel
def g44 : KeyGroups.Group := (9805763015369753675, SixteenLeaf3x10.keys)
theorem link44 : SixteenLeaf3x10.rows.map Prod.fst = g44.2 := SixteenLeaf3x10.linked
theorem ok44 : KeyGroups.fits g44 = true := by decide +kernel
def g45 : KeyGroups.Group := (9814772405057815627, SixteenLeaf2x14.keys)
theorem link45 : SixteenLeaf2x14.rows.map Prod.fst = g45.2 := SixteenLeaf2x14.linked
theorem ok45 : KeyGroups.fits g45 = true := by decide +kernel
def g46 : KeyGroups.Group := (10381107754781049931, SixteenLeaf0x10.keys)
theorem link46 : SixteenLeaf0x10.rows.map Prod.fst = g46.2 := SixteenLeaf0x10.linked
theorem ok46 : KeyGroups.fits g46 = true := by decide +kernel
def g47 : KeyGroups.Group := (10391233157361239115, SixteenLeaf2x15.keys)
theorem link47 : SixteenLeaf2x15.rows.map Prod.fst = g47.2 := SixteenLeaf2x15.linked
theorem ok47 : KeyGroups.fits g47 = true := by decide +kernel
def g48 : KeyGroups.Group := (10957568507084473419, SixteenLeaf0x11.keys)
theorem link48 : SixteenLeaf0x11.rows.map Prod.fst = g48.2 := SixteenLeaf0x11.linked
theorem ok48 : KeyGroups.fits g48 = true := by decide +kernel
def g49 : KeyGroups.Group := (10967693909664662603, SixteenLeaf2x16.keys)
theorem link49 : SixteenLeaf2x16.rows.map Prod.fst = g49.2 := SixteenLeaf2x16.linked
theorem ok49 : KeyGroups.fits g49 = true := by decide +kernel
def g50 : KeyGroups.Group := (11529508111061025867, SixteenLeaf1x10.keys)
theorem link50 : SixteenLeaf1x10.rows.map Prod.fst = g50.2 := SixteenLeaf1x10.linked
theorem ok50 : KeyGroups.fits g50 = true := by decide +kernel
def g51 : KeyGroups.Group := (11534029259387896907, SixteenLeaf0x12.keys)
theorem link51 : SixteenLeaf0x12.rows.map Prod.fst = g51.2 := SixteenLeaf0x12.linked
theorem ok51 : KeyGroups.fits g51 = true := by decide +kernel
def g52 : KeyGroups.Group := (11544154661968086091, SixteenLeaf2x17.keys)
theorem link52 : SixteenLeaf2x17.rows.map Prod.fst = g52.2 := SixteenLeaf2x17.linked
theorem ok52 : KeyGroups.fits g52 = true := by decide +kernel
def g53 : KeyGroups.Group := (12105968863364449355, SixteenLeaf1x11.keys)
theorem link53 : SixteenLeaf1x11.rows.map Prod.fst = g53.2 := SixteenLeaf1x11.linked
theorem ok53 : KeyGroups.fits g53 = true := by decide +kernel
def g54 : KeyGroups.Group := (12110490011691320395, SixteenLeaf0x13.keys)
theorem link54 : SixteenLeaf0x13.rows.map Prod.fst = g54.2 := SixteenLeaf0x13.linked
theorem ok54 : KeyGroups.fits g54 = true := by decide +kernel
def g55 : KeyGroups.Group := (12111606024583447627, SixteenLeaf3x11.keys)
theorem link55 : SixteenLeaf3x11.rows.map Prod.fst = g55.2 := SixteenLeaf3x11.linked
theorem ok55 : KeyGroups.fits g55 = true := by decide +kernel
def g56 : KeyGroups.Group := (12120615414271509579, SixteenLeaf2x18.keys)
theorem link56 : SixteenLeaf2x18.rows.map Prod.fst = g56.2 := SixteenLeaf2x18.linked
theorem ok56 : KeyGroups.fits g56 = true := by decide +kernel
def g57 : KeyGroups.Group := (12686950763994743883, SixteenLeaf0x14.keys)
theorem link57 : SixteenLeaf0x14.rows.map Prod.fst = g57.2 := SixteenLeaf0x14.linked
theorem ok57 : KeyGroups.fits g57 = true := by decide +kernel
def g58 : KeyGroups.Group := (12697076166574933067, SixteenLeaf2x19.keys)
theorem link58 : SixteenLeaf2x19.rows.map Prod.fst = g58.2 := SixteenLeaf2x19.linked
theorem ok58 : KeyGroups.fits g58 = true := by decide +kernel
def g59 : KeyGroups.Group := (13263411516298167371, SixteenLeaf0x15.keys)
theorem link59 : SixteenLeaf0x15.rows.map Prod.fst = g59.2 := SixteenLeaf0x15.linked
theorem ok59 : KeyGroups.fits g59 = true := by decide +kernel
def g60 : KeyGroups.Group := (13273536918878356555, SixteenLeaf2x20.keys)
theorem link60 : SixteenLeaf2x20.rows.map Prod.fst = g60.2 := SixteenLeaf2x20.linked
theorem ok60 : KeyGroups.fits g60 = true := by decide +kernel
def g61 : KeyGroups.Group := (13840988281493718091, SixteenLeaf3x12.keys)
theorem link61 : SixteenLeaf3x12.rows.map Prod.fst = g61.2 := SixteenLeaf3x12.linked
theorem ok61 : KeyGroups.fits g61 = true := by decide +kernel
def g62 : KeyGroups.Group := (14129218657645429835, SixteenLeaf3x13.keys)
theorem link62 : SixteenLeaf3x13.rows.map Prod.fst = g62.2 := SixteenLeaf3x13.linked
theorem ok62 : KeyGroups.fits g62 = true := by decide +kernel
def g63 : KeyGroups.Group := (18452674299921105995, SixteenLeaf3x14.keys)
theorem link63 : SixteenLeaf3x14.rows.map Prod.fst = g63.2 := SixteenLeaf3x14.linked
theorem ok63 : KeyGroups.fits g63 = true := by decide +kernel
def g64 : KeyGroups.Group := (18461683689609167947, SixteenLeaf2x21.keys)
theorem link64 : SixteenLeaf2x21.rows.map Prod.fst = g64.2 := SixteenLeaf2x21.linked
theorem ok64 : KeyGroups.fits g64 = true := by decide +kernel
def g65 : KeyGroups.Group := (20758517309134799947, SixteenLeaf3x15.keys)
theorem link65 : SixteenLeaf3x15.rows.map Prod.fst = g65.2 := SixteenLeaf3x15.linked
theorem ok65 : KeyGroups.fits g65 = true := by decide +kernel
def g66 : KeyGroups.Group := (20767526698822861899, SixteenLeaf2x22.keys)
theorem link66 : SixteenLeaf2x22.rows.map Prod.fst = g66.2 := SixteenLeaf2x22.linked
theorem ok66 : KeyGroups.fits g66 = true := by decide +kernel
def g67 : KeyGroups.Group := (23064360318348493899, SixteenLeaf3x16.keys)
theorem link67 : SixteenLeaf3x16.rows.map Prod.fst = g67.2 := SixteenLeaf3x16.linked
theorem ok67 : KeyGroups.fits g67 = true := by decide +kernel
def g68 : KeyGroups.Group := (23073369708036555851, SixteenLeaf2x23.keys)
theorem link68 : SixteenLeaf2x23.rows.map Prod.fst = g68.2 := SixteenLeaf2x23.linked
theorem ok68 : KeyGroups.fits g68 = true := by decide +kernel
def g69 : KeyGroups.Group := (25370203327562187851, SixteenLeaf3x17.keys)
theorem link69 : SixteenLeaf3x17.rows.map Prod.fst = g69.2 := SixteenLeaf3x17.linked
theorem ok69 : KeyGroups.fits g69 = true := by decide +kernel
def g70 : KeyGroups.Group := (27670409175556883531, SixteenLeaf1x12.keys)
theorem link70 : SixteenLeaf1x12.rows.map Prod.fst = g70.2 := SixteenLeaf1x12.linked
theorem ok70 : KeyGroups.fits g70 = true := by decide +kernel
def g71 : KeyGroups.Group := (28246869927860307019, SixteenLeaf1x13.keys)
theorem link71 : SixteenLeaf1x13.rows.map Prod.fst = g71.2 := SixteenLeaf1x13.linked
theorem ok71 : KeyGroups.fits g71 = true := by decide +kernel
def g72 : KeyGroups.Group := (36893781212411659339, SixteenLeaf1x14.keys)
theorem link72 : SixteenLeaf1x14.rows.map Prod.fst = g72.2 := SixteenLeaf1x14.linked
theorem ok72 : KeyGroups.fits g72 = true := by decide +kernel
def g73 : KeyGroups.Group := (36908427763318719563, SixteenLeaf2x24.keys)
theorem link73 : SixteenLeaf2x24.rows.map Prod.fst = g73.2 := SixteenLeaf2x24.linked
theorem ok73 : KeyGroups.fits g73 = true := by decide +kernel
def g74 : KeyGroups.Group := (37470241964715082827, SixteenLeaf1x15.keys)
theorem link74 : SixteenLeaf1x15.rows.map Prod.fst = g74.2 := SixteenLeaf1x15.linked
theorem ok74 : KeyGroups.fits g74 = true := by decide +kernel
def g75 : KeyGroups.Group := (37475879125934081099, SixteenLeaf3x18.keys)
theorem link75 : SixteenLeaf3x18.rows.map Prod.fst = g75.2 := SixteenLeaf3x18.linked
theorem ok75 : KeyGroups.fits g75 = true := by decide +kernel
def g76 : KeyGroups.Group := (37484888515622143051, SixteenLeaf2x25.keys)
theorem link76 : SixteenLeaf2x25.rows.map Prod.fst = g76.2 := SixteenLeaf2x25.linked
theorem ok76 : KeyGroups.fits g76 = true := by decide +kernel
def g77 : KeyGroups.Group := (38046702717018506315, SixteenLeaf1x16.keys)
theorem link77 : SixteenLeaf1x16.rows.map Prod.fst = g77.2 := SixteenLeaf1x16.linked
theorem ok77 : KeyGroups.fits g77 = true := by decide +kernel
def g78 : KeyGroups.Group := (38051223865345377355, SixteenLeaf0x16.keys)
theorem link78 : SixteenLeaf0x16.rows.map Prod.fst = g78.2 := SixteenLeaf0x16.linked
theorem ok78 : KeyGroups.fits g78 = true := by decide +kernel
def g79 : KeyGroups.Group := (38623163469321929803, SixteenLeaf1x17.keys)
theorem link79 : SixteenLeaf1x17.rows.map Prod.fst = g79.2 := SixteenLeaf1x17.linked
theorem ok79 : KeyGroups.fits g79 = true := by decide +kernel
def g80 : KeyGroups.Group := (38627684617648800843, SixteenLeaf0x17.keys)
theorem link80 : SixteenLeaf0x17.rows.map Prod.fst = g80.2 := SixteenLeaf0x17.linked
theorem ok80 : KeyGroups.fits g80 = true := by decide +kernel
def g81 : KeyGroups.Group := (39199624221625353291, SixteenLeaf1x18.keys)
theorem link81 : SixteenLeaf1x18.rows.map Prod.fst = g81.2 := SixteenLeaf1x18.linked
theorem ok81 : KeyGroups.fits g81 = true := by decide +kernel
def g82 : KeyGroups.Group := (39214270772532413515, SixteenLeaf2x26.keys)
theorem link82 : SixteenLeaf2x26.rows.map Prod.fst = g82.2 := SixteenLeaf2x26.linked
theorem ok82 : KeyGroups.fits g82 = true := by decide +kernel
def g83 : KeyGroups.Group := (39776084973928776779, SixteenLeaf1x19.keys)
theorem link83 : SixteenLeaf1x19.rows.map Prod.fst = g83.2 := SixteenLeaf1x19.linked
theorem ok83 : KeyGroups.fits g83 = true := by decide +kernel
def g84 : KeyGroups.Group := (39781722135147775051, SixteenLeaf3x19.keys)
theorem link84 : SixteenLeaf3x19.rows.map Prod.fst = g84.2 := SixteenLeaf3x19.linked
theorem ok84 : KeyGroups.fits g84 = true := by decide +kernel
def g85 : KeyGroups.Group := (39790731524835837003, SixteenLeaf2x27.keys)
theorem link85 : SixteenLeaf2x27.rows.map Prod.fst = g85.2 := SixteenLeaf2x27.linked
theorem ok85 : KeyGroups.fits g85 = true := by decide +kernel
def g86 : KeyGroups.Group := (40352545726232200267, SixteenLeaf1x20.keys)
theorem link86 : SixteenLeaf1x20.rows.map Prod.fst = g86.2 := SixteenLeaf1x20.linked
theorem ok86 : KeyGroups.fits g86 = true := by decide +kernel
def g87 : KeyGroups.Group := (40357066874559071307, SixteenLeaf0x18.keys)
theorem link87 : SixteenLeaf0x18.rows.map Prod.fst = g87.2 := SixteenLeaf0x18.linked
theorem ok87 : KeyGroups.fits g87 = true := by decide +kernel
def g88 : KeyGroups.Group := (40929006478535623755, SixteenLeaf1x21.keys)
theorem link88 : SixteenLeaf1x21.rows.map Prod.fst = g88.2 := SixteenLeaf1x21.linked
theorem ok88 : KeyGroups.fits g88 = true := by decide +kernel
def g89 : KeyGroups.Group := (40933527626862494795, SixteenLeaf0x19.keys)
theorem link89 : SixteenLeaf0x19.rows.map Prod.fst = g89.2 := SixteenLeaf0x19.linked
theorem ok89 : KeyGroups.fits g89 = true := by decide +kernel
def g90 : KeyGroups.Group := (46117153249266435147, SixteenLeaf1x22.keys)
theorem link90 : SixteenLeaf1x22.rows.map Prod.fst = g90.2 := SixteenLeaf1x22.linked
theorem ok90 : KeyGroups.fits g90 = true := by decide +kernel
def g91 : KeyGroups.Group := (46693614001569858635, SixteenLeaf1x23.keys)
theorem link91 : SixteenLeaf1x23.rows.map Prod.fst = g91.2 := SixteenLeaf1x23.linked
theorem ok91 : KeyGroups.fits g91 = true := by decide +kernel
def g92 : KeyGroups.Group := (46699251162788856907, SixteenLeaf3x20.keys)
theorem link92 : SixteenLeaf3x20.rows.map Prod.fst = g92.2 := SixteenLeaf3x20.linked
theorem ok92 : KeyGroups.fits g92 = true := by decide +kernel
def g93 : KeyGroups.Group := (48422996258480129099, SixteenLeaf1x24.keys)
theorem link93 : SixteenLeaf1x24.rows.map Prod.fst = g93.2 := SixteenLeaf1x24.linked
theorem ok93 : KeyGroups.fits g93 = true := by decide +kernel
def g94 : KeyGroups.Group := (48999457010783552587, SixteenLeaf1x25.keys)
theorem link94 : SixteenLeaf1x25.rows.map Prod.fst = g94.2 := SixteenLeaf1x25.linked
theorem ok94 : KeyGroups.fits g94 = true := by decide +kernel
def g95 : KeyGroups.Group := (49005094172002550859, SixteenLeaf3x21.keys)
theorem link95 : SixteenLeaf3x21.rows.map Prod.fst = g95.2 := SixteenLeaf3x21.linked
theorem ok95 : KeyGroups.fits g95 = true := by decide +kernel
def g96 : KeyGroups.Group := (49580438911413847115, SixteenLeaf0x20.keys)
theorem link96 : SixteenLeaf0x20.rows.map Prod.fst = g96.2 := SixteenLeaf0x20.linked
theorem ok96 : KeyGroups.fits g96 = true := by decide +kernel
def g97 : KeyGroups.Group := (50156899663717270603, SixteenLeaf0x21.keys)
theorem link97 : SixteenLeaf0x21.rows.map Prod.fst = g97.2 := SixteenLeaf0x21.linked
theorem ok97 : KeyGroups.fits g97 = true := by decide +kernel
def g98 : KeyGroups.Group := (55346162447340209227, SixteenLeaf3x22.keys)
theorem link98 : SixteenLeaf3x22.rows.map Prod.fst = g98.2 := SixteenLeaf3x22.linked
theorem ok98 : KeyGroups.fits g98 = true := by decide +kernel
def g99 : KeyGroups.Group := (57652005456553903179, SixteenLeaf3x23.keys)
theorem link99 : SixteenLeaf3x23.rows.map Prod.fst = g99.2 := SixteenLeaf3x23.linked
theorem ok99 : KeyGroups.fits g99 = true := by decide +kernel
def groups := [g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14, g15, g16, g17, g18, g19, g20, g21, g22, g23, g24, g25, g26, g27, g28, g29, g30, g31, g32, g33, g34, g35, g36, g37, g38, g39, g40, g41, g42, g43, g44, g45, g46, g47, g48, g49, g50, g51, g52, g53, g54, g55, g56, g57, g58, g59, g60, g61, g62, g63, g64, g65, g66, g67, g68, g69, g70, g71, g72, g73, g74, g75, g76, g77, g78, g79, g80, g81, g82, g83, g84, g85, g86, g87, g88, g89, g90, g91, g92, g93, g94, g95, g96, g97, g98, g99]
theorem fits : groups.all KeyGroups.fits = true := by
  simp only [groups,List.all_cons,List.all_nil,Bool.true_and,ok0, ok1, ok2, ok3, ok4, ok5, ok6, ok7, ok8, ok9, ok10, ok11, ok12, ok13, ok14, ok15, ok16, ok17, ok18, ok19, ok20, ok21, ok22, ok23, ok24, ok25, ok26, ok27, ok28, ok29, ok30, ok31, ok32, ok33, ok34, ok35, ok36, ok37, ok38, ok39, ok40, ok41, ok42, ok43, ok44, ok45, ok46, ok47, ok48, ok49, ok50, ok51, ok52, ok53, ok54, ok55, ok56, ok57, ok58, ok59, ok60, ok61, ok62, ok63, ok64, ok65, ok66, ok67, ok68, ok69, ok70, ok71, ok72, ok73, ok74, ok75, ok76, ok77, ok78, ok79, ok80, ok81, ok82, ok83, ok84, ok85, ok86, ok87, ok88, ok89, ok90, ok91, ok92, ok93, ok94, ok95, ok96, ok97, ok98, ok99]
end FreshGroups
