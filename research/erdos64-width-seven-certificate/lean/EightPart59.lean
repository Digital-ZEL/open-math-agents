import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_904 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 4, 0, 5, 10, 0, 6, 7, 0, 12, 0, 8, 10, 13, 0, 9, 11, 13, 1, 6, 1, 6]
def cert7_904 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[1, 13, 8, 12, 3, 5, 6, 0, 11, 14, 10, 9, 4, 7, 2],[7, 0, 14, 4, 12, 5, 6, 13, 2, 11, 10, 8, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[1, 12, 8, 13, 3, 5, 6, 0, 11, 14, 10, 9, 4, 7, 2],[7, 0, 14, 4, 12, 5, 6, 13, 2, 11, 10, 8, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 1, 6, 4, 12, 9, 11, 7, 10, 8, 0, 2, 13, 14, 3],[10, 1, 11, 14, 3, 0, 2, 7, 9, 5, 8, 6, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 1, 6, 4, 13, 9, 11, 7, 10, 8, 0, 2, 12, 14, 3],[10, 1, 11, 14, 3, 0, 2, 7, 9, 5, 8, 6, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 6, 11, 2, 4, 14, 7, 8, 10, 5, 12, 13],[3, 2, 6, 1, 7, 12, 4, 9, 10, 0, 11, 5, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 4, 12, 13, 5, 11, 9, 10, 7, 6, 1, 2, 0, 14, 3],[12, 10, 11, 14, 1, 4, 9, 8, 0, 6, 7, 5, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1184,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1184,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 11, 4, 0, 2, 12, 13, 10, 1, 3],[8, 13, 9, 14, 7, 4, 3, 5, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 11, 4, 0, 2, 13, 12, 10, 1, 3],[8, 13, 9, 14, 7, 4, 3, 5, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 10, 5, 1, 2, 12, 13, 11, 0, 3],[13, 8, 9, 14, 4, 7, 5, 3, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 10, 5, 1, 2, 13, 12, 11, 0, 3],[13, 8, 9, 14, 4, 7, 5, 3, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1404,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨160,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_904 : List (Audit64.Path (Codec64.parse key7_904).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_904 : Quick64.row (Codec64.parse key7_904).rows (cert7_904.map Prod.fst) path7_904 = true := by decide
theorem pass7_904 : test key7_904 keys8 cert7_904 = true := by decide +kernel
theorem row7_904 : ready key7_904 keys8 := bundle _ _ cert7_904 path7_904 audit7_904 pass7_904
def key7_573 : Key := [0, 1, 4, 0, 4, 0, 6, 0, 1, 131, 1, 8, 131, 135, 1, 8, 131, 135, 136, 1, 7, 1, 6, 136, 137, 1, 0, 7, 14, 0, 4, 9, 0, 8, 15, 16]
def cert7_573 : List (Raw64.Move × Ticket) := [
  (⟨5,768,2,0,0⟩,⟨64,[0, 13, 5, 6, 7, 12, 1, 11, 10, 8, 4, 2, 3, 9],[0, 6, 11, 12, 10, 2, 3, 4, 9, 13, 8, 7, 5, 1]⟩),
  (⟨5,1280,2,0,0⟩,⟨784,[11, 1, 13, 2, 9, 10, 4, 12, 3, 8, 0, 5, 6, 7],[10, 1, 3, 8, 6, 11, 12, 13, 9, 4, 5, 0, 7, 2]⟩),
  (⟨1,1280,0,0,0⟩,⟨819,[1, 9, 2, 11, 8, 13, 10, 6, 7, 0, 3, 4, 12, 5],[9, 0, 2, 10, 11, 13, 7, 8, 4, 1, 6, 3, 12, 5]⟩),
  (⟨7,1024,98,0,1⟩,⟨1782,[1, 8, 6, 12, 9, 11, 10, 13, 4, 5, 0, 14, 3, 7, 2],[10, 0, 14, 12, 8, 9, 2, 13, 1, 4, 6, 5, 3, 7, 11]⟩),
  (⟨6,1024,34,0,1⟩,⟨1521,[14, 9, 13, 8, 5, 10, 7, 0, 2, 11, 3, 1, 6, 4, 12],[7, 11, 8, 10, 13, 4, 12, 6, 3, 1, 5, 9, 14, 2, 0]⟩),
  (⟨5,256,2,0,1⟩,⟨827,[13, 8, 3, 5, 9, 6, 7, 12, 14, 0, 1, 2, 4, 10, 11],[9, 10, 11, 2, 12, 3, 5, 6, 1, 4, 13, 14, 7, 0, 8]⟩),
  (⟨5,512,2,0,1⟩,⟨554,[3, 2, 0, 5, 9, 14, 13, 6, 7, 10, 11, 4, 12, 1, 8],[2, 13, 1, 0, 11, 3, 7, 8, 14, 4, 9, 10, 12, 6, 5]⟩),
  (⟨5,1024,2,0,1⟩,⟨1311,[8, 2, 6, 7, 11, 9, 0, 5, 13, 1, 10, 12, 14, 3, 4],[6, 9, 1, 13, 14, 7, 2, 3, 0, 5, 10, 4, 11, 8, 12]⟩),
  (⟨1,256,0,0,1⟩,⟨942,[13, 6, 7, 1, 9, 4, 11, 10, 3, 5, 0, 2, 14, 8, 12],[10, 3, 11, 8, 5, 9, 1, 2, 13, 4, 7, 6, 14, 0, 12]⟩),
  (⟨1,1024,0,0,1⟩,⟨1068,[4, 6, 7, 12, 9, 13, 5, 8, 0, 11, 3, 1, 14, 10, 2],[8, 11, 14, 10, 0, 6, 1, 2, 7, 4, 13, 9, 3, 5, 12]⟩),
  (⟨14,1408,2018,1,0⟩,⟨374,[11, 4, 6, 3, 12, 8, 5, 0, 13, 9, 7, 2, 14, 1, 10],[7, 13, 11, 3, 1, 6, 2, 10, 5, 9, 14, 0, 4, 8, 12]⟩),
  (⟨14,1344,2018,1,0⟩,⟨374,[11, 4, 7, 3, 12, 8, 5, 0, 13, 9, 6, 2, 14, 1, 10],[7, 13, 11, 3, 1, 6, 10, 2, 5, 9, 14, 0, 4, 8, 12]⟩),
  (⟨14,416,2018,1,0⟩,⟨993,[12, 1, 6, 10, 14, 0, 2, 5, 11, 4, 8, 13, 7, 3, 9],[5, 1, 6, 13, 9, 7, 2, 12, 10, 14, 3, 8, 0, 11, 4]⟩),
  (⟨14,352,2018,1,0⟩,⟨993,[12, 1, 7, 10, 14, 0, 2, 5, 11, 4, 8, 13, 6, 3, 9],[5, 1, 6, 13, 9, 7, 12, 2, 10, 14, 3, 8, 0, 11, 4]⟩),
  (⟨14,1154,2018,1,0⟩,⟨993,[11, 8, 6, 5, 14, 3, 2, 10, 12, 4, 1, 13, 7, 0, 9],[13, 10, 6, 5, 9, 3, 2, 12, 1, 14, 7, 0, 8, 11, 4]⟩),
  (⟨14,1090,2018,1,0⟩,⟨993,[11, 8, 7, 5, 14, 3, 2, 10, 12, 4, 1, 13, 6, 0, 9],[13, 10, 6, 5, 9, 3, 12, 2, 1, 14, 7, 0, 8, 11, 4]⟩),
  (⟨14,162,2018,1,0⟩,⟨374,[12, 4, 6, 0, 11, 1, 10, 3, 13, 9, 7, 2, 14, 8, 5],[3, 5, 11, 7, 1, 14, 2, 10, 13, 9, 6, 4, 0, 8, 12]⟩),
  (⟨14,98,2018,1,0⟩,⟨374,[12, 4, 7, 0, 11, 1, 10, 3, 13, 9, 6, 2, 14, 8, 5],[3, 5, 11, 7, 1, 14, 10, 2, 13, 9, 6, 4, 0, 8, 12]⟩),
  (⟨9,1024,482,0,1⟩,⟨1639,[6, 7, 2, 12, 13, 10, 1, 11, 4, 3, 14, 9, 5, 0, 8],[13, 6, 2, 9, 8, 12, 0, 1, 14, 11, 5, 7, 3, 4, 10]⟩)]
def path7_573 : List (Audit64.Path (Codec64.parse key7_573).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_573 : Quick64.row (Codec64.parse key7_573).rows (cert7_573.map Prod.fst) path7_573 = true := by decide
theorem pass7_573 : test key7_573 keys8 cert7_573 = true := by decide +kernel
theorem row7_573 : ready key7_573 keys8 := bundle _ _ cert7_573 path7_573 audit7_573 pass7_573
def key7_479 : Key := [0, 1, 1, 0, 4, 0, 1, 7, 0, 6, 8, 1, 4, 135, 0, 4, 5, 0, 7, 8, 1, 13, 135, 137, 0, 8, 10, 12]
def cert7_479 : List (Raw64.Move × Ticket) := [
  (⟨1,1024,0,0,1⟩,⟨1424,[12, 1, 8, 0, 11, 2, 4, 10, 9, 5, 3, 7, 6],[3, 1, 5, 10, 6, 9, 12, 11, 2, 8, 7, 4, 0]⟩),
  (⟨7,0,1190,0,2⟩,⟨1338,[10, 3, 1, 8, 7, 4, 2, 12, 13, 6, 9, 11, 0, 5],[12, 2, 6, 1, 5, 13, 9, 4, 3, 10, 0, 11, 7, 8]⟩),
  (⟨5,0,1190,0,2⟩,⟨1338,[1, 0, 10, 9, 5, 11, 2, 12, 13, 6, 8, 4, 3, 7],[1, 0, 6, 12, 11, 4, 9, 13, 10, 3, 2, 5, 7, 8]⟩),
  (⟨2,0,1190,0,2⟩,⟨1495,[12, 13, 0, 3, 2, 4, 11, 5, 7, 8, 9, 6, 1, 10],[2, 12, 4, 3, 5, 7, 11, 8, 9, 10, 13, 6, 0, 1]⟩),
  (⟨1,0,1190,0,2⟩,⟨868,[6, 12, 13, 1, 8, 10, 9, 3, 7, 5, 2, 4, 0, 11],[12, 3, 10, 7, 11, 9, 0, 8, 4, 6, 5, 13, 1, 2]⟩),
  (⟨12,1056,1190,1,1⟩,⟨1332,[7, 3, 10, 4, 2, 12, 13, 8, 9, 11, 6, 5, 1, 0],[13, 12, 4, 1, 3, 11, 10, 0, 7, 8, 2, 9, 5, 6]⟩),
  (⟨12,160,1190,1,1⟩,⟨662,[0, 3, 1, 10, 5, 7, 13, 2, 6, 8, 9, 4, 11, 12],[0, 2, 7, 1, 11, 4, 8, 5, 9, 10, 3, 12, 13, 6]⟩),
  (⟨12,1028,1190,1,1⟩,⟨866,[4, 13, 10, 9, 2, 5, 1, 6, 12, 7, 0, 3, 8, 11],[10, 6, 4, 11, 0, 5, 7, 9, 12, 3, 2, 13, 8, 1]⟩),
  (⟨12,130,1190,1,1⟩,⟨1332,[5, 0, 1, 11, 2, 12, 13, 9, 8, 4, 6, 7, 10, 3],[1, 2, 4, 13, 9, 0, 10, 11, 8, 7, 12, 3, 5, 6]⟩),
  (⟨12,6,1190,1,1⟩,⟨866,[11, 13, 1, 8, 2, 7, 10, 6, 12, 5, 3, 0, 9, 4],[11, 2, 4, 10, 13, 9, 7, 5, 3, 12, 6, 0, 8, 1]⟩),
  (⟨10,0,1190,0,2⟩,⟨868,[6, 12, 13, 10, 9, 1, 8, 0, 5, 7, 2, 11, 3, 4],[7, 5, 10, 12, 13, 8, 0, 9, 6, 4, 3, 11, 1, 2]⟩),
  (⟨12,1024,1190,1,2⟩,⟨1252,[5, 4, 9, 1, 8, 13, 14, 0, 7, 11, 2, 12, 3, 6, 10],[7, 3, 10, 12, 1, 0, 13, 8, 4, 2, 14, 9, 11, 5, 6]⟩),
  (⟨12,128,1190,1,2⟩,⟨811,[0, 5, 8, 10, 13, 14, 12, 9, 6, 7, 2, 4, 11, 1, 3],[0, 13, 10, 14, 11, 1, 8, 9, 2, 7, 3, 12, 6, 4, 5]⟩),
  (⟨12,32,1190,1,2⟩,⟨811,[3, 7, 9, 1, 13, 14, 12, 8, 6, 5, 2, 11, 4, 10, 0],[14, 3, 10, 0, 12, 9, 8, 1, 7, 2, 13, 11, 6, 4, 5]⟩),
  (⟨12,4,1190,1,2⟩,⟨33,[6, 12, 0, 3, 4, 11, 8, 9, 2, 13, 14, 5, 7, 1, 10],[2, 13, 8, 3, 4, 11, 0, 12, 6, 7, 14, 5, 1, 9, 10]⟩),
  (⟨12,2,1190,1,2⟩,⟨1252,[7, 11, 8, 10, 9, 13, 14, 3, 5, 4, 2, 12, 0, 6, 1],[12, 14, 10, 7, 9, 8, 13, 0, 2, 4, 3, 1, 11, 5, 6]⟩)]
def path7_479 : List (Audit64.Path (Codec64.parse key7_479).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_479 : Quick64.row (Codec64.parse key7_479).rows (cert7_479.map Prod.fst) path7_479 = true := by decide
theorem pass7_479 : test key7_479 keys8 cert7_479 = true := by decide +kernel
theorem row7_479 : ready key7_479 keys8 := bundle _ _ cert7_479 path7_479 audit7_479 pass7_479
def key7_431 : Key := [0, 1, 0, 1, 131, 1, 131, 133, 0, 6, 8, 0, 6, 7, 9, 1, 1, 0, 4, 5, 6, 0, 11, 12, 0, 4, 14, 1, 4, 15]
def cert7_431 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨423,[5, 6, 0, 2, 9, 7, 8, 1, 10, 13, 12, 11, 3, 4],[2, 7, 3, 12, 13, 0, 1, 5, 6, 4, 8, 11, 10, 9]⟩)]
def path7_431 : List (Audit64.Path (Codec64.parse key7_431).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_431 : Quick64.row (Codec64.parse key7_431).rows (cert7_431.map Prod.fst) path7_431 = true := by decide
theorem pass7_431 : test key7_431 keys8 cert7_431 = true := by decide +kernel
theorem row7_431 : ready key7_431 keys8 := bundle _ _ cert7_431 path7_431 audit7_431 pass7_431
def key7_851 : Key := [1, 1, 1, 131, 0, 6, 0, 5, 7, 0, 7, 8, 0, 9, 0, 4, 10, 1, 131, 132, 1, 131, 132, 138, 0, 10, 12, 13, 0, 4, 11, 1, 15]
def cert7_851 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨1204,[9, 11, 0, 6, 10, 8, 7, 12, 1, 2, 5, 3, 4],[2, 8, 9, 11, 12, 10, 3, 6, 5, 0, 4, 1, 7]⟩),
  (⟨0,512,0,0,0⟩,⟨1204,[8, 11, 0, 6, 10, 9, 7, 12, 1, 2, 5, 3, 4],[2, 8, 9, 11, 12, 10, 3, 6, 0, 5, 4, 1, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨473,[3, 4, 0, 11, 12, 13, 7, 6, 8, 9, 1, 2, 5, 10],[2, 10, 11, 0, 1, 12, 7, 6, 8, 9, 13, 3, 4, 5]⟩)]
def path7_851 : List (Audit64.Path (Codec64.parse key7_851).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_851 : Quick64.row (Codec64.parse key7_851).rows (cert7_851.map Prod.fst) path7_851 = true := by decide
theorem pass7_851 : test key7_851 keys8 cert7_851 = true := by decide +kernel
theorem row7_851 : ready key7_851 keys8 := bundle _ _ cert7_851 path7_851 audit7_851 pass7_851
def key7_763 : Key := [1, 0, 4, 1, 1, 0, 1, 0, 6, 7, 8, 0, 5, 8, 1, 11, 0, 8, 9, 0, 5, 6, 0, 7, 13, 14]
def cert7_763 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨613,[1, 7, 5, 12, 4, 10, 2, 9, 3, 0, 8, 6, 11],[9, 0, 6, 8, 4, 2, 11, 1, 10, 7, 5, 12, 3]⟩)]
def path7_763 : List (Audit64.Path (Codec64.parse key7_763).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_763 : Quick64.row (Codec64.parse key7_763).rows (cert7_763.map Prod.fst) path7_763 = true := by decide
theorem pass7_763 : test key7_763 keys8 cert7_763 = true := by decide +kernel
theorem row7_763 : ready key7_763 keys8 := bundle _ _ cert7_763 path7_763 audit7_763 pass7_763
def key7_495 : Key := [0, 1, 1, 1, 0, 4, 5, 0, 0, 6, 7, 0, 9, 10, 1, 4, 131, 1, 4, 131, 138, 0, 5, 9, 1, 14, 0, 8, 9, 11]
def cert7_495 : List (Raw64.Move × Ticket) := [
  (⟨1,2048,0,0,0⟩,⟨552,[6, 7, 12, 0, 5, 1, 4, 2, 3, 11, 8, 9, 10],[3, 5, 7, 8, 6, 4, 0, 1, 10, 11, 12, 9, 2]⟩),
  (⟨1,4,0,0,0⟩,⟨892,[5, 11, 8, 9, 4, 6, 7, 10, 2, 0, 12, 3, 1],[9, 12, 8, 11, 4, 0, 5, 6, 2, 3, 7, 1, 10]⟩),
  (⟨1,8,0,0,0⟩,⟨892,[5, 11, 8, 9, 4, 6, 7, 10, 3, 0, 12, 2, 1],[9, 12, 11, 8, 4, 0, 5, 6, 2, 3, 7, 1, 10]⟩),
  (⟨1,0,0,0,1⟩,⟨1221,[13, 12, 4, 5, 10, 1, 11, 8, 9, 2, 3, 0, 7, 6],[11, 5, 9, 10, 2, 3, 13, 12, 7, 8, 4, 6, 1, 0]⟩)]
def path7_495 : List (Audit64.Path (Codec64.parse key7_495).rows) := []
theorem audit7_495 : Quick64.row (Codec64.parse key7_495).rows (cert7_495.map Prod.fst) path7_495 = true := by decide
theorem pass7_495 : test key7_495 keys8 cert7_495 = true := by decide +kernel
theorem row7_495 : ready key7_495 keys8 := bundle _ _ cert7_495 path7_495 audit7_495 pass7_495
def key7_208 : Key := [0, 0, 1, 4, 1, 0, 5, 7, 1, 133, 0, 4, 1, 10, 0, 9, 0, 8, 12, 1, 5, 133, 135, 0, 5, 10, 12, 1, 4, 13, 133, 135, 140]
def cert7_208 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1734,[3, 10, 1, 4, 7, 13, 8, 9, 11, 0, 2, 5, 6, 12],[9, 2, 10, 0, 3, 11, 12, 4, 6, 7, 1, 8, 13, 5]⟩)]
def path7_208 : List (Audit64.Path (Codec64.parse key7_208).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_208 : Quick64.row (Codec64.parse key7_208).rows (cert7_208.map Prod.fst) path7_208 = true := by decide
theorem pass7_208 : test key7_208 keys8 cert7_208 = true := by decide +kernel
theorem row7_208 : ready key7_208 keys8 := bundle _ _ cert7_208 path7_208 audit7_208 pass7_208
def key7_638 : Key := [1, 0, 0, 4, 0, 0, 5, 1, 7, 0, 6, 7, 0, 5, 6, 9, 0, 5, 7, 8, 1, 10, 135, 1, 8, 139]
def cert7_638 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨266,[2, 3, 10, 6, 5, 11, 8, 7, 0, 9, 4, 1],[8, 11, 0, 1, 10, 4, 3, 7, 6, 9, 2, 5]⟩)]
def path7_638 : List (Audit64.Path (Codec64.parse key7_638).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_638 : Quick64.row (Codec64.parse key7_638).rows (cert7_638.map Prod.fst) path7_638 = true := by decide
theorem pass7_638 : test key7_638 keys8 cert7_638 = true := by decide +kernel
theorem row7_638 : ready key7_638 keys8 := bundle _ _ cert7_638 path7_638 audit7_638 pass7_638
def key7_215 : Key := [0, 0, 1, 4, 5, 0, 0, 7, 1, 5, 132, 0, 4, 9, 1, 5, 1, 132, 135, 1, 132, 135, 138, 0, 4, 12, 13, 1, 7, 132, 135, 138, 139, 1, 8, 132, 135, 138, 139, 141, 0, 7, 8, 10]
def cert7_215 : List (Raw64.Move × Ticket) := [
  (⟨2,128,0,0,0⟩,⟨1414,[7, 2, 1, 8, 9, 13, 5, 6, 0, 10, 3, 4, 11, 12],[8, 2, 1, 10, 11, 6, 7, 0, 3, 4, 9, 12, 13, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨835,[6, 7, 1, 14, 11, 12, 8, 9, 5, 3, 4, 13, 0, 2, 10],[12, 2, 13, 9, 10, 8, 0, 1, 6, 7, 14, 4, 5, 11, 3]⟩)]
def path7_215 : List (Audit64.Path (Codec64.parse key7_215).rows) := []
theorem audit7_215 : Quick64.row (Codec64.parse key7_215).rows (cert7_215.map Prod.fst) path7_215 = true := by decide
theorem pass7_215 : test key7_215 keys8 cert7_215 = true := by decide +kernel
theorem row7_215 : ready key7_215 keys8 := bundle _ _ cert7_215 path7_215 audit7_215 pass7_215
def key7_672 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 11, 0, 5, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_672 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 7, 11, 6, 5, 3, 10, 4, 8, 12, 13, 2, 0, 1],[12, 13, 11, 5, 7, 4, 3, 1, 8, 0, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 11, 2, 10, 12, 7, 1, 9, 3, 14, 0, 13, 4, 6, 5],[10, 6, 2, 8, 12, 14, 13, 5, 0, 7, 3, 1, 4, 11, 9]⟩)]
def path7_672 : List (Audit64.Path (Codec64.parse key7_672).rows) := []
theorem audit7_672 : Quick64.row (Codec64.parse key7_672).rows (cert7_672.map Prod.fst) path7_672 = true := by decide
theorem pass7_672 : test key7_672 keys8 cert7_672 = true := by decide +kernel
theorem row7_672 : ready key7_672 keys8 := bundle _ _ cert7_672 path7_672 audit7_672 pass7_672
def key7_92 : Key := [0, 0, 0, 5, 0, 5, 6, 0, 0, 8, 0, 8, 9, 1, 5, 1, 6, 137, 1, 7, 137, 138, 1, 4, 9, 137, 138, 139, 1, 4, 8, 137, 138, 139, 140, 1, 4, 10, 137, 138, 139, 140, 141]
def cert7_92 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨674,[10, 0, 13, 4, 6, 7, 8, 9, 11, 12, 5, 1, 2, 3],[1, 11, 12, 13, 3, 10, 4, 5, 6, 7, 0, 8, 9, 2]⟩)]
def path7_92 : List (Audit64.Path (Codec64.parse key7_92).rows) := []
theorem audit7_92 : Quick64.row (Codec64.parse key7_92).rows (cert7_92.map Prod.fst) path7_92 = true := by decide
theorem pass7_92 : test key7_92 keys8 cert7_92 = true := by decide +kernel
theorem row7_92 : ready key7_92 keys8 := bundle _ _ cert7_92 path7_92 audit7_92 pass7_92
def key7_676 : Key := [1, 0, 0, 5, 0, 5, 6, 0, 4, 1, 6, 130, 1, 7, 130, 135, 1, 8, 130, 135, 136, 1, 8, 130, 135, 136, 137, 0, 12, 1, 13, 130, 135, 136, 137, 138, 0, 4, 13, 0, 5, 11, 15]
def cert7_676 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1867,[5, 6, 10, 7, 12, 8, 0, 13, 9, 11, 4, 2, 3, 1],[6, 13, 11, 12, 10, 0, 1, 3, 5, 8, 2, 9, 4, 7]⟩)]
def path7_676 : List (Audit64.Path (Codec64.parse key7_676).rows) := []
theorem audit7_676 : Quick64.row (Codec64.parse key7_676).rows (cert7_676.map Prod.fst) path7_676 = true := by decide
theorem pass7_676 : test key7_676 keys8 cert7_676 = true := by decide +kernel
theorem row7_676 : ready key7_676 keys8 := bundle _ _ cert7_676 path7_676 audit7_676 pass7_676
end Joined64
