import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_695 : Key := [1, 0, 1, 0, 0, 4, 1, 130, 1, 130, 1, 7, 130, 0, 5, 7, 9, 0, 7, 8, 10, 1, 5, 1, 130, 0, 5, 6, 0, 8, 15, 16]
def cert7_695 : List (Raw64.Move × Ticket) := [
  (⟨2,192,1,0,0⟩,⟨1172,[6, 12, 9, 1, 7, 5, 0, 3, 4, 10, 13, 11, 2, 8],[6, 3, 12, 7, 8, 5, 0, 4, 13, 2, 9, 11, 1, 10]⟩),
  (⟨7,2048,101,0,1⟩,⟨991,[12, 0, 10, 11, 14, 2, 1, 8, 6, 5, 9, 13, 3, 7, 4],[1, 6, 5, 12, 14, 9, 8, 13, 7, 10, 2, 3, 0, 11, 4]⟩),
  (⟨6,1024,37,0,1⟩,⟨906,[6, 7, 10, 8, 13, 5, 14, 1, 12, 2, 4, 11, 3, 9, 0],[14, 7, 9, 12, 10, 5, 0, 1, 3, 13, 2, 11, 8, 4, 6]⟩),
  (⟨5,2048,5,0,1⟩,⟨1077,[3, 7, 2, 12, 10, 4, 14, 13, 6, 9, 0, 5, 1, 11, 8],[10, 12, 2, 0, 5, 11, 8, 1, 14, 9, 4, 13, 3, 7, 6]⟩),
  (⟨2,64,1,0,1⟩,⟨1164,[6, 13, 2, 3, 8, 1, 0, 10, 9, 7, 5, 12, 11, 4, 14],[6, 5, 2, 3, 13, 10, 0, 9, 4, 8, 7, 12, 11, 1, 14]⟩),
  (⟨2,128,1,0,1⟩,⟨308,[3, 13, 0, 7, 8, 14, 1, 4, 2, 11, 9, 6, 12, 10, 5],[2, 6, 8, 0, 7, 14, 11, 3, 4, 10, 13, 9, 12, 1, 5]⟩),
  (⟨0,1024,0,0,1⟩,⟨602,[12, 13, 10, 0, 6, 2, 3, 9, 5, 8, 1, 11, 7, 14, 4],[3, 10, 5, 6, 14, 8, 4, 12, 9, 7, 2, 11, 0, 1, 13]⟩),
  (⟨14,1184,3301,1,0⟩,⟨1851,[2, 6, 7, 10, 14, 5, 0, 11, 4, 13, 1, 3, 9, 12, 8],[6, 10, 0, 11, 8, 5, 1, 2, 14, 12, 3, 7, 13, 9, 4]⟩),
  (⟨14,224,3301,1,0⟩,⟨1844,[0, 10, 5, 6, 14, 7, 2, 11, 12, 13, 8, 9, 1, 4, 3],[0, 12, 6, 14, 13, 2, 3, 5, 10, 11, 1, 7, 8, 9, 4]⟩),
  (⟨14,3076,3301,1,0⟩,⟨1856,[0, 5, 10, 11, 14, 2, 6, 7, 3, 9, 1, 13, 4, 8, 12],[0, 10, 5, 8, 12, 1, 6, 7, 13, 9, 2, 3, 14, 11, 4]⟩),
  (⟨14,1060,3301,1,0⟩,⟨1849,[7, 11, 2, 5, 14, 10, 0, 6, 4, 9, 8, 12, 3, 13, 1],[6, 14, 2, 12, 8, 3, 7, 0, 10, 9, 5, 1, 11, 13, 4]⟩),
  (⟨14,2113,3301,1,0⟩,⟨1858,[2, 7, 6, 11, 14, 0, 5, 10, 1, 8, 9, 13, 3, 12, 4],[5, 8, 0, 12, 14, 6, 2, 1, 9, 10, 7, 3, 13, 11, 4]⟩),
  (⟨14,193,3301,1,0⟩,⟨1860,[5, 11, 0, 7, 14, 6, 2, 10, 1, 12, 3, 4, 8, 13, 9],[2, 8, 6, 10, 11, 0, 5, 3, 12, 14, 7, 1, 9, 13, 4]⟩),
  (⟨14,2053,3301,1,0⟩,⟨1859,[6, 10, 0, 2, 14, 11, 5, 7, 3, 8, 4, 12, 1, 9, 13],[2, 12, 3, 8, 10, 6, 0, 7, 9, 13, 1, 5, 11, 14, 4]⟩)]
