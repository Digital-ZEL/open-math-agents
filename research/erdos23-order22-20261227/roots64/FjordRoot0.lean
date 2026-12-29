import FjordBlock0x12
import FjordBlock0x14
import FjordBlock0x17
import FjordBlock0x2
import FjordBlock0x21
import FjordBlock0x25
import FjordBlock0x29
import FjordBlock0x33
import FjordBlock0x36
import FjordBlock0x39
import FjordBlock0x43
import FjordBlock0x47
import FjordBlock0x5
import FjordBlock0x50
import FjordBlock0x54
import FjordBlock0x62
import FjordBlock0x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot0
def keys : List Nat := [23380294975816779, 311610671127528523, 599841047279240267, 888071423430952011, 1176301799582663755, 1464532175734375499, 1752762551886087243, 2329223304189510731, 2905684056492934219, 3482144808796357707, 4058605561099781195, 4635066313403204683, 4923296689554916427, 5211527065706628171, 5499757441858339915, 5787987818010051659, 6076218194161763403, 6364448570313475147, 6940909322616898635, 7517370074920322123, 8093830827223745611, 8670291579527169099, 9246752331830592587, 9534982707982304331, 10399673836437439563, 10687904212589151307, 11552595341044286539, 12705516845651133515, 13858438350257980491, 14146668726409692235, 15011359854864827467, 15299590231016539211, 16164281359471674443, 17317202864078521419, 18470124368685368395, 18758354744837080139, 19046585120988791883, 19334815497140503627, 19623045873292215371, 19911276249443927115, 20199506625595638859, 20775967377899062347, 21352428130202485835, 21928888882505909323, 22505349634809332811, 23081810387112756299, 23370040763264468043, 23658271139416179787, 23946501515567891531, 24234731891719603275, 24522962267871315019, 24811192644023026763, 25387653396326450251, 25964114148629873739, 26540574900933297227, 36916868442394920011, 38069789947001766987, 39222711451608613963, 40375632956215460939, 46140240479249695819, 47293161983856542795, 48446083488463389771, 49599004993070236747]
def moves : PivotRows.Table := [(56, [(10, 11)]), (184, [(10, 11)]), (568, [(10, 11)]), (696, [(10, 11)]), (752, [(0, 11), (1, 4), (2, 9), (3, 7), (4, 5), (5, 6), (6, 10), (7, 8), (8, 11)])]
theorem walked : BandStep.check 11 23380294975816779 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 23380294975816779) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 23380294975816779 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf0x0.sound H peak he
  · exact FjordLeaf0x1.sound H peak he
  · exact FjordLeaf0x2.sound H peak he
  · exact FjordLeaf0x3.sound H peak he
  · exact FjordLeaf0x4.sound H peak he
  · exact FjordLeaf0x5.sound H peak he
  · exact FjordLeaf0x6.sound H peak he
  · exact FjordLeaf0x7.sound H peak he
  · exact FjordLeaf0x8.sound H peak he
  · exact FjordLeaf0x9.sound H peak he
  · exact FjordLeaf0x10.sound H peak he
  · exact FjordLeaf0x11.sound H peak he
  · exact FjordLeaf0x12.sound H peak he
  · exact FjordLeaf0x13.sound H peak he
  · exact FjordLeaf0x14.sound H peak he
  · exact FjordLeaf0x15.sound H peak he
  · exact FjordLeaf0x16.sound H peak he
  · exact FjordLeaf0x17.sound H peak he
  · exact FjordLeaf0x18.sound H peak he
  · exact FjordLeaf0x19.sound H peak he
  · exact FjordLeaf0x20.sound H peak he
  · exact FjordLeaf0x21.sound H peak he
  · exact FjordLeaf0x22.sound H peak he
  · exact FjordLeaf0x23.sound H peak he
  · exact FjordLeaf0x24.sound H peak he
  · exact FjordLeaf0x25.sound H peak he
  · exact FjordLeaf0x26.sound H peak he
  · exact FjordLeaf0x27.sound H peak he
  · exact FjordLeaf0x28.sound H peak he
  · exact FjordLeaf0x29.sound H peak he
  · exact FjordLeaf0x30.sound H peak he
  · exact FjordLeaf0x31.sound H peak he
  · exact FjordLeaf0x32.sound H peak he
  · exact FjordLeaf0x33.sound H peak he
  · exact FjordLeaf0x34.sound H peak he
  · exact FjordLeaf0x35.sound H peak he
  · exact FjordLeaf0x36.sound H peak he
  · exact FjordLeaf0x37.sound H peak he
  · exact FjordLeaf0x38.sound H peak he
  · exact FjordLeaf0x39.sound H peak he
  · exact FjordLeaf0x40.sound H peak he
  · exact FjordLeaf0x41.sound H peak he
  · exact FjordLeaf0x42.sound H peak he
  · exact FjordLeaf0x43.sound H peak he
  · exact FjordLeaf0x44.sound H peak he
  · exact FjordLeaf0x45.sound H peak he
  · exact FjordLeaf0x46.sound H peak he
  · exact FjordLeaf0x47.sound H peak he
  · exact FjordLeaf0x48.sound H peak he
  · exact FjordLeaf0x49.sound H peak he
  · exact FjordLeaf0x50.sound H peak he
  · exact FjordLeaf0x51.sound H peak he
  · exact FjordLeaf0x52.sound H peak he
  · exact FjordLeaf0x53.sound H peak he
  · exact FjordLeaf0x54.sound H peak he
  · exact FjordLeaf0x55.sound H peak he
  · exact FjordLeaf0x56.sound H peak he
  · exact FjordLeaf0x57.sound H peak he
  · exact FjordLeaf0x58.sound H peak he
  · exact FjordLeaf0x59.sound H peak he
  · exact FjordLeaf0x60.sound H peak he
  · exact FjordLeaf0x61.sound H peak he
  · exact FjordLeaf0x62.sound H peak he
end FjordRoot0
