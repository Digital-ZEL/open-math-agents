import FjordBlock5x11
import FjordBlock5x14
import FjordBlock5x19
import FjordBlock5x2
import FjordBlock5x22
import FjordBlock5x26
import FjordBlock5x32
import FjordBlock5x34
import FjordBlock5x37
import FjordBlock5x4
import FjordBlock5x40
import FjordBlock5x43
import FjordBlock5x46
import FjordBlock5x51
import FjordBlock5x55
import FjordBlock5x6
import FjordBlock5x60
import FjordBlock5x68
import FjordBlock5x69
import FjordBlock5x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot5
def keys : List Nat := [19985139484361803, 308215515636073547, 596445891787785291, 884676267939497035, 1172906644091208779, 1461137020242920523, 1749367396394632267, 2037597772546344011, 2325828148698055755, 2614058524849767499, 2902288901001479243, 3190519277153190987, 3478749653304902731, 3766980029456614475, 4055210405608326219, 4631671157911749707, 5784592662518596683, 6937514167125443659, 8090435671732290635, 9243357176339137611, 9819817928642561099, 10396278680945984587, 10972739433249408075, 11549200185552831563, 12125660937856255051, 12702121690159678539, 13278582442463102027, 13855043194766525515, 15007964699373372491, 16160886203980219467, 17313807708587066443, 18466729213193913419, 18754959589345625163, 19043189965497336907, 19331420341649048651, 19619650717800760395, 19907881093952472139, 20196111470104183883, 20484341846255895627, 20772572222407607371, 21060802598559319115, 21349032974711030859, 21637263350862742603, 21925493727014454347, 22213724103166166091, 22501954479317877835, 23078415231621301323, 24231336736228148299, 25384258240834995275, 26537179745441842251, 27690101250048689227, 28266562002352112715, 28843022754655536203, 29419483506958959691, 29995944259262383179, 30572405011565806667, 31148865763869230155, 31725326516172653643, 32301787268476077131, 33454708773082924107, 34607630277689771083, 35760551782296618059, 36913473286903465035, 39219316296117158987, 41525159305330852939, 43831002314544546891, 46136845323758240843, 48442688332971934795, 50748531342185628747, 53054374351399322699]
def moves : PivotRows.Table := [(120, [(10, 11)]), (632, [(10, 11)])]
theorem walked : BandStep.check 11 19985139484361803 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 19985139484361803) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 19985139484361803 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf5x0.sound H peak he
  · exact FjordLeaf5x1.sound H peak he
  · exact FjordLeaf5x2.sound H peak he
  · exact FjordLeaf5x3.sound H peak he
  · exact FjordLeaf5x4.sound H peak he
  · exact FjordLeaf5x5.sound H peak he
  · exact FjordLeaf5x6.sound H peak he
  · exact FjordLeaf5x7.sound H peak he
  · exact FjordLeaf5x8.sound H peak he
  · exact FjordLeaf5x9.sound H peak he
  · exact FjordLeaf5x10.sound H peak he
  · exact FjordLeaf5x11.sound H peak he
  · exact FjordLeaf5x12.sound H peak he
  · exact FjordLeaf5x13.sound H peak he
  · exact FjordLeaf5x14.sound H peak he
  · exact FjordLeaf5x15.sound H peak he
  · exact FjordLeaf5x16.sound H peak he
  · exact FjordLeaf5x17.sound H peak he
  · exact FjordLeaf5x18.sound H peak he
  · exact FjordLeaf5x19.sound H peak he
  · exact FjordLeaf5x20.sound H peak he
  · exact FjordLeaf5x21.sound H peak he
  · exact FjordLeaf5x22.sound H peak he
  · exact FjordLeaf5x23.sound H peak he
  · exact FjordLeaf5x24.sound H peak he
  · exact FjordLeaf5x25.sound H peak he
  · exact FjordLeaf5x26.sound H peak he
  · exact FjordLeaf5x27.sound H peak he
  · exact FjordLeaf5x28.sound H peak he
  · exact FjordLeaf5x29.sound H peak he
  · exact FjordLeaf5x30.sound H peak he
  · exact FjordLeaf5x31.sound H peak he
  · exact FjordLeaf5x32.sound H peak he
  · exact FjordLeaf5x33.sound H peak he
  · exact FjordLeaf5x34.sound H peak he
  · exact FjordLeaf5x35.sound H peak he
  · exact FjordLeaf5x36.sound H peak he
  · exact FjordLeaf5x37.sound H peak he
  · exact FjordLeaf5x38.sound H peak he
  · exact FjordLeaf5x39.sound H peak he
  · exact FjordLeaf5x40.sound H peak he
  · exact FjordLeaf5x41.sound H peak he
  · exact FjordLeaf5x42.sound H peak he
  · exact FjordLeaf5x43.sound H peak he
  · exact FjordLeaf5x44.sound H peak he
  · exact FjordLeaf5x45.sound H peak he
  · exact FjordLeaf5x46.sound H peak he
  · exact FjordLeaf5x47.sound H peak he
  · exact FjordLeaf5x48.sound H peak he
  · exact FjordLeaf5x49.sound H peak he
  · exact FjordLeaf5x50.sound H peak he
  · exact FjordLeaf5x51.sound H peak he
  · exact FjordLeaf5x52.sound H peak he
  · exact FjordLeaf5x53.sound H peak he
  · exact FjordLeaf5x54.sound H peak he
  · exact FjordLeaf5x55.sound H peak he
  · exact FjordLeaf5x56.sound H peak he
  · exact FjordLeaf5x57.sound H peak he
  · exact FjordLeaf5x58.sound H peak he
  · exact FjordLeaf5x59.sound H peak he
  · exact FjordLeaf5x60.sound H peak he
  · exact FjordLeaf5x61.sound H peak he
  · exact FjordLeaf5x62.sound H peak he
  · exact FjordLeaf5x63.sound H peak he
  · exact FjordLeaf5x64.sound H peak he
  · exact FjordLeaf5x65.sound H peak he
  · exact FjordLeaf5x66.sound H peak he
  · exact FjordLeaf5x67.sound H peak he
  · exact FjordLeaf5x68.sound H peak he
  · exact FjordLeaf5x69.sound H peak he
end FjordRoot5