def path7_695 : List (Audit64.Path (Codec64.parse key7_695).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_695 : Quick64.row (Codec64.parse key7_695).rows (cert7_695.map Prod.fst) path7_695 = true := by decide
theorem pass7_695 : test key7_695 keys8 cert7_695 = true := by decide +kernel
theorem row7_695 : ready key7_695 keys8 := bundle _ _ cert7_695 path7_695 audit7_695 pass7_695
def key7_432 : Key := [0, 1, 0, 1, 131, 1, 131, 133, 1, 131, 133, 134, 1, 131, 133, 134, 135, 0, 5, 0, 4, 6, 0, 6, 11, 12, 1, 4, 1, 4, 0, 6, 9, 10, 0, 7, 8, 11]
def cert7_432 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,58,0,1⟩,⟨573,[7, 9, 2, 1, 11, 6, 14, 3, 4, 10, 5, 13, 8, 0, 12],[13, 3, 2, 7, 8, 10, 5, 0, 12, 1, 9, 4, 14, 11, 6]⟩),
  (⟨6,2048,58,0,1⟩,⟨573,[7, 9, 2, 1, 10, 6, 14, 3, 4, 11, 5, 13, 8, 0, 12],[13, 3, 2, 7, 8, 10, 5, 0, 12, 1, 4, 9, 14, 11, 6]⟩),
  (⟨5,1024,26,0,1⟩,⟨156,[8, 12, 5, 13, 9, 14, 6, 11, 10, 2, 0, 3, 4, 7, 1],[10, 14, 9, 11, 12, 2, 6, 13, 0, 4, 8, 7, 1, 3, 5]⟩),
  (⟨5,2048,26,0,1⟩,⟨156,[8, 12, 5, 13, 9, 14, 6, 10, 11, 2, 0, 3, 4, 7, 1],[10, 14, 9, 11, 12, 2, 6, 13, 0, 4, 7, 8, 1, 3, 5]⟩),
  (⟨1,1024,0,0,1⟩,⟨936,[0, 5, 6, 9, 14, 10, 1, 13, 11, 12, 3, 4, 7, 8, 2],[0, 6, 14, 10, 11, 1, 2, 12, 13, 3, 5, 8, 9, 7, 4]⟩),
  (⟨1,2048,0,0,1⟩,⟨936,[0, 5, 6, 9, 14, 11, 1, 13, 10, 12, 3, 4, 7, 8, 2],[0, 6, 14, 10, 11, 1, 2, 12, 13, 3, 8, 5, 9, 7, 4]⟩),
  (⟨10,2048,122,0,1⟩,⟨361,[12, 7, 5, 6, 14, 0, 13, 1, 9, 8, 10, 11, 2, 3, 4],[5, 7, 12, 13, 14, 2, 3, 1, 9, 8, 10, 11, 0, 6, 4]⟩)]
