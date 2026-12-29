import SixteenLeaf3x0
import SixteenLeaf3x1
import SixteenLeaf3x2
import SixteenLeaf3x3
import SixteenLeaf3x4
import SixteenLeaf3x5
import SixteenLeaf3x6
import SixteenLeaf3x7
import SixteenLeaf3x8
import SixteenLeaf3x9
import SixteenLeaf3x10
import SixteenLeaf3x11
import SixteenLeaf3x12
import SixteenLeaf3x13
import SixteenLeaf3x14
import SixteenLeaf3x15
import SixteenLeaf3x16
import SixteenLeaf3x17
import SixteenLeaf3x18
import SixteenLeaf3x19
import SixteenLeaf3x20
import SixteenLeaf3x21
import SixteenLeaf3x22
import SixteenLeaf3x23
import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenRoot3
def moves : PivotRows.Table := [(24, [(10, 11)]), (32, [(4, 5), (7, 8), (9, 10)]), (40, [(4, 5), (7, 8), (9, 10)]), (56, [(10, 11)]), (96, [(4, 5), (7, 8), (9, 10)]), (160, [(4, 5), (7, 8), (9, 10)]), (168, [(4, 5), (7, 8), (9, 10)]), (224, [(4, 5), (7, 8), (9, 10)]), (256, [(4, 5), (7, 8), (9, 10)]), (264, [(4, 5), (7, 8), (9, 10)]), (280, [(10, 11)]), (320, [(4, 5), (7, 8), (9, 10)]), (448, [(0, 7), (3, 4), (4, 11), (5, 10), (6, 7), (9, 11)]), (544, [(4, 5), (7, 8), (9, 10)]), (608, [(4, 5), (7, 8), (9, 10)]), (672, [(4, 5), (7, 8), (9, 10)]), (736, [(4, 5), (7, 8), (9, 10)]), (1024, [(4, 5), (7, 8), (9, 10)]), (1088, [(4, 5), (7, 8), (9, 10)]), (1280, [(4, 5), (7, 8), (9, 10)]), (1344, [(4, 5), (7, 8), (9, 10)])]
theorem walked : BandStep.check 11 5930226211554379 [5930226211554379, 294160602363266123, 582390978514977867, 1735312483121824843, 2311773235425248331, 2888233987728671819, 4041155492335518795, 4617616244638942283, 4905846620790654027, 6923459253852636235, 9805763015369753675, 12111606024583447627, 13840988281493718091, 14129218657645429835, 18452674299921105995, 20758517309134799947, 23064360318348493899, 25370203327562187851, 37475879125934081099, 39781722135147775051, 46699251162788856907, 49005094172002550859, 55346162447340209227, 57652005456553903179] moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 5930226211554379) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 5930226211554379 _ moves eq walked
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact SixteenLeaf3x0.sound H peak he
  · exact SixteenLeaf3x1.sound H peak he
  · exact SixteenLeaf3x2.sound H peak he
  · exact SixteenLeaf3x3.sound H peak he
  · exact SixteenLeaf3x4.sound H peak he
  · exact SixteenLeaf3x5.sound H peak he
  · exact SixteenLeaf3x6.sound H peak he
  · exact SixteenLeaf3x7.sound H peak he
  · exact SixteenLeaf3x8.sound H peak he
  · exact SixteenLeaf3x9.sound H peak he
  · exact SixteenLeaf3x10.sound H peak he
  · exact SixteenLeaf3x11.sound H peak he
  · exact SixteenLeaf3x12.sound H peak he
  · exact SixteenLeaf3x13.sound H peak he
  · exact SixteenLeaf3x14.sound H peak he
  · exact SixteenLeaf3x15.sound H peak he
  · exact SixteenLeaf3x16.sound H peak he
  · exact SixteenLeaf3x17.sound H peak he
  · exact SixteenLeaf3x18.sound H peak he
  · exact SixteenLeaf3x19.sound H peak he
  · exact SixteenLeaf3x20.sound H peak he
  · exact SixteenLeaf3x21.sound H peak he
  · exact SixteenLeaf3x22.sound H peak he
  · exact SixteenLeaf3x23.sound H peak he
end SixteenRoot3
