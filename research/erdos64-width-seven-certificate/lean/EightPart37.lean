import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_73 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 7, 1, 5, 1, 5, 135, 1, 1, 8, 1, 7, 1, 1, 6, 135, 136, 137, 140, 0, 4, 11, 0, 6, 14, 16]
def cert7_73 : List (Raw64.Move × Ticket) := [
  (⟨7,768,96,0,0⟩,⟨147,[13, 0, 12, 1, 10, 11, 7, 8, 9, 2, 3, 4, 5, 6],[1, 3, 9, 10, 11, 12, 13, 6, 7, 8, 4, 5, 2, 0]⟩),
  (⟨6,1152,32,0,0⟩,⟨1509,[8, 9, 13, 12, 10, 5, 3, 4, 1, 7, 11, 2, 0, 6],[12, 8, 11, 6, 7, 5, 13, 9, 0, 1, 4, 10, 3, 2]⟩),
  (⟨5,1152,0,0,0⟩,⟨874,[5, 8, 9, 11, 2, 13, 7, 0, 10, 12, 6, 1, 3, 4],[7, 11, 4, 12, 13, 0, 10, 6, 1, 2, 8, 3, 9, 5]⟩),
  (⟨7,256,96,0,1⟩,⟨4,[12, 1, 4, 7, 0, 14, 2, 13, 8, 5, 6, 11, 10, 3, 9],[4, 1, 6, 13, 2, 9, 10, 3, 8, 14, 12, 11, 0, 7, 5]⟩),
  (⟨7,512,96,0,1⟩,⟨4,[12, 1, 3, 7, 0, 14, 2, 13, 9, 5, 6, 11, 10, 4, 8],[4, 1, 6, 2, 13, 9, 10, 3, 14, 8, 12, 11, 0, 7, 5]⟩),
  (⟨6,1024,32,0,1⟩,⟨225,[12, 6, 1, 11, 8, 9, 5, 13, 0, 2, 10, 3, 4, 14, 7],[8, 2, 9, 11, 12, 6, 1, 14, 4, 5, 10, 3, 0, 7, 13]⟩),
  (⟨6,128,32,0,1⟩,⟨201,[1, 0, 3, 4, 12, 6, 2, 7, 8, 9, 14, 11, 13, 5, 10],[1, 0, 6, 2, 3, 13, 5, 7, 8, 9, 14, 11, 4, 12, 10]⟩),
  (⟨5,1024,0,0,1⟩,⟨848,[1, 8, 9, 13, 11, 0, 2, 6, 5, 10, 14, 12, 7, 3, 4],[5, 0, 6, 13, 14, 8, 7, 12, 1, 2, 9, 4, 11, 3, 10]⟩),
  (⟨5,128,0,0,1⟩,⟨596,[3, 4, 14, 0, 6, 1, 2, 10, 7, 5, 11, 12, 8, 9, 13],[3, 5, 6, 0, 1, 9, 4, 8, 12, 13, 7, 10, 11, 14, 2]⟩),
  (⟨14,3200,4064,1,0⟩,⟨492,[1, 2, 0, 11, 10, 5, 6, 7, 13, 12, 3, 4, 14, 8, 9],[2, 0, 1, 10, 11, 5, 6, 7, 13, 14, 4, 3, 9, 8, 12]⟩),
  (⟨14,896,4064,1,0⟩,⟨1766,[7, 8, 9, 1, 14, 13, 10, 3, 4, 11, 12, 0, 5, 6, 2],[11, 3, 14, 7, 8, 12, 13, 0, 1, 2, 6, 9, 10, 5, 4]⟩),
  (⟨14,3136,4064,1,0⟩,⟨1084,[14, 10, 8, 9, 3, 4, 7, 6, 2, 12, 13, 5, 0, 1, 11],[12, 13, 8, 4, 5, 11, 7, 6, 2, 3, 1, 14, 9, 10, 0]⟩),
  (⟨14,832,4064,1,0⟩,⟨1627,[11, 7, 13, 1, 2, 14, 10, 5, 3, 4, 0, 8, 9, 6, 12],[10, 3, 4, 8, 9, 7, 13, 1, 11, 12, 6, 0, 14, 2, 5]⟩),
  (⟨14,2240,4064,1,0⟩,⟨1684,[10, 5, 3, 4, 8, 9, 2, 14, 1, 6, 7, 13, 11, 12, 0],[14, 8, 6, 2, 3, 1, 9, 10, 4, 5, 0, 12, 13, 11, 7]⟩),
  (⟨14,1216,4064,1,0⟩,⟨1619,[8, 9, 1, 14, 12, 10, 13, 3, 4, 0, 2, 5, 6, 7, 11],[9, 2, 10, 7, 8, 11, 12, 13, 0, 1, 5, 14, 4, 6, 3]⟩),
  (⟨14,704,4064,1,0⟩,⟨1345,[10, 12, 6, 5, 0, 14, 13, 11, 4, 2, 8, 3, 9, 7, 1],[4, 14, 9, 11, 8, 3, 2, 13, 10, 12, 0, 7, 1, 6, 5]⟩),
  (⟨14,448,4064,1,0⟩,⟨1345,[10, 12, 6, 5, 0, 14, 13, 11, 3, 2, 9, 4, 8, 7, 1],[4, 14, 9, 8, 11, 3, 2, 13, 12, 10, 0, 7, 1, 6, 5]⟩),
  (⟨14,3104,4064,1,0⟩,⟨1084,[14, 10, 8, 9, 3, 4, 7, 5, 2, 12, 13, 6, 0, 1, 11],[12, 13, 8, 4, 5, 7, 11, 6, 2, 3, 1, 14, 9, 10, 0]⟩),
  (⟨14,800,4064,1,0⟩,⟨1627,[11, 7, 13, 1, 2, 14, 10, 6, 3, 4, 0, 8, 9, 5, 12],[10, 3, 4, 8, 9, 13, 7, 1, 11, 12, 6, 0, 14, 2, 5]⟩),
  (⟨14,2208,4064,1,0⟩,⟨1684,[10, 6, 3, 4, 8, 9, 2, 14, 1, 5, 7, 13, 11, 12, 0],[14, 8, 6, 2, 3, 9, 1, 10, 4, 5, 0, 12, 13, 11, 7]⟩),
  (⟨14,1184,4064,1,0⟩,⟨1619,[8, 9, 1, 14, 12, 10, 13, 3, 4, 0, 2, 6, 5, 7, 11],[9, 2, 10, 7, 8, 12, 11, 13, 0, 1, 5, 14, 4, 6, 3]⟩),
  (⟨14,672,4064,1,0⟩,⟨1345,[10, 12, 5, 6, 0, 14, 13, 11, 4, 2, 8, 3, 9, 7, 1],[4, 14, 9, 11, 8, 2, 3, 13, 10, 12, 0, 7, 1, 6, 5]⟩),
  (⟨14,416,4064,1,0⟩,⟨1345,[10, 12, 5, 6, 0, 14, 13, 11, 3, 2, 9, 4, 8, 7, 1],[4, 14, 9, 8, 11, 2, 3, 13, 12, 10, 0, 7, 1, 6, 5]⟩),
  (⟨9,1024,480,0,1⟩,⟨364,[1, 0, 5, 6, 10, 3, 14, 13, 12, 4, 7, 11, 8, 2, 9],[1, 0, 13, 5, 9, 2, 3, 10, 12, 14, 4, 11, 8, 7, 6]⟩),
  (⟨8,1024,224,0,1⟩,⟨62,[0, 8, 2, 7, 10, 4, 3, 11, 12, 5, 6, 13, 14, 9, 1],[0, 14, 2, 6, 5, 9, 10, 3, 1, 13, 4, 7, 8, 11, 12]⟩)]