def path7_432 : List (Audit64.Path (Codec64.parse key7_432).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_432 : Quick64.row (Codec64.parse key7_432).rows (cert7_432.map Prod.fst) path7_432 = true := by decide
theorem pass7_432 : test key7_432 keys8 cert7_432 = true := by decide +kernel
theorem row7_432 : ready key7_432 keys8 := bundle _ _ cert7_432 path7_432 audit7_432 pass7_432
def key7_728 : Key := [1, 0, 1, 5, 1, 130, 1, 130, 133, 0, 5, 1, 0, 9, 10, 0, 8, 0, 7, 12, 0, 4, 9, 11, 0, 5, 12, 13]
def cert7_728 : List (Raw64.Move × Ticket) := [
  (⟨2,24,1,0,0⟩,⟨781,[10, 6, 5, 11, 8, 9, 1, 7, 3, 4, 0, 2],[10, 6, 11, 8, 9, 2, 1, 7, 4, 5, 0, 3]⟩),
  (⟨2,8,1,0,1⟩,⟨1279,[4, 11, 12, 9, 3, 0, 2, 8, 6, 10, 5, 7, 1],[5, 12, 6, 4, 0, 10, 8, 11, 7, 3, 9, 1, 2]⟩),
  (⟨2,16,1,0,1⟩,⟨1279,[3, 11, 12, 8, 4, 0, 2, 9, 6, 10, 5, 7, 1],[5, 12, 6, 0, 4, 10, 8, 11, 3, 7, 9, 1, 2]⟩),
  (⟨2,64,1,0,1⟩,⟨1436,[12, 2, 0, 1, 3, 4, 10, 6, 11, 5, 7, 8, 9],[2, 3, 1, 4, 5, 9, 7, 10, 11, 12, 6, 8, 0]⟩),
  (⟨0,4,0,0,1⟩,⟨141,[7, 0, 5, 2, 10, 6, 8, 9, 3, 4, 12, 1, 11],[1, 11, 3, 8, 9, 2, 5, 0, 6, 7, 4, 12, 10]⟩),
  (⟨12,28,93,1,0⟩,⟨1689,[0, 6, 11, 1, 2, 3, 4, 12, 7, 10, 8, 9, 5],[0, 3, 4, 5, 6, 12, 1, 8, 10, 11, 9, 2, 7]⟩),
  (⟨12,69,93,1,0⟩,⟨1689,[3, 4, 5, 1, 2, 0, 6, 12, 8, 9, 7, 10, 11],[5, 3, 4, 0, 1, 2, 6, 10, 8, 9, 11, 12, 7]⟩),
  (⟨6,0,93,0,2⟩,⟨1750,[3, 4, 12, 13, 1, 10, 5, 7, 11, 6, 8, 9, 2, 0],[13, 4, 12, 0, 1, 6, 9, 7, 10, 11, 5, 8, 2, 3]⟩),
  (⟨4,0,93,0,2⟩,⟨1750,[0, 6, 12, 13, 1, 9, 11, 8, 5, 4, 7, 10, 2, 3],[0, 4, 12, 13, 9, 8, 1, 10, 7, 5, 11, 6, 2, 3]⟩),
  (⟨3,0,93,0,2⟩,⟨1750,[0, 6, 12, 13, 1, 8, 11, 9, 5, 3, 7, 10, 2, 4],[0, 4, 12, 9, 13, 8, 1, 10, 5, 7, 11, 6, 2, 3]⟩),
  (⟨2,0,93,0,2⟩,⟨1819,[0, 3, 4, 6, 5, 11, 12, 13, 1, 7, 8, 9, 10, 2],[0, 8, 13, 1, 2, 4, 3, 9, 10, 11, 12, 5, 6, 7]⟩),
  (⟨0,0,93,0,2⟩,⟨1750,[3, 4, 12, 13, 1, 7, 5, 10, 11, 0, 8, 9, 2, 6],[9, 4, 12, 0, 1, 6, 13, 5, 10, 11, 7, 8, 2, 3]⟩),
  (⟨12,24,93,1,1⟩,⟨466,[7, 10, 8, 9, 0, 6, 13, 3, 4, 12, 5, 1, 11, 2],[4, 11, 13, 7, 8, 10, 5, 0, 2, 3, 1, 12, 9, 6]⟩),
  (⟨12,68,93,1,1⟩,⟨1157,[0, 12, 7, 3, 4, 8, 9, 2, 5, 10, 6, 13, 1, 11],[0, 12, 7, 3, 4, 8, 10, 2, 5, 6, 9, 13, 1, 11]⟩),
  (⟨12,20,93,1,1⟩,⟨1157,[3, 12, 8, 0, 6, 7, 10, 2, 11, 9, 4, 13, 1, 5],[3, 12, 7, 0, 10, 13, 4, 5, 2, 9, 6, 8, 1, 11]⟩),
  (⟨12,12,93,1,1⟩,⟨1157,[4, 12, 9, 0, 6, 7, 10, 2, 11, 8, 3, 13, 1, 5],[3, 12, 7, 10, 0, 13, 4, 5, 9, 2, 6, 8, 1, 11]⟩),
  (⟨12,65,93,1,1⟩,⟨466,[8, 9, 7, 10, 3, 4, 13, 0, 6, 12, 11, 1, 5, 2],[7, 11, 13, 4, 5, 12, 8, 2, 0, 1, 3, 10, 9, 6]⟩),
  (⟨12,5,93,1,1⟩,⟨1157,[6, 12, 10, 3, 4, 8, 9, 2, 5, 7, 0, 13, 1, 11],[10, 12, 7, 3, 4, 8, 0, 9, 5, 6, 2, 13, 1, 11]⟩),
  (⟨12,64,93,1,2⟩,⟨418,[11, 1, 7, 8, 9, 12, 3, 4, 2, 13, 14, 6, 5, 0, 10],[13, 1, 8, 6, 7, 12, 11, 2, 3, 4, 14, 0, 5, 9, 10]⟩),
  (⟨12,16,93,1,2⟩,⟨418,[5, 1, 8, 7, 10, 12, 0, 6, 2, 13, 14, 4, 11, 3, 9],[6, 1, 8, 13, 11, 0, 7, 3, 2, 14, 4, 12, 5, 9, 10]⟩),
  (⟨12,8,93,1,2⟩,⟨418,[5, 1, 9, 7, 10, 12, 0, 6, 2, 13, 14, 3, 11, 4, 8],[6, 1, 8, 11, 13, 0, 7, 3, 14, 2, 4, 12, 5, 9, 10]⟩),
  (⟨12,4,93,1,2⟩,⟨1388,[2, 12, 1, 7, 8, 9, 10, 13, 14, 0, 3, 4, 6, 5, 11],[9, 2, 0, 10, 11, 13, 12, 3, 4, 5, 6, 14, 1, 7, 8]⟩),
  (⟨12,1,93,1,2⟩,⟨418,[11, 1, 10, 8, 9, 12, 3, 4, 2, 13, 14, 0, 5, 6, 7],[11, 1, 8, 6, 7, 12, 13, 14, 3, 4, 2, 0, 5, 9, 10]⟩)]
def path7_728 : List (Audit64.Path (Codec64.parse key7_728).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_728 : Quick64.row (Codec64.parse key7_728).rows (cert7_728.map Prod.fst) path7_728 = true := by decide
theorem pass7_728 : test key7_728 keys8 cert7_728 = true := by decide +kernel
theorem row7_728 : ready key7_728 keys8 := bundle _ _ cert7_728 path7_728 audit7_728 pass7_728
def key7_379 : Key := [0, 0, 4, 1, 4, 0, 4, 0, 5, 1, 8, 0, 7, 0, 5, 8, 1, 10, 132, 0, 7, 10, 11]
def cert7_379 : List (Raw64.Move × Ticket) := [
  (⟨5,0,292,0,2⟩,⟨289,[1, 9, 10, 11, 3, 6, 5, 4, 8, 2, 0, 7],[10, 0, 9, 4, 7, 6, 5, 11, 8, 1, 2, 3]⟩),
  (⟨2,0,292,0,2⟩,⟨625,[7, 9, 10, 11, 5, 8, 4, 6, 2, 0, 1, 3],[9, 10, 8, 11, 6, 4, 7, 0, 5, 1, 2, 3]⟩),
  (⟨8,0,292,0,2⟩,⟨289,[3, 7, 10, 11, 1, 4, 8, 6, 5, 2, 0, 9],[10, 4, 9, 0, 5, 8, 7, 1, 6, 11, 2, 3]⟩),
  (⟨10,256,292,1,2⟩,⟨1232,[2, 9, 7, 4, 5, 3, 10, 0, 11, 12, 1, 6, 8],[7, 10, 0, 5, 3, 4, 11, 2, 12, 1, 6, 8, 9]⟩),
  (⟨10,32,292,1,2⟩,⟨1232,[2, 7, 9, 6, 8, 1, 10, 0, 11, 12, 3, 4, 5],[7, 5, 0, 10, 11, 12, 3, 1, 4, 2, 6, 8, 9]⟩),
  (⟨10,4,292,1,2⟩,⟨387,[0, 10, 11, 12, 7, 9, 2, 4, 6, 5, 8, 1, 3],[0, 11, 6, 12, 7, 9, 8, 4, 10, 5, 1, 2, 3]⟩),
  (⟨10,0,292,1,3⟩,⟨1126,[2, 4, 6, 11, 12, 13, 7, 9, 0, 10, 1, 3, 5, 8],[8, 10, 0, 11, 1, 12, 2, 6, 13, 7, 9, 3, 4, 5]⟩)]
def path7_379 : List (Audit64.Path (Codec64.parse key7_379).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_379 : Quick64.row (Codec64.parse key7_379).rows (cert7_379.map Prod.fst) path7_379 = true := by decide
theorem pass7_379 : test key7_379 keys8 cert7_379 = true := by decide +kernel
theorem row7_379 : ready key7_379 keys8 := bundle _ _ cert7_379 path7_379 audit7_379 pass7_379
def key7_12 : Key := [0, 0, 0, 1, 0, 6, 1, 8, 133, 0, 6, 7, 1, 10, 1, 5, 135, 1, 5, 135, 1, 4, 135, 0, 4, 5, 7, 0, 4, 6, 8]
def cert7_12 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1572,[7, 8, 9, 2, 13, 11, 12, 3, 5, 1, 10, 6, 4, 0],[13, 9, 3, 7, 12, 8, 11, 0, 1, 2, 10, 5, 6, 4]⟩)]
def path7_12 : List (Audit64.Path (Codec64.parse key7_12).rows) := [⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_12 : Quick64.row (Codec64.parse key7_12).rows (cert7_12.map Prod.fst) path7_12 = true := by decide
theorem pass7_12 : test key7_12 keys8 cert7_12 = true := by decide +kernel
theorem row7_12 : ready key7_12 keys8 := bundle _ _ cert7_12 path7_12 audit7_12 pass7_12
def key7_49 : Key := [0, 0, 0, 4, 0, 6, 0, 7, 1, 5, 1, 5, 1, 6, 1, 4, 0, 7, 8, 12, 0, 4, 5, 8]
def cert7_49 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨875,[10, 5, 6, 7, 11, 3, 9, 0, 1, 2, 8, 4],[7, 8, 9, 5, 11, 1, 2, 3, 10, 6, 0, 4]⟩)]
def path7_49 : List (Audit64.Path (Codec64.parse key7_49).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_49 : Quick64.row (Codec64.parse key7_49).rows (cert7_49.map Prod.fst) path7_49 = true := by decide
theorem pass7_49 : test key7_49 keys8 cert7_49 = true := by decide +kernel
theorem row7_49 : ready key7_49 keys8 := bundle _ _ cert7_49 path7_49 audit7_49 pass7_49
def key7_585 : Key := [0, 1, 4, 1, 4, 131, 0, 0, 1, 131, 132, 0, 7, 1, 10, 0, 8, 9, 10, 1, 8, 131, 132, 1, 8, 131, 132, 139, 0, 7, 9, 0, 4, 7, 15]
def cert7_585 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1012,[12, 9, 10, 1, 2, 0, 4, 5, 6, 7, 13, 8, 3, 11],[5, 3, 4, 12, 6, 7, 8, 9, 11, 1, 2, 13, 0, 10]⟩)]
def path7_585 : List (Audit64.Path (Codec64.parse key7_585).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_585 : Quick64.row (Codec64.parse key7_585).rows (cert7_585.map Prod.fst) path7_585 = true := by decide
theorem pass7_585 : test key7_585 keys8 cert7_585 = true := by decide +kernel
theorem row7_585 : ready key7_585 keys8 := bundle _ _ cert7_585 path7_585 audit7_585 pass7_585
def key7_281 : Key := [0, 0, 4, 0, 4, 0, 0, 0, 6, 8, 0, 5, 8, 9, 1, 4, 1, 7, 1, 7, 1, 7, 8, 137, 1, 5, 137, 140, 1, 6, 137, 140, 141]
def cert7_281 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨83,[1, 2, 10, 9, 11, 12, 0, 7, 8, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 8, 3, 2, 4, 5]⟩),
  (⟨10,256,0,0,0⟩,⟨83,[1, 2, 10, 8, 11, 12, 0, 7, 9, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 3, 8, 2, 4, 5]⟩),
  (⟨10,0,0,0,1⟩,⟨1581,[8, 9, 7, 0, 11, 12, 13, 10, 1, 2, 3, 5, 6, 4],[3, 8, 9, 10, 13, 11, 12, 2, 0, 1, 7, 4, 5, 6]⟩)]
