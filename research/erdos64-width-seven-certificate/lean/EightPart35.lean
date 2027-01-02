import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_802 : Key := [1, 1, 0, 1, 6, 1, 133, 0, 6, 8, 0, 1, 133, 134, 0, 6, 0, 4, 12, 0, 5, 12, 13, 1, 10, 133, 134, 137, 1, 10, 133, 134, 137, 141, 0, 9, 10, 11]
def cert7_802 : List (Raw64.Move × Ticket) := [
  (⟨1,24,1,0,0⟩,⟨813,[8, 4, 2, 0, 11, 12, 1, 5, 7, 10, 9, 6, 13, 3],[3, 6, 2, 13, 1, 7, 11, 8, 0, 10, 9, 4, 5, 12]⟩),
  (⟨0,24,0,0,0⟩,⟨1348,[3, 10, 11, 12, 1, 9, 13, 8, 5, 7, 4, 6, 0, 2],[12, 4, 13, 0, 10, 8, 11, 9, 7, 5, 1, 2, 3, 6]⟩),
  (⟨1,8,1,0,1⟩,⟨774,[13, 4, 1, 11, 12, 2, 0, 10, 7, 8, 14, 3, 5, 6, 9],[6, 2, 5, 11, 1, 12, 13, 8, 9, 14, 7, 3, 4, 0, 10]⟩),
  (⟨1,16,1,0,1⟩,⟨364,[6, 8, 11, 12, 4, 10, 14, 5, 2, 9, 3, 7, 0, 13, 1],[12, 14, 8, 10, 4, 7, 0, 11, 1, 9, 5, 2, 3, 13, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨373,[6, 0, 14, 8, 1, 4, 13, 9, 2, 10, 11, 12, 5, 7, 3],[1, 4, 8, 14, 5, 12, 0, 13, 3, 7, 9, 10, 11, 6, 2]⟩),
  (⟨0,16,0,0,1⟩,⟨1481,[14, 3, 9, 2, 1, 7, 8, 11, 12, 13, 6, 4, 10, 0, 5],[13, 4, 3, 1, 11, 14, 10, 5, 6, 2, 12, 7, 8, 9, 0]⟩),
  (⟨14,4240,6299,1,0⟩,⟨1083,[14, 4, 0, 1, 9, 10, 3, 12, 13, 2, 5, 11, 8, 6, 7],[2, 3, 9, 6, 1, 10, 13, 14, 12, 4, 5, 11, 7, 8, 0]⟩),
  (⟨14,2192,6299,1,0⟩,⟨1083,[14, 4, 0, 1, 9, 10, 3, 11, 13, 2, 5, 12, 8, 6, 7],[2, 3, 9, 6, 1, 10, 13, 14, 12, 4, 5, 7, 11, 8, 0]⟩),
  (⟨14,4232,6299,1,0⟩,⟨1682,[4, 11, 9, 10, 0, 1, 13, 14, 6, 12, 3, 5, 7, 2, 8],[4, 5, 13, 10, 0, 11, 8, 12, 14, 2, 3, 1, 9, 6, 7]⟩),
  (⟨14,2184,6299,1,0⟩,⟨1682,[4, 12, 9, 10, 0, 1, 13, 14, 6, 11, 3, 5, 7, 2, 8],[4, 5, 13, 10, 0, 11, 8, 12, 14, 2, 3, 9, 1, 6, 7]⟩),
  (⟨14,4120,6299,1,0⟩,⟨1618,[0, 1, 6, 14, 2, 4, 5, 9, 10, 8, 13, 11, 12, 3, 7],[0, 1, 4, 13, 5, 6, 2, 14, 9, 7, 8, 11, 12, 10, 3]⟩),
  (⟨14,2072,6299,1,0⟩,⟨1618,[0, 1, 6, 14, 2, 4, 5, 9, 10, 8, 13, 12, 11, 3, 7],[0, 1, 4, 13, 5, 6, 2, 14, 9, 7, 8, 12, 11, 10, 3]⟩),
  (⟨14,152,6299,1,0⟩,⟨491,[6, 13, 8, 7, 4, 11, 12, 3, 5, 2, 9, 10, 14, 0, 1],[13, 14, 9, 7, 4, 8, 0, 3, 2, 10, 11, 5, 6, 1, 12]⟩),
  (⟨14,4106,6299,1,0⟩,⟨1345,[4, 2, 12, 11, 8, 14, 5, 7, 9, 13, 0, 10, 1, 3, 6],[10, 12, 1, 13, 0, 6, 14, 7, 4, 8, 11, 3, 2, 9, 5]⟩),
  (⟨14,2058,6299,1,0⟩,⟨1345,[4, 2, 11, 12, 8, 14, 5, 7, 9, 13, 0, 10, 1, 3, 6],[10, 12, 1, 13, 0, 6, 14, 7, 4, 8, 11, 2, 3, 9, 5]⟩),
  (⟨14,4105,6299,1,0⟩,⟨1345,[4, 2, 12, 11, 8, 14, 5, 7, 10, 13, 1, 9, 0, 3, 6],[12, 10, 1, 13, 0, 6, 14, 7, 4, 11, 8, 3, 2, 9, 5]⟩),
  (⟨14,2057,6299,1,0⟩,⟨1345,[4, 2, 11, 12, 8, 14, 5, 7, 10, 13, 1, 9, 0, 3, 6],[12, 10, 1, 13, 0, 6, 14, 7, 4, 11, 8, 2, 3, 9, 5]⟩),
  (⟨14,4099,6299,1,0⟩,⟨1626,[7, 3, 5, 6, 13, 14, 4, 11, 9, 10, 8, 0, 1, 12, 2],[11, 12, 14, 1, 6, 2, 3, 0, 10, 8, 9, 7, 13, 4, 5]⟩),
  (⟨14,2051,6299,1,0⟩,⟨1626,[7, 3, 5, 6, 13, 14, 4, 12, 9, 10, 8, 0, 1, 11, 2],[11, 12, 14, 1, 6, 2, 3, 0, 10, 8, 9, 13, 7, 4, 5]⟩),
  (⟨14,11,6299,1,0⟩,⟨1765,[3, 0, 1, 6, 14, 5, 4, 9, 10, 7, 2, 8, 11, 12, 13],[1, 2, 10, 0, 6, 5, 3, 9, 11, 7, 8, 12, 13, 14, 4]⟩)]
def path7_802 : List (Audit64.Path (Codec64.parse key7_802).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_802 : Quick64.row (Codec64.parse key7_802).rows (cert7_802.map Prod.fst) path7_802 = true := by decide
theorem pass7_802 : test key7_802 keys8 cert7_802 = true := by decide +kernel
theorem row7_802 : ready key7_802 keys8 := bundle _ _ cert7_802 path7_802 audit7_802 pass7_802
def key7_293 : Key := [0, 0, 4, 0, 4, 1, 5, 1, 5, 133, 1, 6, 133, 134, 1, 6, 133, 134, 135, 0, 4, 0, 11, 1, 11, 133, 134, 135, 136, 1, 1, 0, 12, 15, 0, 12, 14, 16]
def cert7_293 : List (Raw64.Move × Ticket) := [
  (⟨9,3072,120,0,0⟩,⟨352,[9, 8, 3, 4, 5, 6, 1, 2, 7, 10, 11, 12, 13, 0],[13, 6, 7, 2, 3, 4, 5, 8, 1, 0, 9, 10, 11, 12]⟩),
  (⟨14,3584,3704,1,0⟩,⟨1837,[3, 4, 5, 6, 7, 10, 11, 14, 1, 2, 0, 12, 13, 9, 8],[10, 8, 9, 0, 1, 2, 3, 4, 14, 13, 5, 6, 11, 12, 7]⟩),
  (⟨14,592,3704,1,0⟩,⟨1255,[9, 12, 13, 3, 5, 10, 11, 0, 4, 6, 1, 2, 7, 8, 14],[7, 10, 11, 3, 8, 4, 9, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,560,3704,1,0⟩,⟨1255,[9, 12, 13, 3, 6, 10, 11, 0, 4, 5, 1, 2, 7, 8, 14],[7, 10, 11, 3, 8, 9, 4, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,584,3704,1,0⟩,⟨1255,[9, 12, 13, 4, 5, 10, 11, 0, 3, 6, 1, 2, 7, 8, 14],[7, 10, 11, 8, 3, 4, 9, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,552,3704,1,0⟩,⟨1255,[9, 12, 13, 4, 6, 10, 11, 0, 3, 5, 1, 2, 7, 8, 14],[7, 10, 11, 8, 3, 9, 4, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨9,1024,120,0,1⟩,⟨362,[1, 2, 3, 4, 5, 6, 7, 9, 10, 14, 8, 11, 0, 13, 12],[12, 0, 1, 2, 3, 4, 5, 6, 10, 7, 8, 11, 14, 13, 9]⟩),
  (⟨9,2048,120,0,1⟩,⟨362,[1, 2, 3, 4, 5, 6, 7, 9, 11, 14, 8, 10, 0, 12, 13],[12, 0, 1, 2, 3, 4, 5, 6, 10, 7, 11, 8, 13, 14, 9]⟩)]
def path7_293 : List (Audit64.Path (Codec64.parse key7_293).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_293 : Quick64.row (Codec64.parse key7_293).rows (cert7_293.map Prod.fst) path7_293 = true := by decide
theorem pass7_293 : test key7_293 keys8 cert7_293 = true := by decide +kernel
theorem row7_293 : ready key7_293 keys8 := bundle _ _ cert7_293 path7_293 audit7_293 pass7_293
def key7_504 : Key := [0, 1, 1, 4, 0, 4, 0, 0, 7, 8, 1, 1, 8, 132, 1, 8, 132, 137, 0, 4, 7, 0, 5, 13, 0, 9, 10, 14]
def cert7_504 : List (Raw64.Move × Ticket) := [
  (⟨2,64,2,0,1⟩,⟨1056,[2, 6, 11, 5, 4, 0, 3, 1, 9, 10, 12, 7, 8],[5, 7, 0, 6, 4, 3, 1, 11, 12, 8, 9, 2, 10]⟩),
  (⟨7,0,454,0,2⟩,⟨357,[11, 4, 6, 10, 9, 8, 0, 12, 13, 3, 7, 5, 2, 1],[6, 13, 12, 9, 1, 11, 2, 10, 5, 4, 3, 0, 7, 8]⟩),
  (⟨6,0,454,0,2⟩,⟨1564,[2, 12, 13, 9, 4, 10, 1, 7, 8, 6, 3, 5, 0, 11],[12, 6, 0, 10, 4, 11, 9, 7, 8, 3, 5, 13, 1, 2]⟩),
  (⟨2,0,454,0,2⟩,⟨571,[2, 0, 3, 1, 12, 13, 9, 11, 5, 7, 8, 4, 6, 10],[1, 3, 0, 2, 11, 8, 12, 9, 10, 6, 13, 7, 4, 5]⟩),
  (⟨1,0,454,0,2⟩,⟨1728,[7, 8, 4, 1, 10, 9, 6, 0, 3, 2, 12, 13, 5, 11],[7, 3, 9, 8, 2, 12, 6, 0, 1, 5, 4, 13, 10, 11]⟩),
  (⟨12,320,454,1,1⟩,⟨1882,[6, 1, 8, 2, 7, 4, 11, 12, 3, 9, 10, 5, 0, 13],[12, 1, 3, 8, 5, 11, 0, 4, 2, 9, 10, 6, 7, 13]⟩),
  (⟨12,192,454,1,1⟩,⟨1882,[6, 1, 7, 2, 8, 4, 11, 12, 3, 9, 10, 5, 0, 13],[12, 1, 3, 8, 5, 11, 0, 2, 4, 9, 10, 6, 7, 13]⟩),
  (⟨8,0,454,0,2⟩,⟨357,[11, 4, 6, 10, 9, 7, 0, 12, 13, 3, 8, 5, 2, 1],[6, 13, 12, 9, 1, 11, 2, 5, 10, 4, 3, 0, 7, 8]⟩),
  (⟨12,256,454,1,2⟩,⟨705,[12, 6, 10, 4, 11, 5, 13, 14, 8, 9, 1, 2, 3, 7, 0],[14, 10, 11, 12, 3, 5, 1, 13, 8, 9, 2, 4, 0, 6, 7]⟩),
  (⟨12,128,454,1,2⟩,⟨705,[12, 6, 10, 4, 11, 5, 13, 14, 7, 9, 1, 2, 3, 8, 0],[14, 10, 11, 12, 3, 5, 1, 8, 13, 9, 2, 4, 0, 6, 7]⟩),
  (⟨12,64,454,1,2⟩,⟨1678,[7, 8, 5, 3, 4, 9, 0, 12, 1, 13, 14, 11, 2, 6, 10],[6, 8, 12, 3, 4, 2, 13, 0, 1, 5, 14, 11, 7, 9, 10]⟩),
  (⟨12,4,454,1,2⟩,⟨516,[9, 10, 3, 2, 6, 7, 8, 11, 4, 1, 0, 12, 5, 13, 14],[10, 9, 3, 2, 8, 12, 4, 5, 6, 0, 1, 7, 11, 13, 14]⟩),
  (⟨12,2,454,1,2⟩,⟨624,[0, 3, 1, 13, 14, 6, 7, 8, 5, 2, 10, 4, 9, 12, 11],[0, 2, 9, 1, 11, 8, 5, 6, 7, 12, 10, 14, 13, 3, 4]⟩)]
def path7_504 : List (Audit64.Path (Codec64.parse key7_504).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_504 : Quick64.row (Codec64.parse key7_504).rows (cert7_504.map Prod.fst) path7_504 = true := by decide
theorem pass7_504 : test key7_504 keys8 cert7_504 = true := by decide +kernel
theorem row7_504 : ready key7_504 keys8 := bundle _ _ cert7_504 path7_504 audit7_504 pass7_504
def key7_136 : Key := [0, 0, 1, 0, 6, 0, 4, 0, 5, 8, 0, 4, 5, 1, 9, 1, 8, 137, 1, 7, 1, 4, 137, 138, 1, 5, 137, 138, 140, 0, 7, 10, 13]
def cert7_136 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨507,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_136 : List (Audit64.Path (Codec64.parse key7_136).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_136 : Quick64.row (Codec64.parse key7_136).rows (cert7_136.map Prod.fst) path7_136 = true := by decide
theorem pass7_136 : test key7_136 keys8 cert7_136 = true := by decide +kernel
theorem row7_136 : ready key7_136 keys8 := bundle _ _ cert7_136 path7_136 audit7_136 pass7_136
def key7_680 : Key := [1, 0, 0, 5, 0, 6, 0, 4, 7, 0, 4, 8, 1, 6, 1, 136, 1, 7, 136, 137, 1, 136, 137, 138, 1, 136, 137, 138, 139, 0, 5, 9, 11, 0, 5, 13, 14]
def cert7_680 : List (Raw64.Move × Ticket) := [
  (⟨0,64,0,0,0⟩,⟨994,[5, 9, 10, 8, 2, 7, 11, 12, 4, 6, 0, 1, 3],[10, 11, 4, 12, 8, 0, 9, 5, 3, 1, 2, 6, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨358,[0, 11, 13, 4, 6, 12, 3, 9, 10, 8, 1, 5, 2, 7],[0, 10, 12, 6, 3, 11, 4, 13, 9, 7, 8, 1, 5, 2]⟩)]
def path7_680 : List (Audit64.Path (Codec64.parse key7_680).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_680 : Quick64.row (Codec64.parse key7_680).rows (cert7_680.map Prod.fst) path7_680 = true := by decide
theorem pass7_680 : test key7_680 keys8 cert7_680 = true := by decide +kernel
theorem row7_680 : ready key7_680 keys8 := bundle _ _ cert7_680 path7_680 audit7_680 pass7_680
def key7_453 : Key := [0, 1, 0, 4, 1, 6, 131, 1, 4, 133, 0, 5, 0, 0, 6, 1, 133, 1, 10, 11, 133, 0, 9, 11, 12, 1, 10, 0, 4, 9, 10]
def cert7_453 : List (Raw64.Move × Ticket) := [
  (⟨9,2048,0,0,0⟩,⟨686,[9, 6, 11, 7, 4, 3, 2, 1, 10, 8, 12, 0, 5],[11, 7, 6, 5, 4, 12, 1, 3, 9, 0, 8, 2, 10]⟩),
  (⟨9,16,0,0,0⟩,⟨793,[2, 4, 7, 9, 5, 11, 10, 3, 12, 6, 8, 1, 0],[12, 11, 0, 7, 1, 4, 9, 2, 10, 3, 6, 5, 8]⟩),
  (⟨9,2,0,0,0⟩,⟨56,[12, 9, 2, 4, 10, 1, 0, 8, 5, 11, 7, 3, 6],[6, 5, 2, 11, 3, 8, 12, 10, 7, 1, 4, 9, 0]⟩),
  (⟨9,0,0,0,1⟩,⟨720,[9, 8, 0, 6, 13, 10, 12, 11, 3, 1, 2, 5, 7, 4],[2, 9, 10, 8, 13, 11, 3, 12, 1, 0, 5, 7, 6, 4]⟩)]
def path7_453 : List (Audit64.Path (Codec64.parse key7_453).rows) := [⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_453 : Quick64.row (Codec64.parse key7_453).rows (cert7_453.map Prod.fst) path7_453 = true := by decide
theorem pass7_453 : test key7_453 keys8 cert7_453 = true := by decide +kernel
theorem row7_453 : ready key7_453 keys8 := bundle _ _ cert7_453 path7_453 audit7_453 pass7_453
def key7_247 : Key := [0, 0, 4, 0, 0, 5, 6, 0, 4, 6, 1, 1, 0, 7, 9, 0, 8, 10, 11, 1, 6, 1, 4, 5]
def cert7_247 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨204,[2, 10, 0, 1, 5, 6, 3, 4, 11, 9, 7, 8],[2, 3, 0, 6, 7, 4, 5, 10, 11, 9, 1, 8]⟩)]
def path7_247 : List (Audit64.Path (Codec64.parse key7_247).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_247 : Quick64.row (Codec64.parse key7_247).rows (cert7_247.map Prod.fst) path7_247 = true := by decide
theorem pass7_247 : test key7_247 keys8 cert7_247 = true := by decide +kernel
theorem row7_247 : ready key7_247 keys8 := bundle _ _ cert7_247 path7_247 audit7_247 pass7_247
def key7_901 : Key := [1, 1, 130, 0, 0, 6, 1, 7, 0, 6, 0, 8, 9, 0, 7, 1, 6, 130, 131, 0, 9, 10, 11, 0, 4, 5, 11]
def cert7_901 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨76,[9, 2, 4, 11, 5, 7, 3, 6, 0, 1, 8, 10],[8, 9, 1, 6, 2, 4, 7, 5, 10, 0, 11, 3]⟩)]
def path7_901 : List (Audit64.Path (Codec64.parse key7_901).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_901 : Quick64.row (Codec64.parse key7_901).rows (cert7_901.map Prod.fst) path7_901 = true := by decide
theorem pass7_901 : test key7_901 keys8 cert7_901 = true := by decide +kernel
theorem row7_901 : ready key7_901 keys8 := bundle _ _ cert7_901 path7_901 audit7_901 pass7_901
def key7_587 : Key := [0, 1, 4, 1, 131, 0, 4, 0, 1, 0, 6, 7, 1, 8, 131, 132, 135, 1, 8, 131, 132, 135, 137, 0, 9, 10, 1, 7, 0, 4, 13, 0, 6, 8, 15]
def cert7_587 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1163,[13, 9, 2, 0, 6, 11, 4, 5, 3, 7, 8, 1, 12, 10],[3, 11, 2, 8, 6, 7, 4, 9, 10, 1, 13, 5, 12, 0]⟩)]
def path7_587 : List (Audit64.Path (Codec64.parse key7_587).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_587 : Quick64.row (Codec64.parse key7_587).rows (cert7_587.map Prod.fst) path7_587 = true := by decide
theorem pass7_587 : test key7_587 keys8 cert7_587 = true := by decide +kernel
theorem row7_587 : ready key7_587 keys8 := bundle _ _ cert7_587 path7_587 audit7_587 pass7_587
def key7_187 : Key := [0, 0, 1, 1, 132, 1, 0, 4, 6, 0, 5, 7, 1, 132, 133, 0, 9, 10, 11, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 139, 0, 8, 11, 0, 4, 5, 15]
def cert7_187 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1831,[2, 3, 9, 10, 7, 11, 8, 12, 0, 1, 5, 6, 4],[8, 9, 0, 1, 12, 10, 11, 4, 6, 2, 3, 5, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨1462,[4, 13, 8, 12, 0, 1, 5, 6, 7, 11, 2, 3, 9, 10],[4, 5, 10, 11, 0, 6, 7, 8, 2, 12, 13, 9, 3, 1]⟩)]
def path7_187 : List (Audit64.Path (Codec64.parse key7_187).rows) := []
theorem audit7_187 : Quick64.row (Codec64.parse key7_187).rows (cert7_187.map Prod.fst) path7_187 = true := by decide
theorem pass7_187 : test key7_187 keys8 cert7_187 = true := by decide +kernel
theorem row7_187 : ready key7_187 keys8 := bundle _ _ cert7_187 path7_187 audit7_187 pass7_187
def key7_635 : Key := [1, 0, 0, 1, 130, 1, 130, 133, 0, 4, 5, 0, 6, 0, 10, 1, 6, 1, 11, 130, 133, 134, 0, 5, 9, 10, 1, 5, 6, 130, 133, 134, 139, 0, 7, 8, 11]
def cert7_635 : List (Raw64.Move × Ticket) := [
  (⟨11,256,0,0,0⟩,⟨1373,[0, 5, 12, 9, 1, 6, 10, 8, 3, 4, 11, 2, 7],[0, 4, 11, 8, 9, 1, 5, 12, 7, 3, 6, 10, 2]⟩),
  (⟨11,0,0,0,1⟩,⟨1268,[13, 1, 8, 7, 0, 2, 6, 12, 11, 9, 3, 4, 10, 5],[4, 1, 5, 10, 11, 13, 6, 3, 2, 9, 12, 8, 7, 0]⟩)]
def path7_635 : List (Audit64.Path (Codec64.parse key7_635).rows) := []
theorem audit7_635 : Quick64.row (Codec64.parse key7_635).rows (cert7_635.map Prod.fst) path7_635 = true := by decide
theorem pass7_635 : test key7_635 keys8 cert7_635 = true := by decide +kernel
theorem row7_635 : ready key7_635 keys8 := bundle _ _ cert7_635 path7_635 audit7_635 pass7_635
def key7_897 : Key := [1, 1, 130, 0, 0, 6, 0, 4, 0, 5, 8, 0, 6, 7, 1, 0, 4, 5, 1, 8, 130, 131, 1, 9, 130, 131, 139, 1, 7, 130, 131, 139, 140, 1, 6, 130, 131, 139, 140, 141, 0, 10, 11, 12]
def cert7_897 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨728,[6, 9, 8, 4, 7, 10, 1, 0, 2, 3, 5, 11, 12, 13, 14],[7, 6, 8, 9, 3, 10, 0, 4, 2, 1, 5, 11, 12, 13, 14]⟩)]
def path7_897 : List (Audit64.Path (Codec64.parse key7_897).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_897 : Quick64.row (Codec64.parse key7_897).rows (cert7_897.map Prod.fst) path7_897 = true := by decide
theorem pass7_897 : test key7_897 keys8 cert7_897 = true := by decide +kernel
theorem row7_897 : ready key7_897 keys8 := bundle _ _ cert7_897 path7_897 audit7_897 pass7_897
end Joined64
