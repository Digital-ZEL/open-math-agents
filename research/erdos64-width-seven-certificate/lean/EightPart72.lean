import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_652 : Key := [1, 0, 0, 5, 0, 1, 130, 1, 130, 134, 0, 5, 7, 8, 0, 6, 7, 9, 1, 1, 1, 1, 7, 130, 134, 135, 0, 12, 13, 14, 0, 4, 5, 6]
def cert7_652 : List (Raw64.Move × Ticket) := [
  (⟨9,3072,305,0,0⟩,⟨498,[3, 6, 7, 9, 13, 10, 0, 4, 5, 8, 12, 11, 1, 2],[6, 12, 13, 0, 7, 8, 1, 2, 9, 3, 5, 11, 10, 4]⟩),
  (⟨8,2560,49,0,0⟩,⟨1086,[11, 12, 6, 7, 13, 3, 1, 2, 0, 9, 4, 5, 8, 10],[8, 6, 7, 5, 10, 11, 2, 3, 12, 9, 13, 0, 1, 4]⟩),
  (⟨8,3072,49,0,0⟩,⟨1086,[11, 12, 6, 7, 13, 3, 1, 2, 0, 10, 4, 5, 8, 9],[8, 6, 7, 5, 10, 11, 2, 3, 12, 13, 9, 0, 1, 4]⟩),
  (⟨5,256,17,0,1⟩,⟨840,[1, 9, 10, 3, 2, 5, 12, 13, 6, 0, 11, 8, 4, 7, 14],[9, 0, 4, 3, 12, 5, 8, 13, 11, 1, 2, 10, 6, 7, 14]⟩),
  (⟨5,512,17,0,1⟩,⟨840,[1, 8, 10, 3, 2, 5, 12, 13, 6, 0, 11, 9, 4, 7, 14],[9, 0, 4, 3, 12, 5, 8, 13, 1, 11, 2, 10, 6, 7, 14]⟩),
  (⟨5,1024,17,0,1⟩,⟨840,[1, 8, 9, 3, 2, 5, 12, 13, 6, 0, 11, 10, 4, 7, 14],[9, 0, 4, 3, 12, 5, 8, 13, 1, 2, 11, 10, 6, 7, 14]⟩),
  (⟨4,256,1,0,1⟩,⟨274,[4, 13, 11, 2, 6, 9, 10, 5, 1, 14, 12, 0, 8, 3, 7],[11, 8, 3, 13, 0, 7, 4, 14, 12, 5, 6, 2, 10, 1, 9]⟩),
  (⟨4,512,1,0,1⟩,⟨274,[4, 13, 11, 2, 6, 8, 10, 5, 1, 14, 12, 0, 9, 3, 7],[11, 8, 3, 13, 0, 7, 4, 14, 5, 12, 6, 2, 10, 1, 9]⟩),
  (⟨4,1024,1,0,1⟩,⟨274,[4, 13, 11, 2, 6, 8, 9, 5, 1, 14, 12, 0, 10, 3, 7],[11, 8, 3, 13, 0, 7, 4, 14, 5, 6, 12, 2, 10, 1, 9]⟩),
  (⟨0,256,0,0,1⟩,⟨1577,[14, 9, 10, 12, 11, 3, 1, 2, 13, 6, 7, 8, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 11, 1, 2, 4, 3, 8, 0]⟩),
  (⟨0,512,0,0,1⟩,⟨1577,[14, 8, 10, 12, 11, 3, 1, 2, 13, 6, 7, 9, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 11, 2, 4, 3, 8, 0]⟩),
  (⟨0,1024,0,0,1⟩,⟨1577,[14, 8, 9, 12, 11, 3, 1, 2, 13, 6, 7, 10, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 2, 11, 4, 3, 8, 0]⟩),
  (⟨10,2048,817,0,1⟩,⟨1658,[4, 5, 13, 6, 7, 12, 0, 10, 14, 3, 11, 8, 9, 1, 2],[6, 13, 14, 9, 0, 1, 3, 4, 11, 12, 7, 10, 5, 2, 8]⟩),
  (⟨9,1024,305,0,1⟩,⟨1828,[8, 10, 4, 5, 1, 2, 3, 9, 6, 7, 12, 11, 14, 0, 13],[13, 4, 5, 6, 2, 3, 8, 9, 0, 7, 1, 11, 10, 14, 12]⟩),
  (⟨9,2048,305,0,1⟩,⟨901,[3, 14, 10, 4, 5, 6, 7, 13, 0, 9, 12, 11, 8, 1, 2],[8, 13, 14, 0, 3, 4, 5, 6, 12, 9, 2, 11, 10, 7, 1]⟩),
  (⟨8,512,49,0,1⟩,⟨639,[1, 2, 0, 9, 3, 13, 8, 12, 6, 7, 11, 10, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 3, 11, 10, 7, 5, 12]⟩),
  (⟨8,1024,49,0,1⟩,⟨639,[1, 2, 0, 10, 3, 13, 8, 12, 6, 7, 11, 9, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 11, 3, 10, 7, 5, 12]⟩),
  (⟨8,2048,49,0,1⟩,⟨1695,[4, 5, 13, 14, 6, 7, 0, 9, 10, 12, 11, 3, 1, 2, 8],[6, 12, 13, 11, 0, 1, 4, 5, 14, 7, 8, 10, 9, 2, 3]⟩)]
