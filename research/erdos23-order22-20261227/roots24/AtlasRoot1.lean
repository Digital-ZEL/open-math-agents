import AtlasLeaf1x0
import AtlasLeaf1x1
import AtlasLeaf1x2
import AtlasLeaf1x3
import AtlasLeaf1x4
import AtlasLeaf1x5
import AtlasLeaf1x6
import AtlasLeaf1x7
import AtlasLeaf1x8
import AtlasLeaf1x9
import AtlasLeaf1x10
import AtlasLeaf1x11
import AtlasLeaf1x12
import AtlasLeaf1x13
import AtlasLeaf1x14
import AtlasLeaf1x15
import AtlasLeaf1x16
import AtlasLeaf1x17
import AtlasLeaf1x18
import AtlasLeaf1x19
import AtlasLeaf1x20
import AtlasLeaf1x21
import AtlasLeaf1x22
import AtlasLeaf1x23
import AtlasLeaf1x24
import AtlasLeaf1x25
import AtlasLeaf1x26
import AtlasLeaf1x27
import AtlasLeaf1x28
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasRoot1
def moves : PivotRows.Table := [(176, [(10, 11)]), (192, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (224, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (448, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (704, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (736, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1216, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1472, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)]), (1728, [(0, 6), (5, 11), (8, 11), (9, 11), (10, 11)])]
theorem walked : BandStep.check 11 1708101544641611 [1708101544641611, 578168853848065099, 1154629606151488587, 1731090358454912075, 2307551110758335563, 3460472615365182539, 4613394119972029515, 5189854872275453003, 5766315624578876491, 9225080138399417419, 9801540890702840907, 11530923147613111371, 13836766156826805323, 14413226909130228811, 18448452175254193227, 19601373679861040203, 20754295184467887179, 21907216689074734155, 23060138193681581131, 24213059698288428107, 36895196248963744843, 39201039258177438795, 41506882267391132747, 46118568285818520651, 48424411295032214603, 50730254304245908555, 55341940322673296459, 57647783331886990411, 59953626341100684363] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1708101544641611) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1708101544641611 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact AtlasLeaf1x0.sound H peak he
  · exact AtlasLeaf1x1.sound H peak he
  · exact AtlasLeaf1x2.sound H peak he
  · exact AtlasLeaf1x3.sound H peak he
  · exact AtlasLeaf1x4.sound H peak he
  · exact AtlasLeaf1x5.sound H peak he
  · exact AtlasLeaf1x6.sound H peak he
  · exact AtlasLeaf1x7.sound H peak he
  · exact AtlasLeaf1x8.sound H peak he
  · exact AtlasLeaf1x9.sound H peak he
  · exact AtlasLeaf1x10.sound H peak he
  · exact AtlasLeaf1x11.sound H peak he
  · exact AtlasLeaf1x12.sound H peak he
  · exact AtlasLeaf1x13.sound H peak he
  · exact AtlasLeaf1x14.sound H peak he
  · exact AtlasLeaf1x15.sound H peak he
  · exact AtlasLeaf1x16.sound H peak he
  · exact AtlasLeaf1x17.sound H peak he
  · exact AtlasLeaf1x18.sound H peak he
  · exact AtlasLeaf1x19.sound H peak he
  · exact AtlasLeaf1x20.sound H peak he
  · exact AtlasLeaf1x21.sound H peak he
  · exact AtlasLeaf1x22.sound H peak he
  · exact AtlasLeaf1x23.sound H peak he
  · exact AtlasLeaf1x24.sound H peak he
  · exact AtlasLeaf1x25.sound H peak he
  · exact AtlasLeaf1x26.sound H peak he
  · exact AtlasLeaf1x27.sound H peak he
  · exact AtlasLeaf1x28.sound H peak he
end AtlasRoot1
