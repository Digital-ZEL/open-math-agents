import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_596 : Key := [1, 0, 0, 0, 4, 1, 5, 1, 5, 134, 1, 134, 135, 1, 6, 0, 5, 1, 1, 12, 134, 135, 136, 0, 7, 10, 0, 6, 7, 15, 0, 6, 12, 13]
def cert7_596 : List (Raw64.Move × Ticket) := [
  (⟨6,640,49,0,0⟩,⟨1553,[7, 9, 13, 10, 6, 4, 5, 1, 8, 11, 0, 3, 2, 12],[10, 7, 12, 11, 5, 6, 4, 0, 8, 1, 3, 9, 13, 2]⟩),
  (⟨5,640,17,0,0⟩,⟨808,[13, 7, 8, 4, 3, 6, 9, 12, 1, 10, 11, 2, 0, 5],[12, 8, 11, 4, 3, 13, 5, 1, 2, 6, 9, 10, 7, 0]⟩),
  (⟨4,640,1,0,0⟩,⟨1593,[5, 9, 10, 12, 3, 11, 7, 13, 8, 0, 2, 1, 4, 6],[9, 11, 10, 4, 12, 0, 13, 6, 8, 1, 2, 5, 3, 7]⟩),
  (⟨0,640,0,0,0⟩,⟨685,[8, 1, 10, 6, 0, 7, 13, 3, 12, 11, 9, 4, 5, 2],[4, 1, 13, 7, 11, 12, 3, 5, 0, 10, 2, 9, 8, 6]⟩),
  (⟨7,1024,113,0,1⟩,⟨1062,[13, 9, 14, 10, 0, 6, 3, 11, 2, 12, 7, 1, 4, 5, 8],[4, 11, 8, 6, 12, 13, 5, 10, 14, 1, 3, 7, 9, 0, 2]⟩),
  (⟨6,512,49,0,1⟩,⟨1787,[4, 5, 7, 1, 8, 13, 0, 6, 3, 2, 10, 14, 11, 12, 9],[6, 3, 9, 8, 0, 1, 7, 2, 4, 14, 10, 12, 13, 5, 11]⟩),
  (⟨6,128,49,0,1⟩,⟨1350,[10, 3, 4, 5, 9, 12, 0, 7, 8, 14, 11, 13, 2, 1, 6],[6, 13, 12, 1, 2, 3, 14, 7, 8, 4, 0, 10, 5, 11, 9]⟩),
  (⟨5,512,17,0,1⟩,⟨912,[11, 7, 6, 10, 14, 12, 1, 13, 8, 9, 3, 0, 2, 5, 4],[11, 6, 12, 10, 14, 13, 2, 1, 8, 9, 3, 0, 5, 7, 4]⟩),
  (⟨5,128,17,0,1⟩,⟨79,[5, 2, 11, 6, 12, 13, 14, 9, 8, 7, 0, 3, 1, 10, 4],[10, 12, 1, 11, 14, 0, 3, 9, 8, 7, 13, 2, 4, 5, 6]⟩),
  (⟨4,512,1,0,1⟩,⟨888,[13, 6, 14, 0, 7, 11, 2, 9, 10, 5, 4, 3, 1, 12, 8],[3, 12, 6, 11, 10, 9, 1, 4, 14, 7, 8, 5, 13, 0, 2]⟩),
  (⟨4,128,1,0,1⟩,⟨139,[3, 4, 11, 7, 8, 5, 10, 14, 9, 13, 1, 2, 6, 12, 0],[14, 10, 11, 0, 1, 5, 12, 3, 4, 8, 6, 2, 13, 9, 7]⟩),
  (⟨0,512,0,0,1⟩,⟨215,[0, 2, 12, 10, 1, 13, 7, 14, 11, 4, 5, 3, 9, 6, 8],[0, 4, 1, 11, 9, 10, 13, 6, 14, 12, 3, 8, 2, 5, 7]⟩),
  (⟨0,128,0,0,1⟩,⟨80,[1, 11, 0, 7, 3, 2, 8, 14, 6, 13, 4, 5, 12, 10, 9],[2, 0, 5, 4, 10, 11, 8, 3, 6, 14, 13, 1, 12, 9, 7]⟩),
  (⟨14,1664,1777,1,0⟩,⟨491,[1, 8, 12, 10, 9, 4, 5, 7, 13, 2, 3, 11, 14, 0, 6],[13, 0, 9, 10, 5, 6, 14, 7, 1, 4, 3, 11, 2, 8, 12]⟩),
  (⟨14,1568,1777,1,0⟩,⟨1083,[14, 9, 0, 6, 3, 11, 7, 5, 8, 2, 13, 4, 12, 1, 10],[2, 13, 9, 4, 11, 7, 3, 6, 8, 1, 14, 5, 12, 10, 0]⟩),
  (⟨14,1184,1777,1,0⟩,⟨1682,[9, 4, 3, 11, 0, 6, 8, 14, 1, 5, 7, 13, 10, 2, 12],[4, 8, 13, 2, 1, 9, 5, 10, 6, 0, 12, 3, 14, 11, 7]⟩),
  (⟨14,672,1777,1,0⟩,⟨1618,[0, 6, 1, 14, 2, 9, 13, 3, 11, 12, 8, 4, 5, 7, 10],[0, 2, 4, 7, 11, 12, 1, 13, 10, 5, 14, 8, 9, 6, 3]⟩),
  (⟨14,224,1777,1,0⟩,⟨1345,[9, 2, 5, 4, 12, 14, 13, 10, 3, 8, 0, 11, 6, 7, 1],[10, 14, 1, 8, 3, 2, 12, 13, 9, 0, 7, 11, 4, 6, 5]⟩),
  (⟨14,1552,1777,1,0⟩,⟨1083,[14, 9, 0, 6, 3, 11, 7, 4, 8, 2, 13, 5, 12, 1, 10],[2, 13, 9, 4, 7, 11, 3, 6, 8, 1, 14, 5, 12, 10, 0]⟩),
  (⟨14,1168,1777,1,0⟩,⟨1682,[9, 5, 3, 11, 0, 6, 8, 14, 1, 4, 7, 13, 10, 2, 12],[4, 8, 13, 2, 9, 1, 5, 10, 6, 0, 12, 3, 14, 11, 7]⟩),
  (⟨14,656,1777,1,0⟩,⟨1618,[0, 6, 1, 14, 2, 9, 13, 3, 11, 12, 8, 5, 4, 7, 10],[0, 2, 4, 7, 12, 11, 1, 13, 10, 5, 14, 8, 9, 6, 3]⟩),
  (⟨14,208,1777,1,0⟩,⟨1345,[9, 2, 4, 5, 12, 14, 13, 10, 3, 8, 0, 11, 6, 7, 1],[10, 14, 1, 8, 2, 3, 12, 13, 9, 0, 7, 11, 4, 6, 5]⟩),
  (⟨14,193,1777,1,0⟩,⟨1765,[7, 0, 6, 1, 14, 13, 9, 3, 11, 10, 2, 12, 4, 5, 8],[1, 3, 10, 7, 12, 13, 2, 0, 14, 6, 9, 8, 11, 5, 4]⟩),
  (⟨14,161,1777,1,0⟩,⟨1345,[9, 2, 5, 4, 12, 14, 13, 10, 11, 8, 6, 3, 0, 7, 1],[12, 14, 1, 11, 3, 2, 10, 13, 9, 0, 7, 8, 4, 6, 5]⟩),
  (⟨14,97,1777,1,0⟩,⟨1626,[10, 7, 13, 1, 8, 14, 9, 4, 3, 11, 12, 0, 6, 5, 2],[11, 3, 14, 8, 7, 13, 12, 1, 4, 6, 0, 9, 10, 2, 5]⟩),
  (⟨14,145,1777,1,0⟩,⟨1345,[9, 2, 4, 5, 12, 14, 13, 10, 11, 8, 6, 3, 0, 7, 1],[12, 14, 1, 11, 2, 3, 10, 13, 9, 0, 7, 8, 4, 6, 5]⟩),
  (⟨14,81,1777,1,0⟩,⟨1626,[10, 7, 13, 1, 8, 14, 9, 5, 3, 11, 12, 0, 6, 4, 2],[11, 3, 14, 8, 13, 7, 12, 1, 4, 6, 0, 9, 10, 2, 5]⟩)]
