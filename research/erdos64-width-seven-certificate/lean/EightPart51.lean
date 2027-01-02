import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_460 : Key := [0, 1, 0, 4, 5, 1, 0, 7, 1, 131, 1, 131, 135, 0, 8, 1, 11, 1, 11, 0, 6, 8, 0, 4, 10, 0, 4, 9, 15, 1, 14, 131, 135, 136]
def cert7_460 : List (Raw64.Move × Ticket) := [
  (⟨1,264,0,0,0⟩,⟨802,[10, 9, 2, 5, 6, 11, 12, 4, 7, 8, 1, 13, 0, 3],[12, 10, 2, 13, 7, 3, 4, 8, 9, 1, 0, 5, 6, 11]⟩),
  (⟨1,520,0,0,0⟩,⟨802,[10, 8, 2, 5, 6, 11, 12, 4, 7, 9, 1, 13, 0, 3],[12, 10, 2, 13, 7, 3, 4, 8, 1, 9, 0, 5, 6, 11]⟩),
  (⟨8,8704,106,0,0⟩,⟨1107,[9, 10, 11, 12, 4, 2, 0, 3, 1, 8, 13, 5, 6, 7],[6, 8, 5, 7, 4, 11, 12, 13, 9, 0, 1, 2, 3, 10]⟩),
  (⟨1,256,0,0,1⟩,⟨1287,[3, 2, 9, 7, 0, 13, 14, 10, 11, 12, 5, 6, 1, 4, 8],[4, 12, 1, 0, 13, 10, 11, 3, 14, 2, 7, 8, 9, 5, 6]⟩),
  (⟨1,512,0,0,1⟩,⟨1287,[3, 2, 8, 7, 0, 13, 14, 10, 11, 12, 5, 6, 1, 4, 9],[4, 12, 1, 0, 13, 10, 11, 3, 2, 14, 7, 8, 9, 5, 6]⟩),
  (⟨1,8,0,0,1⟩,⟨10,[10, 7, 1, 4, 3, 5, 6, 8, 9, 13, 11, 12, 14, 2, 0],[14, 2, 13, 4, 3, 5, 6, 1, 7, 8, 0, 10, 11, 9, 12]⟩),
  (⟨14,608,9066,1,0⟩,⟨1627,[3, 1, 10, 7, 4, 14, 13, 8, 11, 12, 0, 5, 6, 9, 2],[10, 1, 14, 0, 4, 11, 12, 3, 7, 13, 2, 8, 9, 6, 5]⟩),
  (⟨14,352,9066,1,0⟩,⟨1627,[3, 1, 10, 7, 4, 14, 13, 9, 11, 12, 0, 5, 6, 8, 2],[10, 1, 14, 0, 4, 11, 12, 3, 13, 7, 2, 8, 9, 6, 5]⟩),
  (⟨14,8712,9066,1,0⟩,⟨1084,[14, 13, 5, 6, 11, 12, 1, 9, 4, 2, 10, 8, 0, 7, 3],[12, 6, 9, 14, 8, 2, 3, 13, 11, 7, 10, 4, 5, 1, 0]⟩),
  (⟨14,8456,9066,1,0⟩,⟨1084,[14, 13, 5, 6, 11, 12, 1, 8, 4, 2, 10, 9, 0, 7, 3],[12, 6, 9, 14, 8, 2, 3, 13, 7, 11, 10, 4, 5, 1, 0]⟩),
  (⟨14,8706,9066,1,0⟩,⟨1619,[5, 6, 7, 14, 2, 13, 10, 11, 12, 0, 4, 8, 9, 1, 3],[9, 13, 4, 14, 10, 0, 1, 2, 11, 12, 6, 7, 8, 5, 3]⟩),
  (⟨14,8450,9066,1,0⟩,⟨1619,[5, 6, 7, 14, 2, 13, 10, 11, 12, 0, 4, 9, 8, 1, 3],[9, 13, 4, 14, 10, 0, 1, 2, 12, 11, 6, 7, 8, 5, 3]⟩),
  (⟨14,578,9066,1,0⟩,⟨1345,[13, 2, 9, 8, 0, 14, 10, 3, 12, 4, 5, 11, 6, 1, 7],[4, 13, 1, 7, 9, 10, 12, 14, 3, 2, 6, 11, 8, 0, 5]⟩),
  (⟨14,322,9066,1,0⟩,⟨1345,[13, 2, 8, 9, 0, 14, 10, 3, 12, 4, 5, 11, 6, 1, 7],[4, 13, 1, 7, 9, 10, 12, 14, 2, 3, 6, 11, 8, 0, 5]⟩),
  (⟨14,546,9066,1,0⟩,⟨1345,[13, 2, 9, 8, 0, 14, 10, 3, 11, 4, 6, 12, 5, 1, 7],[4, 13, 1, 7, 9, 12, 10, 14, 3, 2, 6, 8, 11, 0, 5]⟩),
  (⟨14,290,9066,1,0⟩,⟨1345,[13, 2, 8, 9, 0, 14, 10, 3, 11, 4, 6, 12, 5, 1, 7],[4, 13, 1, 7, 9, 12, 10, 14, 2, 3, 6, 8, 11, 0, 5]⟩),
  (⟨14,98,9066,1,0⟩,⟨1766,[1, 5, 6, 7, 14, 10, 13, 11, 12, 3, 2, 0, 8, 9, 4],[11, 0, 10, 9, 14, 1, 2, 3, 12, 13, 5, 7, 8, 6, 4]⟩),
  (⟨14,8202,9066,1,0⟩,⟨492,[7, 4, 0, 3, 13, 8, 9, 1, 10, 2, 11, 12, 14, 5, 6],[2, 7, 9, 3, 1, 13, 14, 0, 5, 6, 8, 10, 11, 4, 12]⟩),
  (⟨14,522,9066,1,0⟩,⟨1684,[13, 8, 11, 12, 5, 6, 4, 14, 7, 9, 1, 10, 3, 2, 0],[14, 10, 13, 12, 6, 4, 5, 8, 1, 9, 11, 2, 3, 0, 7]⟩),
  (⟨14,266,9066,1,0⟩,⟨1684,[13, 9, 11, 12, 5, 6, 4, 14, 7, 8, 1, 10, 3, 2, 0],[14, 10, 13, 12, 6, 4, 5, 8, 9, 1, 11, 2, 3, 0, 7]⟩),
  (⟨9,8192,362,0,1⟩,⟨1022,[4, 3, 2, 9, 8, 0, 5, 6, 11, 12, 7, 13, 14, 1, 10],[5, 13, 2, 1, 0, 6, 7, 10, 4, 3, 14, 8, 9, 11, 12]⟩),
  (⟨8,512,106,0,1⟩,⟨384,[0, 8, 9, 7, 5, 6, 10, 13, 1, 4, 2, 3, 14, 11, 12],[0, 8, 10, 11, 9, 4, 5, 3, 1, 2, 6, 13, 14, 7, 12]⟩),
  (⟨8,8192,106,0,1⟩,⟨339,[0, 8, 5, 6, 1, 4, 3, 13, 10, 11, 12, 9, 14, 7, 2],[0, 4, 14, 6, 5, 2, 3, 13, 1, 11, 8, 9, 10, 7, 12]⟩)]
