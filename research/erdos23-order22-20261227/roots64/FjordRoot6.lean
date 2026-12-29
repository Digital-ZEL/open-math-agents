import FjordBlock6x1
import FjordBlock6x10
import FjordBlock6x12
import FjordBlock6x14
import FjordBlock6x16
import FjordBlock6x18
import FjordBlock6x20
import FjordBlock6x23
import FjordBlock6x26
import FjordBlock6x29
import FjordBlock6x3
import FjordBlock6x33
import FjordBlock6x36
import FjordBlock6x39
import FjordBlock6x4
import FjordBlock6x41
import FjordBlock6x44
import FjordBlock6x47
import FjordBlock6x51
import FjordBlock6x55
import FjordBlock6x57
import FjordBlock6x59
import FjordBlock6x6
import FjordBlock6x65
import FjordBlock6x69
import FjordBlock6x71
import FjordBlock6x8
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot6
def keys : List Nat := [1760734220420171, 145875922296276043, 289991110372131915, 578221486523843659, 722336674599699531, 866451862675555403, 1154682238827267147, 1298797426903123019, 1442912614978978891, 1731142991130690635, 1875258179206546507, 2019373367282402379, 2307603743434114123, 2451718931509969995, 2595834119585825867, 2884064495737537611, 3028179683813393483, 3172294871889249355, 3460525248040961099, 3604640436116816971, 3748755624192672843, 4036986000344384587, 4613446752647808075, 5189907504951231563, 5766368257254655051, 6342829009558078539, 6919289761861502027, 7495750514164925515, 8072211266468349003, 8648672018771772491, 13836818789502583883, 14413279541806007371, 14989740294109430859, 15566201046412854347, 16142661798716277835, 16719122551019701323, 17295583303323124811, 17872044055626548299, 18448504807929971787, 18736735184081683531, 19601426312536818763, 19889656688688530507, 20754347817143665739, 21042578193295377483, 21907269321750512715, 22195499697902224459, 23060190826357359691, 24213112330964206667, 25366033835571053643, 26518955340177900619, 32283562863212135499, 33436484367818982475, 34589405872425829451, 35742327377032676427, 36895248881639523403, 37039364069715379275, 37183479257791235147, 39201091890853217355, 39345207078929073227, 39489322267004929099, 41506934900066911307, 43812777909280605259, 50730306936921687115, 53036149946135381067, 55341992955349075019, 55630223331500786763, 57647835964562768971, 57936066340714480715, 59953678973776462923, 62259521982990156875, 69177051010631238731, 71482894019844932683]
def moves : PivotRows.Table := [(2, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (6, [(10, 11)]), (10, [(10, 11)]), (12, [(1, 2), (10, 11)]), (14, [(10, 11)]), (18, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (22, [(10, 11)]), (26, [(10, 11)]), (28, [(1, 2), (10, 11)]), (30, [(10, 11)]), (34, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (38, [(10, 11)]), (42, [(10, 11)]), (44, [(1, 2), (10, 11)]), (46, [(10, 11)]), (50, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (54, [(10, 11)]), (58, [(10, 11)]), (60, [(1, 2), (10, 11)]), (62, [(10, 11)]), (66, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (70, [(10, 11)]), (74, [(10, 11)]), (76, [(1, 2), (10, 11)]), (78, [(10, 11)]), (82, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (86, [(10, 11)]), (90, [(10, 11)]), (92, [(1, 2), (10, 11)]), (94, [(10, 11)]), (98, [(0, 1), (2, 7), (3, 8), (4, 9), (5, 10), (6, 11)]), (102, [(10, 11)]), (106, [(10, 11)]), (108, [(1, 2), (10, 11)]), (110, [(10, 11)]), (114, [(10, 11)]), (116, [(1, 2), (10, 11)]), (118, [(10, 11)]), (120, [(1, 3), (2, 4), (3, 5), (4, 5), (7, 11), (8, 11), (9, 11), (10, 11)]), (122, [(10, 11)]), (124, [(1, 2), (10, 11)]), (126, [(10, 11)]), (256, [(7, 8)]), (272, [(7, 8)]), (288, [(7, 8)]), (304, [(7, 8)]), (320, [(7, 8)]), (336, [(7, 8)]), (352, [(7, 8)]), (368, [(7, 8)]), (768, [(7, 8)]), (800, [(7, 8)]), (832, [(7, 8)]), (864, [(7, 8)]), (1036, [(1, 2), (10, 11)]), (1100, [(1, 2), (10, 11)]), (1280, [(7, 8)]), (1344, [(7, 8)]), (1792, [(7, 8)]), (1856, [(7, 8)])]
theorem walked : BandStep.check 11 1760734220420171 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1760734220420171) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1760734220420171 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf6x0.sound H peak he
  · exact FjordLeaf6x1.sound H peak he
  · exact FjordLeaf6x2.sound H peak he
  · exact FjordLeaf6x3.sound H peak he
  · exact FjordLeaf6x4.sound H peak he
  · exact FjordLeaf6x5.sound H peak he
  · exact FjordLeaf6x6.sound H peak he
  · exact FjordLeaf6x7.sound H peak he
  · exact FjordLeaf6x8.sound H peak he
  · exact FjordLeaf6x9.sound H peak he
  · exact FjordLeaf6x10.sound H peak he
  · exact FjordLeaf6x11.sound H peak he
  · exact FjordLeaf6x12.sound H peak he
  · exact FjordLeaf6x13.sound H peak he
  · exact FjordLeaf6x14.sound H peak he
  · exact FjordLeaf6x15.sound H peak he
  · exact FjordLeaf6x16.sound H peak he
  · exact FjordLeaf6x17.sound H peak he
  · exact FjordLeaf6x18.sound H peak he
  · exact FjordLeaf6x19.sound H peak he
  · exact FjordLeaf6x20.sound H peak he
  · exact FjordLeaf6x21.sound H peak he
  · exact FjordLeaf6x22.sound H peak he
  · exact FjordLeaf6x23.sound H peak he
  · exact FjordLeaf6x24.sound H peak he
  · exact FjordLeaf6x25.sound H peak he
  · exact FjordLeaf6x26.sound H peak he
  · exact FjordLeaf6x27.sound H peak he
  · exact FjordLeaf6x28.sound H peak he
  · exact FjordLeaf6x29.sound H peak he
  · exact FjordLeaf6x30.sound H peak he
  · exact FjordLeaf6x31.sound H peak he
  · exact FjordLeaf6x32.sound H peak he
  · exact FjordLeaf6x33.sound H peak he
  · exact FjordLeaf6x34.sound H peak he
  · exact FjordLeaf6x35.sound H peak he
  · exact FjordLeaf6x36.sound H peak he
  · exact FjordLeaf6x37.sound H peak he
  · exact FjordLeaf6x38.sound H peak he
  · exact FjordLeaf6x39.sound H peak he
  · exact FjordLeaf6x40.sound H peak he
  · exact FjordLeaf6x41.sound H peak he
  · exact FjordLeaf6x42.sound H peak he
  · exact FjordLeaf6x43.sound H peak he
  · exact FjordLeaf6x44.sound H peak he
  · exact FjordLeaf6x45.sound H peak he
  · exact FjordLeaf6x46.sound H peak he
  · exact FjordLeaf6x47.sound H peak he
  · exact FjordLeaf6x48.sound H peak he
  · exact FjordLeaf6x49.sound H peak he
  · exact FjordLeaf6x50.sound H peak he
  · exact FjordLeaf6x51.sound H peak he
  · exact FjordLeaf6x52.sound H peak he
  · exact FjordLeaf6x53.sound H peak he
  · exact FjordLeaf6x54.sound H peak he
  · exact FjordLeaf6x55.sound H peak he
  · exact FjordLeaf6x56.sound H peak he
  · exact FjordLeaf6x57.sound H peak he
  · exact FjordLeaf6x58.sound H peak he
  · exact FjordLeaf6x59.sound H peak he
  · exact FjordLeaf6x60.sound H peak he
  · exact FjordLeaf6x61.sound H peak he
  · exact FjordLeaf6x62.sound H peak he
  · exact FjordLeaf6x63.sound H peak he
  · exact FjordLeaf6x64.sound H peak he
  · exact FjordLeaf6x65.sound H peak he
  · exact FjordLeaf6x66.sound H peak he
  · exact FjordLeaf6x67.sound H peak he
  · exact FjordLeaf6x68.sound H peak he
  · exact FjordLeaf6x69.sound H peak he
  · exact FjordLeaf6x70.sound H peak he
  · exact FjordLeaf6x71.sound H peak he
end FjordRoot6