def path7_652 : List (Audit64.Path (Codec64.parse key7_652).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_652 : Quick64.row (Codec64.parse key7_652).rows (cert7_652.map Prod.fst) path7_652 = true := by decide
theorem pass7_652 : test key7_652 keys8 cert7_652 = true := by decide +kernel
theorem row7_652 : ready key7_652 keys8 := bundle _ _ cert7_652 path7_652 audit7_652 pass7_652
def key7_169 : Key := [0, 0, 1, 1, 132, 0, 0, 8, 0, 4, 5, 0, 5, 8, 9, 1, 4, 1, 4, 1, 10, 132, 133, 1, 9, 132, 133, 140, 1, 8, 132, 133, 140, 141, 0, 5, 6, 7]
def cert7_169 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1598,[8, 10, 2, 7, 14, 13, 4, 5, 11, 12, 6, 3, 0, 1, 9],[12, 13, 2, 11, 6, 7, 10, 3, 0, 14, 1, 8, 9, 5, 4]⟩),
  (⟨3,512,4,0,1⟩,⟨1598,[9, 10, 2, 7, 14, 13, 4, 5, 11, 12, 6, 3, 0, 1, 8],[12, 13, 2, 11, 6, 7, 10, 3, 14, 0, 1, 8, 9, 5, 4]⟩),
  (⟨2,256,0,0,1⟩,⟨1741,[3, 10, 8, 7, 11, 12, 4, 5, 6, 13, 9, 14, 1, 0, 2],[13, 12, 14, 0, 6, 7, 8, 3, 2, 10, 1, 4, 5, 9, 11]⟩),
  (⟨2,512,0,0,1⟩,⟨1741,[3, 10, 9, 7, 11, 12, 4, 5, 6, 13, 8, 14, 1, 0, 2],[13, 12, 14, 0, 6, 7, 8, 3, 10, 2, 1, 4, 5, 9, 11]⟩),
  (⟨14,1544,7948,1,0⟩,⟨638,[4, 5, 3, 10, 0, 7, 14, 8, 1, 11, 12, 13, 2, 9, 6],[4, 8, 12, 2, 0, 1, 14, 5, 7, 13, 3, 9, 10, 11, 6]⟩),
  (⟨14,1288,7948,1,0⟩,⟨638,[4, 5, 3, 10, 0, 7, 14, 9, 1, 11, 12, 13, 2, 8, 6],[4, 8, 12, 2, 0, 1, 14, 5, 13, 7, 3, 9, 10, 11, 6]⟩),
  (⟨14,1540,7948,1,0⟩,⟨638,[4, 5, 2, 10, 0, 7, 14, 8, 1, 11, 12, 13, 3, 9, 6],[4, 8, 2, 12, 0, 1, 14, 5, 7, 13, 3, 9, 10, 11, 6]⟩),
  (⟨14,1284,7948,1,0⟩,⟨638,[4, 5, 2, 10, 0, 7, 14, 9, 1, 11, 12, 13, 3, 8, 6],[4, 8, 2, 12, 0, 1, 14, 5, 13, 7, 3, 9, 10, 11, 6]⟩),
  (⟨8,512,12,0,1⟩,⟨16,[13, 0, 7, 6, 8, 14, 2, 3, 10, 11, 12, 4, 5, 1, 9],[1, 13, 6, 7, 11, 12, 3, 2, 4, 14, 8, 9, 10, 0, 5]⟩)]
