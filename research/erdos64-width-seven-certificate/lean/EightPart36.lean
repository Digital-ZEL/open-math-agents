import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_803 : Key := [1, 1, 0, 1, 6, 1, 133, 0, 6, 8, 0, 1, 133, 134, 0, 6, 0, 5, 12, 0, 4, 12, 13, 1, 10, 133, 134, 137, 1, 10, 133, 134, 137, 141, 0, 9, 10, 11]
def cert7_803 : List (Raw64.Move × Ticket) := [
  (⟨1,24,1,0,0⟩,⟨813,[8, 4, 2, 0, 11, 12, 1, 5, 7, 9, 10, 6, 13, 3],[3, 6, 2, 13, 1, 7, 11, 8, 0, 9, 10, 4, 5, 12]⟩),
  (⟨0,24,0,0,0⟩,⟨1348,[3, 9, 11, 12, 1, 10, 13, 8, 5, 7, 4, 6, 0, 2],[12, 4, 13, 0, 10, 8, 11, 9, 7, 1, 5, 2, 3, 6]⟩),
  (⟨1,8,1,0,1⟩,⟨774,[13, 4, 1, 11, 12, 2, 0, 9, 7, 8, 14, 3, 5, 6, 10],[6, 2, 5, 11, 1, 12, 13, 8, 9, 7, 14, 3, 4, 0, 10]⟩),
  (⟨1,16,1,0,1⟩,⟨364,[6, 8, 11, 12, 4, 9, 14, 5, 2, 10, 3, 7, 0, 13, 1],[12, 14, 8, 10, 4, 7, 0, 11, 1, 5, 9, 2, 3, 13, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨373,[6, 0, 14, 8, 1, 4, 13, 10, 2, 9, 11, 12, 5, 7, 3],[1, 4, 8, 14, 5, 12, 0, 13, 3, 9, 7, 10, 11, 6, 2]⟩),
  (⟨0,16,0,0,1⟩,⟨1481,[14, 3, 10, 2, 1, 7, 8, 11, 12, 13, 6, 4, 9, 0, 5],[13, 4, 3, 1, 11, 14, 10, 5, 6, 12, 2, 7, 8, 9, 0]⟩),
  (⟨14,4240,6299,1,0⟩,⟨1084,[14, 4, 0, 1, 9, 10, 3, 12, 13, 2, 5, 11, 8, 6, 7],[2, 3, 9, 6, 1, 10, 13, 14, 12, 4, 5, 11, 7, 8, 0]⟩),
  (⟨14,2192,6299,1,0⟩,⟨1084,[14, 4, 0, 1, 9, 10, 3, 11, 13, 2, 5, 12, 8, 6, 7],[2, 3, 9, 6, 1, 10, 13, 14, 12, 4, 5, 7, 11, 8, 0]⟩),
  (⟨14,4232,6299,1,0⟩,⟨1684,[4, 11, 9, 10, 0, 1, 13, 14, 6, 12, 3, 5, 7, 2, 8],[4, 5, 13, 10, 0, 11, 8, 12, 14, 2, 3, 1, 9, 6, 7]⟩),
  (⟨14,2184,6299,1,0⟩,⟨1684,[4, 12, 9, 10, 0, 1, 13, 14, 6, 11, 3, 5, 7, 2, 8],[4, 5, 13, 10, 0, 11, 8, 12, 14, 2, 3, 9, 1, 6, 7]⟩),
  (⟨14,4120,6299,1,0⟩,⟨1619,[0, 1, 6, 14, 2, 4, 5, 9, 10, 8, 13, 11, 12, 3, 7],[0, 1, 4, 13, 5, 6, 2, 14, 9, 7, 8, 11, 12, 10, 3]⟩),
  (⟨14,2072,6299,1,0⟩,⟨1619,[0, 1, 6, 14, 2, 4, 5, 9, 10, 8, 13, 12, 11, 3, 7],[0, 1, 4, 13, 5, 6, 2, 14, 9, 7, 8, 12, 11, 10, 3]⟩),
  (⟨14,152,6299,1,0⟩,⟨492,[6, 13, 8, 7, 4, 11, 12, 3, 5, 2, 9, 10, 14, 0, 1],[13, 14, 9, 7, 4, 8, 0, 3, 2, 10, 11, 5, 6, 1, 12]⟩),
  (⟨14,4106,6299,1,0⟩,⟨1345,[4, 2, 12, 11, 8, 14, 5, 7, 10, 13, 0, 9, 1, 3, 6],[10, 12, 1, 13, 0, 6, 14, 7, 4, 11, 8, 3, 2, 9, 5]⟩),
  (⟨14,2058,6299,1,0⟩,⟨1345,[4, 2, 11, 12, 8, 14, 5, 7, 10, 13, 0, 9, 1, 3, 6],[10, 12, 1, 13, 0, 6, 14, 7, 4, 11, 8, 2, 3, 9, 5]⟩),
  (⟨14,4105,6299,1,0⟩,⟨1345,[4, 2, 12, 11, 8, 14, 5, 7, 9, 13, 1, 10, 0, 3, 6],[12, 10, 1, 13, 0, 6, 14, 7, 4, 8, 11, 3, 2, 9, 5]⟩),
  (⟨14,2057,6299,1,0⟩,⟨1345,[4, 2, 11, 12, 8, 14, 5, 7, 9, 13, 1, 10, 0, 3, 6],[12, 10, 1, 13, 0, 6, 14, 7, 4, 8, 11, 2, 3, 9, 5]⟩),
  (⟨14,4099,6299,1,0⟩,⟨1627,[7, 3, 5, 6, 13, 14, 4, 11, 9, 10, 8, 0, 1, 12, 2],[11, 12, 14, 1, 6, 2, 3, 0, 10, 8, 9, 7, 13, 4, 5]⟩),
  (⟨14,2051,6299,1,0⟩,⟨1627,[7, 3, 5, 6, 13, 14, 4, 12, 9, 10, 8, 0, 1, 11, 2],[11, 12, 14, 1, 6, 2, 3, 0, 10, 8, 9, 13, 7, 4, 5]⟩),
  (⟨14,11,6299,1,0⟩,⟨1766,[3, 0, 1, 6, 14, 5, 4, 9, 10, 7, 2, 8, 11, 12, 13],[1, 2, 10, 0, 6, 5, 3, 9, 11, 7, 8, 12, 13, 14, 4]⟩)]
def path7_803 : List (Audit64.Path (Codec64.parse key7_803).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_803 : Quick64.row (Codec64.parse key7_803).rows (cert7_803.map Prod.fst) path7_803 = true := by decide
theorem pass7_803 : test key7_803 keys8 cert7_803 = true := by decide +kernel
theorem row7_803 : ready key7_803 keys8 := bundle _ _ cert7_803 path7_803 audit7_803 pass7_803
def key7_294 : Key := [0, 0, 4, 0, 4, 1, 6, 1, 6, 133, 1, 5, 133, 134, 1, 5, 133, 134, 135, 0, 4, 0, 11, 1, 11, 133, 134, 135, 136, 1, 1, 0, 12, 15, 0, 12, 14, 16]
def cert7_294 : List (Raw64.Move × Ticket) := [
  (⟨9,3072,120,0,0⟩,⟨353,[9, 8, 3, 4, 5, 6, 1, 2, 7, 10, 11, 12, 13, 0],[13, 6, 7, 2, 3, 4, 5, 8, 1, 0, 9, 10, 11, 12]⟩),
  (⟨14,3584,3704,1,0⟩,⟨1838,[3, 4, 5, 6, 7, 10, 11, 14, 1, 2, 0, 12, 13, 9, 8],[10, 8, 9, 0, 1, 2, 3, 4, 14, 13, 5, 6, 11, 12, 7]⟩),
  (⟨14,592,3704,1,0⟩,⟨1256,[9, 12, 13, 3, 5, 10, 11, 0, 4, 6, 1, 2, 7, 8, 14],[7, 10, 11, 3, 8, 4, 9, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,560,3704,1,0⟩,⟨1256,[9, 12, 13, 3, 6, 10, 11, 0, 4, 5, 1, 2, 7, 8, 14],[7, 10, 11, 3, 8, 9, 4, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,584,3704,1,0⟩,⟨1256,[9, 12, 13, 4, 5, 10, 11, 0, 3, 6, 1, 2, 7, 8, 14],[7, 10, 11, 8, 3, 4, 9, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨14,552,3704,1,0⟩,⟨1256,[9, 12, 13, 4, 6, 10, 11, 0, 3, 5, 1, 2, 7, 8, 14],[7, 10, 11, 8, 3, 9, 4, 12, 13, 0, 5, 6, 1, 2, 14]⟩),
  (⟨9,1024,120,0,1⟩,⟨396,[1, 2, 3, 4, 5, 6, 7, 9, 10, 14, 8, 11, 0, 13, 12],[12, 0, 1, 2, 3, 4, 5, 6, 10, 7, 8, 11, 14, 13, 9]⟩),
  (⟨9,2048,120,0,1⟩,⟨396,[1, 2, 3, 4, 5, 6, 7, 9, 11, 14, 8, 10, 0, 12, 13],[12, 0, 1, 2, 3, 4, 5, 6, 10, 7, 11, 8, 13, 14, 9]⟩)]
def path7_294 : List (Audit64.Path (Codec64.parse key7_294).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_294 : Quick64.row (Codec64.parse key7_294).rows (cert7_294.map Prod.fst) path7_294 = true := by decide
theorem pass7_294 : test key7_294 keys8 cert7_294 = true := by decide +kernel
theorem row7_294 : ready key7_294 keys8 := bundle _ _ cert7_294 path7_294 audit7_294 pass7_294
def key7_681 : Key := [1, 0, 0, 5, 0, 6, 0, 7, 1, 8, 1, 5, 1, 7, 0, 4, 6, 0, 5, 8, 0, 12, 13, 1, 14, 130, 136]
def cert7_681 : List (Raw64.Move × Ticket) := [
  (⟨7,2048,97,0,1⟩,⟨1093,[5, 10, 1, 3, 12, 8, 7, 0, 2, 11, 6, 9, 4],[7, 2, 8, 3, 12, 0, 10, 6, 5, 11, 1, 9, 4]⟩),
  (⟨0,32,0,0,1⟩,⟨1160,[12, 1, 0, 4, 10, 8, 6, 9, 7, 11, 2, 3, 5],[2, 1, 10, 11, 3, 12, 6, 8, 5, 7, 4, 9, 0]⟩),
  (⟨7,0,2273,0,2⟩,⟨1576,[0, 12, 13, 7, 3, 2, 4, 11, 5, 9, 1, 10, 8, 6],[0, 10, 5, 4, 6, 8, 13, 3, 12, 9, 11, 7, 1, 2]⟩),
  (⟨6,0,2273,0,2⟩,⟨1813,[0, 5, 7, 11, 2, 9, 12, 13, 1, 3, 4, 8, 10, 6],[0, 8, 4, 9, 10, 1, 13, 2, 11, 5, 12, 3, 6, 7]⟩),
  (⟨5,0,2273,0,2⟩,⟨1576,[11, 12, 13, 5, 4, 9, 3, 0, 7, 2, 1, 8, 10, 6],[7, 10, 9, 6, 4, 3, 13, 8, 11, 5, 12, 0, 1, 2]⟩),
  (⟨0,0,2273,0,2⟩,⟨1576,[7, 12, 13, 0, 8, 2, 10, 5, 11, 9, 1, 4, 3, 6],[3, 10, 5, 12, 11, 7, 13, 0, 4, 9, 6, 8, 1, 2]⟩),
  (⟨12,2112,2273,1,1⟩,⟨1777,[5, 11, 0, 3, 13, 1, 2, 9, 6, 4, 7, 8, 10, 12],[2, 5, 6, 3, 9, 0, 8, 10, 11, 7, 12, 1, 13, 4]⟩),
  (⟨12,192,2273,1,1⟩,⟨1777,[0, 7, 5, 10, 13, 1, 9, 2, 6, 8, 11, 4, 3, 12],[0, 5, 7, 12, 11, 2, 8, 1, 9, 6, 3, 10, 13, 4]⟩),
  (⟨12,96,2273,1,1⟩,⟨1777,[11, 5, 7, 8, 13, 1, 2, 9, 6, 10, 0, 3, 4, 12],[10, 5, 6, 11, 12, 1, 8, 2, 3, 7, 9, 0, 13, 4]⟩),
  (⟨12,65,2273,1,1⟩,⟨1777,[7, 0, 11, 4, 13, 1, 9, 2, 6, 3, 5, 10, 8, 12],[1, 5, 7, 9, 3, 10, 8, 0, 12, 6, 11, 2, 13, 4]⟩),
  (⟨11,0,2273,0,2⟩,⟨1576,[5, 12, 13, 11, 10, 9, 8, 7, 0, 2, 1, 3, 4, 6],[8, 10, 9, 11, 12, 0, 13, 7, 6, 5, 4, 3, 1, 2]⟩),
  (⟨12,2048,2273,1,2⟩,⟨1767,[7, 5, 6, 9, 1, 12, 11, 2, 4, 8, 0, 13, 14, 10, 3],[10, 4, 7, 14, 8, 1, 2, 0, 9, 3, 13, 6, 5, 11, 12]⟩),
  (⟨12,128,2273,1,2⟩,⟨1767,[11, 0, 6, 2, 1, 12, 7, 9, 8, 4, 5, 13, 14, 3, 10],[1, 4, 3, 13, 9, 10, 2, 6, 8, 7, 14, 0, 5, 11, 12]⟩),
  (⟨12,64,2273,1,2⟩,⟨1398,[6, 12, 1, 3, 4, 8, 10, 13, 14, 0, 5, 7, 11, 2, 9],[9, 2, 13, 3, 4, 10, 0, 11, 5, 14, 6, 12, 1, 7, 8]⟩),
  (⟨12,32,2273,1,2⟩,⟨1767,[0, 11, 6, 9, 1, 12, 5, 2, 10, 3, 7, 13, 14, 4, 8],[0, 4, 7, 9, 13, 6, 2, 10, 14, 3, 8, 1, 5, 11, 12]⟩),
  (⟨12,1,2273,1,2⟩,⟨1767,[5, 7, 6, 2, 1, 12, 0, 9, 3, 10, 11, 13, 14, 8, 4],[6, 4, 3, 8, 14, 0, 2, 1, 13, 7, 9, 10, 5, 11, 12]⟩)]
def path7_681 : List (Audit64.Path (Codec64.parse key7_681).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_681 : Quick64.row (Codec64.parse key7_681).rows (cert7_681.map Prod.fst) path7_681 = true := by decide
theorem pass7_681 : test key7_681 keys8 cert7_681 = true := by decide +kernel
theorem row7_681 : ready key7_681 keys8 := bundle _ _ cert7_681 path7_681 audit7_681 pass7_681
def key7_137 : Key := [0, 0, 1, 0, 6, 0, 4, 0, 5, 8, 0, 4, 5, 1, 9, 1, 8, 137, 1, 7, 1, 5, 137, 138, 1, 4, 137, 138, 140, 0, 7, 10, 13]
def cert7_137 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨508,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_137 : List (Audit64.Path (Codec64.parse key7_137).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_137 : Quick64.row (Codec64.parse key7_137).rows (cert7_137.map Prod.fst) path7_137 = true := by decide
theorem pass7_137 : test key7_137 keys8 cert7_137 = true := by decide +kernel
theorem row7_137 : ready key7_137 keys8 := bundle _ _ cert7_137 path7_137 audit7_137 pass7_137
def key7_682 : Key := [1, 0, 0, 5, 0, 6, 1, 0, 4, 7, 0, 0, 8, 9, 1, 7, 130, 134, 1, 10, 0, 5, 10, 11, 1, 6, 10, 1, 5]
def cert7_682 : List (Raw64.Move × Ticket) := [
  (⟨11,16,0,0,0⟩,⟨805,[7, 8, 5, 4, 6, 10, 11, 9, 1, 12, 2, 3, 0],[12, 8, 10, 11, 3, 2, 4, 0, 1, 7, 5, 6, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨882,[2, 9, 4, 0, 8, 11, 5, 1, 6, 7, 13, 10, 3, 12],[3, 7, 0, 12, 2, 6, 8, 9, 4, 1, 11, 5, 13, 10]⟩)]
def path7_682 : List (Audit64.Path (Codec64.parse key7_682).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_682 : Quick64.row (Codec64.parse key7_682).rows (cert7_682.map Prod.fst) path7_682 = true := by decide
theorem pass7_682 : test key7_682 keys8 cert7_682 = true := by decide +kernel
theorem row7_682 : ready key7_682 keys8 := bundle _ _ cert7_682 path7_682 audit7_682 pass7_682
def key7_471 : Key := [0, 1, 1, 0, 0, 4, 6, 0, 4, 0, 9, 1, 4, 1, 7, 1, 7, 10, 0, 5, 10, 0, 7, 8, 14, 1, 9, 131, 139]
def cert7_471 : List (Raw64.Move × Ticket) := [
  (⟨9,4,0,0,0⟩,⟨1535,[2, 12, 4, 9, 10, 8, 11, 3, 7, 1, 0, 6, 5],[10, 9, 0, 7, 2, 12, 11, 8, 5, 3, 4, 6, 1]⟩),
  (⟨9,0,0,0,1⟩,⟨1112,[13, 3, 0, 4, 12, 10, 5, 11, 9, 6, 8, 2, 1, 7],[2, 12, 11, 1, 3, 6, 9, 13, 10, 8, 5, 7, 4, 0]⟩)]
def path7_471 : List (Audit64.Path (Codec64.parse key7_471).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_471 : Quick64.row (Codec64.parse key7_471).rows (cert7_471.map Prod.fst) path7_471 = true := by decide
theorem pass7_471 : test key7_471 keys8 cert7_471 = true := by decide +kernel
theorem row7_471 : ready key7_471 keys8 := bundle _ _ cert7_471 path7_471 audit7_471 pass7_471
def key7_248 : Key := [0, 0, 4, 0, 0, 5, 6, 0, 4, 6, 1, 1, 0, 8, 9, 0, 7, 10, 11, 1, 6, 1, 4, 5]
def cert7_248 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨205,[2, 10, 0, 1, 5, 6, 3, 4, 11, 9, 7, 8],[2, 3, 0, 6, 7, 4, 5, 10, 11, 9, 1, 8]⟩)]
def path7_248 : List (Audit64.Path (Codec64.parse key7_248).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_248 : Quick64.row (Codec64.parse key7_248).rows (cert7_248.map Prod.fst) path7_248 = true := by decide
theorem pass7_248 : test key7_248 keys8 cert7_248 = true := by decide +kernel
theorem row7_248 : ready key7_248 keys8 := bundle _ _ cert7_248 path7_248 audit7_248 pass7_248
def key7_903 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 6, 0, 7, 0, 8, 0, 6, 11, 1, 10, 130, 131, 0, 4, 5, 0, 6, 13, 14, 0, 10, 11, 12]
def cert7_903 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨1662,[0, 1, 6, 10, 2, 3, 7, 4, 11, 12, 8, 9, 5],[0, 1, 4, 5, 7, 12, 2, 6, 10, 11, 3, 8, 9]⟩),
  (⟨9,0,0,0,1⟩,⟨1317,[3, 2, 5, 10, 8, 9, 4, 7, 13, 12, 6, 11, 0, 1],[12, 13, 1, 0, 6, 2, 10, 7, 4, 5, 3, 11, 9, 8]⟩)]
def path7_903 : List (Audit64.Path (Codec64.parse key7_903).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_903 : Quick64.row (Codec64.parse key7_903).rows (cert7_903.map Prod.fst) path7_903 = true := by decide
theorem pass7_903 : test key7_903 keys8 cert7_903 = true := by decide +kernel
theorem row7_903 : ready key7_903 keys8 := bundle _ _ cert7_903 path7_903 audit7_903 pass7_903
def key7_592 : Key := [1, 0, 0, 0, 0, 7, 0, 4, 5, 1, 6, 1, 6, 1, 5, 8, 130, 0, 5, 7, 9, 0, 6, 7, 8]
def cert7_592 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨90,[9, 2, 5, 1, 4, 10, 0, 6, 7, 11, 3, 8],[6, 3, 1, 10, 4, 2, 7, 8, 11, 0, 5, 9]⟩)]
def path7_592 : List (Audit64.Path (Codec64.parse key7_592).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_592 : Quick64.row (Codec64.parse key7_592).rows (cert7_592.map Prod.fst) path7_592 = true := by decide
theorem pass7_592 : test key7_592 keys8 cert7_592 = true := by decide +kernel
theorem row7_592 : ready key7_592 keys8 := bundle _ _ cert7_592 path7_592 audit7_592 pass7_592
def key7_188 : Key := [0, 0, 1, 1, 132, 1, 0, 4, 7, 0, 5, 6, 1, 132, 133, 0, 9, 10, 11, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 139, 0, 8, 11, 0, 4, 5, 15]
def cert7_188 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1833,[2, 3, 9, 10, 7, 11, 8, 12, 0, 1, 5, 6, 4],[8, 9, 0, 1, 12, 10, 11, 4, 6, 2, 3, 5, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨1463,[4, 13, 8, 12, 0, 1, 5, 6, 7, 11, 2, 3, 9, 10],[4, 5, 10, 11, 0, 6, 7, 8, 2, 12, 13, 9, 3, 1]⟩)]
def path7_188 : List (Audit64.Path (Codec64.parse key7_188).rows) := []
theorem audit7_188 : Quick64.row (Codec64.parse key7_188).rows (cert7_188.map Prod.fst) path7_188 = true := by decide
theorem pass7_188 : test key7_188 keys8 cert7_188 = true := by decide +kernel
theorem row7_188 : ready key7_188 keys8 := bundle _ _ cert7_188 path7_188 audit7_188 pass7_188
def key7_639 : Key := [1, 0, 0, 4, 0, 0, 5, 6, 1, 5, 1, 130, 0, 7, 8, 10, 0, 7, 1, 6, 12, 130, 136, 0, 5, 7, 12]
def cert7_639 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨867,[1, 11, 0, 9, 4, 7, 10, 8, 6, 2, 5, 3],[2, 0, 9, 11, 4, 10, 8, 5, 7, 3, 6, 1]⟩)]
def path7_639 : List (Audit64.Path (Codec64.parse key7_639).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_639 : Quick64.row (Codec64.parse key7_639).rows (cert7_639.map Prod.fst) path7_639 = true := by decide
theorem pass7_639 : test key7_639 keys8 cert7_639 = true := by decide +kernel
theorem row7_639 : ready key7_639 keys8 := bundle _ _ cert7_639 path7_639 audit7_639 pass7_639
def key7_912 : Key := [1, 1, 130, 0, 1, 6, 0, 0, 6, 0, 4, 9, 0, 5, 9, 10, 0, 6, 8, 1, 8, 130, 131, 133, 1, 8, 130, 131, 133, 139, 0, 4, 5, 12]
def cert7_912 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1614,[12, 1, 9, 10, 3, 2, 0, 8, 6, 11, 5, 4, 7],[6, 1, 5, 4, 11, 10, 8, 12, 7, 2, 3, 9, 0]⟩)]
def path7_912 : List (Audit64.Path (Codec64.parse key7_912).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_912 : Quick64.row (Codec64.parse key7_912).rows (cert7_912.map Prod.fst) path7_912 = true := by decide
theorem pass7_912 : test key7_912 keys8 cert7_912 = true := by decide +kernel
theorem row7_912 : ready key7_912 keys8 := bundle _ _ cert7_912 path7_912 audit7_912 pass7_912
end Joined64
