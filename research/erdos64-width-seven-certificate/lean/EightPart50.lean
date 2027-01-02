import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_459 : Key := [0, 1, 0, 4, 5, 1, 0, 7, 1, 131, 1, 131, 135, 0, 8, 1, 11, 1, 11, 0, 6, 8, 0, 4, 9, 0, 4, 10, 15, 1, 14, 131, 135, 136]
def cert7_459 : List (Raw64.Move × Ticket) := [
  (⟨1,264,0,0,0⟩,⟨801,[10, 9, 2, 5, 6, 11, 12, 4, 7, 8, 1, 13, 0, 3],[12, 10, 2, 13, 7, 3, 4, 8, 9, 1, 0, 5, 6, 11]⟩),
  (⟨1,520,0,0,0⟩,⟨801,[10, 8, 2, 5, 6, 11, 12, 4, 7, 9, 1, 13, 0, 3],[12, 10, 2, 13, 7, 3, 4, 8, 1, 9, 0, 5, 6, 11]⟩),
  (⟨8,8704,106,0,0⟩,⟨1106,[9, 10, 11, 12, 4, 2, 0, 3, 1, 8, 13, 5, 6, 7],[6, 8, 5, 7, 4, 11, 12, 13, 9, 0, 1, 2, 3, 10]⟩),
  (⟨1,256,0,0,1⟩,⟨1286,[3, 2, 9, 7, 0, 13, 14, 10, 11, 12, 5, 6, 1, 4, 8],[4, 12, 1, 0, 13, 10, 11, 3, 14, 2, 7, 8, 9, 5, 6]⟩),
  (⟨1,512,0,0,1⟩,⟨1286,[3, 2, 8, 7, 0, 13, 14, 10, 11, 12, 5, 6, 1, 4, 9],[4, 12, 1, 0, 13, 10, 11, 3, 2, 14, 7, 8, 9, 5, 6]⟩),
  (⟨1,8,0,0,1⟩,⟨9,[10, 7, 1, 4, 3, 5, 6, 8, 9, 13, 11, 12, 14, 2, 0],[14, 2, 13, 4, 3, 5, 6, 1, 7, 8, 0, 10, 11, 9, 12]⟩),
  (⟨14,608,9066,1,0⟩,⟨1626,[3, 1, 10, 7, 4, 14, 13, 8, 11, 12, 0, 5, 6, 9, 2],[10, 1, 14, 0, 4, 11, 12, 3, 7, 13, 2, 8, 9, 6, 5]⟩),
  (⟨14,352,9066,1,0⟩,⟨1626,[3, 1, 10, 7, 4, 14, 13, 9, 11, 12, 0, 5, 6, 8, 2],[10, 1, 14, 0, 4, 11, 12, 3, 13, 7, 2, 8, 9, 6, 5]⟩),
  (⟨14,8712,9066,1,0⟩,⟨1083,[14, 13, 5, 6, 11, 12, 1, 9, 4, 2, 10, 8, 0, 7, 3],[12, 6, 9, 14, 8, 2, 3, 13, 11, 7, 10, 4, 5, 1, 0]⟩),
  (⟨14,8456,9066,1,0⟩,⟨1083,[14, 13, 5, 6, 11, 12, 1, 8, 4, 2, 10, 9, 0, 7, 3],[12, 6, 9, 14, 8, 2, 3, 13, 7, 11, 10, 4, 5, 1, 0]⟩),
  (⟨14,8706,9066,1,0⟩,⟨1618,[5, 6, 7, 14, 2, 13, 10, 11, 12, 0, 4, 8, 9, 1, 3],[9, 13, 4, 14, 10, 0, 1, 2, 11, 12, 6, 7, 8, 5, 3]⟩),
  (⟨14,8450,9066,1,0⟩,⟨1618,[5, 6, 7, 14, 2, 13, 10, 11, 12, 0, 4, 9, 8, 1, 3],[9, 13, 4, 14, 10, 0, 1, 2, 12, 11, 6, 7, 8, 5, 3]⟩),
  (⟨14,578,9066,1,0⟩,⟨1345,[13, 2, 9, 8, 0, 14, 10, 3, 11, 4, 5, 12, 6, 1, 7],[4, 13, 1, 7, 9, 10, 12, 14, 3, 2, 6, 8, 11, 0, 5]⟩),
  (⟨14,322,9066,1,0⟩,⟨1345,[13, 2, 8, 9, 0, 14, 10, 3, 11, 4, 5, 12, 6, 1, 7],[4, 13, 1, 7, 9, 10, 12, 14, 2, 3, 6, 8, 11, 0, 5]⟩),
  (⟨14,546,9066,1,0⟩,⟨1345,[13, 2, 9, 8, 0, 14, 10, 3, 12, 4, 6, 11, 5, 1, 7],[4, 13, 1, 7, 9, 12, 10, 14, 3, 2, 6, 11, 8, 0, 5]⟩),
  (⟨14,290,9066,1,0⟩,⟨1345,[13, 2, 8, 9, 0, 14, 10, 3, 12, 4, 6, 11, 5, 1, 7],[4, 13, 1, 7, 9, 12, 10, 14, 2, 3, 6, 11, 8, 0, 5]⟩),
  (⟨14,98,9066,1,0⟩,⟨1765,[1, 5, 6, 7, 14, 10, 13, 11, 12, 3, 2, 0, 8, 9, 4],[11, 0, 10, 9, 14, 1, 2, 3, 12, 13, 5, 7, 8, 6, 4]⟩),
  (⟨14,8202,9066,1,0⟩,⟨491,[7, 4, 0, 3, 13, 8, 9, 1, 10, 2, 11, 12, 14, 5, 6],[2, 7, 9, 3, 1, 13, 14, 0, 5, 6, 8, 10, 11, 4, 12]⟩),
  (⟨14,522,9066,1,0⟩,⟨1682,[13, 8, 11, 12, 5, 6, 4, 14, 7, 9, 1, 10, 3, 2, 0],[14, 10, 13, 12, 6, 4, 5, 8, 1, 9, 11, 2, 3, 0, 7]⟩),
  (⟨14,266,9066,1,0⟩,⟨1682,[13, 9, 11, 12, 5, 6, 4, 14, 7, 8, 1, 10, 3, 2, 0],[14, 10, 13, 12, 6, 4, 5, 8, 9, 1, 11, 2, 3, 0, 7]⟩),
  (⟨9,8192,362,0,1⟩,⟨1021,[4, 3, 2, 9, 8, 0, 5, 6, 11, 12, 7, 13, 14, 1, 10],[5, 13, 2, 1, 0, 6, 7, 10, 4, 3, 14, 8, 9, 11, 12]⟩),
  (⟨8,512,106,0,1⟩,⟨383,[0, 8, 9, 7, 5, 6, 10, 13, 1, 4, 2, 3, 14, 11, 12],[0, 8, 10, 11, 9, 4, 5, 3, 1, 2, 6, 13, 14, 7, 12]⟩),
  (⟨8,8192,106,0,1⟩,⟨338,[0, 8, 5, 6, 1, 4, 3, 13, 10, 11, 12, 9, 14, 7, 2],[0, 4, 14, 6, 5, 2, 3, 13, 1, 11, 8, 9, 10, 7, 12]⟩)]
