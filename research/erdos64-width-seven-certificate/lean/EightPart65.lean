import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_910 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 5, 0, 4, 10, 0, 6, 7, 0, 12, 0, 9, 10, 13, 0, 8, 11, 13, 1, 6, 1, 6]
def cert7_910 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[1, 13, 8, 12, 3, 5, 7, 0, 10, 14, 11, 9, 4, 6, 2],[7, 0, 14, 4, 12, 5, 13, 6, 2, 11, 8, 10, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[1, 12, 8, 13, 3, 5, 7, 0, 10, 14, 11, 9, 4, 6, 2],[7, 0, 14, 4, 12, 5, 13, 6, 2, 11, 8, 10, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 1, 7, 4, 12, 9, 10, 6, 11, 8, 0, 2, 13, 14, 3],[10, 1, 11, 14, 3, 0, 7, 2, 9, 5, 6, 8, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 1, 7, 4, 13, 9, 10, 6, 11, 8, 0, 2, 12, 14, 3],[10, 1, 11, 14, 3, 0, 7, 2, 9, 5, 6, 8, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 7, 10, 2, 4, 14, 6, 8, 11, 5, 12, 13],[3, 2, 6, 1, 7, 12, 9, 4, 10, 0, 5, 11, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 4, 12, 13, 5, 10, 9, 11, 6, 7, 1, 2, 0, 14, 3],[12, 10, 11, 14, 1, 4, 8, 9, 0, 6, 5, 7, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1190,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1190,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 10, 4, 0, 2, 12, 13, 11, 1, 3],[8, 13, 9, 14, 7, 4, 5, 3, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 10, 4, 0, 2, 13, 12, 11, 1, 3],[8, 13, 9, 14, 7, 4, 5, 3, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 11, 5, 1, 2, 12, 13, 10, 0, 3],[13, 8, 9, 14, 4, 7, 3, 5, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 11, 5, 1, 2, 13, 12, 10, 0, 3],[13, 8, 9, 14, 4, 7, 3, 5, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1410,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨163,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_910 : List (Audit64.Path (Codec64.parse key7_910).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_910 : Quick64.row (Codec64.parse key7_910).rows (cert7_910.map Prod.fst) path7_910 = true := by decide
theorem pass7_910 : test key7_910 keys8 cert7_910 = true := by decide +kernel
theorem row7_910 : ready key7_910 keys8 := bundle _ _ cert7_910 path7_910 audit7_910 pass7_910
def key7_891 : Key := [1, 1, 130, 0, 0, 1, 7, 130, 0, 4, 7, 1, 130, 131, 134, 1, 130, 131, 134, 136, 0, 7, 0, 6, 10, 11, 0, 6, 12, 1, 12, 0, 5, 6, 9, 1, 14]
def cert7_891 : List (Raw64.Move × Ticket) := [
  (⟨1,10240,1,0,0⟩,⟨784,[10, 0, 2, 3, 4, 13, 9, 12, 8, 11, 5, 1, 6, 7],[1, 11, 2, 3, 4, 10, 12, 13, 8, 6, 0, 9, 7, 5]⟩),
  (⟨1,2064,1,0,0⟩,⟨64,[5, 2, 1, 6, 7, 12, 0, 10, 13, 11, 9, 3, 8, 4],[6, 2, 1, 11, 13, 0, 3, 4, 12, 10, 7, 9, 5, 8]⟩),
  (⟨0,10240,0,0,0⟩,⟨819,[0, 4, 3, 10, 11, 2, 13, 6, 7, 5, 8, 9, 12, 1],[0, 13, 5, 2, 1, 9, 7, 8, 10, 11, 3, 4, 12, 6]⟩),
  (⟨7,8192,83,0,1⟩,⟨713,[8, 4, 5, 10, 9, 14, 13, 3, 12, 7, 6, 1, 11, 0, 2],[13, 11, 14, 7, 1, 2, 10, 9, 0, 4, 3, 12, 8, 6, 5]⟩),
  (⟨6,8192,19,0,1⟩,⟨336,[8, 12, 4, 13, 7, 2, 9, 3, 6, 11, 10, 14, 1, 5, 0],[14, 12, 5, 7, 2, 13, 8, 4, 0, 6, 10, 9, 1, 3, 11]⟩),
  (⟨4,8192,3,0,1⟩,⟨1118,[14, 3, 9, 13, 12, 8, 2, 5, 6, 7, 10, 0, 4, 11, 1],[11, 14, 6, 1, 12, 7, 8, 9, 5, 2, 10, 13, 4, 3, 0]⟩),
  (⟨1,2048,1,0,1⟩,⟨827,[2, 11, 8, 1, 4, 6, 7, 12, 14, 5, 0, 3, 9, 13, 10],[10, 3, 0, 11, 4, 9, 5, 6, 2, 12, 14, 1, 7, 13, 8]⟩),
  (⟨1,8192,1,0,1⟩,⟨1311,[11, 3, 6, 7, 10, 4, 5, 1, 2, 0, 13, 12, 14, 8, 9],[9, 7, 8, 1, 5, 6, 2, 3, 13, 14, 4, 0, 11, 10, 12]⟩),
  (⟨1,16,1,0,1⟩,⟨554,[8, 3, 5, 1, 4, 14, 2, 6, 7, 13, 10, 9, 12, 0, 11],[13, 3, 6, 1, 4, 2, 7, 8, 0, 11, 10, 14, 12, 9, 5]⟩),
  (⟨0,2048,0,0,1⟩,⟨942,[2, 6, 7, 0, 4, 9, 10, 13, 8, 1, 5, 3, 14, 11, 12],[3, 9, 0, 11, 4, 10, 1, 2, 8, 5, 6, 13, 14, 7, 12]⟩),
  (⟨0,8192,0,0,1⟩,⟨1068,[9, 6, 7, 12, 4, 2, 1, 11, 5, 10, 8, 0, 14, 13, 3],[11, 6, 5, 14, 4, 8, 1, 2, 10, 0, 9, 7, 3, 13, 12]⟩),
  (⟨14,10368,10451,1,0⟩,⟨374,[10, 9, 6, 8, 12, 11, 1, 5, 2, 4, 7, 3, 14, 0, 13],[13, 6, 8, 11, 9, 7, 2, 10, 3, 1, 0, 5, 4, 14, 12]⟩),
  (⟨14,10304,10451,1,0⟩,⟨374,[10, 9, 7, 8, 12, 11, 1, 5, 2, 4, 6, 3, 14, 0, 13],[13, 6, 8, 11, 9, 7, 10, 2, 3, 1, 0, 5, 4, 14, 12]⟩),
  (⟨14,2178,10451,1,0⟩,⟨993,[12, 0, 6, 13, 14, 5, 3, 1, 10, 9, 11, 2, 7, 8, 4],[1, 7, 11, 6, 14, 5, 2, 12, 13, 9, 8, 10, 0, 3, 4]⟩),
  (⟨14,2114,10451,1,0⟩,⟨993,[12, 0, 7, 13, 14, 5, 3, 1, 10, 9, 11, 2, 6, 8, 4],[1, 7, 11, 6, 14, 5, 12, 2, 13, 9, 8, 10, 0, 3, 4]⟩),
  (⟨14,8321,10451,1,0⟩,⟨993,[10, 11, 6, 1, 14, 8, 3, 13, 12, 9, 0, 2, 7, 5, 4],[10, 3, 11, 6, 14, 13, 2, 12, 5, 9, 0, 1, 8, 7, 4]⟩),
  (⟨14,8257,10451,1,0⟩,⟨993,[10, 11, 7, 1, 14, 8, 3, 13, 12, 9, 0, 2, 6, 5, 4],[10, 3, 11, 6, 14, 13, 12, 2, 5, 9, 0, 1, 8, 7, 4]⟩),
  (⟨14,131,10451,1,0⟩,⟨374,[12, 9, 6, 5, 10, 0, 13, 8, 2, 4, 7, 3, 14, 11, 1],[5, 14, 8, 11, 9, 3, 2, 10, 7, 1, 4, 13, 0, 6, 12]⟩),
  (⟨14,67,10451,1,0⟩,⟨374,[12, 9, 7, 5, 10, 0, 13, 8, 2, 4, 6, 3, 14, 11, 1],[5, 14, 8, 11, 9, 3, 10, 2, 7, 1, 4, 13, 0, 6, 12]⟩)]
def path7_891 : List (Audit64.Path (Codec64.parse key7_891).rows) := [⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_891 : Quick64.row (Codec64.parse key7_891).rows (cert7_891.map Prod.fst) path7_891 = true := by decide
theorem pass7_891 : test key7_891 keys8 cert7_891 = true := by decide +kernel
theorem row7_891 : ready key7_891 keys8 := bundle _ _ cert7_891 path7_891 audit7_891 pass7_891
def key7_122 : Key := [0, 0, 1, 0, 4, 6, 0, 5, 0, 8, 1, 5, 1, 0, 4, 9, 11, 1, 8, 137, 0, 4, 5, 7, 1, 9, 139]
def cert7_122 : List (Raw64.Move × Ticket) := [
  (⟨6,128,4,0,1⟩,⟨283,[1, 3, 7, 8, 10, 2, 4, 5, 12, 11, 9, 6, 0],[12, 0, 5, 1, 6, 7, 11, 2, 3, 10, 4, 9, 8]⟩),
  (⟨7,0,2756,0,2⟩,⟨868,[3, 12, 13, 7, 8, 6, 1, 4, 11, 9, 2, 10, 5, 0],[13, 6, 10, 0, 7, 12, 5, 3, 4, 9, 11, 8, 1, 2]⟩),
  (⟨6,0,2756,0,2⟩,⟨868,[3, 12, 13, 6, 1, 7, 8, 5, 9, 11, 2, 0, 4, 10],[11, 4, 10, 0, 12, 7, 3, 5, 6, 8, 13, 9, 1, 2]⟩),
  (⟨2,0,2756,0,2⟩,⟨1489,[12, 13, 4, 5, 2, 0, 10, 9, 11, 1, 8, 3, 6, 7],[5, 9, 4, 11, 2, 3, 12, 13, 10, 7, 6, 8, 0, 1]⟩),
  (⟨12,2560,2756,1,1⟩,⟨655,[4, 5, 6, 7, 9, 11, 13, 2, 3, 1, 8, 0, 10, 12],[11, 9, 7, 8, 0, 1, 2, 3, 10, 4, 12, 5, 13, 6]⟩),
  (⟨12,2176,2756,1,1⟩,⟨1332,[9, 5, 7, 0, 2, 12, 13, 1, 8, 10, 3, 11, 6, 4],[3, 7, 4, 10, 13, 1, 12, 2, 8, 0, 9, 11, 5, 6]⟩),
  (⟨12,576,2756,1,1⟩,⟨1332,[11, 4, 6, 10, 2, 12, 13, 8, 1, 0, 3, 9, 7, 5],[9, 8, 4, 10, 1, 13, 2, 12, 7, 11, 3, 0, 5, 6]⟩),
  (⟨12,132,2756,1,1⟩,⟨866,[0, 13, 7, 8, 2, 11, 6, 3, 12, 9, 4, 5, 1, 10],[0, 12, 4, 7, 10, 11, 6, 2, 3, 9, 13, 5, 8, 1]⟩),
  (⟨12,68,2756,1,1⟩,⟨866,[10, 13, 6, 1, 2, 9, 7, 3, 12, 11, 5, 4, 8, 0],[13, 3, 4, 7, 11, 10, 2, 6, 12, 5, 0, 9, 8, 1]⟩),
  (⟨11,0,2756,0,2⟩,⟨1338,[6, 4, 7, 8, 11, 10, 2, 12, 13, 3, 1, 0, 5, 9],[11, 10, 6, 9, 1, 12, 0, 2, 3, 13, 5, 4, 7, 8]⟩),
  (⟨9,0,2756,0,2⟩,⟨1338,[7, 5, 6, 1, 9, 0, 2, 12, 13, 3, 8, 10, 4, 11],[5, 3, 6, 9, 12, 1, 2, 0, 10, 4, 11, 13, 7, 8]⟩),
  (⟨12,2048,2756,1,2⟩,⟨811,[5, 9, 8, 6, 13, 14, 12, 1, 3, 11, 2, 10, 0, 7, 4],[12, 7, 10, 8, 14, 0, 3, 13, 2, 1, 11, 9, 6, 4, 5]⟩),
  (⟨12,512,2756,1,2⟩,⟨811,[4, 11, 1, 7, 13, 14, 12, 8, 3, 9, 2, 0, 10, 6, 5],[11, 2, 10, 8, 0, 14, 13, 3, 7, 9, 12, 1, 6, 4, 5]⟩),
  (⟨12,128,2756,1,2⟩,⟨1252,[11, 0, 8, 6, 1, 13, 14, 4, 9, 10, 2, 12, 5, 3, 7],[1, 4, 10, 13, 7, 12, 3, 14, 2, 8, 9, 0, 11, 5, 6]⟩),
  (⟨12,64,2756,1,2⟩,⟨1252,[9, 10, 1, 7, 8, 13, 14, 5, 11, 0, 2, 12, 4, 3, 6],[9, 2, 10, 13, 12, 7, 14, 3, 4, 0, 1, 8, 11, 5, 6]⟩),
  (⟨12,4,2756,1,2⟩,⟨32,[3, 12, 4, 5, 0, 10, 1, 8, 2, 13, 14, 9, 11, 6, 7],[4, 6, 8, 0, 2, 3, 13, 14, 7, 11, 5, 12, 1, 9, 10]⟩)]
def path7_122 : List (Audit64.Path (Codec64.parse key7_122).rows) := [⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_122 : Quick64.row (Codec64.parse key7_122).rows (cert7_122.map Prod.fst) path7_122 = true := by decide
theorem pass7_122 : test key7_122 keys8 cert7_122 = true := by decide +kernel
theorem row7_122 : ready key7_122 keys8 := bundle _ _ cert7_122 path7_122 audit7_122 pass7_122
def key7_39 : Key := [0, 0, 0, 4, 0, 1, 0, 5, 6, 1, 7, 1, 7, 1, 9, 136, 137, 1, 4, 1, 6, 138, 0, 4, 5, 7, 0, 5, 8, 13]
def cert7_39 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨390,[1, 3, 6, 7, 11, 4, 0, 12, 9, 8, 5, 2, 10],[6, 0, 11, 1, 5, 10, 2, 3, 9, 8, 12, 4, 7]⟩),
  (⟨9,0,0,0,1⟩,⟨1115,[13, 12, 0, 11, 10, 4, 5, 8, 6, 7, 9, 2, 3, 1],[2, 13, 11, 12, 5, 6, 8, 9, 7, 10, 4, 3, 1, 0]⟩)]
def path7_39 : List (Audit64.Path (Codec64.parse key7_39).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_39 : Quick64.row (Codec64.parse key7_39).rows (cert7_39.map Prod.fst) path7_39 = true := by decide
theorem pass7_39 : test key7_39 keys8 cert7_39 = true := by decide +kernel
theorem row7_39 : ready key7_39 keys8 := bundle _ _ cert7_39 path7_39 audit7_39 pass7_39
def key7_551 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 1, 0, 4, 10, 0, 9, 0, 7, 8, 0, 6, 12, 13, 0, 4, 9, 12, 0, 4, 5, 11]
def cert7_551 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨1003,[7, 3, 4, 2, 6, 5, 9, 0, 1, 8, 12, 11, 10],[7, 8, 3, 1, 2, 5, 4, 0, 9, 6, 12, 11, 10]⟩),
  (⟨5,16,0,0,0⟩,⟨574,[12, 0, 11, 1, 2, 4, 3, 7, 5, 10, 6, 9, 8],[1, 3, 4, 6, 5, 8, 10, 7, 12, 11, 9, 2, 0]⟩),
  (⟨5,8,0,0,0⟩,⟨574,[12, 0, 11, 1, 2, 3, 4, 7, 5, 10, 6, 9, 8],[1, 3, 4, 5, 6, 8, 10, 7, 12, 11, 9, 2, 0]⟩),
  (⟨5,2,0,0,0⟩,⟨1672,[3, 4, 8, 11, 12, 0, 9, 10, 5, 2, 7, 6, 1],[5, 12, 9, 0, 1, 8, 11, 10, 2, 6, 7, 3, 4]⟩),
  (⟨5,0,0,0,1⟩,⟨227,[5, 0, 12, 6, 3, 4, 10, 9, 1, 7, 13, 11, 8, 2],[1, 8, 13, 4, 5, 0, 3, 9, 12, 7, 6, 11, 2, 10]⟩)]
def path7_551 : List (Audit64.Path (Codec64.parse key7_551).rows) := [⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_551 : Quick64.row (Codec64.parse key7_551).rows (cert7_551.map Prod.fst) path7_551 = true := by decide
theorem pass7_551 : test key7_551 keys8 cert7_551 = true := by decide +kernel
theorem row7_551 : ready key7_551 keys8 := bundle _ _ cert7_551 path7_551 audit7_551 pass7_551
def key7_241 : Key := [0, 0, 4, 0, 0, 4, 6, 0, 1, 6, 7, 1, 5, 1, 135, 136, 0, 6, 11, 0, 5, 8, 12, 1, 8, 136, 137, 1, 8, 136, 137, 140, 1, 4]
def cert7_241 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨1654,[10, 11, 3, 8, 6, 4, 1, 5, 2, 0, 12, 9, 7],[9, 6, 8, 2, 5, 7, 4, 12, 3, 11, 0, 1, 10]⟩),
  (⟨5,0,0,0,1⟩,⟨1638,[10, 11, 9, 3, 2, 6, 13, 5, 0, 1, 8, 4, 7, 12],[8, 9, 4, 3, 11, 7, 5, 12, 10, 2, 0, 1, 13, 6]⟩)]