def path7_596 : List (Audit64.Path (Codec64.parse key7_596).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_596 : Quick64.row (Codec64.parse key7_596).rows (cert7_596.map Prod.fst) path7_596 = true := by decide
theorem pass7_596 : test key7_596 keys8 cert7_596 = true := by decide +kernel
theorem row7_596 : ready key7_596 keys8 := bundle _ _ cert7_596 path7_596 audit7_596 pass7_596
def key7_376 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 5, 0, 5, 9, 1, 9, 1, 10, 0, 4, 0, 4, 13, 1, 13, 132, 133, 134, 1, 14, 132, 133, 134, 141, 0, 6, 7, 8]
def cert7_376 : List (Raw64.Move × Ticket) := [
  (⟨4,384,12,0,0⟩,⟨531,[9, 10, 0, 4, 11, 12, 7, 8, 1, 2, 3, 5, 6, 13],[2, 8, 9, 10, 3, 11, 12, 6, 7, 0, 1, 4, 5, 13]⟩),
  (⟨3,384,4,0,0⟩,⟨186,[13, 9, 10, 3, 2, 4, 5, 6, 11, 12, 0, 1, 7, 8],[10, 11, 4, 3, 5, 6, 7, 12, 13, 1, 2, 8, 9, 0]⟩),
  (⟨2,384,0,0,0⟩,⟨947,[1, 3, 4, 5, 6, 2, 13, 0, 11, 12, 9, 10, 7, 8],[7, 0, 5, 1, 2, 3, 4, 12, 13, 10, 11, 8, 9, 6]⟩),
  (⟨4,256,12,0,1⟩,⟨678,[6, 5, 8, 11, 12, 7, 4, 14, 0, 2, 3, 9, 10, 13, 1],[8, 14, 9, 10, 6, 1, 0, 5, 2, 11, 12, 3, 4, 13, 7]⟩),
  (⟨4,128,12,0,1⟩,⟨678,[5, 6, 7, 11, 12, 8, 4, 14, 0, 2, 3, 9, 10, 13, 1],[8, 14, 9, 10, 6, 0, 1, 2, 5, 11, 12, 3, 4, 13, 7]⟩),
  (⟨3,256,4,0,1⟩,⟨229,[6, 9, 10, 2, 8, 13, 14, 7, 11, 12, 1, 3, 4, 5, 0],[14, 10, 3, 11, 12, 13, 0, 7, 4, 1, 2, 8, 9, 5, 6]⟩),
  (⟨3,128,4,0,1⟩,⟨229,[5, 9, 10, 2, 7, 13, 14, 8, 11, 12, 1, 3, 4, 6, 0],[14, 10, 3, 11, 12, 0, 13, 4, 7, 1, 2, 8, 9, 5, 6]⟩),
  (⟨2,256,0,0,1⟩,⟨1661,[11, 12, 5, 9, 10, 8, 3, 4, 7, 1, 0, 14, 6, 13, 2],[10, 9, 14, 6, 7, 2, 12, 8, 5, 3, 4, 0, 1, 13, 11]⟩),
  (⟨2,128,0,0,1⟩,⟨1661,[11, 12, 6, 9, 10, 7, 3, 4, 8, 1, 0, 14, 5, 13, 2],[10, 9, 14, 6, 7, 12, 2, 5, 8, 3, 4, 0, 1, 13, 11]⟩),
  (⟨14,6160,6556,1,0⟩,⟨1620,[7, 8, 0, 13, 14, 11, 12, 2, 3, 4, 1, 5, 6, 9, 10],[2, 10, 7, 8, 9, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,400,6556,1,0⟩,⟨1620,[11, 12, 1, 13, 14, 7, 8, 2, 3, 4, 0, 9, 10, 5, 6],[10, 2, 7, 8, 9, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩),
  (⟨14,6152,6556,1,0⟩,⟨1620,[7, 8, 0, 13, 14, 11, 12, 2, 4, 3, 1, 5, 6, 9, 10],[2, 10, 7, 9, 8, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,392,6556,1,0⟩,⟨1620,[11, 12, 1, 13, 14, 7, 8, 2, 4, 3, 0, 9, 10, 5, 6],[10, 2, 7, 9, 8, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩),
  (⟨14,6148,6556,1,0⟩,⟨1620,[7, 8, 0, 13, 14, 11, 12, 3, 4, 2, 1, 5, 6, 9, 10],[2, 10, 9, 7, 8, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,388,6556,1,0⟩,⟨1620,[11, 12, 1, 13, 14, 7, 8, 3, 4, 2, 0, 9, 10, 5, 6],[10, 2, 9, 7, 8, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩)]
def path7_376 : List (Audit64.Path (Codec64.parse key7_376).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_376 : Quick64.row (Codec64.parse key7_376).rows (cert7_376.map Prod.fst) path7_376 = true := by decide
theorem pass7_376 : test key7_376 keys8 cert7_376 = true := by decide +kernel
theorem row7_376 : ready key7_376 keys8 := bundle _ _ cert7_376 path7_376 audit7_376 pass7_376
def key7_435 : Key := [0, 1, 0, 4, 0, 0, 7, 0, 5, 8, 1, 1, 4, 136, 1, 4, 136, 137, 0, 6, 9, 10, 1, 7, 0, 6, 7, 8]
def cert7_435 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,2,0,1⟩,⟨1674,[7, 8, 11, 3, 9, 5, 10, 2, 4, 6, 0, 12, 1],[10, 12, 7, 3, 8, 5, 9, 0, 1, 4, 6, 2, 11]⟩),
  (⟨7,0,1474,0,2⟩,⟨357,[9, 0, 6, 5, 4, 8, 3, 12, 13, 11, 7, 2, 10, 1],[1, 13, 11, 6, 4, 3, 2, 10, 5, 0, 12, 9, 7, 8]⟩),
  (⟨6,0,1474,0,2⟩,⟨1564,[10, 12, 13, 4, 0, 5, 1, 7, 8, 6, 11, 2, 3, 9],[4, 6, 11, 12, 3, 5, 9, 7, 8, 13, 0, 10, 1, 2]⟩),
  (⟨1,0,1474,0,2⟩,⟨1728,[7, 8, 0, 1, 5, 4, 6, 3, 11, 10, 12, 13, 2, 9],[2, 3, 12, 7, 5, 4, 6, 0, 1, 13, 9, 8, 10, 11]⟩),
  (⟨12,320,1474,1,1⟩,⟨1882,[6, 1, 8, 10, 7, 0, 9, 12, 11, 4, 5, 2, 3, 13],[5, 1, 11, 12, 9, 10, 0, 4, 2, 6, 3, 8, 7, 13]⟩),
  (⟨12,192,1474,1,1⟩,⟨1882,[6, 1, 7, 10, 8, 0, 9, 12, 11, 4, 5, 2, 3, 13],[5, 1, 11, 12, 9, 10, 0, 2, 4, 6, 3, 8, 7, 13]⟩),
  (⟨10,0,1474,0,2⟩,⟨571,[10, 3, 11, 1, 12, 13, 4, 9, 2, 7, 8, 0, 6, 5],[11, 3, 8, 1, 6, 13, 12, 9, 10, 7, 0, 2, 4, 5]⟩),
  (⟨8,0,1474,0,2⟩,⟨357,[9, 0, 6, 5, 4, 7, 3, 12, 13, 11, 8, 2, 10, 1],[1, 13, 11, 6, 4, 3, 2, 5, 10, 0, 12, 9, 7, 8]⟩),
  (⟨12,1024,1474,1,2⟩,⟨516,[4, 5, 11, 10, 6, 7, 8, 9, 0, 1, 3, 12, 2, 13, 14],[8, 9, 12, 10, 0, 1, 4, 5, 6, 7, 3, 2, 11, 13, 14]⟩),
  (⟨12,256,1474,1,2⟩,⟨705,[12, 6, 5, 0, 9, 2, 13, 14, 8, 4, 1, 10, 11, 7, 3],[3, 10, 5, 14, 9, 2, 1, 13, 8, 4, 11, 12, 0, 6, 7]⟩),
  (⟨12,128,1474,1,2⟩,⟨705,[12, 6, 5, 0, 9, 2, 13, 14, 7, 4, 1, 10, 11, 8, 3],[3, 10, 5, 14, 9, 2, 1, 8, 13, 4, 11, 12, 0, 6, 7]⟩),
  (⟨12,64,1474,1,2⟩,⟨1678,[7, 8, 2, 11, 0, 4, 3, 12, 1, 13, 14, 9, 10, 6, 5],[4, 8, 2, 6, 5, 14, 13, 0, 1, 11, 12, 3, 7, 9, 10]⟩),
  (⟨12,2,1474,1,2⟩,⟨624,[3, 11, 1, 13, 14, 6, 7, 8, 2, 10, 5, 0, 4, 12, 9],[11, 2, 8, 0, 12, 10, 5, 6, 7, 14, 9, 1, 13, 3, 4]⟩)]
def path7_435 : List (Audit64.Path (Codec64.parse key7_435).rows) := [⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_435 : Quick64.row (Codec64.parse key7_435).rows (cert7_435.map Prod.fst) path7_435 = true := by decide
theorem pass7_435 : test key7_435 keys8 cert7_435 = true := by decide +kernel
theorem row7_435 : ready key7_435 keys8 := bundle _ _ cert7_435 path7_435 audit7_435 pass7_435
def key7_7 : Key := [0, 0, 0, 1, 0, 4, 6, 0, 4, 5, 8, 0, 1, 10, 133, 1, 10, 133, 137, 0, 4, 7, 10, 1, 6, 1, 5, 1, 5, 6]
def cert7_7 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨1318,[3, 12, 11, 6, 1, 0, 7, 8, 9, 10, 2, 5, 4],[5, 4, 10, 0, 12, 11, 3, 6, 7, 8, 9, 2, 1]⟩),
  (⟨12,1024,0,0,0⟩,⟨1318,[3, 12, 10, 6, 2, 0, 7, 8, 9, 11, 1, 4, 5],[5, 10, 4, 0, 11, 12, 3, 6, 7, 8, 2, 9, 1]⟩),
  (⟨12,8,0,0,0⟩,⟨565,[9, 0, 4, 5, 12, 6, 7, 8, 1, 2, 3, 10, 11],[1, 8, 9, 10, 2, 3, 5, 6, 7, 0, 11, 12, 4]⟩),
  (⟨12,0,0,0,1⟩,⟨1559,[3, 13, 12, 7, 8, 6, 10, 11, 1, 2, 9, 4, 5, 0],[13, 8, 9, 0, 11, 12, 5, 3, 4, 10, 6, 7, 2, 1]⟩)]
def path7_7 : List (Audit64.Path (Codec64.parse key7_7).rows) := [⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_7 : Quick64.row (Codec64.parse key7_7).rows (cert7_7.map Prod.fst) path7_7 = true := by decide
theorem pass7_7 : test key7_7 keys8 cert7_7 = true := by decide +kernel
theorem row7_7 : ready key7_7 keys8 := bundle _ _ cert7_7 path7_7 audit7_7 pass7_7
def key7_531 : Key := [0, 1, 1, 131, 1, 1, 0, 4, 5, 6, 0, 0, 4, 7, 1, 1, 10, 0, 7, 12, 0, 4, 10, 14, 0, 8, 10, 11]
def cert7_531 : List (Raw64.Move × Ticket) := [
  (⟨3,256,0,0,0⟩,⟨504,[0, 7, 11, 3, 10, 5, 4, 9, 1, 2, 6, 12, 8],[0, 8, 9, 3, 6, 5, 10, 1, 12, 7, 4, 2, 11]⟩),
  (⟨3,0,0,0,1⟩,⟨877,[0, 4, 8, 9, 13, 7, 11, 5, 1, 2, 3, 6, 10, 12],[0, 8, 9, 10, 1, 7, 11, 5, 2, 3, 12, 6, 13, 4]⟩)]
def path7_531 : List (Audit64.Path (Codec64.parse key7_531).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_531 : Quick64.row (Codec64.parse key7_531).rows (cert7_531.map Prod.fst) path7_531 = true := by decide
theorem pass7_531 : test key7_531 keys8 cert7_531 = true := by decide +kernel
theorem row7_531 : ready key7_531 keys8 := bundle _ _ cert7_531 path7_531 audit7_531 pass7_531
def key7_207 : Key := [0, 0, 1, 4, 0, 5, 1, 0, 7, 8, 1, 1, 134, 1, 5, 134, 0, 7, 11, 0, 4, 9, 10, 0, 4, 5, 11, 1, 13]
def cert7_207 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1112,[12, 7, 10, 0, 4, 1, 5, 11, 9, 3, 13, 2, 8, 6],[3, 5, 11, 9, 4, 6, 13, 1, 12, 8, 2, 7, 0, 10]⟩)]
def path7_207 : List (Audit64.Path (Codec64.parse key7_207).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_207 : Quick64.row (Codec64.parse key7_207).rows (cert7_207.map Prod.fst) path7_207 = true := by decide
theorem pass7_207 : test key7_207 keys8 cert7_207 = true := by decide +kernel
theorem row7_207 : ready key7_207 keys8 := bundle _ _ cert7_207 path7_207 audit7_207 pass7_207
def key7_127 : Key := [0, 0, 1, 0, 5, 0, 6, 7, 0, 4, 6, 8, 0, 4, 0, 4, 7, 10, 1, 10, 1, 5, 1, 5, 139]
def cert7_127 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨555,[0, 5, 2, 6, 4, 7, 8, 11, 3, 9, 10, 1],[0, 11, 2, 8, 4, 1, 3, 5, 6, 9, 10, 7]⟩)]
def path7_127 : List (Audit64.Path (Codec64.parse key7_127).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_127 : Quick64.row (Codec64.parse key7_127).rows (cert7_127.map Prod.fst) path7_127 = true := by decide
theorem pass7_127 : test key7_127 keys8 cert7_127 = true := by decide +kernel
theorem row7_127 : ready key7_127 keys8 := bundle _ _ cert7_127 path7_127 audit7_127 pass7_127
def key7_726 : Key := [1, 0, 1, 5, 1, 5, 132, 1, 1, 1, 132, 133, 0, 4, 0, 11, 0, 5, 12, 0, 8, 9, 0, 10, 12, 13, 0, 10, 11, 14]
def cert7_726 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨295,[12, 9, 0, 13, 4, 5, 8, 11, 6, 7, 10, 1, 2, 3],[2, 11, 12, 13, 4, 5, 8, 9, 6, 1, 10, 7, 0, 3]⟩)]
def path7_726 : List (Audit64.Path (Codec64.parse key7_726).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_726 : Quick64.row (Codec64.parse key7_726).rows (cert7_726.map Prod.fst) path7_726 = true := by decide
theorem pass7_726 : test key7_726 keys8 cert7_726 = true := by decide +kernel
theorem row7_726 : ready key7_726 keys8 := bundle _ _ cert7_726 path7_726 audit7_726 pass7_726
def key7_406 : Key := [0, 1, 0, 0, 5, 1, 4, 1, 0, 4, 7, 0, 6, 0, 4, 9, 11, 1, 6, 10, 135, 0, 6, 7, 11]
def cert7_406 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1051,[0, 4, 6, 5, 3, 9, 7, 1, 11, 2, 10, 8],[0, 7, 9, 4, 1, 3, 2, 6, 11, 5, 10, 8]⟩)]
def path7_406 : List (Audit64.Path (Codec64.parse key7_406).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_406 : Quick64.row (Codec64.parse key7_406).rows (cert7_406.map Prod.fst) path7_406 = true := by decide
theorem pass7_406 : test key7_406 keys8 cert7_406 = true := by decide +kernel
theorem row7_406 : ready key7_406 keys8 := bundle _ _ cert7_406 path7_406 audit7_406 pass7_406
def key7_931 : Key := [1, 1, 130, 1, 1, 130, 131, 0, 1, 8, 130, 131, 133, 0, 8, 0, 0, 4, 5, 1, 10, 130, 131, 133, 0, 6, 9, 11, 0, 7, 11, 12, 0, 8, 10, 11]
def cert7_931 : List (Raw64.Move × Ticket) := [
  (⟨5,4,0,0,0⟩,⟨1373,[9, 6, 8, 3, 4, 7, 12, 2, 0, 1, 5, 10, 11],[8, 9, 7, 3, 4, 10, 1, 5, 2, 0, 11, 12, 6]⟩),
  (⟨5,0,0,0,1⟩,⟨1268,[13, 4, 2, 11, 9, 10, 7, 8, 5, 3, 0, 1, 12, 6],[10, 11, 2, 9, 1, 8, 13, 6, 7, 4, 5, 3, 12, 0]⟩)]
def path7_931 : List (Audit64.Path (Codec64.parse key7_931).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_931 : Quick64.row (Codec64.parse key7_931).rows (cert7_931.map Prod.fst) path7_931 = true := by decide
theorem pass7_931 : test key7_931 keys8 cert7_931 = true := by decide +kernel
theorem row7_931 : ready key7_931 keys8 := bundle _ _ cert7_931 path7_931 audit7_931 pass7_931
def key7_660 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 11, 0, 6, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 15, 0, 13, 14, 16]
def cert7_660 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 7, 10, 6, 5, 3, 11, 4, 8, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 3, 1, 8, 0, 2, 6, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 10, 1, 11, 12, 7, 2, 9, 3, 14, 0, 13, 4, 6, 5],[10, 2, 6, 8, 12, 14, 13, 5, 0, 7, 1, 3, 4, 11, 9]⟩)]
def path7_660 : List (Audit64.Path (Codec64.parse key7_660).rows) := []
theorem audit7_660 : Quick64.row (Codec64.parse key7_660).rows (cert7_660.map Prod.fst) path7_660 = true := by decide
theorem pass7_660 : test key7_660 keys8 cert7_660 = true := by decide +kernel
theorem row7_660 : ready key7_660 keys8 := bundle _ _ cert7_660 path7_660 audit7_660 pass7_660
def key7_936 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 0, 8, 0, 7, 8, 0, 5, 6, 8, 0, 4, 7, 9, 1, 9, 131, 132, 0, 7, 10, 13]
def cert7_936 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨76,[6, 8, 9, 11, 3, 4, 5, 10, 1, 2, 0, 7],[10, 8, 9, 4, 5, 6, 0, 11, 1, 2, 7, 3]⟩)]
def path7_936 : List (Audit64.Path (Codec64.parse key7_936).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_936 : Quick64.row (Codec64.parse key7_936).rows (cert7_936.map Prod.fst) path7_936 = true := by decide
theorem pass7_936 : test key7_936 keys8 cert7_936 = true := by decide +kernel
theorem row7_936 : ready key7_936 keys8 := bundle _ _ cert7_936 path7_936 audit7_936 pass7_936
end Joined64
