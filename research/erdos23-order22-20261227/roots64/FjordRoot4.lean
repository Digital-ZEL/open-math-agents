import FjordBlock4x12
import FjordBlock4x14
import FjordBlock4x17
import FjordBlock4x2
import FjordBlock4x22
import FjordBlock4x25
import FjordBlock4x28
import FjordBlock4x32
import FjordBlock4x37
import FjordBlock4x39
import FjordBlock4x4
import FjordBlock4x43
import FjordBlock4x47
import FjordBlock4x49
import FjordBlock4x53
import FjordBlock4x55
import FjordBlock4x59
import FjordBlock4x6
import FjordBlock4x63
import FjordBlock4x66
import FjordBlock4x9
set_option maxRecDepth 120000
set_option maxHeartbeats 900000000
namespace FjordRoot4
def keys : List Nat := [1285606668174411, 289515982819886155, 577746358971597899, 865976735123309643, 1154207111275021387, 1442437487426733131, 1730667863578444875, 2307128615881868363, 2883589368185291851, 3460050120488715339, 4036510872792138827, 4612971625095562315, 4901202001247274059, 5189432377398985803, 5477662753550697547, 5765893129702409291, 6054123505854121035, 6342353882005832779, 6918814634309256267, 7495275386612679755, 8071736138916103243, 9224657643522950219, 9801118395826373707, 10377579148129797195, 10954039900433220683, 11530500652736644171, 12106961405040067659, 12683422157343491147, 13259882909646914635, 13836343661950338123, 14412804414253761611, 14989265166557185099, 15565725918860608587, 16142186671164032075, 16718647423467455563, 17295108175770879051, 18448029680377726027, 18736260056529437771, 19600951184984573003, 19889181561136284747, 20753872689591419979, 21906794194198266955, 23059715698805113931, 23347946074956825675, 24212637203411960907, 24500867579563672651, 36894773754087277643, 37183004130238989387, 37471234506390701131, 37759464882542412875, 39200616763300971595, 39777077515604395083, 41506459772514665547, 41794690148666377291, 42082920524818089035, 42371150900969800779, 46118145790942053451, 46694606543245476939, 48423988800155747403, 49000449552459170891, 50729831809369441355, 51306292561672864843, 55341517827796829259, 55629748203948541003, 57647360837010523211, 59953203846224217163, 60241434222375928907]
def moves : PivotRows.Table := [(56, [(2, 3), (7, 8), (9, 11), (10, 11)]), (184, [(2, 3), (7, 8), (9, 11), (10, 11)]), (240, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (496, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (704, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (736, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1216, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1232, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1472, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1488, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)]), (1728, [(0, 2), (1, 6), (3, 7), (4, 9), (5, 10), (8, 11)])]
theorem walked : BandStep.check 11 1285606668174411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 11 = LiveBranch.unpack 1285606668174411) : LiveBranch.Valid H := by
  obtain ⟨v,h,he⟩ := BandStep.step peak 11 1285606668174411 keys moves eq walked
  unfold keys at h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact FjordLeaf4x0.sound H peak he
  · exact FjordLeaf4x1.sound H peak he
  · exact FjordLeaf4x2.sound H peak he
  · exact FjordLeaf4x3.sound H peak he
  · exact FjordLeaf4x4.sound H peak he
  · exact FjordLeaf4x5.sound H peak he
  · exact FjordLeaf4x6.sound H peak he
  · exact FjordLeaf4x7.sound H peak he
  · exact FjordLeaf4x8.sound H peak he
  · exact FjordLeaf4x9.sound H peak he
  · exact FjordLeaf4x10.sound H peak he
  · exact FjordLeaf4x11.sound H peak he
  · exact FjordLeaf4x12.sound H peak he
  · exact FjordLeaf4x13.sound H peak he
  · exact FjordLeaf4x14.sound H peak he
  · exact FjordLeaf4x15.sound H peak he
  · exact FjordLeaf4x16.sound H peak he
  · exact FjordLeaf4x17.sound H peak he
  · exact FjordLeaf4x18.sound H peak he
  · exact FjordLeaf4x19.sound H peak he
  · exact FjordLeaf4x20.sound H peak he
  · exact FjordLeaf4x21.sound H peak he
  · exact FjordLeaf4x22.sound H peak he
  · exact FjordLeaf4x23.sound H peak he
  · exact FjordLeaf4x24.sound H peak he
  · exact FjordLeaf4x25.sound H peak he
  · exact FjordLeaf4x26.sound H peak he
  · exact FjordLeaf4x27.sound H peak he
  · exact FjordLeaf4x28.sound H peak he
  · exact FjordLeaf4x29.sound H peak he
  · exact FjordLeaf4x30.sound H peak he
  · exact FjordLeaf4x31.sound H peak he
  · exact FjordLeaf4x32.sound H peak he
  · exact FjordLeaf4x33.sound H peak he
  · exact FjordLeaf4x34.sound H peak he
  · exact FjordLeaf4x35.sound H peak he
  · exact FjordLeaf4x36.sound H peak he
  · exact FjordLeaf4x37.sound H peak he
  · exact FjordLeaf4x38.sound H peak he
  · exact FjordLeaf4x39.sound H peak he
  · exact FjordLeaf4x40.sound H peak he
  · exact FjordLeaf4x41.sound H peak he
  · exact FjordLeaf4x42.sound H peak he
  · exact FjordLeaf4x43.sound H peak he
  · exact FjordLeaf4x44.sound H peak he
  · exact FjordLeaf4x45.sound H peak he
  · exact FjordLeaf4x46.sound H peak he
  · exact FjordLeaf4x47.sound H peak he
  · exact FjordLeaf4x48.sound H peak he
  · exact FjordLeaf4x49.sound H peak he
  · exact FjordLeaf4x50.sound H peak he
  · exact FjordLeaf4x51.sound H peak he
  · exact FjordLeaf4x52.sound H peak he
  · exact FjordLeaf4x53.sound H peak he
  · exact FjordLeaf4x54.sound H peak he
  · exact FjordLeaf4x55.sound H peak he
  · exact FjordLeaf4x56.sound H peak he
  · exact FjordLeaf4x57.sound H peak he
  · exact FjordLeaf4x58.sound H peak he
  · exact FjordLeaf4x59.sound H peak he
  · exact FjordLeaf4x60.sound H peak he
  · exact FjordLeaf4x61.sound H peak he
  · exact FjordLeaf4x62.sound H peak he
  · exact FjordLeaf4x63.sound H peak he
  · exact FjordLeaf4x64.sound H peak he
  · exact FjordLeaf4x65.sound H peak he
  · exact FjordLeaf4x66.sound H peak he
end FjordRoot4
