import AtlasRoots
import MergeKeys
namespace AtlasGroups
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def g0 : KeyGroups.Group := (874663123551307, AtlasLeaf2x0.keys)
theorem link0 : AtlasLeaf2x0.rows.map Prod.fst = g0.2 := AtlasLeaf2x0.linked
theorem ok0 : KeyGroups.fits g0 = true := by decide +kernel
def g1 : KeyGroups.Group := (1708101544641611, AtlasLeaf1x0.keys)
theorem link1 : AtlasLeaf1x0.rows.map Prod.fst = g1.2 := AtlasLeaf1x0.linked
theorem ok1 : KeyGroups.fits g1 = true := by decide +kernel
def g2 : KeyGroups.Group := (4796634555155531, AtlasLeaf0x0.keys)
theorem link2 : AtlasLeaf0x0.rows.map Prod.fst = g2.2 := AtlasLeaf0x0.linked
theorem ok2 : KeyGroups.fits g2 = true := by decide +kernel
def g3 : KeyGroups.Group := (7618793643902027, AtlasLeaf4x0.keys)
theorem link3 : AtlasLeaf4x0.rows.map Prod.fst = g3.2 := AtlasLeaf4x0.linked
theorem ok3 : KeyGroups.fits g3 = true := by decide +kernel
def g4 : KeyGroups.Group := (9309021131965515, AtlasLeaf6x0.keys)
theorem link4 : AtlasLeaf6x0.rows.map Prod.fst = g4.2 := AtlasLeaf6x0.linked
theorem ok4 : KeyGroups.fits g4 = true := by decide +kernel
def g5 : KeyGroups.Group := (9870867295568971, AtlasLeaf7x0.keys)
theorem link5 : AtlasLeaf7x0.rows.map Prod.fst = g5.2 := AtlasLeaf7x0.linked
theorem ok5 : KeyGroups.fits g5 = true := by decide +kernel
def g6 : KeyGroups.Group := (9873066318824523, AtlasLeaf5x0.keys)
theorem link6 : AtlasLeaf5x0.rows.map Prod.fst = g6.2 := AtlasLeaf5x0.linked
theorem ok6 : KeyGroups.fits g6 = true := by decide +kernel
def g7 : KeyGroups.Group := (27727633023173707, AtlasLeaf3x0.keys)
theorem link7 : AtlasLeaf3x0.rows.map Prod.fst = g7.2 := AtlasLeaf3x0.linked
theorem ok7 : KeyGroups.fits g7 = true := by decide +kernel
def g8 : KeyGroups.Group := (171842821099029579, AtlasLeaf3x1.keys)
theorem link8 : AtlasLeaf3x1.rows.map Prod.fst = g8.2 := AtlasLeaf3x1.linked
theorem ok8 : KeyGroups.fits g8 = true := by decide +kernel
def g9 : KeyGroups.Group := (289105039275263051, AtlasLeaf2x1.keys)
theorem link9 : AtlasLeaf2x1.rows.map Prod.fst = g9.2 := AtlasLeaf2x1.linked
theorem ok9 : KeyGroups.fits g9 = true := by decide +kernel
def g10 : KeyGroups.Group := (295849169795613771, AtlasLeaf4x1.keys)
theorem link10 : AtlasLeaf4x1.rows.map Prod.fst = g10.2 := AtlasLeaf4x1.linked
theorem ok10 : KeyGroups.fits g10 = true := by decide +kernel
def g11 : KeyGroups.Group := (298101243447280715, AtlasLeaf7x1.keys)
theorem link11 : AtlasLeaf7x1.rows.map Prod.fst = g11.2 := AtlasLeaf7x1.linked
theorem ok11 : KeyGroups.fits g11 = true := by decide +kernel
def g12 : KeyGroups.Group := (298103442470536267, AtlasLeaf5x1.keys)
theorem link12 : AtlasLeaf5x1.rows.map Prod.fst = g12.2 := AtlasLeaf5x1.linked
theorem ok12 : KeyGroups.fits g12 = true := by decide +kernel
def g13 : KeyGroups.Group := (315958009174885451, AtlasLeaf3x2.keys)
theorem link13 : AtlasLeaf3x2.rows.map Prod.fst = g13.2 := AtlasLeaf3x2.linked
theorem ok13 : KeyGroups.fits g13 = true := by decide +kernel
def g14 : KeyGroups.Group := (577335415426974795, AtlasLeaf2x2.keys)
theorem link14 : AtlasLeaf2x2.rows.map Prod.fst = g14.2 := AtlasLeaf2x2.linked
theorem ok14 : KeyGroups.fits g14 = true := by decide +kernel
def g15 : KeyGroups.Group := (578168853848065099, AtlasLeaf1x1.keys)
theorem link15 : AtlasLeaf1x1.rows.map Prod.fst = g15.2 := AtlasLeaf1x1.linked
theorem ok15 : KeyGroups.fits g15 = true := by decide +kernel
def g16 : KeyGroups.Group := (581257386858579019, AtlasLeaf0x1.keys)
theorem link16 : AtlasLeaf0x1.rows.map Prod.fst = g16.2 := AtlasLeaf0x1.linked
theorem ok16 : KeyGroups.fits g16 = true := by decide +kernel
def g17 : KeyGroups.Group := (585769773435389003, AtlasLeaf6x1.keys)
theorem link17 : AtlasLeaf6x1.rows.map Prod.fst = g17.2 := AtlasLeaf6x1.linked
theorem ok17 : KeyGroups.fits g17 = true := by decide +kernel
def g18 : KeyGroups.Group := (604188385326597195, AtlasLeaf3x3.keys)
theorem link18 : AtlasLeaf3x3.rows.map Prod.fst = g18.2 := AtlasLeaf3x3.linked
theorem ok18 : KeyGroups.fits g18 = true := by decide +kernel
def g19 : KeyGroups.Group := (872309922099037259, AtlasLeaf4x2.keys)
theorem link19 : AtlasLeaf4x2.rows.map Prod.fst = g19.2 := AtlasLeaf4x2.linked
theorem ok19 : KeyGroups.fits g19 = true := by decide +kernel
def g20 : KeyGroups.Group := (892418761478308939, AtlasLeaf3x4.keys)
theorem link20 : AtlasLeaf3x4.rows.map Prod.fst = g20.2 := AtlasLeaf3x4.linked
theorem ok20 : KeyGroups.fits g20 = true := by decide +kernel
def g21 : KeyGroups.Group := (1153796167730398283, AtlasLeaf2x3.keys)
theorem link21 : AtlasLeaf2x3.rows.map Prod.fst = g21.2 := AtlasLeaf2x3.linked
theorem ok21 : KeyGroups.fits g21 = true := by decide +kernel
def g22 : KeyGroups.Group := (1154629606151488587, AtlasLeaf1x2.keys)
theorem link22 : AtlasLeaf1x2.rows.map Prod.fst = g22.2 := AtlasLeaf1x2.linked
theorem ok22 : KeyGroups.fits g22 = true := by decide +kernel
def g23 : KeyGroups.Group := (1157718139162002507, AtlasLeaf0x2.keys)
theorem link23 : AtlasLeaf0x2.rows.map Prod.fst = g23.2 := AtlasLeaf0x2.linked
theorem ok23 : KeyGroups.fits g23 = true := by decide +kernel
def g24 : KeyGroups.Group := (1160540298250749003, AtlasLeaf4x3.keys)
theorem link24 : AtlasLeaf4x3.rows.map Prod.fst = g24.2 := AtlasLeaf4x3.linked
theorem ok24 : KeyGroups.fits g24 = true := by decide +kernel
def g25 : KeyGroups.Group := (1162230525738812491, AtlasLeaf6x2.keys)
theorem link25 : AtlasLeaf6x2.rows.map Prod.fst = g25.2 := AtlasLeaf6x2.linked
theorem ok25 : KeyGroups.fits g25 = true := by decide +kernel
def g26 : KeyGroups.Group := (1162792371902415947, AtlasLeaf7x2.keys)
theorem link26 : AtlasLeaf7x2.rows.map Prod.fst = g26.2 := AtlasLeaf7x2.linked
theorem ok26 : KeyGroups.fits g26 = true := by decide +kernel
def g27 : KeyGroups.Group := (1162794570925671499, AtlasLeaf5x2.keys)
theorem link27 : AtlasLeaf5x2.rows.map Prod.fst = g27.2 := AtlasLeaf5x2.linked
theorem ok27 : KeyGroups.fits g27 = true := by decide +kernel
def g28 : KeyGroups.Group := (1180649137630020683, AtlasLeaf3x5.keys)
theorem link28 : AtlasLeaf3x5.rows.map Prod.fst = g28.2 := AtlasLeaf3x5.linked
theorem ok28 : KeyGroups.fits g28 = true := by decide +kernel
def g29 : KeyGroups.Group := (1324764325705876555, AtlasLeaf3x6.keys)
theorem link29 : AtlasLeaf3x6.rows.map Prod.fst = g29.2 := AtlasLeaf3x6.linked
theorem ok29 : KeyGroups.fits g29 = true := by decide +kernel
def g30 : KeyGroups.Group := (1448770674402460747, AtlasLeaf4x4.keys)
theorem link30 : AtlasLeaf4x4.rows.map Prod.fst = g30.2 := AtlasLeaf4x4.linked
theorem ok30 : KeyGroups.fits g30 = true := by decide +kernel
def g31 : KeyGroups.Group := (1451022748054127691, AtlasLeaf7x3.keys)
theorem link31 : AtlasLeaf7x3.rows.map Prod.fst = g31.2 := AtlasLeaf7x3.linked
theorem ok31 : KeyGroups.fits g31 = true := by decide +kernel
def g32 : KeyGroups.Group := (1451024947077383243, AtlasLeaf5x3.keys)
theorem link32 : AtlasLeaf5x3.rows.map Prod.fst = g32.2 := AtlasLeaf5x3.linked
theorem ok32 : KeyGroups.fits g32 = true := by decide +kernel
def g33 : KeyGroups.Group := (1468879513781732427, AtlasLeaf3x7.keys)
theorem link33 : AtlasLeaf3x7.rows.map Prod.fst = g33.2 := AtlasLeaf3x7.linked
theorem ok33 : KeyGroups.fits g33 = true := by decide +kernel
def g34 : KeyGroups.Group := (1730256920033821771, AtlasLeaf2x4.keys)
theorem link34 : AtlasLeaf2x4.rows.map Prod.fst = g34.2 := AtlasLeaf2x4.linked
theorem ok34 : KeyGroups.fits g34 = true := by decide +kernel
def g35 : KeyGroups.Group := (1731090358454912075, AtlasLeaf1x3.keys)
theorem link35 : AtlasLeaf1x3.rows.map Prod.fst = g35.2 := AtlasLeaf1x3.linked
theorem ok35 : KeyGroups.fits g35 = true := by decide +kernel
def g36 : KeyGroups.Group := (1734178891465425995, AtlasLeaf0x3.keys)
theorem link36 : AtlasLeaf0x3.rows.map Prod.fst = g36.2 := AtlasLeaf0x3.linked
theorem ok36 : KeyGroups.fits g36 = true := by decide +kernel
def g37 : KeyGroups.Group := (1738691278042235979, AtlasLeaf6x3.keys)
theorem link37 : AtlasLeaf6x3.rows.map Prod.fst = g37.2 := AtlasLeaf6x3.linked
theorem ok37 : KeyGroups.fits g37 = true := by decide +kernel
def g38 : KeyGroups.Group := (1757109889933444171, AtlasLeaf3x8.keys)
theorem link38 : AtlasLeaf3x8.rows.map Prod.fst = g38.2 := AtlasLeaf3x8.linked
theorem ok38 : KeyGroups.fits g38 = true := by decide +kernel
def g39 : KeyGroups.Group := (2306717672337245259, AtlasLeaf2x5.keys)
theorem link39 : AtlasLeaf2x5.rows.map Prod.fst = g39.2 := AtlasLeaf2x5.linked
theorem ok39 : KeyGroups.fits g39 = true := by decide +kernel
def g40 : KeyGroups.Group := (2307551110758335563, AtlasLeaf1x4.keys)
theorem link40 : AtlasLeaf1x4.rows.map Prod.fst = g40.2 := AtlasLeaf1x4.linked
theorem ok40 : KeyGroups.fits g40 = true := by decide +kernel
def g41 : KeyGroups.Group := (2310639643768849483, AtlasLeaf0x4.keys)
theorem link41 : AtlasLeaf0x4.rows.map Prod.fst = g41.2 := AtlasLeaf0x4.linked
theorem ok41 : KeyGroups.fits g41 = true := by decide +kernel
def g42 : KeyGroups.Group := (2313461802857595979, AtlasLeaf4x5.keys)
theorem link42 : AtlasLeaf4x5.rows.map Prod.fst = g42.2 := AtlasLeaf4x5.linked
theorem ok42 : KeyGroups.fits g42 = true := by decide +kernel
def g43 : KeyGroups.Group := (2315152030345659467, AtlasLeaf6x4.keys)
theorem link43 : AtlasLeaf6x4.rows.map Prod.fst = g43.2 := AtlasLeaf6x4.linked
theorem ok43 : KeyGroups.fits g43 = true := by decide +kernel
def g44 : KeyGroups.Group := (2315713876509262923, AtlasLeaf7x4.keys)
theorem link44 : AtlasLeaf7x4.rows.map Prod.fst = g44.2 := AtlasLeaf7x4.linked
theorem ok44 : KeyGroups.fits g44 = true := by decide +kernel
def g45 : KeyGroups.Group := (2315716075532518475, AtlasLeaf5x4.keys)
theorem link45 : AtlasLeaf5x4.rows.map Prod.fst = g45.2 := AtlasLeaf5x4.linked
theorem ok45 : KeyGroups.fits g45 = true := by decide +kernel
def g46 : KeyGroups.Group := (2601692179009307723, AtlasLeaf4x6.keys)
theorem link46 : AtlasLeaf4x6.rows.map Prod.fst = g46.2 := AtlasLeaf4x6.linked
theorem ok46 : KeyGroups.fits g46 = true := by decide +kernel
def g47 : KeyGroups.Group := (2883178424640668747, AtlasLeaf2x6.keys)
theorem link47 : AtlasLeaf2x6.rows.map Prod.fst = g47.2 := AtlasLeaf2x6.linked
theorem ok47 : KeyGroups.fits g47 = true := by decide +kernel
def g48 : KeyGroups.Group := (2887100396072272971, AtlasLeaf0x5.keys)
theorem link48 : AtlasLeaf0x5.rows.map Prod.fst = g48.2 := AtlasLeaf0x5.linked
theorem ok48 : KeyGroups.fits g48 = true := by decide +kernel
def g49 : KeyGroups.Group := (2891612782649082955, AtlasLeaf6x5.keys)
theorem link49 : AtlasLeaf6x5.rows.map Prod.fst = g49.2 := AtlasLeaf6x5.linked
theorem ok49 : KeyGroups.fits g49 = true := by decide +kernel
def g50 : KeyGroups.Group := (3178152931312731211, AtlasLeaf4x7.keys)
theorem link50 : AtlasLeaf4x7.rows.map Prod.fst = g50.2 := AtlasLeaf4x7.linked
theorem ok50 : KeyGroups.fits g50 = true := by decide +kernel
def g51 : KeyGroups.Group := (3459639176944092235, AtlasLeaf2x7.keys)
theorem link51 : AtlasLeaf2x7.rows.map Prod.fst = g51.2 := AtlasLeaf2x7.linked
theorem ok51 : KeyGroups.fits g51 = true := by decide +kernel
def g52 : KeyGroups.Group := (3460472615365182539, AtlasLeaf1x5.keys)
theorem link52 : AtlasLeaf1x5.rows.map Prod.fst = g52.2 := AtlasLeaf1x5.linked
theorem ok52 : KeyGroups.fits g52 = true := by decide +kernel
def g53 : KeyGroups.Group := (3463561148375696459, AtlasLeaf0x6.keys)
theorem link53 : AtlasLeaf0x6.rows.map Prod.fst = g53.2 := AtlasLeaf0x6.linked
theorem ok53 : KeyGroups.fits g53 = true := by decide +kernel
def g54 : KeyGroups.Group := (3466383307464442955, AtlasLeaf4x8.keys)
theorem link54 : AtlasLeaf4x8.rows.map Prod.fst = g54.2 := AtlasLeaf4x8.linked
theorem ok54 : KeyGroups.fits g54 = true := by decide +kernel
def g55 : KeyGroups.Group := (3468073534952506443, AtlasLeaf6x6.keys)
theorem link55 : AtlasLeaf6x6.rows.map Prod.fst = g55.2 := AtlasLeaf6x6.linked
theorem ok55 : KeyGroups.fits g55 = true := by decide +kernel
def g56 : KeyGroups.Group := (3468635381116109899, AtlasLeaf7x5.keys)
theorem link56 : AtlasLeaf7x5.rows.map Prod.fst = g56.2 := AtlasLeaf7x5.linked
theorem ok56 : KeyGroups.fits g56 = true := by decide +kernel
def g57 : KeyGroups.Group := (3468637580139365451, AtlasLeaf5x5.keys)
theorem link57 : AtlasLeaf5x5.rows.map Prod.fst = g57.2 := AtlasLeaf5x5.linked
theorem ok57 : KeyGroups.fits g57 = true := by decide +kernel
def g58 : KeyGroups.Group := (3486492146843714635, AtlasLeaf3x9.keys)
theorem link58 : AtlasLeaf3x9.rows.map Prod.fst = g58.2 := AtlasLeaf3x9.linked
theorem ok58 : KeyGroups.fits g58 = true := by decide +kernel
def g59 : KeyGroups.Group := (3754613683616154699, AtlasLeaf4x9.keys)
theorem link59 : AtlasLeaf4x9.rows.map Prod.fst = g59.2 := AtlasLeaf4x9.linked
theorem ok59 : KeyGroups.fits g59 = true := by decide +kernel
def g60 : KeyGroups.Group := (4036099929247515723, AtlasLeaf2x8.keys)
theorem link60 : AtlasLeaf2x8.rows.map Prod.fst = g60.2 := AtlasLeaf2x8.linked
theorem ok60 : KeyGroups.fits g60 = true := by decide +kernel
def g61 : KeyGroups.Group := (4040021900679119947, AtlasLeaf0x7.keys)
theorem link61 : AtlasLeaf0x7.rows.map Prod.fst = g61.2 := AtlasLeaf0x7.linked
theorem ok61 : KeyGroups.fits g61 = true := by decide +kernel
def g62 : KeyGroups.Group := (4044534287255929931, AtlasLeaf6x7.keys)
theorem link62 : AtlasLeaf6x7.rows.map Prod.fst = g62.2 := AtlasLeaf6x7.linked
theorem ok62 : KeyGroups.fits g62 = true := by decide +kernel
def g63 : KeyGroups.Group := (4612560681550939211, AtlasLeaf2x9.keys)
theorem link63 : AtlasLeaf2x9.rows.map Prod.fst = g63.2 := AtlasLeaf2x9.linked
theorem ok63 : KeyGroups.fits g63 = true := by decide +kernel
def g64 : KeyGroups.Group := (4613394119972029515, AtlasLeaf1x6.keys)
theorem link64 : AtlasLeaf1x6.rows.map Prod.fst = g64.2 := AtlasLeaf1x6.linked
theorem ok64 : KeyGroups.fits g64 = true := by decide +kernel
def g65 : KeyGroups.Group := (4900791057702650955, AtlasLeaf2x10.keys)
theorem link65 : AtlasLeaf2x10.rows.map Prod.fst = g65.2 := AtlasLeaf2x10.linked
theorem ok65 : KeyGroups.fits g65 = true := by decide +kernel
def g66 : KeyGroups.Group := (4909787261874668619, AtlasLeaf7x6.keys)
theorem link66 : AtlasLeaf7x6.rows.map Prod.fst = g66.2 := AtlasLeaf7x6.linked
theorem ok66 : KeyGroups.fits g66 = true := by decide +kernel
def g67 : KeyGroups.Group := (4909789460897924171, AtlasLeaf5x6.keys)
theorem link67 : AtlasLeaf5x6.rows.map Prod.fst = g67.2 := AtlasLeaf5x6.linked
theorem ok67 : KeyGroups.fits g67 = true := by decide +kernel
def g68 : KeyGroups.Group := (4927644027602273355, AtlasLeaf3x10.keys)
theorem link68 : AtlasLeaf3x10.rows.map Prod.fst = g68.2 := AtlasLeaf3x10.linked
theorem ok68 : KeyGroups.fits g68 = true := by decide +kernel
def g69 : KeyGroups.Group := (5189021433854362699, AtlasLeaf2x11.keys)
theorem link69 : AtlasLeaf2x11.rows.map Prod.fst = g69.2 := AtlasLeaf2x11.linked
theorem ok69 : KeyGroups.fits g69 = true := by decide +kernel
def g70 : KeyGroups.Group := (5189854872275453003, AtlasLeaf1x7.keys)
theorem link70 : AtlasLeaf1x7.rows.map Prod.fst = g70.2 := AtlasLeaf1x7.linked
theorem ok70 : KeyGroups.fits g70 = true := by decide +kernel
def g71 : KeyGroups.Group := (5504104779905696843, AtlasLeaf3x11.keys)
theorem link71 : AtlasLeaf3x11.rows.map Prod.fst = g71.2 := AtlasLeaf3x11.linked
theorem ok71 : KeyGroups.fits g71 = true := by decide +kernel
def g72 : KeyGroups.Group := (5765482186157786187, AtlasLeaf2x12.keys)
theorem link72 : AtlasLeaf2x12.rows.map Prod.fst = g72.2 := AtlasLeaf2x12.linked
theorem ok72 : KeyGroups.fits g72 = true := by decide +kernel
def g73 : KeyGroups.Group := (5766315624578876491, AtlasLeaf1x8.keys)
theorem link73 : AtlasLeaf1x8.rows.map Prod.fst = g73.2 := AtlasLeaf1x8.linked
theorem ok73 : KeyGroups.fits g73 = true := by decide +kernel
def g74 : KeyGroups.Group := (6062708766481515595, AtlasLeaf7x7.keys)
theorem link74 : AtlasLeaf7x7.rows.map Prod.fst = g74.2 := AtlasLeaf7x7.linked
theorem ok74 : KeyGroups.fits g74 = true := by decide +kernel
def g75 : KeyGroups.Group := (6062710965504771147, AtlasLeaf5x7.keys)
theorem link75 : AtlasLeaf5x7.rows.map Prod.fst = g75.2 := AtlasLeaf5x7.linked
theorem ok75 : KeyGroups.fits g75 = true := by decide +kernel
def g76 : KeyGroups.Group := (6918403690764633163, AtlasLeaf2x13.keys)
theorem link76 : AtlasLeaf2x13.rows.map Prod.fst = g76.2 := AtlasLeaf2x13.linked
theorem ok76 : KeyGroups.fits g76 = true := by decide +kernel
def g77 : KeyGroups.Group := (6925147821284983883, AtlasLeaf4x10.keys)
theorem link77 : AtlasLeaf4x10.rows.map Prod.fst = g77.2 := AtlasLeaf4x10.linked
theorem ok77 : KeyGroups.fits g77 = true := by decide +kernel
def g78 : KeyGroups.Group := (6926838048773047371, AtlasLeaf6x8.keys)
theorem link78 : AtlasLeaf6x8.rows.map Prod.fst = g78.2 := AtlasLeaf6x8.linked
theorem ok78 : KeyGroups.fits g78 = true := by decide +kernel
def g79 : KeyGroups.Group := (6927399894936650827, AtlasLeaf7x8.keys)
theorem link79 : AtlasLeaf7x8.rows.map Prod.fst = g79.2 := AtlasLeaf7x8.linked
theorem ok79 : KeyGroups.fits g79 = true := by decide +kernel
def g80 : KeyGroups.Group := (6927402093959906379, AtlasLeaf5x8.keys)
theorem link80 : AtlasLeaf5x8.rows.map Prod.fst = g80.2 := AtlasLeaf5x8.linked
theorem ok80 : KeyGroups.fits g80 = true := by decide +kernel
def g81 : KeyGroups.Group := (7213378197436695627, AtlasLeaf4x11.keys)
theorem link81 : AtlasLeaf4x11.rows.map Prod.fst = g81.2 := AtlasLeaf4x11.linked
theorem ok81 : KeyGroups.fits g81 = true := by decide +kernel
def g82 : KeyGroups.Group := (7494864443068056651, AtlasLeaf2x14.keys)
theorem link82 : AtlasLeaf2x14.rows.map Prod.fst = g82.2 := AtlasLeaf2x14.linked
theorem ok82 : KeyGroups.fits g82 = true := by decide +kernel
def g83 : KeyGroups.Group := (7503298801076470859, AtlasLeaf6x9.keys)
theorem link83 : AtlasLeaf6x9.rows.map Prod.fst = g83.2 := AtlasLeaf6x9.linked
theorem ok83 : KeyGroups.fits g83 = true := by decide +kernel
def g84 : KeyGroups.Group := (7789838949740119115, AtlasLeaf4x12.keys)
theorem link84 : AtlasLeaf4x12.rows.map Prod.fst = g84.2 := AtlasLeaf4x12.linked
theorem ok84 : KeyGroups.fits g84 = true := by decide +kernel
def g85 : KeyGroups.Group := (8071325195371480139, AtlasLeaf2x15.keys)
theorem link85 : AtlasLeaf2x15.rows.map Prod.fst = g85.2 := AtlasLeaf2x15.linked
theorem ok85 : KeyGroups.fits g85 = true := by decide +kernel
def g86 : KeyGroups.Group := (8078069325891830859, AtlasLeaf4x13.keys)
theorem link86 : AtlasLeaf4x13.rows.map Prod.fst = g86.2 := AtlasLeaf4x13.linked
theorem ok86 : KeyGroups.fits g86 = true := by decide +kernel
def g87 : KeyGroups.Group := (8079759553379894347, AtlasLeaf6x10.keys)
theorem link87 : AtlasLeaf6x10.rows.map Prod.fst = g87.2 := AtlasLeaf6x10.linked
theorem ok87 : KeyGroups.fits g87 = true := by decide +kernel
def g88 : KeyGroups.Group := (8080321399543497803, AtlasLeaf7x9.keys)
theorem link88 : AtlasLeaf7x9.rows.map Prod.fst = g88.2 := AtlasLeaf7x9.linked
theorem ok88 : KeyGroups.fits g88 = true := by decide +kernel
def g89 : KeyGroups.Group := (8080323598566753355, AtlasLeaf5x9.keys)
theorem link89 : AtlasLeaf5x9.rows.map Prod.fst = g89.2 := AtlasLeaf5x9.linked
theorem ok89 : KeyGroups.fits g89 = true := by decide +kernel
def g90 : KeyGroups.Group := (8366299702043542603, AtlasLeaf4x14.keys)
theorem link90 : AtlasLeaf4x14.rows.map Prod.fst = g90.2 := AtlasLeaf4x14.linked
theorem ok90 : KeyGroups.fits g90 = true := by decide +kernel
def g91 : KeyGroups.Group := (8656220305683317835, AtlasLeaf6x11.keys)
theorem link91 : AtlasLeaf6x11.rows.map Prod.fst = g91.2 := AtlasLeaf6x11.linked
theorem ok91 : KeyGroups.fits g91 = true := by decide +kernel
def g92 : KeyGroups.Group := (9225080138399417419, AtlasLeaf1x9.keys)
theorem link92 : AtlasLeaf1x9.rows.map Prod.fst = g92.2 := AtlasLeaf1x9.linked
theorem ok92 : KeyGroups.fits g92 = true := by decide +kernel
def g93 : KeyGroups.Group := (9228168671409931339, AtlasLeaf0x8.keys)
theorem link93 : AtlasLeaf0x8.rows.map Prod.fst = g93.2 := AtlasLeaf0x8.linked
theorem ok93 : KeyGroups.fits g93 = true := by decide +kernel
def g94 : KeyGroups.Group := (9230990830498677835, AtlasLeaf4x15.keys)
theorem link94 : AtlasLeaf4x15.rows.map Prod.fst = g94.2 := AtlasLeaf4x15.linked
theorem ok94 : KeyGroups.fits g94 = true := by decide +kernel
def g95 : KeyGroups.Group := (9233242904150344779, AtlasLeaf7x10.keys)
theorem link95 : AtlasLeaf7x10.rows.map Prod.fst = g95.2 := AtlasLeaf7x10.linked
theorem ok95 : KeyGroups.fits g95 = true := by decide +kernel
def g96 : KeyGroups.Group := (9233245103173600331, AtlasLeaf5x10.keys)
theorem link96 : AtlasLeaf5x10.rows.map Prod.fst = g96.2 := AtlasLeaf5x10.linked
theorem ok96 : KeyGroups.fits g96 = true := by decide +kernel
def g97 : KeyGroups.Group := (9395214857953805387, AtlasLeaf3x12.keys)
theorem link97 : AtlasLeaf3x12.rows.map Prod.fst = g97.2 := AtlasLeaf3x12.linked
theorem ok97 : KeyGroups.fits g97 = true := by decide +kernel
def g98 : KeyGroups.Group := (9521473280302056523, AtlasLeaf7x11.keys)
theorem link98 : AtlasLeaf7x11.rows.map Prod.fst = g98.2 := AtlasLeaf7x11.linked
theorem ok98 : KeyGroups.fits g98 = true := by decide +kernel
def g99 : KeyGroups.Group := (9521475479325312075, AtlasLeaf5x11.keys)
theorem link99 : AtlasLeaf5x11.rows.map Prod.fst = g99.2 := AtlasLeaf5x11.linked
theorem ok99 : KeyGroups.fits g99 = true := by decide +kernel
def g100 : KeyGroups.Group := (9801540890702840907, AtlasLeaf1x10.keys)
theorem link100 : AtlasLeaf1x10.rows.map Prod.fst = g100.2 := AtlasLeaf1x10.linked
theorem ok100 : KeyGroups.fits g100 = true := by decide +kernel
def g101 : KeyGroups.Group := (10383912335105524811, AtlasLeaf4x16.keys)
theorem link101 : AtlasLeaf4x16.rows.map Prod.fst = g101.2 := AtlasLeaf4x16.linked
theorem ok101 : KeyGroups.fits g101 = true := by decide +kernel
def g102 : KeyGroups.Group := (10386164408757191755, AtlasLeaf7x12.keys)
theorem link102 : AtlasLeaf7x12.rows.map Prod.fst = g102.2 := AtlasLeaf7x12.linked
theorem ok102 : KeyGroups.fits g102 = true := by decide +kernel
def g103 : KeyGroups.Group := (10386166607780447307, AtlasLeaf5x12.keys)
theorem link103 : AtlasLeaf5x12.rows.map Prod.fst = g103.2 := AtlasLeaf5x12.linked
theorem ok103 : KeyGroups.fits g103 = true := by decide +kernel
def g104 : KeyGroups.Group := (10674394784908903499, AtlasLeaf7x13.keys)
theorem link104 : AtlasLeaf7x13.rows.map Prod.fst = g104.2 := AtlasLeaf7x13.linked
theorem ok104 : KeyGroups.fits g104 = true := by decide +kernel
def g105 : KeyGroups.Group := (10674396983932159051, AtlasLeaf5x13.keys)
theorem link105 : AtlasLeaf5x13.rows.map Prod.fst = g105.2 := AtlasLeaf5x13.linked
theorem ok105 : KeyGroups.fits g105 = true := by decide +kernel
def g106 : KeyGroups.Group := (11530923147613111371, AtlasLeaf1x11.keys)
theorem link106 : AtlasLeaf1x11.rows.map Prod.fst = g106.2 := AtlasLeaf1x11.linked
theorem ok106 : KeyGroups.fits g106 = true := by decide +kernel
def g107 : KeyGroups.Group := (11534011680623625291, AtlasLeaf0x9.keys)
theorem link107 : AtlasLeaf0x9.rows.map Prod.fst = g107.2 := AtlasLeaf0x9.linked
theorem ok107 : KeyGroups.fits g107 = true := by decide +kernel
def g108 : KeyGroups.Group := (11536833839712371787, AtlasLeaf4x17.keys)
theorem link108 : AtlasLeaf4x17.rows.map Prod.fst = g108.2 := AtlasLeaf4x17.linked
theorem ok108 : KeyGroups.fits g108 = true := by decide +kernel
def g109 : KeyGroups.Group := (11539085913364038731, AtlasLeaf7x14.keys)
theorem link109 : AtlasLeaf7x14.rows.map Prod.fst = g109.2 := AtlasLeaf7x14.linked
theorem ok109 : KeyGroups.fits g109 = true := by decide +kernel
def g110 : KeyGroups.Group := (11539088112387294283, AtlasLeaf5x14.keys)
theorem link110 : AtlasLeaf5x14.rows.map Prod.fst = g110.2 := AtlasLeaf5x14.linked
theorem ok110 : KeyGroups.fits g110 = true := by decide +kernel
def g111 : KeyGroups.Group := (12689755344319218763, AtlasLeaf4x18.keys)
theorem link111 : AtlasLeaf4x18.rows.map Prod.fst = g111.2 := AtlasLeaf4x18.linked
theorem ok111 : KeyGroups.fits g111 = true := by decide +kernel
def g112 : KeyGroups.Group := (12692007417970885707, AtlasLeaf7x15.keys)
theorem link112 : AtlasLeaf7x15.rows.map Prod.fst = g112.2 := AtlasLeaf7x15.linked
theorem ok112 : KeyGroups.fits g112 = true := by decide +kernel
def g113 : KeyGroups.Group := (12692009616994141259, AtlasLeaf5x15.keys)
theorem link113 : AtlasLeaf5x15.rows.map Prod.fst = g113.2 := AtlasLeaf5x15.linked
theorem ok113 : KeyGroups.fits g113 = true := by decide +kernel
def g114 : KeyGroups.Group := (13835932718405715019, AtlasLeaf2x16.keys)
theorem link114 : AtlasLeaf2x16.rows.map Prod.fst = g114.2 := AtlasLeaf2x16.linked
theorem ok114 : KeyGroups.fits g114 = true := by decide +kernel
def g115 : KeyGroups.Group := (13836766156826805323, AtlasLeaf1x12.keys)
theorem link115 : AtlasLeaf1x12.rows.map Prod.fst = g115.2 := AtlasLeaf1x12.linked
theorem ok115 : KeyGroups.fits g115 = true := by decide +kernel
def g116 : KeyGroups.Group := (14124163094557426763, AtlasLeaf2x17.keys)
theorem link116 : AtlasLeaf2x17.rows.map Prod.fst = g116.2 := AtlasLeaf2x17.linked
theorem ok116 : KeyGroups.fits g116 = true := by decide +kernel
def g117 : KeyGroups.Group := (14133159298729444427, AtlasLeaf7x16.keys)
theorem link117 : AtlasLeaf7x16.rows.map Prod.fst = g117.2 := AtlasLeaf7x16.linked
theorem ok117 : KeyGroups.fits g117 = true := by decide +kernel
def g118 : KeyGroups.Group := (14133161497752699979, AtlasLeaf5x16.keys)
theorem link118 : AtlasLeaf5x16.rows.map Prod.fst = g118.2 := AtlasLeaf5x16.linked
theorem ok118 : KeyGroups.fits g118 = true := by decide +kernel
def g119 : KeyGroups.Group := (14412393470709138507, AtlasLeaf2x18.keys)
theorem link119 : AtlasLeaf2x18.rows.map Prod.fst = g119.2 := AtlasLeaf2x18.linked
theorem ok119 : KeyGroups.fits g119 = true := by decide +kernel
def g120 : KeyGroups.Group := (14413226909130228811, AtlasLeaf1x13.keys)
theorem link120 : AtlasLeaf1x13.rows.map Prod.fst = g120.2 := AtlasLeaf1x13.linked
theorem ok120 : KeyGroups.fits g120 = true := by decide +kernel
def g121 : KeyGroups.Group := (14988854223012561995, AtlasLeaf2x19.keys)
theorem link121 : AtlasLeaf2x19.rows.map Prod.fst = g121.2 := AtlasLeaf2x19.linked
theorem ok121 : KeyGroups.fits g121 = true := by decide +kernel
def g122 : KeyGroups.Group := (15286080803336291403, AtlasLeaf7x17.keys)
theorem link122 : AtlasLeaf7x17.rows.map Prod.fst = g122.2 := AtlasLeaf7x17.linked
theorem ok122 : KeyGroups.fits g122 = true := by decide +kernel
def g123 : KeyGroups.Group := (15286083002359546955, AtlasLeaf5x17.keys)
theorem link123 : AtlasLeaf5x17.rows.map Prod.fst = g123.2 := AtlasLeaf5x17.linked
theorem ok123 : KeyGroups.fits g123 = true := by decide +kernel
def g124 : KeyGroups.Group := (16141775727619408971, AtlasLeaf2x20.keys)
theorem link124 : AtlasLeaf2x20.rows.map Prod.fst = g124.2 := AtlasLeaf2x20.linked
theorem ok124 : KeyGroups.fits g124 = true := by decide +kernel
def g125 : KeyGroups.Group := (16148519858139759691, AtlasLeaf4x19.keys)
theorem link125 : AtlasLeaf4x19.rows.map Prod.fst = g125.2 := AtlasLeaf4x19.linked
theorem ok125 : KeyGroups.fits g125 = true := by decide +kernel
def g126 : KeyGroups.Group := (16718236479922832459, AtlasLeaf2x21.keys)
theorem link126 : AtlasLeaf2x21.rows.map Prod.fst = g126.2 := AtlasLeaf2x21.linked
theorem ok126 : KeyGroups.fits g126 = true := by decide +kernel
def g127 : KeyGroups.Group := (17294697232226255947, AtlasLeaf2x22.keys)
theorem link127 : AtlasLeaf2x22.rows.map Prod.fst = g127.2 := AtlasLeaf2x22.linked
theorem ok127 : KeyGroups.fits g127 = true := by decide +kernel
def g128 : KeyGroups.Group := (17301441362746606667, AtlasLeaf4x20.keys)
theorem link128 : AtlasLeaf4x20.rows.map Prod.fst = g128.2 := AtlasLeaf4x20.linked
theorem ok128 : KeyGroups.fits g128 = true := by decide +kernel
def g129 : KeyGroups.Group := (18448452175254193227, AtlasLeaf1x14.keys)
theorem link129 : AtlasLeaf1x14.rows.map Prod.fst = g129.2 := AtlasLeaf1x14.linked
theorem ok129 : KeyGroups.fits g129 = true := by decide +kernel
def g130 : KeyGroups.Group := (18451540708264707147, AtlasLeaf0x10.keys)
theorem link130 : AtlasLeaf0x10.rows.map Prod.fst = g130.2 := AtlasLeaf0x10.linked
theorem ok130 : KeyGroups.fits g130 = true := by decide +kernel
def g131 : KeyGroups.Group := (18456053094841517131, AtlasLeaf6x12.keys)
theorem link131 : AtlasLeaf6x12.rows.map Prod.fst = g131.2 := AtlasLeaf6x12.linked
theorem ok131 : KeyGroups.fits g131 = true := by decide +kernel
def g132 : KeyGroups.Group := (18456614941005120587, AtlasLeaf7x18.keys)
theorem link132 : AtlasLeaf7x18.rows.map Prod.fst = g132.2 := AtlasLeaf7x18.linked
theorem ok132 : KeyGroups.fits g132 = true := by decide +kernel
def g133 : KeyGroups.Group := (18456617140028376139, AtlasLeaf5x18.keys)
theorem link133 : AtlasLeaf5x18.rows.map Prod.fst = g133.2 := AtlasLeaf5x18.linked
theorem ok133 : KeyGroups.fits g133 = true := by decide +kernel
def g134 : KeyGroups.Group := (18618586894808581195, AtlasLeaf3x13.keys)
theorem link134 : AtlasLeaf3x13.rows.map Prod.fst = g134.2 := AtlasLeaf3x13.linked
theorem ok134 : KeyGroups.fits g134 = true := by decide +kernel
def g135 : KeyGroups.Group := (18742593243505165387, AtlasLeaf4x21.keys)
theorem link135 : AtlasLeaf4x21.rows.map Prod.fst = g135.2 := AtlasLeaf4x21.linked
theorem ok135 : KeyGroups.fits g135 = true := by decide +kernel
def g136 : KeyGroups.Group := (18762702082884437067, AtlasLeaf3x14.keys)
theorem link136 : AtlasLeaf3x14.rows.map Prod.fst = g136.2 := AtlasLeaf3x14.linked
theorem ok136 : KeyGroups.fits g136 = true := by decide +kernel
def g137 : KeyGroups.Group := (19028001460568130635, AtlasLeaf0x11.keys)
theorem link137 : AtlasLeaf0x11.rows.map Prod.fst = g137.2 := AtlasLeaf0x11.linked
theorem ok137 : KeyGroups.fits g137 = true := by decide +kernel
def g138 : KeyGroups.Group := (19032513847144940619, AtlasLeaf6x13.keys)
theorem link138 : AtlasLeaf6x13.rows.map Prod.fst = g138.2 := AtlasLeaf6x13.linked
theorem ok138 : KeyGroups.fits g138 = true := by decide +kernel
def g139 : KeyGroups.Group := (19050932459036148811, AtlasLeaf3x15.keys)
theorem link139 : AtlasLeaf3x15.rows.map Prod.fst = g139.2 := AtlasLeaf3x15.linked
theorem ok139 : KeyGroups.fits g139 = true := by decide +kernel
def g140 : KeyGroups.Group := (19339162835187860555, AtlasLeaf3x16.keys)
theorem link140 : AtlasLeaf3x16.rows.map Prod.fst = g140.2 := AtlasLeaf3x16.linked
theorem ok140 : KeyGroups.fits g140 = true := by decide +kernel
def g141 : KeyGroups.Group := (19601373679861040203, AtlasLeaf1x15.keys)
theorem link141 : AtlasLeaf1x15.rows.map Prod.fst = g141.2 := AtlasLeaf1x15.linked
theorem ok141 : KeyGroups.fits g141 = true := by decide +kernel
def g142 : KeyGroups.Group := (19609536445611967563, AtlasLeaf7x19.keys)
theorem link142 : AtlasLeaf7x19.rows.map Prod.fst = g142.2 := AtlasLeaf7x19.linked
theorem ok142 : KeyGroups.fits g142 = true := by decide +kernel
def g143 : KeyGroups.Group := (19895514748112012363, AtlasLeaf4x22.keys)
theorem link143 : AtlasLeaf4x22.rows.map Prod.fst = g143.2 := AtlasLeaf4x22.linked
theorem ok143 : KeyGroups.fits g143 = true := by decide +kernel
def g144 : KeyGroups.Group := (20754295184467887179, AtlasLeaf1x16.keys)
theorem link144 : AtlasLeaf1x16.rows.map Prod.fst = g144.2 := AtlasLeaf1x16.linked
theorem ok144 : KeyGroups.fits g144 = true := by decide +kernel
def g145 : KeyGroups.Group := (20757383717478401099, AtlasLeaf0x12.keys)
theorem link145 : AtlasLeaf0x12.rows.map Prod.fst = g145.2 := AtlasLeaf0x12.linked
theorem ok145 : KeyGroups.fits g145 = true := by decide +kernel
def g146 : KeyGroups.Group := (20761896104055211083, AtlasLeaf6x14.keys)
theorem link146 : AtlasLeaf6x14.rows.map Prod.fst = g146.2 := AtlasLeaf6x14.linked
theorem ok146 : KeyGroups.fits g146 = true := by decide +kernel
def g147 : KeyGroups.Group := (20762457950218814539, AtlasLeaf7x20.keys)
theorem link147 : AtlasLeaf7x20.rows.map Prod.fst = g147.2 := AtlasLeaf7x20.linked
theorem ok147 : KeyGroups.fits g147 = true := by decide +kernel
def g148 : KeyGroups.Group := (20762460149242070091, AtlasLeaf5x19.keys)
theorem link148 : AtlasLeaf5x19.rows.map Prod.fst = g148.2 := AtlasLeaf5x19.linked
theorem ok148 : KeyGroups.fits g148 = true := by decide +kernel
def g149 : KeyGroups.Group := (21048436252718859339, AtlasLeaf4x23.keys)
theorem link149 : AtlasLeaf4x23.rows.map Prod.fst = g149.2 := AtlasLeaf4x23.linked
theorem ok149 : KeyGroups.fits g149 = true := by decide +kernel
def g150 : KeyGroups.Group := (21333844469781824587, AtlasLeaf0x13.keys)
theorem link150 : AtlasLeaf0x13.rows.map Prod.fst = g150.2 := AtlasLeaf0x13.linked
theorem ok150 : KeyGroups.fits g150 = true := by decide +kernel
def g151 : KeyGroups.Group := (21338356856358634571, AtlasLeaf6x15.keys)
theorem link151 : AtlasLeaf6x15.rows.map Prod.fst = g151.2 := AtlasLeaf6x15.linked
theorem ok151 : KeyGroups.fits g151 = true := by decide +kernel
def g152 : KeyGroups.Group := (21907216689074734155, AtlasLeaf1x17.keys)
theorem link152 : AtlasLeaf1x17.rows.map Prod.fst = g152.2 := AtlasLeaf1x17.linked
theorem ok152 : KeyGroups.fits g152 = true := by decide +kernel
def g153 : KeyGroups.Group := (21915379454825661515, AtlasLeaf7x21.keys)
theorem link153 : AtlasLeaf7x21.rows.map Prod.fst = g153.2 := AtlasLeaf7x21.linked
theorem ok153 : KeyGroups.fits g153 = true := by decide +kernel
def g154 : KeyGroups.Group := (22201357757325706315, AtlasLeaf4x24.keys)
theorem link154 : AtlasLeaf4x24.rows.map Prod.fst = g154.2 := AtlasLeaf4x24.linked
theorem ok154 : KeyGroups.fits g154 = true := by decide +kernel
def g155 : KeyGroups.Group := (23060138193681581131, AtlasLeaf1x18.keys)
theorem link155 : AtlasLeaf1x18.rows.map Prod.fst = g155.2 := AtlasLeaf1x18.linked
theorem ok155 : KeyGroups.fits g155 = true := by decide +kernel
def g156 : KeyGroups.Group := (23950848853615248459, AtlasLeaf3x17.keys)
theorem link156 : AtlasLeaf3x17.rows.map Prod.fst = g156.2 := AtlasLeaf3x17.linked
theorem ok156 : KeyGroups.fits g156 = true := by decide +kernel
def g157 : KeyGroups.Group := (24213059698288428107, AtlasLeaf1x19.keys)
theorem link157 : AtlasLeaf1x19.rows.map Prod.fst = g157.2 := AtlasLeaf1x19.linked
theorem ok157 : KeyGroups.fits g157 = true := by decide +kernel
def g158 : KeyGroups.Group := (25374143968646202443, AtlasLeaf7x22.keys)
theorem link158 : AtlasLeaf7x22.rows.map Prod.fst = g158.2 := AtlasLeaf7x22.linked
theorem ok158 : KeyGroups.fits g158 = true := by decide +kernel
def g159 : KeyGroups.Group := (25374146167669457995, AtlasLeaf5x20.keys)
theorem link159 : AtlasLeaf5x20.rows.map Prod.fst = g159.2 := AtlasLeaf5x20.linked
theorem ok159 : KeyGroups.fits g159 = true := by decide +kernel
def g160 : KeyGroups.Group := (25660122271146247243, AtlasLeaf4x25.keys)
theorem link160 : AtlasLeaf4x25.rows.map Prod.fst = g160.2 := AtlasLeaf4x25.linked
theorem ok160 : KeyGroups.fits g160 = true := by decide +kernel
def g161 : KeyGroups.Group := (26527065473253049419, AtlasLeaf7x23.keys)
theorem link161 : AtlasLeaf7x23.rows.map Prod.fst = g161.2 := AtlasLeaf7x23.linked
theorem ok161 : KeyGroups.fits g161 = true := by decide +kernel
def g162 : KeyGroups.Group := (27674912745119482955, AtlasLeaf0x14.keys)
theorem link162 : AtlasLeaf0x14.rows.map Prod.fst = g162.2 := AtlasLeaf0x14.linked
theorem ok162 : KeyGroups.fits g162 = true := by decide +kernel
def g163 : KeyGroups.Group := (36894362810542654539, AtlasLeaf2x23.keys)
theorem link163 : AtlasLeaf2x23.rows.map Prod.fst = g163.2 := AtlasLeaf2x23.linked
theorem ok163 : KeyGroups.fits g163 = true := by decide +kernel
def g164 : KeyGroups.Group := (36895196248963744843, AtlasLeaf1x20.keys)
theorem link164 : AtlasLeaf1x20.rows.map Prod.fst = g164.2 := AtlasLeaf1x20.linked
theorem ok164 : KeyGroups.fits g164 = true := by decide +kernel
def g165 : KeyGroups.Group := (36898284781974258763, AtlasLeaf0x15.keys)
theorem link165 : AtlasLeaf0x15.rows.map Prod.fst = g165.2 := AtlasLeaf0x15.linked
theorem ok165 : KeyGroups.fits g165 = true := by decide +kernel
def g166 : KeyGroups.Group := (36901106941063005259, AtlasLeaf4x26.keys)
theorem link166 : AtlasLeaf4x26.rows.map Prod.fst = g166.2 := AtlasLeaf4x26.linked
theorem ok166 : KeyGroups.fits g166 = true := by decide +kernel
def g167 : KeyGroups.Group := (36902797168551068747, AtlasLeaf6x16.keys)
theorem link167 : AtlasLeaf6x16.rows.map Prod.fst = g167.2 := AtlasLeaf6x16.linked
theorem ok167 : KeyGroups.fits g167 = true := by decide +kernel
def g168 : KeyGroups.Group := (36903361213737927755, AtlasLeaf5x21.keys)
theorem link168 : AtlasLeaf5x21.rows.map Prod.fst = g168.2 := AtlasLeaf5x21.linked
theorem ok168 : KeyGroups.fits g168 = true := by decide +kernel
def g169 : KeyGroups.Group := (36921215780442276939, AtlasLeaf3x18.keys)
theorem link169 : AtlasLeaf3x18.rows.map Prod.fst = g169.2 := AtlasLeaf3x18.linked
theorem ok169 : KeyGroups.fits g169 = true := by decide +kernel
def g170 : KeyGroups.Group := (37209446156593988683, AtlasLeaf3x19.keys)
theorem link170 : AtlasLeaf3x19.rows.map Prod.fst = g170.2 := AtlasLeaf3x19.linked
theorem ok170 : KeyGroups.fits g170 = true := by decide +kernel
def g171 : KeyGroups.Group := (37474745534277682251, AtlasLeaf0x16.keys)
theorem link171 : AtlasLeaf0x16.rows.map Prod.fst = g171.2 := AtlasLeaf0x16.linked
theorem ok171 : KeyGroups.fits g171 = true := by decide +kernel
def g172 : KeyGroups.Group := (37479257920854492235, AtlasLeaf6x17.keys)
theorem link172 : AtlasLeaf6x17.rows.map Prod.fst = g172.2 := AtlasLeaf6x17.linked
theorem ok172 : KeyGroups.fits g172 = true := by decide +kernel
def g173 : KeyGroups.Group := (38047284315149501515, AtlasLeaf2x24.keys)
theorem link173 : AtlasLeaf2x24.rows.map Prod.fst = g173.2 := AtlasLeaf2x24.linked
theorem ok173 : KeyGroups.fits g173 = true := by decide +kernel
def g174 : KeyGroups.Group := (38051206286581105739, AtlasLeaf0x17.keys)
theorem link174 : AtlasLeaf0x17.rows.map Prod.fst = g174.2 := AtlasLeaf0x17.linked
theorem ok174 : KeyGroups.fits g174 = true := by decide +kernel
def g175 : KeyGroups.Group := (38054028445669852235, AtlasLeaf4x27.keys)
theorem link175 : AtlasLeaf4x27.rows.map Prod.fst = g175.2 := AtlasLeaf4x27.linked
theorem ok175 : KeyGroups.fits g175 = true := by decide +kernel
def g176 : KeyGroups.Group := (38055718673157915723, AtlasLeaf6x18.keys)
theorem link176 : AtlasLeaf6x18.rows.map Prod.fst = g176.2 := AtlasLeaf6x18.linked
theorem ok176 : KeyGroups.fits g176 = true := by decide +kernel
def g177 : KeyGroups.Group := (38056282718344774731, AtlasLeaf5x22.keys)
theorem link177 : AtlasLeaf5x22.rows.map Prod.fst = g177.2 := AtlasLeaf5x22.linked
theorem ok177 : KeyGroups.fits g177 = true := by decide +kernel
def g178 : KeyGroups.Group := (38074137285049123915, AtlasLeaf3x20.keys)
theorem link178 : AtlasLeaf3x20.rows.map Prod.fst = g178.2 := AtlasLeaf3x20.linked
theorem ok178 : KeyGroups.fits g178 = true := by decide +kernel
def g179 : KeyGroups.Group := (38362367661200835659, AtlasLeaf3x21.keys)
theorem link179 : AtlasLeaf3x21.rows.map Prod.fst = g179.2 := AtlasLeaf3x21.linked
theorem ok179 : KeyGroups.fits g179 = true := by decide +kernel
def g180 : KeyGroups.Group := (38627667038884529227, AtlasLeaf0x18.keys)
theorem link180 : AtlasLeaf0x18.rows.map Prod.fst = g180.2 := AtlasLeaf0x18.linked
theorem ok180 : KeyGroups.fits g180 = true := by decide +kernel
def g181 : KeyGroups.Group := (38632179425461339211, AtlasLeaf6x19.keys)
theorem link181 : AtlasLeaf6x19.rows.map Prod.fst = g181.2 := AtlasLeaf6x19.linked
theorem ok181 : KeyGroups.fits g181 = true := by decide +kernel
def g182 : KeyGroups.Group := (39200205819756348491, AtlasLeaf2x25.keys)
theorem link182 : AtlasLeaf2x25.rows.map Prod.fst = g182.2 := AtlasLeaf2x25.linked
theorem ok182 : KeyGroups.fits g182 = true := by decide +kernel
def g183 : KeyGroups.Group := (39201039258177438795, AtlasLeaf1x21.keys)
theorem link183 : AtlasLeaf1x21.rows.map Prod.fst = g183.2 := AtlasLeaf1x21.linked
theorem ok183 : KeyGroups.fits g183 = true := by decide +kernel
def g184 : KeyGroups.Group := (39204127791187952715, AtlasLeaf0x19.keys)
theorem link184 : AtlasLeaf0x19.rows.map Prod.fst = g184.2 := AtlasLeaf0x19.linked
theorem ok184 : KeyGroups.fits g184 = true := by decide +kernel
def g185 : KeyGroups.Group := (39208640177764762699, AtlasLeaf6x20.keys)
theorem link185 : AtlasLeaf6x20.rows.map Prod.fst = g185.2 := AtlasLeaf6x20.linked
theorem ok185 : KeyGroups.fits g185 = true := by decide +kernel
def g186 : KeyGroups.Group := (39209204222951621707, AtlasLeaf5x23.keys)
theorem link186 : AtlasLeaf5x23.rows.map Prod.fst = g186.2 := AtlasLeaf5x23.linked
theorem ok186 : KeyGroups.fits g186 = true := by decide +kernel
def g187 : KeyGroups.Group := (39780588543491376203, AtlasLeaf0x20.keys)
theorem link187 : AtlasLeaf0x20.rows.map Prod.fst = g187.2 := AtlasLeaf0x20.linked
theorem ok187 : KeyGroups.fits g187 = true := by decide +kernel
def g188 : KeyGroups.Group := (39785100930068186187, AtlasLeaf6x21.keys)
theorem link188 : AtlasLeaf6x21.rows.map Prod.fst = g188.2 := AtlasLeaf6x21.linked
theorem ok188 : KeyGroups.fits g188 = true := by decide +kernel
def g189 : KeyGroups.Group := (40353127324363195467, AtlasLeaf2x26.keys)
theorem link189 : AtlasLeaf2x26.rows.map Prod.fst = g189.2 := AtlasLeaf2x26.linked
theorem ok189 : KeyGroups.fits g189 = true := by decide +kernel
def g190 : KeyGroups.Group := (40357049295794799691, AtlasLeaf0x21.keys)
theorem link190 : AtlasLeaf0x21.rows.map Prod.fst = g190.2 := AtlasLeaf0x21.linked
theorem ok190 : KeyGroups.fits g190 = true := by decide +kernel
def g191 : KeyGroups.Group := (40361561682371609675, AtlasLeaf6x22.keys)
theorem link191 : AtlasLeaf6x22.rows.map Prod.fst = g191.2 := AtlasLeaf6x22.linked
theorem ok191 : KeyGroups.fits g191 = true := by decide +kernel
def g192 : KeyGroups.Group := (40362125727558468683, AtlasLeaf5x24.keys)
theorem link192 : AtlasLeaf5x24.rows.map Prod.fst = g192.2 := AtlasLeaf5x24.linked
theorem ok192 : KeyGroups.fits g192 = true := by decide +kernel
def g193 : KeyGroups.Group := (40379980294262817867, AtlasLeaf3x22.keys)
theorem link193 : AtlasLeaf3x22.rows.map Prod.fst = g193.2 := AtlasLeaf3x22.linked
theorem ok193 : KeyGroups.fits g193 = true := by decide +kernel
def g194 : KeyGroups.Group := (40933510048098223179, AtlasLeaf0x22.keys)
theorem link194 : AtlasLeaf0x22.rows.map Prod.fst = g194.2 := AtlasLeaf0x22.linked
theorem ok194 : KeyGroups.fits g194 = true := by decide +kernel
def g195 : KeyGroups.Group := (40938022434675033163, AtlasLeaf6x23.keys)
theorem link195 : AtlasLeaf6x23.rows.map Prod.fst = g195.2 := AtlasLeaf6x23.linked
theorem ok195 : KeyGroups.fits g195 = true := by decide +kernel
def g196 : KeyGroups.Group := (41506048828970042443, AtlasLeaf2x27.keys)
theorem link196 : AtlasLeaf2x27.rows.map Prod.fst = g196.2 := AtlasLeaf2x27.linked
theorem ok196 : KeyGroups.fits g196 = true := by decide +kernel
def g197 : KeyGroups.Group := (41506882267391132747, AtlasLeaf1x22.keys)
theorem link197 : AtlasLeaf1x22.rows.map Prod.fst = g197.2 := AtlasLeaf1x22.linked
theorem ok197 : KeyGroups.fits g197 = true := by decide +kernel
def g198 : KeyGroups.Group := (41821132175021376587, AtlasLeaf3x23.keys)
theorem link198 : AtlasLeaf3x23.rows.map Prod.fst = g198.2 := AtlasLeaf3x23.linked
theorem ok198 : KeyGroups.fits g198 = true := by decide +kernel
def g199 : KeyGroups.Group := (42658970333576889419, AtlasLeaf2x28.keys)
theorem link199 : AtlasLeaf2x28.rows.map Prod.fst = g199.2 := AtlasLeaf2x28.linked
theorem ok199 : KeyGroups.fits g199 = true := by decide +kernel
def g200 : KeyGroups.Group := (43811891838183736395, AtlasLeaf2x29.keys)
theorem link200 : AtlasLeaf2x29.rows.map Prod.fst = g200.2 := AtlasLeaf2x29.linked
theorem ok200 : KeyGroups.fits g200 = true := by decide +kernel
def g201 : KeyGroups.Group := (43820326196192150603, AtlasLeaf6x24.keys)
theorem link201 : AtlasLeaf6x24.rows.map Prod.fst = g201.2 := AtlasLeaf6x24.linked
theorem ok201 : KeyGroups.fits g201 = true := by decide +kernel
def g202 : KeyGroups.Group := (43820890241379009611, AtlasLeaf5x25.keys)
theorem link202 : AtlasLeaf5x25.rows.map Prod.fst = g202.2 := AtlasLeaf5x25.linked
theorem ok202 : KeyGroups.fits g202 = true := by decide +kernel
def g203 : KeyGroups.Group := (44396786948495574091, AtlasLeaf6x25.keys)
theorem link203 : AtlasLeaf6x25.rows.map Prod.fst = g203.2 := AtlasLeaf6x25.linked
theorem ok203 : KeyGroups.fits g203 = true := by decide +kernel
def g204 : KeyGroups.Group := (44964813342790583371, AtlasLeaf2x30.keys)
theorem link204 : AtlasLeaf2x30.rows.map Prod.fst = g204.2 := AtlasLeaf2x30.linked
theorem ok204 : KeyGroups.fits g204 = true := by decide +kernel
def g205 : KeyGroups.Group := (44973247700798997579, AtlasLeaf6x26.keys)
theorem link205 : AtlasLeaf6x26.rows.map Prod.fst = g205.2 := AtlasLeaf6x26.linked
theorem ok205 : KeyGroups.fits g205 = true := by decide +kernel
def g206 : KeyGroups.Group := (44973811745985856587, AtlasLeaf5x26.keys)
theorem link206 : AtlasLeaf5x26.rows.map Prod.fst = g206.2 := AtlasLeaf5x26.linked
theorem ok206 : KeyGroups.fits g206 = true := by decide +kernel
def g207 : KeyGroups.Group := (45549708453102421067, AtlasLeaf6x27.keys)
theorem link207 : AtlasLeaf6x27.rows.map Prod.fst = g207.2 := AtlasLeaf6x27.linked
theorem ok207 : KeyGroups.fits g207 = true := by decide +kernel
def g208 : KeyGroups.Group := (46118568285818520651, AtlasLeaf1x23.keys)
theorem link208 : AtlasLeaf1x23.rows.map Prod.fst = g208.2 := AtlasLeaf1x23.linked
theorem ok208 : KeyGroups.fits g208 = true := by decide +kernel
def g209 : KeyGroups.Group := (46121656818829034571, AtlasLeaf0x23.keys)
theorem link209 : AtlasLeaf0x23.rows.map Prod.fst = g209.2 := AtlasLeaf0x23.linked
theorem ok209 : KeyGroups.fits g209 = true := by decide +kernel
def g210 : KeyGroups.Group := (46124478977917781067, AtlasLeaf4x28.keys)
theorem link210 : AtlasLeaf4x28.rows.map Prod.fst = g210.2 := AtlasLeaf4x28.linked
theorem ok210 : KeyGroups.fits g210 = true := by decide +kernel
def g211 : KeyGroups.Group := (47277400482524628043, AtlasLeaf4x29.keys)
theorem link211 : AtlasLeaf4x29.rows.map Prod.fst = g211.2 := AtlasLeaf4x29.linked
theorem ok211 : KeyGroups.fits g211 = true := by decide +kernel
def g212 : KeyGroups.Group := (48424411295032214603, AtlasLeaf1x24.keys)
theorem link212 : AtlasLeaf1x24.rows.map Prod.fst = g212.2 := AtlasLeaf1x24.linked
theorem ok212 : KeyGroups.fits g212 = true := by decide +kernel
def g213 : KeyGroups.Group := (48427499828042728523, AtlasLeaf0x24.keys)
theorem link213 : AtlasLeaf0x24.rows.map Prod.fst = g213.2 := AtlasLeaf0x24.linked
theorem ok213 : KeyGroups.fits g213 = true := by decide +kernel
def g214 : KeyGroups.Group := (50729420865824818251, AtlasLeaf2x31.keys)
theorem link214 : AtlasLeaf2x31.rows.map Prod.fst = g214.2 := AtlasLeaf2x31.linked
theorem ok214 : KeyGroups.fits g214 = true := by decide +kernel
def g215 : KeyGroups.Group := (50730254304245908555, AtlasLeaf1x25.keys)
theorem link215 : AtlasLeaf1x25.rows.map Prod.fst = g215.2 := AtlasLeaf1x25.linked
theorem ok215 : KeyGroups.fits g215 = true := by decide +kernel
def g216 : KeyGroups.Group := (51882342370431665227, AtlasLeaf2x32.keys)
theorem link216 : AtlasLeaf2x32.rows.map Prod.fst = g216.2 := AtlasLeaf2x32.linked
theorem ok216 : KeyGroups.fits g216 = true := by decide +kernel
def g217 : KeyGroups.Group := (53035263875038512203, AtlasLeaf2x33.keys)
theorem link217 : AtlasLeaf2x33.rows.map Prod.fst = g217.2 := AtlasLeaf2x33.linked
theorem ok217 : KeyGroups.fits g217 = true := by decide +kernel
def g218 : KeyGroups.Group := (55341940322673296459, AtlasLeaf1x26.keys)
theorem link218 : AtlasLeaf1x26.rows.map Prod.fst = g218.2 := AtlasLeaf1x26.linked
theorem ok218 : KeyGroups.fits g218 = true := by decide +kernel
def g219 : KeyGroups.Group := (55345028855683810379, AtlasLeaf0x25.keys)
theorem link219 : AtlasLeaf0x25.rows.map Prod.fst = g219.2 := AtlasLeaf0x25.linked
theorem ok219 : KeyGroups.fits g219 = true := by decide +kernel
def g220 : KeyGroups.Group := (55349541242260620363, AtlasLeaf6x28.keys)
theorem link220 : AtlasLeaf6x28.rows.map Prod.fst = g220.2 := AtlasLeaf6x28.linked
theorem ok220 : KeyGroups.fits g220 = true := by decide +kernel
def g221 : KeyGroups.Group := (55350103088424223819, AtlasLeaf7x24.keys)
theorem link221 : AtlasLeaf7x24.rows.map Prod.fst = g221.2 := AtlasLeaf7x24.linked
theorem ok221 : KeyGroups.fits g221 = true := by decide +kernel
def g222 : KeyGroups.Group := (55921489607987233867, AtlasLeaf0x26.keys)
theorem link222 : AtlasLeaf0x26.rows.map Prod.fst = g222.2 := AtlasLeaf0x26.linked
theorem ok222 : KeyGroups.fits g222 = true := by decide +kernel
def g223 : KeyGroups.Group := (55926001994564043851, AtlasLeaf6x29.keys)
theorem link223 : AtlasLeaf6x29.rows.map Prod.fst = g223.2 := AtlasLeaf6x29.linked
theorem ok223 : KeyGroups.fits g223 = true := by decide +kernel
def g224 : KeyGroups.Group := (56503024593031070795, AtlasLeaf7x25.keys)
theorem link224 : AtlasLeaf7x25.rows.map Prod.fst = g224.2 := AtlasLeaf7x25.linked
theorem ok224 : KeyGroups.fits g224 = true := by decide +kernel
def g225 : KeyGroups.Group := (57647783331886990411, AtlasLeaf1x27.keys)
theorem link225 : AtlasLeaf1x27.rows.map Prod.fst = g225.2 := AtlasLeaf1x27.linked
theorem ok225 : KeyGroups.fits g225 = true := by decide +kernel
def g226 : KeyGroups.Group := (57650871864897504331, AtlasLeaf0x27.keys)
theorem link226 : AtlasLeaf0x27.rows.map Prod.fst = g226.2 := AtlasLeaf0x27.linked
theorem ok226 : KeyGroups.fits g226 = true := by decide +kernel
def g227 : KeyGroups.Group := (57655384251474314315, AtlasLeaf6x30.keys)
theorem link227 : AtlasLeaf6x30.rows.map Prod.fst = g227.2 := AtlasLeaf6x30.linked
theorem ok227 : KeyGroups.fits g227 = true := by decide +kernel
def g228 : KeyGroups.Group := (57655946097637917771, AtlasLeaf7x26.keys)
theorem link228 : AtlasLeaf7x26.rows.map Prod.fst = g228.2 := AtlasLeaf7x26.linked
theorem ok228 : KeyGroups.fits g228 = true := by decide +kernel
def g229 : KeyGroups.Group := (58227332617200927819, AtlasLeaf0x28.keys)
theorem link229 : AtlasLeaf0x28.rows.map Prod.fst = g229.2 := AtlasLeaf0x28.linked
theorem ok229 : KeyGroups.fits g229 = true := by decide +kernel
def g230 : KeyGroups.Group := (58231845003777737803, AtlasLeaf6x31.keys)
theorem link230 : AtlasLeaf6x31.rows.map Prod.fst = g230.2 := AtlasLeaf6x31.linked
theorem ok230 : KeyGroups.fits g230 = true := by decide +kernel
def g231 : KeyGroups.Group := (58808867602244764747, AtlasLeaf7x27.keys)
theorem link231 : AtlasLeaf7x27.rows.map Prod.fst = g231.2 := AtlasLeaf7x27.linked
theorem ok231 : KeyGroups.fits g231 = true := by decide +kernel
def g232 : KeyGroups.Group := (59953626341100684363, AtlasLeaf1x28.keys)
theorem link232 : AtlasLeaf1x28.rows.map Prod.fst = g232.2 := AtlasLeaf1x28.linked
theorem ok232 : KeyGroups.fits g232 = true := by decide +kernel
def g233 : KeyGroups.Group := (62267632116065305675, AtlasLeaf7x28.keys)
theorem link233 : AtlasLeaf7x28.rows.map Prod.fst = g233.2 := AtlasLeaf7x28.linked
theorem ok233 : KeyGroups.fits g233 = true := by decide +kernel
def g234 : KeyGroups.Group := (63420553620672152651, AtlasLeaf7x29.keys)
theorem link234 : AtlasLeaf7x29.rows.map Prod.fst = g234.2 := AtlasLeaf7x29.linked
theorem ok234 : KeyGroups.fits g234 = true := by decide +kernel
def groups := [g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14, g15, g16, g17, g18, g19, g20, g21, g22, g23, g24, g25, g26, g27, g28, g29, g30, g31, g32, g33, g34, g35, g36, g37, g38, g39, g40, g41, g42, g43, g44, g45, g46, g47, g48, g49, g50, g51, g52, g53, g54, g55, g56, g57, g58, g59, g60, g61, g62, g63, g64, g65, g66, g67, g68, g69, g70, g71, g72, g73, g74, g75, g76, g77, g78, g79, g80, g81, g82, g83, g84, g85, g86, g87, g88, g89, g90, g91, g92, g93, g94, g95, g96, g97, g98, g99, g100, g101, g102, g103, g104, g105, g106, g107, g108, g109, g110, g111, g112, g113, g114, g115, g116, g117, g118, g119, g120, g121, g122, g123, g124, g125, g126, g127, g128, g129, g130, g131, g132, g133, g134, g135, g136, g137, g138, g139, g140, g141, g142, g143, g144, g145, g146, g147, g148, g149, g150, g151, g152, g153, g154, g155, g156, g157, g158, g159, g160, g161, g162, g163, g164, g165, g166, g167, g168, g169, g170, g171, g172, g173, g174, g175, g176, g177, g178, g179, g180, g181, g182, g183, g184, g185, g186, g187, g188, g189, g190, g191, g192, g193, g194, g195, g196, g197, g198, g199, g200, g201, g202, g203, g204, g205, g206, g207, g208, g209, g210, g211, g212, g213, g214, g215, g216, g217, g218, g219, g220, g221, g222, g223, g224, g225, g226, g227, g228, g229, g230, g231, g232, g233, g234]
theorem fits : groups.all KeyGroups.fits = true := by
  simp only [groups,List.all_cons,List.all_nil,Bool.true_and,ok0, ok1, ok2, ok3, ok4, ok5, ok6, ok7, ok8, ok9, ok10, ok11, ok12, ok13, ok14, ok15, ok16, ok17, ok18, ok19, ok20, ok21, ok22, ok23, ok24, ok25, ok26, ok27, ok28, ok29, ok30, ok31, ok32, ok33, ok34, ok35, ok36, ok37, ok38, ok39, ok40, ok41, ok42, ok43, ok44, ok45, ok46, ok47, ok48, ok49, ok50, ok51, ok52, ok53, ok54, ok55, ok56, ok57, ok58, ok59, ok60, ok61, ok62, ok63, ok64, ok65, ok66, ok67, ok68, ok69, ok70, ok71, ok72, ok73, ok74, ok75, ok76, ok77, ok78, ok79, ok80, ok81, ok82, ok83, ok84, ok85, ok86, ok87, ok88, ok89, ok90, ok91, ok92, ok93, ok94, ok95, ok96, ok97, ok98, ok99, ok100, ok101, ok102, ok103, ok104, ok105, ok106, ok107, ok108, ok109, ok110, ok111, ok112, ok113, ok114, ok115, ok116, ok117, ok118, ok119, ok120, ok121, ok122, ok123, ok124, ok125, ok126, ok127, ok128, ok129, ok130, ok131, ok132, ok133, ok134, ok135, ok136, ok137, ok138, ok139, ok140, ok141, ok142, ok143, ok144, ok145, ok146, ok147, ok148, ok149, ok150, ok151, ok152, ok153, ok154, ok155, ok156, ok157, ok158, ok159, ok160, ok161, ok162, ok163, ok164, ok165, ok166, ok167, ok168, ok169, ok170, ok171, ok172, ok173, ok174, ok175, ok176, ok177, ok178, ok179, ok180, ok181, ok182, ok183, ok184, ok185, ok186, ok187, ok188, ok189, ok190, ok191, ok192, ok193, ok194, ok195, ok196, ok197, ok198, ok199, ok200, ok201, ok202, ok203, ok204, ok205, ok206, ok207, ok208, ok209, ok210, ok211, ok212, ok213, ok214, ok215, ok216, ok217, ok218, ok219, ok220, ok221, ok222, ok223, ok224, ok225, ok226, ok227, ok228, ok229, ok230, ok231, ok232, ok233, ok234]
end AtlasGroups