def path7_169 : List (Audit64.Path (Codec64.parse key7_169).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_169 : Quick64.row (Codec64.parse key7_169).rows (cert7_169.map Prod.fst) path7_169 = true := by decide
theorem pass7_169 : test key7_169 keys8 cert7_169 = true := by decide +kernel
theorem row7_169 : ready key7_169 keys8 := bundle _ _ cert7_169 path7_169 audit7_169 pass7_169
def key7_337 : Key := [0, 0, 4, 1, 1, 0, 6, 0, 7, 8, 1, 1, 136, 1, 5, 136, 137, 0, 4, 10, 0, 4, 11, 13, 0, 5, 8, 9]
def cert7_337 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1746,[2, 8, 12, 3, 4, 9, 10, 1, 11, 0, 5, 6, 7],[9, 7, 0, 3, 4, 10, 11, 12, 1, 5, 6, 8, 2]⟩),
  (⟨2,256,0,0,1⟩,⟨470,[9, 10, 4, 5, 3, 2, 1, 12, 0, 8, 11, 6, 7],[8, 6, 5, 4, 2, 3, 11, 12, 9, 0, 1, 10, 7]⟩),
  (⟨12,448,460,1,0⟩,⟨1686,[2, 3, 0, 1, 8, 6, 7, 12, 4, 5, 9, 10, 11],[2, 3, 0, 1, 8, 9, 5, 6, 4, 10, 11, 12, 7]⟩),
  (⟨12,268,460,1,0⟩,⟨1686,[6, 7, 11, 1, 8, 2, 3, 12, 9, 10, 4, 5, 0],[12, 3, 5, 6, 10, 11, 0, 1, 4, 8, 9, 2, 7]⟩),
  (⟨7,0,460,0,2⟩,⟨1749,[2, 3, 12, 13, 1, 9, 0, 10, 11, 7, 4, 5, 8, 6],[6, 4, 0, 1, 10, 11, 13, 9, 12, 5, 7, 8, 2, 3]⟩),
  (⟨6,0,460,0,2⟩,⟨1749,[2, 3, 12, 13, 1, 10, 0, 9, 11, 6, 4, 5, 8, 7],[6, 4, 0, 1, 10, 11, 9, 13, 12, 7, 5, 8, 2, 3]⟩),
  (⟨3,0,460,0,2⟩,⟨1749,[6, 7, 12, 13, 1, 4, 11, 5, 0, 3, 9, 10, 8, 2],[8, 4, 13, 9, 5, 7, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨2,0,460,0,2⟩,⟨1749,[6, 7, 12, 13, 1, 5, 11, 4, 0, 2, 9, 10, 8, 3],[8, 4, 9, 13, 7, 5, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨12,384,460,1,1⟩,⟨1155,[6, 12, 10, 2, 3, 4, 5, 8, 0, 9, 7, 13, 1, 11],[8, 12, 3, 4, 5, 6, 0, 10, 7, 9, 2, 13, 1, 11]⟩),
  (⟨12,320,460,1,1⟩,⟨1155,[7, 12, 9, 2, 3, 4, 5, 8, 0, 10, 6, 13, 1, 11],[8, 12, 3, 4, 5, 6, 10, 0, 7, 2, 9, 13, 1, 11]⟩),
  (⟨12,192,460,1,1⟩,⟨462,[4, 5, 9, 10, 2, 3, 13, 6, 7, 12, 11, 1, 0, 8],[12, 11, 4, 5, 0, 1, 7, 8, 13, 2, 3, 10, 9, 6]⟩),
  (⟨12,264,460,1,1⟩,⟨1155,[2, 12, 5, 6, 7, 9, 10, 8, 11, 4, 3, 13, 1, 0],[13, 12, 0, 10, 9, 2, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,260,460,1,1⟩,⟨1155,[3, 12, 4, 6, 7, 9, 10, 8, 11, 5, 2, 13, 1, 0],[13, 12, 10, 0, 2, 9, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,12,460,1,1⟩,⟨462,[9, 10, 4, 5, 6, 7, 13, 2, 3, 12, 0, 1, 11, 8],[10, 11, 7, 8, 2, 3, 4, 5, 13, 0, 1, 12, 9, 6]⟩),
  (⟨8,0,460,0,2⟩,⟨1804,[2, 3, 6, 7, 0, 11, 12, 13, 1, 4, 5, 9, 10, 8],[4, 8, 0, 1, 9, 10, 2, 3, 13, 11, 12, 5, 6, 7]⟩),
  (⟨12,256,460,1,2⟩,⟨1390,[8, 12, 1, 4, 5, 9, 10, 13, 14, 2, 3, 6, 7, 0, 11],[13, 2, 9, 10, 3, 4, 11, 12, 0, 5, 6, 14, 1, 7, 8]⟩),
  (⟨12,128,460,1,2⟩,⟨417,[11, 1, 10, 4, 5, 12, 2, 3, 8, 13, 14, 7, 0, 6, 9],[12, 1, 6, 7, 3, 4, 13, 11, 8, 14, 2, 0, 5, 9, 10]⟩),
  (⟨12,64,460,1,2⟩,⟨417,[11, 1, 9, 4, 5, 12, 2, 3, 8, 13, 14, 6, 0, 7, 10],[12, 1, 6, 7, 3, 4, 11, 13, 8, 2, 14, 0, 5, 9, 10]⟩),
  (⟨12,8,460,1,2⟩,⟨417,[0, 1, 5, 9, 10, 12, 6, 7, 8, 13, 14, 3, 11, 2, 4],[0, 1, 13, 11, 14, 2, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩),
  (⟨12,4,460,1,2⟩,⟨417,[0, 1, 4, 9, 10, 12, 6, 7, 8, 13, 14, 2, 11, 3, 5],[0, 1, 11, 13, 2, 14, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩)]
def path7_337 : List (Audit64.Path (Codec64.parse key7_337).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_337 : Quick64.row (Codec64.parse key7_337).rows (cert7_337.map Prod.fst) path7_337 = true := by decide
theorem pass7_337 : test key7_337 keys8 cert7_337 = true := by decide +kernel
theorem row7_337 : ready key7_337 keys8 := bundle _ _ cert7_337 path7_337 audit7_337 pass7_337
def key7_278 : Key := [0, 0, 4, 0, 1, 6, 1, 6, 1, 0, 1, 4, 133, 134, 1, 4, 133, 134, 137, 0, 5, 10, 0, 5, 9, 1, 10, 13, 0, 6, 10, 14]
def cert7_278 : List (Raw64.Move × Ticket) := [
  (⟨11,32,0,0,0⟩,⟨929,[2, 7, 8, 11, 9, 1, 5, 10, 0, 12, 6, 3, 4],[8, 5, 0, 11, 12, 6, 10, 1, 2, 4, 7, 3, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨873,[9, 3, 4, 13, 2, 1, 12, 10, 6, 7, 8, 11, 0, 5],[12, 5, 4, 1, 2, 13, 8, 9, 10, 0, 7, 11, 6, 3]⟩)]
def path7_278 : List (Audit64.Path (Codec64.parse key7_278).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_278 : Quick64.row (Codec64.parse key7_278).rows (cert7_278.map Prod.fst) path7_278 = true := by decide
theorem pass7_278 : test key7_278 keys8 cert7_278 = true := by decide +kernel
theorem row7_278 : ready key7_278 keys8 := bundle _ _ cert7_278 path7_278 audit7_278 pass7_278
def key7_760 : Key := [1, 0, 4, 1, 0, 1, 130, 1, 130, 134, 1, 130, 134, 135, 0, 8, 9, 10, 1, 0, 6, 7, 0, 7, 12, 0, 5, 7, 13, 0, 5, 6, 14]
def cert7_760 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨421,[12, 10, 11, 2, 4, 5, 6, 3, 8, 7, 0, 1, 9],[10, 11, 3, 7, 4, 5, 6, 9, 8, 12, 1, 2, 0]⟩),
  (⟨2,32,0,0,0⟩,⟨421,[12, 10, 11, 2, 5, 4, 6, 3, 8, 7, 0, 1, 9],[10, 11, 3, 7, 5, 4, 6, 9, 8, 12, 1, 2, 0]⟩),
  (⟨2,64,0,0,0⟩,⟨421,[12, 10, 11, 2, 6, 4, 5, 3, 8, 7, 0, 1, 9],[10, 11, 3, 7, 5, 6, 4, 9, 8, 12, 1, 2, 0]⟩),
  (⟨2,0,0,0,1⟩,⟨44,[7, 2, 10, 3, 9, 4, 5, 6, 1, 11, 12, 0, 8, 13],[11, 8, 1, 3, 5, 6, 7, 0, 12, 4, 2, 9, 10, 13]⟩)]
def path7_760 : List (Audit64.Path (Codec64.parse key7_760).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_760 : Quick64.row (Codec64.parse key7_760).rows (cert7_760.map Prod.fst) path7_760 = true := by decide
theorem pass7_760 : test key7_760 keys8 cert7_760 = true := by decide +kernel
theorem row7_760 : ready key7_760 keys8 := bundle _ _ cert7_760 path7_760 audit7_760 pass7_760
def key7_640 : Key := [1, 0, 0, 4, 0, 1, 130, 1, 134, 0, 6, 7, 0, 6, 8, 0, 9, 10, 1, 7, 134, 1, 5, 12, 134, 0, 5, 7, 11, 1, 5]
def cert7_640 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1327,[9, 7, 4, 5, 0, 12, 3, 6, 13, 11, 8, 10, 1, 2],[4, 12, 13, 6, 2, 3, 7, 1, 10, 0, 11, 9, 5, 8]⟩)]
def path7_640 : List (Audit64.Path (Codec64.parse key7_640).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_640 : Quick64.row (Codec64.parse key7_640).rows (cert7_640.map Prod.fst) path7_640 = true := by decide
theorem pass7_640 : test key7_640 keys8 cert7_640 = true := by decide +kernel
theorem row7_640 : ready key7_640 keys8 := bundle _ _ cert7_640 path7_640 audit7_640 pass7_640
def key7_352 : Key := [0, 0, 4, 1, 1, 5, 132, 1, 4, 132, 133, 0, 4, 5, 1, 0, 6, 9, 10, 0, 6, 1, 133, 134, 1, 133, 134, 0, 12, 13, 0, 12, 14, 15]
def cert7_352 : List (Raw64.Move × Ticket) := [
  (⟨2,64,0,0,0⟩,⟨159,[8, 0, 1, 7, 2, 5, 11, 12, 3, 4, 9, 10, 6],[1, 2, 4, 8, 9, 5, 12, 3, 0, 10, 11, 6, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨543,[8, 11, 12, 3, 4, 7, 5, 0, 1, 2, 13, 6, 9, 10],[7, 8, 9, 3, 4, 6, 11, 5, 0, 12, 13, 1, 2, 10]⟩)]
def path7_352 : List (Audit64.Path (Codec64.parse key7_352).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_352 : Quick64.row (Codec64.parse key7_352).rows (cert7_352.map Prod.fst) path7_352 = true := by decide
theorem pass7_352 : test key7_352 keys8 cert7_352 = true := by decide +kernel
theorem row7_352 : ready key7_352 keys8 := bundle _ _ cert7_352 path7_352 audit7_352 pass7_352
def key7_91 : Key := [0, 0, 0, 5, 0, 5, 1, 4, 1, 1, 134, 135, 1, 6, 135, 136, 0, 4, 6, 9, 0, 5, 7, 8, 0, 4, 7, 10]
def cert7_91 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨614,[3, 9, 7, 11, 2, 10, 5, 1, 6, 4, 0, 8],[10, 7, 4, 0, 9, 6, 8, 2, 11, 1, 5, 3]⟩)]
def path7_91 : List (Audit64.Path (Codec64.parse key7_91).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_91 : Quick64.row (Codec64.parse key7_91).rows (cert7_91.map Prod.fst) path7_91 = true := by decide
theorem pass7_91 : test key7_91 keys8 cert7_91 = true := by decide +kernel
theorem row7_91 : ready key7_91 keys8 := bundle _ _ cert7_91 path7_91 audit7_91 pass7_91
def key7_500 : Key := [0, 1, 1, 1, 131, 132, 1, 131, 132, 133, 0, 4, 0, 4, 1, 9, 133, 134, 0, 4, 7, 8, 0, 5, 10, 0, 6, 10, 13, 0, 5, 6, 9]
def cert7_500 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1111,[7, 11, 6, 10, 0, 9, 1, 12, 8, 3, 4, 2, 5],[4, 6, 11, 9, 10, 12, 2, 0, 8, 5, 3, 1, 7]⟩)]
def path7_500 : List (Audit64.Path (Codec64.parse key7_500).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_500 : Quick64.row (Codec64.parse key7_500).rows (cert7_500.map Prod.fst) path7_500 = true := by decide
theorem pass7_500 : test key7_500 keys8 cert7_500 = true := by decide +kernel
theorem row7_500 : ready key7_500 keys8 := bundle _ _ cert7_500 path7_500 audit7_500 pass7_500
def key7_56 : Key := [0, 0, 0, 4, 1, 5, 0, 6, 7, 1, 133, 1, 133, 135, 1, 133, 135, 136, 0, 5, 11, 1, 4, 5, 137, 0, 4, 6, 12, 0, 8, 9, 10]
def cert7_56 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1148,[7, 11, 10, 9, 1, 0, 2, 3, 8, 4, 12, 5, 6],[5, 4, 6, 7, 9, 11, 12, 0, 8, 3, 2, 1, 10]⟩)]
def path7_56 : List (Audit64.Path (Codec64.parse key7_56).rows) := [⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_56 : Quick64.row (Codec64.parse key7_56).rows (cert7_56.map Prod.fst) path7_56 = true := by decide
theorem pass7_56 : test key7_56 keys8 cert7_56 = true := by decide +kernel
theorem row7_56 : ready key7_56 keys8 := bundle _ _ cert7_56 path7_56 audit7_56 pass7_56
def key7_434 : Key := [0, 1, 0, 4, 0, 0, 7, 0, 4, 5, 1, 7, 131, 1, 8, 131, 136, 0, 9, 1, 6, 12, 131, 136, 137, 1, 12, 131, 136, 137, 139, 1, 6, 0, 4, 7, 8]
def cert7_434 : List (Raw64.Move × Ticket) := [
  (⟨9,2048,0,0,0⟩,⟨1226,[1, 3, 4, 12, 9, 10, 5, 6, 7, 2, 0, 11, 8],[10, 0, 9, 1, 2, 6, 7, 8, 12, 4, 5, 11, 3]⟩),
  (⟨9,0,0,0,1⟩,⟨91,[12, 5, 3, 4, 0, 8, 11, 13, 6, 7, 9, 1, 10, 2],[4, 11, 13, 2, 3, 1, 8, 9, 5, 10, 12, 6, 0, 7]⟩)]
def path7_434 : List (Audit64.Path (Codec64.parse key7_434).rows) := []
theorem audit7_434 : Quick64.row (Codec64.parse key7_434).rows (cert7_434.map Prod.fst) path7_434 = true := by decide
theorem pass7_434 : test key7_434 keys8 cert7_434 = true := by decide +kernel
theorem row7_434 : ready key7_434 keys8 := bundle _ _ cert7_434 path7_434 audit7_434 pass7_434
def key7_859 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 5, 12, 0, 6, 12, 14, 0, 8, 13, 0, 7, 13, 16]
def cert7_859 : List (Raw64.Move × Ticket) := [
  (⟨5,1,0,0,0⟩,⟨579,[12, 13, 6, 5, 10, 11, 3, 4, 1, 2, 0, 8, 7, 9],[10, 8, 9, 6, 7, 3, 2, 12, 11, 13, 4, 5, 0, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨648,[10, 11, 3, 4, 8, 1, 2, 14, 0, 7, 5, 12, 13, 6, 9],[8, 5, 6, 2, 3, 10, 13, 9, 4, 14, 0, 1, 11, 12, 7]⟩)]
def path7_859 : List (Audit64.Path (Codec64.parse key7_859).rows) := []
theorem audit7_859 : Quick64.row (Codec64.parse key7_859).rows (cert7_859.map Prod.fst) path7_859 = true := by decide
theorem pass7_859 : test key7_859 keys8 cert7_859 = true := by decide +kernel
theorem row7_859 : ready key7_859 keys8 := bundle _ _ cert7_859 path7_859 audit7_859 pass7_859
end Joined64