def path7_281 : List (Audit64.Path (Codec64.parse key7_281).rows) := []
theorem audit7_281 : Quick64.row (Codec64.parse key7_281).rows (cert7_281.map Prod.fst) path7_281 = true := by decide
theorem pass7_281 : test key7_281 keys8 cert7_281 = true := by decide +kernel
theorem row7_281 : ready key7_281 keys8 := bundle _ _ cert7_281 path7_281 audit7_281 pass7_281
def key7_735 : Key := [1, 0, 1, 130, 0, 0, 4, 0, 5, 0, 7, 8, 9, 1, 9, 130, 132, 1, 5, 8, 137, 0, 4, 5, 1, 7, 137, 0, 6, 7, 13]
def cert7_735 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨793,[5, 8, 6, 4, 11, 12, 3, 7, 9, 0, 10, 2, 1],[9, 12, 11, 6, 3, 0, 2, 7, 1, 8, 10, 4, 5]⟩)]
def path7_735 : List (Audit64.Path (Codec64.parse key7_735).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_735 : Quick64.row (Codec64.parse key7_735).rows (cert7_735.map Prod.fst) path7_735 = true := by decide
theorem pass7_735 : test key7_735 keys8 cert7_735 = true := by decide +kernel
theorem row7_735 : ready key7_735 keys8 := bundle _ _ cert7_735 path7_735 audit7_735 pass7_735
def key7_256 : Key := [0, 0, 4, 0, 0, 6, 0, 6, 0, 7, 0, 7, 9, 1, 6, 1, 4, 1, 4, 138, 1, 5, 138, 139, 1, 5, 138, 139, 140, 1, 8, 9, 138, 139, 140, 141, 1, 8, 10, 138, 139, 140, 141, 142]
def cert7_256 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨146,[2, 12, 4, 0, 1, 7, 14, 6, 13, 3, 5, 8, 9, 10, 11],[3, 4, 0, 9, 2, 10, 7, 5, 11, 12, 13, 14, 1, 8, 6]⟩)]
def path7_256 : List (Audit64.Path (Codec64.parse key7_256).rows) := [⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_256 : Quick64.row (Codec64.parse key7_256).rows (cert7_256.map Prod.fst) path7_256 = true := by decide
theorem pass7_256 : test key7_256 keys8 cert7_256 = true := by decide +kernel
theorem row7_256 : ready key7_256 keys8 := bundle _ _ cert7_256 path7_256 audit7_256 pass7_256
def key7_757 : Key := [1, 0, 4, 0, 5, 1, 0, 6, 7, 0, 1, 130, 0, 5, 6, 9, 0, 8, 10, 0, 4, 9, 12, 1, 9, 130, 136]
def cert7_757 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨867,[0, 3, 6, 4, 9, 5, 1, 2, 10, 8, 11, 7],[0, 6, 7, 1, 3, 5, 2, 11, 9, 4, 8, 10]⟩)]
def path7_757 : List (Audit64.Path (Codec64.parse key7_757).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_757 : Quick64.row (Codec64.parse key7_757).rows (cert7_757.map Prod.fst) path7_757 = true := by decide
theorem pass7_757 : test key7_757 keys8 cert7_757 = true := by decide +kernel
theorem row7_757 : ready key7_757 keys8 := bundle _ _ cert7_757 path7_757 audit7_757 pass7_757
def key7_230 : Key := [0, 0, 1, 5, 1, 132, 1, 133, 1, 132, 133, 134, 0, 4, 7, 8, 0, 4, 9, 0, 4, 5, 0, 8, 11, 1, 12, 132, 133, 134, 135, 0, 5, 7, 13]
def cert7_230 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨242,[1, 3, 6, 12, 4, 8, 7, 11, 9, 10, 0, 5, 2],[10, 0, 12, 1, 4, 11, 2, 6, 5, 8, 9, 7, 3]⟩)]
def path7_230 : List (Audit64.Path (Codec64.parse key7_230).rows) := []
theorem audit7_230 : Quick64.row (Codec64.parse key7_230).rows (cert7_230.map Prod.fst) path7_230 = true := by decide
theorem pass7_230 : test key7_230 keys8 cert7_230 = true := by decide +kernel
theorem row7_230 : ready key7_230 keys8 := bundle _ _ cert7_230 path7_230 audit7_230 pass7_230
end Joined64
