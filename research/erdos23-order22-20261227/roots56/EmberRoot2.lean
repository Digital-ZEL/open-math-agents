import EmberBlock2x13
import EmberBlock2x16
import EmberBlock2x2
import EmberBlock2x21
import EmberBlock2x25
import EmberBlock2x30
import EmberBlock2x35
import EmberBlock2x39
import EmberBlock2x46
import EmberBlock2x5
import EmberBlock2x50
import EmberBlock2x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace EmberRoot2
def keys : List Nat := [23382493999072331, 311612870150784075, 599843246302495819, 888073622454207563, 1176303998605919307, 1464534374757631051, 1752764750909342795, 2329225503212766283, 2905686255516189771, 3482147007819613259, 4058607760123036747, 4635068512426460235, 4923298888578171979, 5211529264729883723, 5499759640881595467, 5787990017033307211, 6076220393185018955, 6364450769336730699, 6940911521640154187, 7517372273943577675, 8093833026247001163, 8670293778550424651, 9246754530853848139, 9534984907005559883, 10399676035460695115, 10687906411612406859, 11552597540067542091, 12705519044674389067, 13858440549281236043, 14146670925432947787, 15011362053888083019, 15299592430039794763, 16164283558494929995, 17317205063101776971, 18470126567708623947, 18758356943860335691, 19046587320012047435, 19334817696163759179, 20775969576922317899, 21352430329225741387, 23081812586136011851, 23370042962287723595, 25387655595349705803, 36916870641418175563, 38069792146025022539, 39222713650631869515, 40375635155238716491, 46140242678272951371, 47293164182879798347, 48446085687486645323, 49599007192093492299]
def moves : PivotRows.Table := [(56, [(10, 11)]), (184, [(10, 11)]), (656, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11)]), (664, [(0, 9), (1, 10), (2, 11), (3, 11), (4, 5), (5, 8), (6, 7), (7, 11)]), (720, [(0, 9), (1, 2), (2, 11), (3, 10), (4, 5), (5, 8), (6, 7), (8, 9), (10, 11)])]
theorem walked : BandStep.check 11 23382493999072331 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23382493999072331) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23382493999072331 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact EmberLeaf2x0.sound H peak he
  · exact EmberLeaf2x1.sound H peak he
  · exact EmberLeaf2x2.sound H peak he
  · exact EmberLeaf2x3.sound H peak he
  · exact EmberLeaf2x4.sound H peak he
  · exact EmberLeaf2x5.sound H peak he
  · exact EmberLeaf2x6.sound H peak he
  · exact EmberLeaf2x7.sound H peak he
  · exact EmberLeaf2x8.sound H peak he
  · exact EmberLeaf2x9.sound H peak he
  · exact EmberLeaf2x10.sound H peak he
  · exact EmberLeaf2x11.sound H peak he
  · exact EmberLeaf2x12.sound H peak he
  · exact EmberLeaf2x13.sound H peak he
  · exact EmberLeaf2x14.sound H peak he
  · exact EmberLeaf2x15.sound H peak he
  · exact EmberLeaf2x16.sound H peak he
  · exact EmberLeaf2x17.sound H peak he
  · exact EmberLeaf2x18.sound H peak he
  · exact EmberLeaf2x19.sound H peak he
  · exact EmberLeaf2x20.sound H peak he
  · exact EmberLeaf2x21.sound H peak he
  · exact EmberLeaf2x22.sound H peak he
  · exact EmberLeaf2x23.sound H peak he
  · exact EmberLeaf2x24.sound H peak he
  · exact EmberLeaf2x25.sound H peak he
  · exact EmberLeaf2x26.sound H peak he
  · exact EmberLeaf2x27.sound H peak he
  · exact EmberLeaf2x28.sound H peak he
  · exact EmberLeaf2x29.sound H peak he
  · exact EmberLeaf2x30.sound H peak he
  · exact EmberLeaf2x31.sound H peak he
  · exact EmberLeaf2x32.sound H peak he
  · exact EmberLeaf2x33.sound H peak he
  · exact EmberLeaf2x34.sound H peak he
  · exact EmberLeaf2x35.sound H peak he
  · exact EmberLeaf2x36.sound H peak he
  · exact EmberLeaf2x37.sound H peak he
  · exact EmberLeaf2x38.sound H peak he
  · exact EmberLeaf2x39.sound H peak he
  · exact EmberLeaf2x40.sound H peak he
  · exact EmberLeaf2x41.sound H peak he
  · exact EmberLeaf2x42.sound H peak he
  · exact EmberLeaf2x43.sound H peak he
  · exact EmberLeaf2x44.sound H peak he
  · exact EmberLeaf2x45.sound H peak he
  · exact EmberLeaf2x46.sound H peak he
  · exact EmberLeaf2x47.sound H peak he
  · exact EmberLeaf2x48.sound H peak he
  · exact EmberLeaf2x49.sound H peak he
  · exact EmberLeaf2x50.sound H peak he
end EmberRoot2