def path7_73 : List (Audit64.Path (Codec64.parse key7_73).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_73 : Quick64.row (Codec64.parse key7_73).rows (cert7_73.map Prod.fst) path7_73 = true := by decide
theorem pass7_73 : test key7_73 keys8 cert7_73 = true := by decide +kernel
theorem row7_73 : ready key7_73 keys8 := bundle _ _ cert7_73 path7_73 audit7_73 pass7_73
def key7_377 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 5, 0, 5, 9, 1, 9, 1, 10, 0, 4, 0, 4, 13, 1, 14, 132, 133, 134, 1, 13, 132, 133, 134, 141, 0, 6, 7, 8]
def cert7_377 : List (Raw64.Move × Ticket) := [
  (⟨4,384,12,0,0⟩,⟨532,[9, 10, 0, 4, 11, 12, 7, 8, 1, 2, 3, 5, 6, 13],[2, 8, 9, 10, 3, 11, 12, 6, 7, 0, 1, 4, 5, 13]⟩),
  (⟨3,384,4,0,0⟩,⟨187,[13, 9, 10, 3, 2, 4, 5, 6, 11, 12, 0, 1, 7, 8],[10, 11, 4, 3, 5, 6, 7, 12, 13, 1, 2, 8, 9, 0]⟩),
  (⟨2,384,0,0,0⟩,⟨948,[1, 3, 4, 5, 6, 2, 13, 0, 11, 12, 9, 10, 7, 8],[7, 0, 5, 1, 2, 3, 4, 12, 13, 10, 11, 8, 9, 6]⟩),
  (⟨4,256,12,0,1⟩,⟨679,[6, 5, 8, 11, 12, 7, 4, 14, 0, 2, 3, 9, 10, 13, 1],[8, 14, 9, 10, 6, 1, 0, 5, 2, 11, 12, 3, 4, 13, 7]⟩),
  (⟨4,128,12,0,1⟩,⟨679,[5, 6, 7, 11, 12, 8, 4, 14, 0, 2, 3, 9, 10, 13, 1],[8, 14, 9, 10, 6, 0, 1, 2, 5, 11, 12, 3, 4, 13, 7]⟩),
  (⟨3,256,4,0,1⟩,⟨230,[6, 9, 10, 2, 8, 13, 14, 7, 11, 12, 1, 3, 4, 5, 0],[14, 10, 3, 11, 12, 13, 0, 7, 4, 1, 2, 8, 9, 5, 6]⟩),
  (⟨3,128,4,0,1⟩,⟨230,[5, 9, 10, 2, 7, 13, 14, 8, 11, 12, 1, 3, 4, 6, 0],[14, 10, 3, 11, 12, 0, 13, 4, 7, 1, 2, 8, 9, 5, 6]⟩),
  (⟨2,256,0,0,1⟩,⟨1669,[11, 12, 5, 9, 10, 8, 3, 4, 7, 1, 0, 14, 6, 13, 2],[10, 9, 14, 6, 7, 2, 12, 8, 5, 3, 4, 0, 1, 13, 11]⟩),
  (⟨2,128,0,0,1⟩,⟨1669,[11, 12, 6, 9, 10, 7, 3, 4, 8, 1, 0, 14, 5, 13, 2],[10, 9, 14, 6, 7, 12, 2, 5, 8, 3, 4, 0, 1, 13, 11]⟩),
  (⟨14,6160,6556,1,0⟩,⟨1621,[7, 8, 0, 13, 14, 11, 12, 2, 3, 4, 1, 5, 6, 9, 10],[2, 10, 7, 8, 9, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,400,6556,1,0⟩,⟨1622,[11, 12, 1, 13, 14, 7, 8, 2, 3, 4, 0, 9, 10, 5, 6],[10, 2, 7, 8, 9, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩),
  (⟨14,6152,6556,1,0⟩,⟨1621,[7, 8, 0, 13, 14, 11, 12, 2, 4, 3, 1, 5, 6, 9, 10],[2, 10, 7, 9, 8, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,392,6556,1,0⟩,⟨1622,[11, 12, 1, 13, 14, 7, 8, 2, 4, 3, 0, 9, 10, 5, 6],[10, 2, 7, 9, 8, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩),
  (⟨14,6148,6556,1,0⟩,⟨1621,[7, 8, 0, 13, 14, 11, 12, 3, 4, 2, 1, 5, 6, 9, 10],[2, 10, 9, 7, 8, 11, 12, 0, 1, 13, 14, 5, 6, 3, 4]⟩),
  (⟨14,388,6556,1,0⟩,⟨1622,[11, 12, 1, 13, 14, 7, 8, 3, 4, 2, 0, 9, 10, 5, 6],[10, 2, 9, 7, 8, 13, 14, 5, 6, 11, 12, 0, 1, 3, 4]⟩)]
def path7_377 : List (Audit64.Path (Codec64.parse key7_377).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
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
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_377 : Quick64.row (Codec64.parse key7_377).rows (cert7_377.map Prod.fst) path7_377 = true := by decide
theorem pass7_377 : test key7_377 keys8 cert7_377 = true := by decide +kernel
theorem row7_377 : ready key7_377 keys8 := bundle _ _ cert7_377 path7_377 audit7_377 pass7_377
def key7_725 : Key := [1, 0, 1, 5, 1, 5, 0, 0, 8, 0, 8, 9, 0, 4, 1, 9, 132, 133, 1, 8, 132, 133, 138, 0, 5, 11, 0, 10, 11, 14]
def cert7_725 : List (Raw64.Move × Ticket) := [
  (⟨2,8,1,0,1⟩,⟨944,[10, 8, 9, 1, 11, 4, 5, 0, 2, 7, 12, 3, 6],[7, 3, 8, 11, 5, 6, 12, 9, 1, 2, 0, 4, 10]⟩),
  (⟨0,4,0,0,1⟩,⟨594,[11, 7, 2, 6, 1, 10, 3, 12, 8, 9, 4, 5, 0],[12, 4, 2, 6, 10, 11, 3, 1, 8, 9, 5, 0, 7]⟩),
  (⟨0,8,0,0,1⟩,⟨594,[11, 7, 3, 6, 1, 10, 2, 12, 8, 9, 4, 5, 0],[12, 4, 6, 2, 10, 11, 3, 1, 8, 9, 5, 0, 7]⟩),
  (⟨3,0,781,0,2⟩,⟨863,[1, 12, 13, 3, 2, 8, 9, 11, 4, 5, 0, 7, 10, 6],[10, 0, 4, 3, 8, 9, 13, 11, 5, 6, 12, 7, 1, 2]⟩),
  (⟨2,0,781,0,2⟩,⟨863,[1, 12, 13, 2, 3, 8, 9, 11, 4, 5, 0, 7, 10, 6],[10, 0, 3, 4, 8, 9, 13, 11, 5, 6, 12, 7, 1, 2]⟩),
  (⟨0,0,781,0,2⟩,⟨926,[7, 8, 9, 1, 11, 12, 13, 2, 3, 10, 0, 4, 5, 6],[10, 3, 7, 8, 11, 12, 13, 0, 1, 2, 9, 4, 5, 6]⟩),
  (⟨12,768,781,1,1⟩,⟨1067,[12, 8, 9, 10, 4, 5, 1, 6, 2, 3, 11, 7, 0, 13],[12, 6, 8, 9, 4, 5, 7, 11, 1, 2, 3, 10, 0, 13]⟩),
  (⟨12,9,781,1,1⟩,⟨1762,[8, 9, 2, 6, 7, 13, 11, 4, 5, 10, 3, 0, 1, 12],[11, 12, 2, 10, 7, 8, 3, 4, 0, 1, 9, 6, 13, 5]⟩),
  (⟨12,5,781,1,1⟩,⟨1762,[8, 9, 3, 6, 7, 13, 11, 4, 5, 10, 2, 0, 1, 12],[11, 12, 10, 2, 7, 8, 3, 4, 0, 1, 9, 6, 13, 5]⟩),
  (⟨9,0,781,0,2⟩,⟨245,[10, 9, 0, 6, 1, 7, 4, 2, 3, 5, 8, 11, 12, 13],[2, 4, 7, 8, 6, 9, 3, 5, 10, 1, 0, 11, 12, 13]⟩),
  (⟨8,0,781,0,2⟩,⟨245,[10, 8, 0, 6, 1, 7, 5, 2, 3, 4, 9, 11, 12, 13],[2, 4, 7, 8, 9, 6, 3, 5, 1, 10, 0, 11, 12, 13]⟩),
  (⟨12,512,781,1,2⟩,⟨2,[5, 11, 1, 12, 8, 0, 6, 9, 4, 2, 3, 13, 14, 10, 7],[5, 2, 9, 10, 8, 0, 6, 14, 4, 7, 13, 1, 3, 11, 12]⟩),
  (⟨12,256,781,1,2⟩,⟨2,[4, 11, 1, 12, 9, 0, 6, 8, 5, 2, 3, 13, 14, 10, 7],[5, 2, 9, 10, 0, 8, 6, 14, 7, 4, 13, 1, 3, 11, 12]⟩),
  (⟨12,8,781,1,2⟩,⟨916,[7, 3, 0, 11, 8, 9, 13, 14, 6, 2, 4, 5, 1, 12, 10],[2, 12, 9, 1, 10, 11, 8, 0, 4, 5, 14, 3, 13, 6, 7]⟩),
  (⟨12,4,781,1,2⟩,⟨916,[7, 2, 0, 11, 8, 9, 13, 14, 6, 3, 4, 5, 1, 12, 10],[2, 12, 1, 9, 10, 11, 8, 0, 4, 5, 14, 3, 13, 6, 7]⟩),
  (⟨12,1,781,1,2⟩,⟨796,[11, 0, 10, 1, 13, 14, 8, 9, 6, 7, 4, 5, 12, 2, 3],[1, 3, 13, 14, 10, 11, 8, 9, 6, 7, 2, 0, 12, 4, 5]⟩)]
def path7_725 : List (Audit64.Path (Codec64.parse key7_725).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_725 : Quick64.row (Codec64.parse key7_725).rows (cert7_725.map Prod.fst) path7_725 = true := by decide
theorem pass7_725 : test key7_725 keys8 cert7_725 = true := by decide +kernel
theorem row7_725 : ready key7_725 keys8 := bundle _ _ cert7_725 path7_725 audit7_725 pass7_725
def key7_34 : Key := [0, 0, 0, 1, 4, 1, 5, 1, 6, 0, 6, 0, 5, 10, 0, 4, 10, 11, 0, 4, 5, 6]
def cert7_34 : List (Raw64.Move × Ticket) := [
  (⟨5,0,56,0,2⟩,⟨1544,[10, 11, 5, 6, 7, 8, 9, 2, 3, 4, 0, 1],[10, 11, 7, 8, 9, 2, 3, 4, 5, 6, 0, 1]⟩),
  (⟨4,0,56,0,2⟩,⟨1544,[10, 11, 4, 7, 6, 8, 9, 1, 3, 5, 0, 2],[10, 7, 11, 8, 2, 9, 4, 3, 5, 6, 0, 1]⟩),
  (⟨3,0,56,0,2⟩,⟨1544,[10, 11, 3, 8, 6, 7, 9, 0, 4, 5, 1, 2],[7, 10, 11, 2, 8, 9, 4, 5, 3, 6, 0, 1]⟩),
  (⟨10,32,56,1,2⟩,⟨1045,[2, 5, 9, 7, 8, 6, 0, 1, 3, 4, 11, 12, 10],[6, 7, 0, 8, 9, 1, 5, 3, 4, 2, 12, 10, 11]⟩),
  (⟨10,16,56,1,2⟩,⟨1045,[1, 4, 9, 6, 8, 7, 0, 2, 3, 5, 11, 12, 10],[6, 0, 7, 8, 1, 9, 3, 5, 4, 2, 12, 10, 11]⟩),
  (⟨10,8,56,1,2⟩,⟨1045,[0, 3, 9, 6, 7, 8, 1, 2, 4, 5, 11, 12, 10],[0, 6, 7, 1, 8, 9, 3, 4, 5, 2, 12, 10, 11]⟩),
  (⟨10,0,56,1,3⟩,⟨547,[6, 7, 8, 3, 4, 5, 0, 1, 2, 11, 12, 13, 9, 10],[6, 7, 8, 3, 4, 5, 0, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path7_34 : List (Audit64.Path (Codec64.parse key7_34).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_34 : Quick64.row (Codec64.parse key7_34).rows (cert7_34.map Prod.fst) path7_34 = true := by decide
theorem pass7_34 : test key7_34 keys8 cert7_34 = true := by decide +kernel
theorem row7_34 : ready key7_34 keys8 := bundle _ _ cert7_34 path7_34 audit7_34 pass7_34
def key7_102 : Key := [0, 0, 0, 5, 1, 1, 0, 8, 0, 4, 5, 9, 1, 6, 0, 4, 11, 1, 6, 0, 7, 9, 12, 1, 5, 133, 134, 137, 1, 4, 141]
def cert7_102 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨282,[6, 8, 3, 10, 11, 1, 12, 5, 2, 0, 9, 4, 7],[9, 5, 8, 2, 11, 7, 0, 12, 1, 10, 3, 4, 6]⟩),
  (⟨7,0,0,0,1⟩,⟨1165,[11, 0, 1, 5, 12, 8, 6, 7, 13, 3, 9, 10, 4, 2],[1, 2, 13, 9, 12, 3, 6, 7, 5, 10, 11, 0, 4, 8]⟩)]
def path7_102 : List (Audit64.Path (Codec64.parse key7_102).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_102 : Quick64.row (Codec64.parse key7_102).rows (cert7_102.map Prod.fst) path7_102 = true := by decide
theorem pass7_102 : test key7_102 keys8 cert7_102 = true := by decide +kernel
theorem row7_102 : ready key7_102 keys8 := bundle _ _ cert7_102 path7_102 audit7_102 pass7_102
def key7_66 : Key := [0, 0, 0, 4, 5, 1, 1, 5, 1, 4, 0, 4, 0, 5, 10, 0, 10, 11, 1, 6, 0, 7, 12, 13]
def cert7_66 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1052,[9, 11, 2, 3, 0, 1, 8, 4, 5, 6, 7, 10],[4, 5, 2, 3, 7, 8, 9, 10, 6, 0, 11, 1]⟩)]
def path7_66 : List (Audit64.Path (Codec64.parse key7_66).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_66 : Quick64.row (Codec64.parse key7_66).rows (cert7_66.map Prod.fst) path7_66 = true := by decide
theorem pass7_66 : test key7_66 keys8 cert7_66 = true := by decide +kernel
theorem row7_66 : ready key7_66 keys8 := bundle _ _ cert7_66 path7_66 audit7_66 pass7_66
def key7_607 : Key := [1, 0, 0, 0, 5, 6, 0, 5, 1, 1, 6, 0, 4, 5, 9, 1, 6, 130, 136, 0, 4, 7, 1, 130, 136, 138, 0, 8, 13, 14, 1, 8, 138, 140]
def cert7_607 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨281,[9, 1, 12, 4, 5, 6, 8, 7, 11, 3, 10, 2, 0],[12, 1, 11, 9, 3, 4, 5, 7, 6, 0, 10, 8, 2]⟩),
  (⟨0,0,0,0,1⟩,⟨1301,[6, 4, 13, 12, 1, 0, 11, 10, 2, 7, 9, 8, 5, 3],[5, 4, 8, 13, 1, 12, 0, 9, 11, 10, 7, 6, 3, 2]⟩)]
def path7_607 : List (Audit64.Path (Codec64.parse key7_607).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_607 : Quick64.row (Codec64.parse key7_607).rows (cert7_607.map Prod.fst) path7_607 = true := by decide
theorem pass7_607 : test key7_607 keys8 cert7_607 = true := by decide +kernel
theorem row7_607 : ready key7_607 keys8 := bundle _ _ cert7_607 path7_607 audit7_607 pass7_607
def key7_339 : Key := [0, 0, 4, 1, 1, 0, 6, 7, 1, 1, 8, 135, 0, 4, 5, 9, 0, 10, 1, 135, 136, 1, 135, 136, 139, 0, 4, 12, 13, 0, 5, 12, 14]
def cert7_339 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨1262,[2, 6, 5, 11, 12, 3, 8, 7, 4, 0, 1, 9, 10],[9, 10, 0, 5, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,4,0,0,0⟩,⟨1262,[3, 6, 5, 11, 12, 2, 8, 7, 4, 0, 1, 9, 10],[9, 10, 5, 0, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,0,0,0,1⟩,⟨181,[7, 6, 8, 0, 1, 11, 12, 5, 13, 4, 9, 10, 2, 3],[3, 4, 12, 13, 9, 7, 1, 0, 2, 10, 11, 5, 6, 8]⟩)]
def path7_339 : List (Audit64.Path (Codec64.parse key7_339).rows) := []
theorem audit7_339 : Quick64.row (Codec64.parse key7_339).rows (cert7_339.map Prod.fst) path7_339 = true := by decide
theorem pass7_339 : test key7_339 keys8 cert7_339 = true := by decide +kernel
theorem row7_339 : ready key7_339 keys8 := bundle _ _ cert7_339 path7_339 audit7_339 pass7_339
def key7_805 : Key := [1, 1, 0, 1, 130, 1, 130, 133, 1, 133, 134, 0, 6, 7, 0, 6, 8, 10, 0, 4, 5, 0, 9, 12, 1, 130, 133, 134, 0, 4, 14, 0, 6, 13, 15]
def cert7_805 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨890,[2, 5, 10, 3, 4, 9, 11, 6, 7, 0, 8, 1, 12],[9, 11, 0, 3, 4, 1, 7, 8, 10, 5, 2, 6, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨559,[0, 8, 9, 11, 1, 13, 5, 10, 12, 2, 6, 7, 3, 4],[0, 4, 9, 12, 13, 6, 10, 11, 1, 2, 7, 3, 8, 5]⟩)]
def path7_805 : List (Audit64.Path (Codec64.parse key7_805).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_805 : Quick64.row (Codec64.parse key7_805).rows (cert7_805.map Prod.fst) path7_805 = true := by decide
theorem pass7_805 : test key7_805 keys8 cert7_805 = true := by decide +kernel
theorem row7_805 : ready key7_805 keys8 := bundle _ _ cert7_805 path7_805 audit7_805 pass7_805
def key7_285 : Key := [0, 0, 4, 0, 4, 0, 4, 6, 1, 7, 0, 0, 9, 1, 5, 134, 1, 5, 134, 137, 1, 10, 134, 137, 138, 1, 9, 134, 137, 138, 139, 0, 8, 9, 10, 1, 6]
def cert7_285 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨173,[1, 2, 3, 11, 9, 10, 12, 0, 7, 8, 5, 6, 13, 4],[7, 0, 1, 2, 13, 10, 11, 8, 9, 4, 5, 3, 6, 12]⟩)]
def path7_285 : List (Audit64.Path (Codec64.parse key7_285).rows) := [⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_285 : Quick64.row (Codec64.parse key7_285).rows (cert7_285.map Prod.fst) path7_285 = true := by decide
theorem pass7_285 : test key7_285 keys8 cert7_285 = true := by decide +kernel
theorem row7_285 : ready key7_285 keys8 := bundle _ _ cert7_285 path7_285 audit7_285 pass7_285
def key7_808 : Key := [1, 1, 0, 1, 131, 1, 131, 133, 1, 131, 133, 134, 0, 9, 0, 4, 0, 5, 11, 1, 10, 12, 131, 133, 134, 135, 0, 6, 7, 8, 0, 6, 11, 1, 6, 131, 133, 134, 135, 139, 0, 5, 10, 15]
def cert7_808 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1072,[10, 3, 4, 0, 12, 9, 2, 5, 11, 7, 1, 14, 13, 6, 8],[3, 10, 6, 1, 2, 7, 13, 9, 14, 5, 0, 8, 4, 12, 11]⟩)]
def path7_808 : List (Audit64.Path (Codec64.parse key7_808).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_808 : Quick64.row (Codec64.parse key7_808).rows (cert7_808.map Prod.fst) path7_808 = true := by decide
theorem pass7_808 : test key7_808 keys8 cert7_808 = true := by decide +kernel
theorem row7_808 : ready key7_808 keys8 := bundle _ _ cert7_808 path7_808 audit7_808 pass7_808
def key7_410 : Key := [0, 1, 0, 0, 6, 0, 4, 5, 7, 1, 131, 1, 4, 135, 0, 6, 9, 1, 135, 0, 4, 11, 12, 0, 7, 9, 12, 1, 6, 131, 135, 136, 138]
def cert7_410 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1133,[1, 10, 9, 12, 11, 6, 2, 0, 8, 3, 5, 4, 7],[7, 0, 6, 9, 11, 10, 5, 12, 8, 2, 1, 4, 3]⟩)]
def path7_410 : List (Audit64.Path (Codec64.parse key7_410).rows) := []
theorem audit7_410 : Quick64.row (Codec64.parse key7_410).rows (cert7_410.map Prod.fst) path7_410 = true := by decide
theorem pass7_410 : test key7_410 keys8 cert7_410 = true := by decide +kernel
theorem row7_410 : ready key7_410 keys8 := bundle _ _ cert7_410 path7_410 audit7_410 pass7_410
end Joined64