def path7_241 : List (Audit64.Path (Codec64.parse key7_241).rows) := [⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_241 : Quick64.row (Codec64.parse key7_241).rows (cert7_241.map Prod.fst) path7_241 = true := by decide
theorem pass7_241 : test key7_241 keys8 cert7_241 = true := by decide +kernel
theorem row7_241 : ready key7_241 keys8 := bundle _ _ cert7_241 path7_241 audit7_241 pass7_241
def key7_147 : Key := [0, 0, 1, 1, 0, 4, 0, 4, 1, 5, 132, 1, 5, 132, 136, 1, 9, 136, 137, 1, 9, 136, 137, 138, 0, 4, 6, 7, 0, 5, 8, 0, 6, 8, 15]
def cert7_147 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨1071,[1, 6, 7, 3, 4, 9, 2, 10, 8, 5, 12, 0, 11],[11, 0, 6, 3, 4, 9, 1, 2, 8, 5, 7, 12, 10]⟩),
  (⟨2,512,0,0,0⟩,⟨1071,[1, 6, 7, 3, 4, 8, 2, 10, 9, 5, 12, 0, 11],[11, 0, 6, 3, 4, 9, 1, 2, 5, 8, 7, 12, 10]⟩),
  (⟨2,8,0,0,0⟩,⟨125,[1, 0, 11, 8, 9, 5, 12, 10, 3, 4, 6, 7, 2],[1, 0, 12, 8, 9, 5, 10, 11, 3, 4, 7, 2, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨652,[11, 12, 6, 7, 13, 4, 5, 1, 3, 2, 8, 9, 10, 0],[13, 7, 9, 8, 5, 6, 2, 3, 10, 11, 12, 0, 1, 4]⟩)]
