import EmberBlock4x10
import EmberBlock4x12
import EmberBlock4x16
import EmberBlock4x2
import EmberBlock4x20
import EmberBlock4x24
import EmberBlock4x29
import EmberBlock4x34
import EmberBlock4x36
import EmberBlock4x39
import EmberBlock4x4
import EmberBlock4x42
import EmberBlock4x45
import EmberBlock4x50
import EmberBlock4x7
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot4
def keys : List Nat := [9169105039328331, 297399481191040075, 585629857342751819, 873860233494463563, 1738551361949598795, 2315012114253022283, 2891472866556445771, 4044394371163292747, 4620855123466716235, 4909085499618427979, 5197315875770139723, 5485546251921851467, 6350237380376986699, 6926698132680410187, 7503158884983833675, 8656080389590680651, 9232541141894104139, 9809001894197527627, 10961923398804374603, 11538384151107798091, 12114844903411221579, 13267766408018068555, 13844227160321492043, 14420687912624915531, 15573609417231762507, 16150070169535185995, 16726530921838609483, 17879452426445456459, 18455913178748879947, 18744143554900591691, 20761756187962573899, 23067599197176267851, 23355829573327979595, 36902657252458431563, 37190887628610143307, 37479118004761855051, 37767348380913566795, 38632039509368702027, 39208500261672125515, 39784961013975549003, 40937882518582395979, 41514343270885819467, 41802573647037531211, 42090804023189242955, 42379034399340954699, 43243725527796089931, 55349401326167983179, 55637631702319694923, 57655244335381677131, 59961087344595371083, 60249317720747082827]
def moves : PivotRows.Table := [(32, [(4, 5)]), (40, [(4, 5)]), (56, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 9), (9, 11), (10, 11)]), (96, [(4, 5)]), (160, [(4, 5)]), (168, [(4, 5)]), (184, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 9), (9, 11), (10, 11)]), (224, [(4, 5)]), (288, [(4, 5)]), (352, [(4, 5)]), (416, [(4, 5)]), (480, [(4, 5)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1056, [(4, 5)]), (1064, [(4, 5)]), (1080, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 9), (9, 11), (10, 11)]), (1120, [(4, 5)]), (1184, [(4, 5)]), (1192, [(4, 5)]), (1208, [(1, 4), (2, 5), (3, 5), (6, 9), (7, 11), (8, 9), (9, 11), (10, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1248, [(4, 5)]), (1264, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : BandStep.check 11 9169105039328331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 9169105039328331) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 9169105039328331 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf4x0.sound H peak he
  · exact EmberLeaf4x1.sound H peak he
  · exact EmberLeaf4x2.sound H peak he
  · exact EmberLeaf4x3.sound H peak he
  · exact EmberLeaf4x4.sound H peak he
  · exact EmberLeaf4x5.sound H peak he
  · exact EmberLeaf4x6.sound H peak he
  · exact EmberLeaf4x7.sound H peak he
  · exact EmberLeaf4x8.sound H peak he
  · exact EmberLeaf4x9.sound H peak he
  · exact EmberLeaf4x10.sound H peak he
  · exact EmberLeaf4x11.sound H peak he
  · exact EmberLeaf4x12.sound H peak he
  · exact EmberLeaf4x13.sound H peak he
  · exact EmberLeaf4x14.sound H peak he
  · exact EmberLeaf4x15.sound H peak he
  · exact EmberLeaf4x16.sound H peak he
  · exact EmberLeaf4x17.sound H peak he
  · exact EmberLeaf4x18.sound H peak he
  · exact EmberLeaf4x19.sound H peak he
  · exact EmberLeaf4x20.sound H peak he
  · exact EmberLeaf4x21.sound H peak he
  · exact EmberLeaf4x22.sound H peak he
  · exact EmberLeaf4x23.sound H peak he
  · exact EmberLeaf4x24.sound H peak he
  · exact EmberLeaf4x25.sound H peak he
  · exact EmberLeaf4x26.sound H peak he
  · exact EmberLeaf4x27.sound H peak he
  · exact EmberLeaf4x28.sound H peak he
  · exact EmberLeaf4x29.sound H peak he
  · exact EmberLeaf4x30.sound H peak he
  · exact EmberLeaf4x31.sound H peak he
  · exact EmberLeaf4x32.sound H peak he
  · exact EmberLeaf4x33.sound H peak he
  · exact EmberLeaf4x34.sound H peak he
  · exact EmberLeaf4x35.sound H peak he
  · exact EmberLeaf4x36.sound H peak he
  · exact EmberLeaf4x37.sound H peak he
  · exact EmberLeaf4x38.sound H peak he
  · exact EmberLeaf4x39.sound H peak he
  · exact EmberLeaf4x40.sound H peak he
  · exact EmberLeaf4x41.sound H peak he
  · exact EmberLeaf4x42.sound H peak he
  · exact EmberLeaf4x43.sound H peak he
  · exact EmberLeaf4x44.sound H peak he
  · exact EmberLeaf4x45.sound H peak he
  · exact EmberLeaf4x46.sound H peak he
  · exact EmberLeaf4x47.sound H peak he
  · exact EmberLeaf4x48.sound H peak he
  · exact EmberLeaf4x49.sound H peak he
  · exact EmberLeaf4x50.sound H peak he
end EmberRoot4