def path7_459 : List (Audit64.Path (Codec64.parse key7_459).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_459 : Quick64.row (Codec64.parse key7_459).rows (cert7_459.map Prod.fst) path7_459 = true := by decide
theorem pass7_459 : test key7_459 keys8 cert7_459 = true := by decide +kernel
theorem row7_459 : ready key7_459 keys8 := bundle _ _ cert7_459 path7_459 audit7_459 pass7_459
def key7_23 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 5, 133, 134, 135, 1, 4, 133, 134, 135, 139, 0, 4, 5, 7, 0, 4, 8, 12, 0, 5, 9, 12]
def cert7_23 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨698,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[13, 9, 10, 1, 14, 5, 0, 6, 11, 7, 4, 12, 8, 3, 2],[6, 3, 14, 13, 10, 5, 7, 9, 12, 1, 2, 8, 11, 0, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[13, 9, 10, 1, 14, 5, 0, 7, 11, 6, 4, 12, 8, 3, 2],[6, 3, 14, 13, 10, 5, 9, 7, 12, 1, 2, 8, 11, 0, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[1, 0, 7, 9, 10, 13, 6, 8, 3, 5, 14, 11, 2, 12, 4],[1, 0, 12, 8, 14, 9, 6, 2, 7, 3, 4, 11, 13, 5, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[1, 0, 6, 9, 10, 13, 7, 8, 3, 5, 14, 11, 2, 12, 4],[1, 0, 12, 8, 14, 9, 2, 6, 7, 3, 4, 11, 13, 5, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨96,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨96,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨993,[13, 9, 6, 4, 14, 1, 11, 5, 12, 2, 10, 8, 7, 0, 3],[13, 5, 9, 14, 3, 7, 2, 12, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,672,1784,1,0⟩,⟨374,[13, 2, 6, 1, 12, 9, 4, 0, 8, 3, 7, 11, 14, 10, 5],[7, 3, 1, 9, 6, 14, 2, 10, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1120,1784,1,0⟩,⟨993,[13, 9, 7, 4, 14, 1, 11, 5, 12, 2, 10, 8, 6, 0, 3],[13, 5, 9, 14, 3, 7, 12, 2, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,608,1784,1,0⟩,⟨374,[13, 2, 7, 1, 12, 9, 4, 0, 8, 3, 6, 11, 14, 10, 5],[7, 3, 1, 9, 6, 14, 10, 2, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1168,1784,1,0⟩,⟨374,[12, 2, 6, 0, 13, 10, 5, 1, 8, 3, 7, 11, 14, 9, 4],[3, 7, 1, 9, 14, 6, 2, 10, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,656,1784,1,0⟩,⟨993,[12, 10, 6, 5, 14, 0, 11, 4, 13, 2, 9, 8, 7, 1, 3],[5, 13, 9, 14, 7, 3, 2, 12, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1104,1784,1,0⟩,⟨374,[12, 2, 7, 0, 13, 10, 5, 1, 8, 3, 6, 11, 14, 9, 4],[3, 7, 1, 9, 14, 6, 10, 2, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,592,1784,1,0⟩,⟨993,[12, 10, 7, 5, 14, 0, 11, 4, 13, 2, 9, 8, 6, 1, 3],[5, 13, 9, 14, 7, 3, 12, 2, 11, 10, 1, 6, 0, 8, 4]⟩)]
def path7_23 : List (Audit64.Path (Codec64.parse key7_23).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_23 : Quick64.row (Codec64.parse key7_23).rows (cert7_23.map Prod.fst) path7_23 = true := by decide
theorem pass7_23 : test key7_23 keys8 cert7_23 = true := by decide +kernel
theorem row7_23 : ready key7_23 keys8 := bundle _ _ cert7_23 path7_23 audit7_23 pass7_23
def key7_565 : Key := [0, 1, 4, 0, 0, 6, 0, 0, 8, 0, 4, 7, 8, 0, 4, 6, 9, 1, 6, 1, 7, 138, 1, 8, 1, 9]
def cert7_565 : List (Raw64.Move × Ticket) := [
  (⟨9,2048,258,0,1⟩,⟨87,[7, 9, 5, 0, 10, 8, 11, 2, 6, 12, 3, 4, 1],[3, 12, 7, 10, 11, 2, 8, 0, 5, 1, 4, 6, 9]⟩),
  (⟨8,1024,2,0,1⟩,⟨1261,[12, 0, 11, 3, 4, 7, 10, 2, 6, 1, 8, 9, 5],[1, 9, 7, 3, 4, 12, 8, 5, 10, 11, 6, 2, 0]⟩),
  (⟨1,0,3842,0,2⟩,⟨1802,[8, 9, 10, 11, 6, 7, 12, 13, 0, 2, 3, 4, 5, 1],[8, 13, 9, 10, 11, 12, 4, 5, 0, 1, 2, 3, 6, 7]⟩),
  (⟨12,2050,3842,1,1⟩,⟨1777,[8, 11, 10, 3, 13, 0, 6, 7, 1, 2, 9, 4, 5, 12],[5, 8, 9, 3, 11, 12, 6, 7, 0, 10, 2, 1, 13, 4]⟩),
  (⟨12,1026,3842,1,1⟩,⟨1777,[9, 10, 11, 2, 13, 0, 7, 6, 1, 3, 8, 5, 4, 12],[5, 8, 3, 9, 12, 11, 7, 6, 10, 0, 1, 2, 13, 4]⟩),
  (⟨12,514,3842,1,1⟩,⟨1777,[10, 9, 8, 5, 13, 0, 7, 6, 1, 4, 11, 2, 3, 12],[5, 8, 11, 12, 9, 3, 7, 6, 2, 1, 0, 10, 13, 4]⟩),
  (⟨12,258,3842,1,1⟩,⟨1777,[11, 8, 9, 4, 13, 0, 6, 7, 1, 5, 10, 3, 2, 12],[5, 8, 12, 11, 3, 9, 6, 7, 1, 2, 10, 0, 13, 4]⟩),
  (⟨11,0,3842,0,2⟩,⟨1576,[8, 12, 13, 11, 5, 7, 4, 9, 10, 6, 0, 3, 2, 1],[10, 13, 12, 11, 6, 4, 9, 5, 0, 7, 8, 3, 1, 2]⟩),
  (⟨10,0,3842,0,2⟩,⟨1576,[9, 12, 13, 10, 4, 6, 5, 8, 11, 7, 0, 2, 3, 1],[10, 13, 11, 12, 4, 6, 5, 9, 7, 0, 3, 8, 1, 2]⟩),
  (⟨9,0,3842,0,2⟩,⟨1576,[10, 12, 13, 9, 3, 6, 2, 11, 8, 7, 0, 5, 4, 1],[10, 13, 6, 4, 12, 11, 5, 9, 8, 3, 0, 7, 1, 2]⟩),
  (⟨8,0,3842,0,2⟩,⟨1576,[11, 12, 13, 8, 2, 7, 3, 10, 9, 6, 0, 4, 5, 1],[10, 13, 4, 6, 11, 12, 9, 5, 3, 8, 7, 0, 1, 2]⟩),
  (⟨12,2048,3842,1,2⟩,⟨1767,[9, 8, 1, 7, 0, 12, 11, 6, 2, 4, 10, 13, 14, 5, 3],[4, 2, 8, 14, 9, 13, 7, 3, 1, 0, 10, 6, 5, 11, 12]⟩),
  (⟨12,1024,3842,1,2⟩,⟨1767,[8, 9, 1, 6, 0, 12, 10, 7, 3, 5, 11, 13, 14, 4, 2],[4, 2, 14, 8, 13, 9, 3, 7, 0, 1, 6, 10, 5, 11, 12]⟩),
  (⟨12,512,3842,1,2⟩,⟨1767,[11, 10, 1, 6, 0, 12, 9, 7, 4, 2, 8, 13, 14, 3, 5],[4, 2, 9, 13, 8, 14, 3, 7, 10, 6, 1, 0, 5, 11, 12]⟩),
  (⟨12,256,3842,1,2⟩,⟨1767,[10, 11, 1, 7, 0, 12, 8, 6, 5, 3, 9, 13, 14, 2, 4],[4, 2, 13, 9, 14, 8, 7, 3, 6, 10, 0, 1, 5, 11, 12]⟩),
  (⟨12,2,3842,1,2⟩,⟨1389,[1, 12, 0, 2, 3, 4, 5, 13, 14, 8, 9, 10, 11, 6, 7],[2, 0, 3, 4, 5, 6, 13, 14, 9, 10, 11, 12, 1, 7, 8]⟩)]
def path7_565 : List (Audit64.Path (Codec64.parse key7_565).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_565 : Quick64.row (Codec64.parse key7_565).rows (cert7_565.map Prod.fst) path7_565 = true := by decide
theorem pass7_565 : test key7_565 keys8 cert7_565 = true := by decide +kernel
theorem row7_565 : ready key7_565 keys8 := bundle _ _ cert7_565 path7_565 audit7_565 pass7_565
def key7_160 : Key := [0, 0, 1, 1, 4, 0, 6, 1, 133, 1, 5, 135, 1, 133, 135, 136, 1, 133, 135, 136, 137, 0, 4, 6, 8, 0, 4, 5, 9, 0, 11, 12, 0, 5, 8, 15]
def cert7_160 : List (Raw64.Move × Ticket) := [
  (⟨2,32,0,0,0⟩,⟨66,[10, 12, 9, 7, 8, 3, 0, 11, 5, 1, 4, 2, 6],[6, 9, 11, 5, 10, 8, 12, 3, 4, 2, 0, 7, 1]⟩),
  (⟨2,64,0,0,0⟩,⟨772,[0, 6, 4, 5, 9, 2, 7, 8, 11, 1, 3, 10, 12],[0, 9, 5, 10, 2, 3, 1, 6, 7, 4, 11, 8, 12]⟩),
  (⟨2,0,0,0,1⟩,⟨256,[10, 11, 3, 4, 13, 1, 9, 12, 7, 8, 2, 5, 6, 0],[13, 5, 10, 2, 3, 11, 12, 8, 9, 6, 0, 1, 7, 4]⟩)]
def path7_160 : List (Audit64.Path (Codec64.parse key7_160).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_160 : Quick64.row (Codec64.parse key7_160).rows (cert7_160.map Prod.fst) path7_160 = true := by decide
theorem pass7_160 : test key7_160 keys8 cert7_160 = true := by decide +kernel
theorem row7_160 : ready key7_160 keys8 := bundle _ _ cert7_160 path7_160 audit7_160 pass7_160
def key7_719 : Key := [1, 0, 1, 5, 0, 1, 130, 0, 1, 130, 134, 0, 4, 7, 9, 0, 7, 8, 1, 9, 130, 134, 136, 1, 9, 130, 134, 136, 139, 0, 5, 10, 12, 0, 5, 6, 7]
def cert7_719 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨1694,[9, 10, 11, 1, 0, 4, 12, 6, 5, 3, 2, 8, 7],[4, 3, 10, 9, 5, 8, 7, 12, 11, 0, 1, 2, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨312,[11, 7, 13, 0, 9, 10, 8, 5, 6, 12, 1, 4, 2, 3],[3, 10, 12, 13, 11, 7, 8, 1, 6, 4, 5, 0, 9, 2]⟩)]
def path7_719 : List (Audit64.Path (Codec64.parse key7_719).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_719 : Quick64.row (Codec64.parse key7_719).rows (cert7_719.map Prod.fst) path7_719 = true := by decide
theorem pass7_719 : test key7_719 keys8 cert7_719 = true := by decide +kernel
theorem row7_719 : ready key7_719 keys8 := bundle _ _ cert7_719 path7_719 audit7_719 pass7_719
def key7_589 : Key := [0, 1, 4, 1, 131, 1, 131, 132, 0, 0, 8, 1, 0, 10, 1, 8, 131, 1, 11, 131, 0, 8, 9, 11, 0, 4, 9, 13, 0, 4, 6, 7]
def cert7_589 : List (Raw64.Move × Ticket) := [
  (⟨9,256,0,0,0⟩,⟨1448,[1, 0, 2, 3, 11, 12, 10, 8, 7, 5, 4, 6, 9],[1, 0, 2, 3, 10, 9, 11, 8, 7, 12, 6, 4, 5]⟩),
  (⟨9,64,0,0,0⟩,⟨1413,[6, 7, 9, 2, 3, 4, 12, 0, 10, 1, 11, 8, 5],[7, 9, 3, 4, 5, 12, 0, 1, 11, 2, 8, 10, 6]⟩),
  (⟨9,0,0,0,1⟩,⟨1730,[2, 3, 12, 1, 4, 10, 5, 7, 6, 8, 0, 9, 13, 11],[10, 3, 0, 1, 4, 6, 8, 7, 9, 11, 5, 13, 2, 12]⟩)]
def path7_589 : List (Audit64.Path (Codec64.parse key7_589).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_589 : Quick64.row (Codec64.parse key7_589).rows (cert7_589.map Prod.fst) path7_589 = true := by decide
theorem pass7_589 : test key7_589 keys8 cert7_589 = true := by decide +kernel
theorem row7_589 : ready key7_589 keys8 := bundle _ _ cert7_589 path7_589 audit7_589 pass7_589
def key7_268 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 4, 5, 133, 134, 0, 5, 6, 1, 133, 134, 0, 6, 11, 1, 1, 4, 0, 7, 8, 12, 0, 6, 10, 13]
def cert7_268 : List (Raw64.Move × Ticket) := [
  (⟨5,512,0,0,0⟩,⟨200,[5, 2, 8, 6, 7, 10, 3, 4, 12, 0, 9, 1, 11],[9, 11, 1, 6, 7, 0, 3, 4, 2, 10, 5, 12, 8]⟩),
  (⟨5,0,0,0,1⟩,⟨413,[0, 5, 2, 11, 7, 3, 4, 12, 10, 13, 8, 6, 1, 9],[0, 12, 2, 5, 6, 1, 11, 4, 10, 13, 8, 3, 7, 9]⟩)]
def path7_268 : List (Audit64.Path (Codec64.parse key7_268).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_268 : Quick64.row (Codec64.parse key7_268).rows (cert7_268.map Prod.fst) path7_268 = true := by decide
theorem pass7_268 : test key7_268 keys8 cert7_268 = true := by decide +kernel
theorem row7_268 : ready key7_268 keys8 := bundle _ _ cert7_268 path7_268 audit7_268 pass7_268
def key7_18 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 5, 133, 134, 1, 4, 133, 134, 135, 0, 4, 6, 0, 5, 7, 8, 0, 5, 6, 9, 1, 6, 0, 4, 9, 12]
def cert7_18 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨497,[8, 12, 9, 3, 4, 1, 11, 13, 2, 5, 0, 10, 6, 7],[10, 5, 8, 3, 4, 9, 12, 13, 0, 2, 11, 6, 1, 7]⟩)]
def path7_18 : List (Audit64.Path (Codec64.parse key7_18).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_18 : Quick64.row (Codec64.parse key7_18).rows (cert7_18.map Prod.fst) path7_18 = true := by decide
theorem pass7_18 : test key7_18 keys8 cert7_18 = true := by decide +kernel
theorem row7_18 : ready key7_18 keys8 := bundle _ _ cert7_18 path7_18 audit7_18 pass7_18
def key7_422 : Key := [0, 1, 0, 1, 1, 4, 133, 0, 0, 6, 1, 6, 9, 134, 1, 10, 134, 137, 0, 4, 6, 1, 13, 134, 137, 138, 0, 4, 7, 9, 0, 5, 9, 10]
def cert7_422 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨103,[2, 11, 7, 0, 1, 5, 10, 9, 3, 8, 4, 6, 13, 12],[3, 4, 0, 8, 10, 5, 11, 2, 9, 7, 6, 1, 13, 12]⟩)]
def path7_422 : List (Audit64.Path (Codec64.parse key7_422).rows) := [⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_422 : Quick64.row (Codec64.parse key7_422).rows (cert7_422.map Prod.fst) path7_422 = true := by decide
theorem pass7_422 : test key7_422 keys8 cert7_422 = true := by decide +kernel
theorem row7_422 : ready key7_422 keys8 := bundle _ _ cert7_422 path7_422 audit7_422 pass7_422
def key7_946 : Key := [1, 1, 130, 1, 130, 131, 0, 6, 0, 7, 1, 0, 8, 0, 1, 10, 0, 4, 5, 11, 1, 10, 11, 130, 131, 132, 0, 9, 11, 0, 7, 8, 15]
def cert7_946 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1317,[8, 11, 5, 9, 12, 10, 2, 3, 13, 4, 6, 7, 0, 1],[12, 13, 6, 7, 9, 2, 10, 11, 0, 3, 5, 1, 4, 8]⟩)]
def path7_946 : List (Audit64.Path (Codec64.parse key7_946).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_946 : Quick64.row (Codec64.parse key7_946).rows (cert7_946.map Prod.fst) path7_946 = true := by decide
theorem pass7_946 : test key7_946 keys8 cert7_946 = true := by decide +kernel
theorem row7_946 : ready key7_946 keys8 := bundle _ _ cert7_946 path7_946 audit7_946 pass7_946
def key7_667 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 10, 0, 6, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 15, 0, 12, 14, 16]
def cert7_667 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 7, 10, 6, 5, 3, 11, 4, 9, 12, 13, 2, 0, 1],[12, 13, 11, 5, 7, 4, 3, 1, 0, 8, 2, 6, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 10, 2, 11, 12, 7, 1, 8, 3, 14, 0, 13, 4, 6, 5],[10, 6, 2, 8, 12, 14, 13, 5, 7, 0, 1, 3, 4, 11, 9]⟩)]
def path7_667 : List (Audit64.Path (Codec64.parse key7_667).rows) := []
theorem audit7_667 : Quick64.row (Codec64.parse key7_667).rows (cert7_667.map Prod.fst) path7_667 = true := by decide
theorem pass7_667 : test key7_667 keys8 cert7_667 = true := by decide +kernel
theorem row7_667 : ready key7_667 keys8 := bundle _ _ cert7_667 path7_667 audit7_667 pass7_667
def key7_951 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 8, 0, 8, 0, 8, 10, 1, 0, 5, 7, 9, 0, 4, 6, 9, 1, 11, 130, 131, 132, 133, 1, 10, 130, 131, 132, 133, 141, 0, 4, 5, 12]
def cert7_951 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨585,[6, 7, 2, 9, 10, 8, 4, 11, 12, 1, 5, 3, 13, 0],[13, 9, 2, 11, 6, 10, 0, 1, 5, 3, 4, 7, 8, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨739,[13, 3, 5, 10, 14, 9, 11, 12, 4, 0, 6, 7, 1, 8, 2],[9, 12, 14, 1, 8, 2, 10, 11, 13, 5, 3, 6, 7, 0, 4]⟩)]
def path7_951 : List (Audit64.Path (Codec64.parse key7_951).rows) := []
theorem audit7_951 : Quick64.row (Codec64.parse key7_951).rows (cert7_951.map Prod.fst) path7_951 = true := by decide
theorem pass7_951 : test key7_951 keys8 cert7_951 = true := by decide +kernel
theorem row7_951 : ready key7_951 keys8 := bundle _ _ cert7_951 path7_951 audit7_951 pass7_951
end Joined64
