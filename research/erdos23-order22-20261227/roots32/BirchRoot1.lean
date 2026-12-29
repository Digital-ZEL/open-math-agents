import BirchBlock1x10
import BirchBlock1x16
import BirchBlock1x25
import BirchBlock1x34
import BirchBlock1x4
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace BirchRoot1
def keys : List Nat := [10442613376091211, 298672989527802955, 586903365679514699, 1163364117982938187, 1451594494134649931, 1739824870286361675, 2316285622589785163, 3469207127196632139, 4622128631803479115, 4910359007955190859, 5198589384106902603, 6927971641017173067, 9233814650230867019, 9522045026382578763, 9810275402534290507, 10386736154837713995, 10674966530989425739, 10963196907141137483, 11539657659444560971, 12692579164051407947, 13845500668658254923, 14133731044809966667, 14421961420961678411, 18457186687085642827, 19610108191692489803, 20763029696299336779, 21915951200906183755, 36903930760795194443, 37480391513098617931, 39209773770008888395, 41515616779222582347, 42092077531526005835, 43821459788436276299, 55350674834504746059, 57656517843718440011]
def moves : PivotRows.Table := [(24, [(10, 11)]), (56, [(10, 11)]), (152, [(10, 11)]), (280, [(10, 11)]), (312, [(10, 11)]), (408, [(10, 11)]), (448, [(0, 6), (5, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 10442613376091211 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 10442613376091211) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 10442613376091211 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact BirchLeaf1x0.sound H peak he
  · exact BirchLeaf1x1.sound H peak he
  · exact BirchLeaf1x2.sound H peak he
  · exact BirchLeaf1x3.sound H peak he
  · exact BirchLeaf1x4.sound H peak he
  · exact BirchLeaf1x5.sound H peak he
  · exact BirchLeaf1x6.sound H peak he
  · exact BirchLeaf1x7.sound H peak he
  · exact BirchLeaf1x8.sound H peak he
  · exact BirchLeaf1x9.sound H peak he
  · exact BirchLeaf1x10.sound H peak he
  · exact BirchLeaf1x11.sound H peak he
  · exact BirchLeaf1x12.sound H peak he
  · exact BirchLeaf1x13.sound H peak he
  · exact BirchLeaf1x14.sound H peak he
  · exact BirchLeaf1x15.sound H peak he
  · exact BirchLeaf1x16.sound H peak he
  · exact BirchLeaf1x17.sound H peak he
  · exact BirchLeaf1x18.sound H peak he
  · exact BirchLeaf1x19.sound H peak he
  · exact BirchLeaf1x20.sound H peak he
  · exact BirchLeaf1x21.sound H peak he
  · exact BirchLeaf1x22.sound H peak he
  · exact BirchLeaf1x23.sound H peak he
  · exact BirchLeaf1x24.sound H peak he
  · exact BirchLeaf1x25.sound H peak he
  · exact BirchLeaf1x26.sound H peak he
  · exact BirchLeaf1x27.sound H peak he
  · exact BirchLeaf1x28.sound H peak he
  · exact BirchLeaf1x29.sound H peak he
  · exact BirchLeaf1x30.sound H peak he
  · exact BirchLeaf1x31.sound H peak he
  · exact BirchLeaf1x32.sound H peak he
  · exact BirchLeaf1x33.sound H peak he
  · exact BirchLeaf1x34.sound H peak he
end BirchRoot1