def path7_147 : List (Audit64.Path (Codec64.parse key7_147).rows) := []
theorem audit7_147 : Quick64.row (Codec64.parse key7_147).rows (cert7_147.map Prod.fst) path7_147 = true := by decide
theorem pass7_147 : test key7_147 keys8 cert7_147 = true := by decide +kernel
theorem row7_147 : ready key7_147 keys8 := bundle _ _ cert7_147 path7_147 audit7_147 pass7_147
def key7_748 : Key := [1, 0, 4, 0, 0, 1, 7, 1, 7, 0, 5, 6, 8, 1, 6, 0, 5, 7, 1, 130, 134, 137, 1, 130, 134, 137, 139, 0, 6, 12, 0, 13, 14, 15]
def cert7_748 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,0⟩,⟨1371,[5, 4, 8, 9, 10, 12, 7, 6, 2, 11, 1, 0, 3],[11, 10, 8, 12, 1, 0, 7, 6, 2, 3, 4, 9, 5]⟩),
  (⟨4,0,0,0,1⟩,⟨761,[3, 7, 11, 5, 12, 8, 13, 6, 0, 2, 4, 1, 9, 10],[8, 11, 9, 0, 10, 3, 7, 1, 5, 12, 13, 2, 4, 6]⟩)]
def path7_748 : List (Audit64.Path (Codec64.parse key7_748).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_748 : Quick64.row (Codec64.parse key7_748).rows (cert7_748.map Prod.fst) path7_748 = true := by decide
theorem pass7_748 : test key7_748 keys8 cert7_748 = true := by decide +kernel
theorem row7_748 : ready key7_748 keys8 := bundle _ _ cert7_748 path7_748 audit7_748 pass7_748
def key7_463 : Key := [0, 1, 0, 5, 0, 0, 7, 1, 4, 1, 4, 131, 0, 6, 10, 1, 7, 0, 4, 6, 8, 0, 7, 8, 11]
def cert7_463 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨205,[2, 3, 4, 10, 5, 11, 7, 9, 8, 1, 0, 6],[10, 9, 0, 1, 2, 4, 11, 6, 8, 7, 3, 5]⟩)]
def path7_463 : List (Audit64.Path (Codec64.parse key7_463).rows) := [⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_463 : Quick64.row (Codec64.parse key7_463).rows (cert7_463.map Prod.fst) path7_463 = true := by decide
theorem pass7_463 : test key7_463 keys8 cert7_463 = true := by decide +kernel
theorem row7_463 : ready key7_463 keys8 := bundle _ _ cert7_463 path7_463 audit7_463 pass7_463
def key7_31 : Key := [0, 0, 0, 1, 4, 0, 6, 0, 5, 1, 9, 1, 9, 136, 1, 8, 136, 137, 1, 8, 136, 137, 138, 0, 4, 1, 6, 14, 136, 137, 138, 139, 1, 5, 14, 136, 137, 138, 139, 141, 0, 4, 5, 6]
def cert7_31 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1738,[6, 7, 3, 2, 14, 1, 0, 12, 10, 13, 11, 5, 4, 8, 9],[6, 5, 3, 2, 12, 11, 0, 1, 13, 14, 8, 10, 7, 9, 4]⟩)]
def path7_31 : List (Audit64.Path (Codec64.parse key7_31).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_31 : Quick64.row (Codec64.parse key7_31).rows (cert7_31.map Prod.fst) path7_31 = true := by decide
theorem pass7_31 : test key7_31 keys8 cert7_31 = true := by decide +kernel
theorem row7_31 : ready key7_31 keys8 := bundle _ _ cert7_31 path7_31 audit7_31 pass7_31
def key7_359 : Key := [0, 0, 4, 1, 1, 132, 0, 5, 6, 1, 4, 1, 132, 133, 1, 132, 133, 136, 1, 132, 133, 136, 137, 0, 10, 11, 0, 8, 13, 0, 7, 12, 14, 0, 4, 5, 12]
def cert7_359 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1638,[6, 7, 10, 12, 1, 3, 5, 0, 8, 11, 4, 9, 2, 13],[7, 4, 12, 5, 10, 6, 0, 1, 8, 11, 2, 9, 3, 13]⟩)]
def path7_359 : List (Audit64.Path (Codec64.parse key7_359).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_359 : Quick64.row (Codec64.parse key7_359).rows (cert7_359.map Prod.fst) path7_359 = true := by decide
theorem pass7_359 : test key7_359 keys8 cert7_359 = true := by decide +kernel
theorem row7_359 : ready key7_359 keys8 := bundle _ _ cert7_359 path7_359 audit7_359 pass7_359
def key7_838 : Key := [1, 1, 1, 131, 0, 0, 0, 7, 0, 8, 9, 0, 7, 8, 0, 5, 6, 11, 1, 10, 131, 132, 1, 9, 131, 132, 139, 0, 4, 1, 8, 15, 131, 132, 139, 140, 1, 7, 15, 131, 132, 139, 140, 142]
def cert7_838 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 3, 13, 7, 12, 9, 8, 4, 6, 10, 1, 2, 11, 5],[1, 11, 12, 2, 8, 14, 9, 4, 7, 6, 10, 13, 5, 3, 0]⟩)]
def path7_838 : List (Audit64.Path (Codec64.parse key7_838).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_838 : Quick64.row (Codec64.parse key7_838).rows (cert7_838.map Prod.fst) path7_838 = true := by decide
theorem pass7_838 : test key7_838 keys8 cert7_838 = true := by decide +kernel
theorem row7_838 : ready key7_838 keys8 := bundle _ _ cert7_838 path7_838 audit7_838 pass7_838
def key7_769 : Key := [1, 0, 4, 1, 5, 130, 1, 5, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 1, 130, 132, 133, 134, 135, 0, 10, 0, 9, 11, 0, 8, 0, 7, 13, 0, 6, 13, 14, 0, 4, 11, 12]
def cert7_769 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨368,[1, 12, 2, 3, 4, 5, 6, 7, 8, 9, 13, 0, 10, 11],[11, 0, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 1, 10]⟩)]
def path7_769 : List (Audit64.Path (Codec64.parse key7_769).rows) := []
theorem audit7_769 : Quick64.row (Codec64.parse key7_769).rows (cert7_769.map Prod.fst) path7_769 = true := by decide
theorem pass7_769 : test key7_769 keys8 cert7_769 = true := by decide +kernel
theorem row7_769 : ready key7_769 keys8 := bundle _ _ cert7_769 path7_769 audit7_769 pass7_769
end Joined64
