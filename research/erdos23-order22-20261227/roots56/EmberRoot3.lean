import EmberBlock3x13
import EmberBlock3x17
import EmberBlock3x2
import EmberBlock3x21
import EmberBlock3x25
import EmberBlock3x30
import EmberBlock3x36
import EmberBlock3x42
import EmberBlock3x48
import EmberBlock3x5
import EmberBlock3x51
import EmberBlock3x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot3
def keys : List Nat := [14919827877987403, 303150204029699147, 591380580181410891, 1167841332484834379, 1456071708636546123, 1744302084788257867, 2320762837091681355, 2897223589395104843, 3473684341698528331, 4050145094001951819, 4626605846305375307, 4914836222457087051, 5203066598608798795, 5779527350912222283, 6067757727063934027, 6355988103215645771, 6932448855519069259, 7508909607822492747, 8085370360125916235, 8661831112429339723, 9238291864732763211, 9526522240884474955, 10391213369339610187, 10679443745491321931, 11544134873946457163, 12697056378553304139, 13849977883160151115, 14138208259311862859, 15002899387766998091, 16155820892373845067, 17308742396980692043, 18461663901587539019, 19614585406194385995, 20767506910801232971, 21920428415408079947, 23073349920014926923, 24226271424621773899, 25379192929228620875, 26532114433835467851, 27685035938442314827, 28837957443049161803, 29990878947656008779, 31143800452262855755, 32296721956869702731, 33449643461476549707, 34602564966083396683, 36908407975297090635, 37484868727600514123, 39214250984510784587, 39790711736814208075, 55355152049006642251, 57660995058220336203]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (184, [(10, 11)]), (424, [(0, 3), (1, 10), (2, 11), (4, 6), (5, 9), (6, 9), (9, 10), (10, 11)]), (992, [(0, 11), (1, 6), (2, 7), (3, 8), (4, 9)])]
theorem walked : BandStep.check 11 14919827877987403 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 14919827877987403) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 14919827877987403 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf3x0.sound H peak he
  · exact EmberLeaf3x1.sound H peak he
  · exact EmberLeaf3x2.sound H peak he
  · exact EmberLeaf3x3.sound H peak he
  · exact EmberLeaf3x4.sound H peak he
  · exact EmberLeaf3x5.sound H peak he
  · exact EmberLeaf3x6.sound H peak he
  · exact EmberLeaf3x7.sound H peak he
  · exact EmberLeaf3x8.sound H peak he
  · exact EmberLeaf3x9.sound H peak he
  · exact EmberLeaf3x10.sound H peak he
  · exact EmberLeaf3x11.sound H peak he
  · exact EmberLeaf3x12.sound H peak he
  · exact EmberLeaf3x13.sound H peak he
  · exact EmberLeaf3x14.sound H peak he
  · exact EmberLeaf3x15.sound H peak he
  · exact EmberLeaf3x16.sound H peak he
  · exact EmberLeaf3x17.sound H peak he
  · exact EmberLeaf3x18.sound H peak he
  · exact EmberLeaf3x19.sound H peak he
  · exact EmberLeaf3x20.sound H peak he
  · exact EmberLeaf3x21.sound H peak he
  · exact EmberLeaf3x22.sound H peak he
  · exact EmberLeaf3x23.sound H peak he
  · exact EmberLeaf3x24.sound H peak he
  · exact EmberLeaf3x25.sound H peak he
  · exact EmberLeaf3x26.sound H peak he
  · exact EmberLeaf3x27.sound H peak he
  · exact EmberLeaf3x28.sound H peak he
  · exact EmberLeaf3x29.sound H peak he
  · exact EmberLeaf3x30.sound H peak he
  · exact EmberLeaf3x31.sound H peak he
  · exact EmberLeaf3x32.sound H peak he
  · exact EmberLeaf3x33.sound H peak he
  · exact EmberLeaf3x34.sound H peak he
  · exact EmberLeaf3x35.sound H peak he
  · exact EmberLeaf3x36.sound H peak he
  · exact EmberLeaf3x37.sound H peak he
  · exact EmberLeaf3x38.sound H peak he
  · exact EmberLeaf3x39.sound H peak he
  · exact EmberLeaf3x40.sound H peak he
  · exact EmberLeaf3x41.sound H peak he
  · exact EmberLeaf3x42.sound H peak he
  · exact EmberLeaf3x43.sound H peak he
  · exact EmberLeaf3x44.sound H peak he
  · exact EmberLeaf3x45.sound H peak he
  · exact EmberLeaf3x46.sound H peak he
  · exact EmberLeaf3x47.sound H peak he
  · exact EmberLeaf3x48.sound H peak he
  · exact EmberLeaf3x49.sound H peak he
  · exact EmberLeaf3x50.sound H peak he
  · exact EmberLeaf3x51.sound H peak he
end EmberRoot3