def path7_460 : List (Audit64.Path (Codec64.parse key7_460).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_460 : Quick64.row (Codec64.parse key7_460).rows (cert7_460.map Prod.fst) path7_460 = true := by decide
theorem pass7_460 : test key7_460 keys8 cert7_460 = true := by decide +kernel
theorem row7_460 : ready key7_460 keys8 := bundle _ _ cert7_460 path7_460 audit7_460 pass7_460
def key7_24 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 5, 133, 134, 135, 1, 4, 133, 134, 135, 139, 0, 4, 5, 7, 0, 4, 9, 12, 0, 5, 8, 12]
def cert7_24 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨699,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[12, 10, 9, 0, 14, 5, 1, 6, 11, 7, 4, 13, 8, 3, 2],[3, 6, 14, 13, 10, 5, 7, 9, 12, 2, 1, 8, 0, 11, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[12, 10, 9, 0, 14, 5, 1, 7, 11, 6, 4, 13, 8, 3, 2],[3, 6, 14, 13, 10, 5, 9, 7, 12, 2, 1, 8, 0, 11, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[0, 1, 7, 10, 9, 12, 6, 8, 3, 5, 14, 11, 2, 13, 4],[0, 1, 12, 8, 14, 9, 6, 2, 7, 4, 3, 11, 5, 13, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[0, 1, 6, 10, 9, 12, 7, 8, 3, 5, 14, 11, 2, 13, 4],[0, 1, 12, 8, 14, 9, 2, 6, 7, 4, 3, 11, 5, 13, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨98,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨98,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨374,[12, 2, 6, 0, 13, 10, 4, 1, 8, 3, 7, 11, 14, 9, 5],[3, 7, 1, 9, 6, 14, 2, 10, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,672,1784,1,0⟩,⟨993,[12, 10, 6, 4, 14, 0, 11, 5, 13, 2, 9, 8, 7, 1, 3],[5, 13, 9, 14, 3, 7, 2, 12, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1120,1784,1,0⟩,⟨374,[12, 2, 7, 0, 13, 10, 4, 1, 8, 3, 6, 11, 14, 9, 5],[3, 7, 1, 9, 6, 14, 10, 2, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,608,1784,1,0⟩,⟨993,[12, 10, 7, 4, 14, 0, 11, 5, 13, 2, 9, 8, 6, 1, 3],[5, 13, 9, 14, 3, 7, 12, 2, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1168,1784,1,0⟩,⟨993,[13, 9, 6, 5, 14, 1, 11, 4, 12, 2, 10, 8, 7, 0, 3],[13, 5, 9, 14, 7, 3, 2, 12, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,656,1784,1,0⟩,⟨374,[13, 2, 6, 1, 12, 9, 5, 0, 8, 3, 7, 11, 14, 10, 4],[7, 3, 1, 9, 14, 6, 2, 10, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1104,1784,1,0⟩,⟨993,[13, 9, 7, 5, 14, 1, 11, 4, 12, 2, 10, 8, 6, 0, 3],[13, 5, 9, 14, 7, 3, 12, 2, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,592,1784,1,0⟩,⟨374,[13, 2, 7, 1, 12, 9, 5, 0, 8, 3, 6, 11, 14, 10, 4],[7, 3, 1, 9, 14, 6, 10, 2, 8, 5, 13, 11, 4, 0, 12]⟩)]
def path7_24 : List (Audit64.Path (Codec64.parse key7_24).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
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
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_24 : Quick64.row (Codec64.parse key7_24).rows (cert7_24.map Prod.fst) path7_24 = true := by decide
theorem pass7_24 : test key7_24 keys8 cert7_24 = true := by decide +kernel
theorem row7_24 : ready key7_24 keys8 := bundle _ _ cert7_24 path7_24 audit7_24 pass7_24
def key7_566 : Key := [0, 1, 4, 0, 0, 6, 0, 0, 8, 0, 4, 7, 8, 0, 4, 6, 9, 1, 6, 1, 7, 138, 1, 9, 1, 8]
def cert7_566 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,258,0,1⟩,⟨87,[7, 9, 5, 0, 11, 8, 10, 2, 6, 12, 3, 4, 1],[3, 12, 7, 10, 11, 2, 8, 0, 5, 1, 6, 4, 9]⟩),
  (⟨8,2048,2,0,1⟩,⟨1261,[12, 0, 10, 3, 4, 7, 11, 2, 6, 1, 8, 9, 5],[1, 9, 7, 3, 4, 12, 8, 5, 10, 11, 2, 6, 0]⟩),
  (⟨1,0,3842,0,2⟩,⟨1803,[8, 9, 10, 11, 6, 7, 12, 13, 0, 2, 3, 4, 5, 1],[8, 13, 9, 10, 11, 12, 4, 5, 0, 1, 2, 3, 6, 7]⟩),
  (⟨12,2050,3842,1,1⟩,⟨1777,[9, 11, 10, 2, 13, 0, 7, 6, 1, 3, 8, 5, 4, 12],[5, 8, 3, 9, 12, 11, 7, 6, 10, 0, 2, 1, 13, 4]⟩),
  (⟨12,1026,3842,1,1⟩,⟨1777,[8, 10, 11, 3, 13, 0, 6, 7, 1, 2, 9, 4, 5, 12],[5, 8, 9, 3, 11, 12, 6, 7, 0, 10, 1, 2, 13, 4]⟩),
  (⟨12,514,3842,1,1⟩,⟨1777,[11, 9, 8, 5, 13, 0, 7, 6, 1, 4, 10, 2, 3, 12],[5, 8, 11, 12, 9, 3, 7, 6, 2, 1, 10, 0, 13, 4]⟩),
  (⟨12,258,3842,1,1⟩,⟨1777,[10, 8, 9, 4, 13, 0, 6, 7, 1, 5, 11, 3, 2, 12],[5, 8, 12, 11, 3, 9, 6, 7, 1, 2, 0, 10, 13, 4]⟩),
  (⟨11,0,3842,0,2⟩,⟨1576,[9, 12, 13, 11, 4, 6, 5, 8, 10, 7, 0, 2, 3, 1],[10, 13, 11, 12, 4, 6, 5, 9, 7, 0, 8, 3, 1, 2]⟩),
  (⟨10,0,3842,0,2⟩,⟨1576,[8, 12, 13, 10, 5, 7, 4, 9, 11, 6, 0, 3, 2, 1],[10, 13, 12, 11, 6, 4, 9, 5, 0, 7, 3, 8, 1, 2]⟩),
  (⟨9,0,3842,0,2⟩,⟨1576,[11, 12, 13, 9, 3, 6, 2, 10, 8, 7, 0, 5, 4, 1],[10, 13, 6, 4, 12, 11, 5, 9, 8, 3, 7, 0, 1, 2]⟩),
  (⟨8,0,3842,0,2⟩,⟨1576,[10, 12, 13, 8, 2, 7, 3, 11, 9, 6, 0, 4, 5, 1],[10, 13, 4, 6, 11, 12, 9, 5, 3, 8, 0, 7, 1, 2]⟩),
  (⟨12,2048,3842,1,2⟩,⟨1767,[8, 9, 1, 6, 0, 12, 11, 7, 3, 5, 10, 13, 14, 4, 2],[4, 2, 14, 8, 13, 9, 3, 7, 0, 1, 10, 6, 5, 11, 12]⟩),
  (⟨12,1024,3842,1,2⟩,⟨1767,[9, 8, 1, 7, 0, 12, 10, 6, 2, 4, 11, 13, 14, 5, 3],[4, 2, 8, 14, 9, 13, 7, 3, 1, 0, 6, 10, 5, 11, 12]⟩),
  (⟨12,512,3842,1,2⟩,⟨1767,[10, 11, 1, 6, 0, 12, 9, 7, 4, 2, 8, 13, 14, 3, 5],[4, 2, 9, 13, 8, 14, 3, 7, 10, 6, 0, 1, 5, 11, 12]⟩),
  (⟨12,256,3842,1,2⟩,⟨1767,[11, 10, 1, 7, 0, 12, 8, 6, 5, 3, 9, 13, 14, 2, 4],[4, 2, 13, 9, 14, 8, 7, 3, 6, 10, 1, 0, 5, 11, 12]⟩),
  (⟨12,2,3842,1,2⟩,⟨1391,[1, 12, 0, 2, 3, 4, 5, 13, 14, 8, 9, 10, 11, 6, 7],[2, 0, 3, 4, 5, 6, 13, 14, 9, 10, 11, 12, 1, 7, 8]⟩)]
def path7_566 : List (Audit64.Path (Codec64.parse key7_566).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_566 : Quick64.row (Codec64.parse key7_566).rows (cert7_566.map Prod.fst) path7_566 = true := by decide
theorem pass7_566 : test key7_566 keys8 cert7_566 = true := by decide +kernel
theorem row7_566 : ready key7_566 keys8 := bundle _ _ cert7_566 path7_566 audit7_566 pass7_566
def key7_162 : Key := [0, 0, 1, 1, 4, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 0, 1, 5, 132, 133, 134, 135, 0, 10, 0, 5, 10, 0, 5, 12, 1, 12, 14, 0, 6, 10, 13]
def cert7_162 : List (Raw64.Move × Ticket) := [
  (⟨11,32,0,0,0⟩,⟨996,[8, 7, 3, 4, 1, 11, 2, 10, 0, 12, 5, 6, 9],[8, 4, 6, 2, 3, 10, 11, 1, 0, 12, 7, 5, 9]⟩),
  (⟨11,16,0,0,0⟩,⟨996,[8, 7, 3, 5, 1, 11, 2, 10, 0, 12, 4, 6, 9],[8, 4, 6, 2, 10, 3, 11, 1, 0, 12, 7, 5, 9]⟩),
  (⟨11,8,0,0,0⟩,⟨996,[8, 7, 4, 5, 1, 11, 2, 10, 0, 12, 3, 6, 9],[8, 4, 6, 10, 2, 3, 11, 1, 0, 12, 7, 5, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨502,[8, 10, 6, 0, 3, 4, 5, 12, 1, 11, 7, 2, 13, 9],[3, 8, 11, 4, 5, 6, 2, 10, 0, 13, 1, 9, 7, 12]⟩)]
def path7_162 : List (Audit64.Path (Codec64.parse key7_162).rows) := [⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_162 : Quick64.row (Codec64.parse key7_162).rows (cert7_162.map Prod.fst) path7_162 = true := by decide
theorem pass7_162 : test key7_162 keys8 cert7_162 = true := by decide +kernel
theorem row7_162 : ready key7_162 keys8 := bundle _ _ cert7_162 path7_162 audit7_162 pass7_162
def key7_727 : Key := [1, 0, 1, 5, 1, 130, 0, 0, 0, 9, 0, 5, 7, 10, 0, 5, 6, 9, 0, 4, 8, 9, 1, 10, 130, 133, 1, 8, 130, 133, 1, 8, 130, 133, 141]
def cert7_727 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,0⟩,⟨960,[4, 10, 3, 2, 11, 12, 9, 0, 8, 1, 5, 6, 7],[7, 9, 3, 2, 0, 10, 11, 12, 8, 6, 1, 4, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨1355,[10, 6, 1, 4, 0, 2, 7, 11, 12, 9, 3, 13, 8, 5],[4, 2, 5, 10, 3, 13, 1, 6, 12, 9, 0, 7, 8, 11]⟩)]
def path7_727 : List (Audit64.Path (Codec64.parse key7_727).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_727 : Quick64.row (Codec64.parse key7_727).rows (cert7_727.map Prod.fst) path7_727 = true := by decide
theorem pass7_727 : test key7_727 keys8 cert7_727 = true := by decide +kernel
theorem row7_727 : ready key7_727 keys8 := bundle _ _ cert7_727 path7_727 audit7_727 pass7_727
def key7_591 : Key := [1, 0, 0, 0, 0, 6, 7, 1, 6, 1, 130, 1, 136, 1, 7, 0, 8, 10, 0, 5, 6, 11, 0, 4, 5, 13, 1, 5, 7, 136]
def cert7_591 : List (Raw64.Move × Ticket) := [
  (⟨12,256,0,0,0⟩,⟨1351,[0, 12, 6, 7, 5, 2, 1, 11, 8, 9, 3, 4, 10],[0, 6, 5, 10, 11, 4, 2, 3, 8, 9, 12, 7, 1]⟩),
  (⟨12,32,0,0,0⟩,⟨124,[12, 9, 3, 0, 8, 4, 1, 5, 7, 6, 2, 11, 10],[3, 6, 10, 2, 5, 7, 9, 8, 4, 1, 12, 11, 0]⟩),
  (⟨12,0,0,0,1⟩,⟨45,[3, 11, 2, 10, 1, 5, 8, 6, 4, 12, 13, 0, 7, 9],[11, 4, 2, 0, 8, 5, 7, 12, 6, 13, 3, 1, 9, 10]⟩)]
def path7_591 : List (Audit64.Path (Codec64.parse key7_591).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_591 : Quick64.row (Codec64.parse key7_591).rows (cert7_591.map Prod.fst) path7_591 = true := by decide
theorem pass7_591 : test key7_591 keys8 cert7_591 = true := by decide +kernel
theorem row7_591 : ready key7_591 keys8 := bundle _ _ cert7_591 path7_591 audit7_591 pass7_591
def key7_274 : Key := [0, 0, 4, 0, 1, 5, 6, 0, 5, 1, 133, 1, 133, 135, 0, 4, 0, 6, 8, 11, 1, 8, 1, 4, 0, 9, 10, 11, 1, 6]
def cert7_274 : List (Raw64.Move × Ticket) := [
  (⟨3,4096,0,0,0⟩,⟨753,[1, 10, 7, 12, 2, 5, 6, 8, 4, 0, 9, 3, 11],[9, 0, 4, 11, 8, 5, 6, 2, 7, 10, 1, 12, 3]⟩),
  (⟨3,0,0,0,1⟩,⟨704,[0, 9, 3, 11, 1, 7, 4, 13, 8, 5, 6, 2, 10, 12],[0, 4, 11, 2, 6, 9, 10, 5, 8, 1, 12, 3, 13, 7]⟩)]
def path7_274 : List (Audit64.Path (Codec64.parse key7_274).rows) := [⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_274 : Quick64.row (Codec64.parse key7_274).rows (cert7_274.map Prod.fst) path7_274 = true := by decide
theorem pass7_274 : test key7_274 keys8 cert7_274 = true := by decide +kernel
theorem row7_274 : ready key7_274 keys8 := bundle _ _ cert7_274 path7_274 audit7_274 pass7_274
def key7_38 : Key := [0, 0, 0, 4, 0, 0, 6, 1, 5, 8, 1, 7, 1, 4, 1, 5, 135, 136, 0, 7, 8, 12, 1, 6, 135, 136, 137, 138, 0, 4, 5, 7]
def cert7_38 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1242,[12, 11, 0, 10, 7, 6, 8, 3, 4, 2, 5, 1, 9],[2, 11, 9, 7, 8, 10, 5, 4, 6, 12, 3, 1, 0]⟩)]
def path7_38 : List (Audit64.Path (Codec64.parse key7_38).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_38 : Quick64.row (Codec64.parse key7_38).rows (cert7_38.map Prod.fst) path7_38 = true := by decide
theorem pass7_38 : test key7_38 keys8 cert7_38 = true := by decide +kernel
theorem row7_38 : ready key7_38 keys8 := bundle _ _ cert7_38 path7_38 audit7_38 pass7_38
def key7_429 : Key := [0, 1, 0, 1, 131, 0, 4, 6, 7, 0, 4, 5, 0, 7, 0, 6, 10, 1, 6, 131, 1, 131, 133, 138, 1, 4, 10, 131, 139, 0, 9, 11, 13]
def cert7_429 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨120,[3, 11, 6, 1, 12, 0, 7, 2, 10, 9, 5, 8, 4],[5, 3, 7, 0, 12, 10, 2, 6, 11, 9, 8, 1, 4]⟩)]
def path7_429 : List (Audit64.Path (Codec64.parse key7_429).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_429 : Quick64.row (Codec64.parse key7_429).rows (cert7_429.map Prod.fst) path7_429 = true := by decide
theorem pass7_429 : test key7_429 keys8 cert7_429 = true := by decide +kernel
theorem row7_429 : ready key7_429 keys8 := bundle _ _ cert7_429 path7_429 audit7_429 pass7_429
def key7_1 : Key := [0, 0, 0, 0, 4, 1, 6, 1, 6, 134, 1, 5, 0, 0, 4, 7, 11, 1, 4, 5, 134, 135, 0, 5, 6, 11, 1, 11, 134, 135, 139, 1, 7, 134, 135, 139, 141]
def cert7_1 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨443,[3, 0, 10, 7, 1, 4, 5, 8, 2, 11, 13, 12, 9, 6],[1, 4, 8, 0, 5, 6, 13, 3, 7, 12, 2, 9, 11, 10]⟩)]
def path7_1 : List (Audit64.Path (Codec64.parse key7_1).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_1 : Quick64.row (Codec64.parse key7_1).rows (cert7_1.map Prod.fst) path7_1 = true := by decide
theorem pass7_1 : test key7_1 keys8 cert7_1 = true := by decide +kernel
theorem row7_1 : ready key7_1 keys8 := bundle _ _ cert7_1 path7_1 audit7_1 pass7_1
def key7_306 : Key := [0, 0, 4, 0, 4, 5, 1, 4, 1, 0, 0, 9, 0, 9, 10, 0, 8, 1, 5, 12, 133, 1, 6, 12, 133, 139, 1, 9, 133, 139, 140, 1, 10, 133, 139, 140, 141, 1, 11, 133, 139, 140, 141, 142]
def cert7_306 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨736,[1, 3, 5, 6, 7, 0, 2, 10, 11, 12, 13, 4, 8, 9],[5, 0, 6, 1, 11, 2, 3, 4, 12, 13, 7, 8, 9, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨1869,[10, 11, 12, 13, 4, 0, 1, 8, 3, 5, 6, 7, 9, 14, 2],[5, 6, 14, 8, 4, 9, 10, 11, 7, 12, 0, 1, 2, 3, 13]⟩)]
def path7_306 : List (Audit64.Path (Codec64.parse key7_306).rows) := []
theorem audit7_306 : Quick64.row (Codec64.parse key7_306).rows (cert7_306.map Prod.fst) path7_306 = true := by decide
theorem pass7_306 : test key7_306 keys8 cert7_306 = true := by decide +kernel
theorem row7_306 : ready key7_306 keys8 := bundle _ _ cert7_306 path7_306 audit7_306 pass7_306
def key7_826 : Key := [1, 1, 1, 1, 130, 131, 1, 130, 131, 133, 0, 7, 1, 9, 130, 131, 133, 134, 0, 4, 0, 5, 11, 0, 11, 12, 0, 13, 0, 6, 10, 14, 0, 8, 9, 14]
def cert7_826 : List (Raw64.Move × Ticket) := [
  (⟨6,4,0,0,0⟩,⟨1755,[3, 0, 1, 7, 8, 10, 6, 9, 12, 4, 5, 2, 11],[1, 2, 11, 0, 9, 10, 6, 3, 4, 7, 5, 12, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨581,[7, 8, 13, 10, 9, 12, 0, 1, 2, 3, 11, 4, 6, 5],[6, 7, 8, 9, 11, 13, 12, 0, 1, 4, 3, 10, 5, 2]⟩)]
def path7_826 : List (Audit64.Path (Codec64.parse key7_826).rows) := []
theorem audit7_826 : Quick64.row (Codec64.parse key7_826).rows (cert7_826.map Prod.fst) path7_826 = true := by decide
theorem pass7_826 : test key7_826 keys8 cert7_826 = true := by decide +kernel
theorem row7_826 : ready key7_826 keys8 := bundle _ _ cert7_826 path7_826 audit7_826 pass7_826
def key7_456 : Key := [0, 1, 0, 4, 5, 0, 0, 7, 1, 7, 131, 1, 7, 131, 0, 5, 8, 1, 131, 0, 4, 8, 11, 0, 4, 6, 12]
def cert7_456 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨90,[0, 3, 10, 2, 7, 4, 8, 5, 6, 11, 9, 1],[0, 11, 3, 1, 5, 7, 8, 4, 6, 10, 2, 9]⟩)]
def path7_456 : List (Audit64.Path (Codec64.parse key7_456).rows) := []
theorem audit7_456 : Quick64.row (Codec64.parse key7_456).rows (cert7_456.map Prod.fst) path7_456 = true := by decide
theorem pass7_456 : test key7_456 keys8 cert7_456 = true := by decide +kernel
theorem row7_456 : ready key7_456 keys8 := bundle _ _ cert7_456 path7_456 audit7_456 pass7_456
end Joined64
