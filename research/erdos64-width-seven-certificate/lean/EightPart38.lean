import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_388 : Key := [0, 0, 4, 1, 5, 0, 1, 0, 4, 7, 0, 7, 8, 1, 7, 134, 0, 5, 10, 1, 134, 137, 1, 134, 137, 0, 4, 13, 14, 1, 9, 137, 1, 12]
def cert7_388 : List (Raw64.Move × Ticket) := [
  (⟨2,4608,0,0,0⟩,⟨1418,[10, 11, 0, 6, 7, 13, 1, 9, 2, 4, 5, 3, 12, 8],[2, 6, 8, 11, 9, 10, 3, 4, 13, 7, 0, 1, 12, 5]⟩),
  (⟨2,5120,0,0,0⟩,⟨1418,[9, 11, 0, 6, 7, 13, 1, 10, 2, 4, 5, 3, 12, 8],[2, 6, 8, 11, 9, 10, 3, 4, 13, 0, 7, 1, 12, 5]⟩),
  (⟨2,640,0,0,0⟩,⟨1666,[7, 12, 11, 5, 6, 3, 13, 1, 0, 8, 9, 2, 10, 4],[8, 7, 11, 5, 13, 3, 4, 0, 9, 10, 12, 2, 1, 6]⟩),
  (⟨2,1152,0,0,0⟩,⟨1666,[7, 12, 11, 5, 6, 3, 13, 1, 0, 8, 10, 2, 9, 4],[8, 7, 11, 5, 13, 3, 4, 0, 9, 12, 10, 2, 1, 6]⟩),
  (⟨2,4224,0,0,0⟩,⟨768,[3, 4, 11, 9, 10, 6, 1, 7, 8, 13, 0, 5, 12, 2],[10, 6, 13, 0, 1, 11, 5, 7, 8, 3, 4, 2, 12, 9]⟩),
  (⟨2,144,0,0,0⟩,⟨1600,[9, 10, 4, 13, 8, 11, 5, 1, 2, 0, 3, 6, 7, 12],[9, 7, 8, 10, 2, 6, 11, 12, 4, 0, 1, 5, 13, 3]⟩),
  (⟨9,5120,148,0,0⟩,⟨1713,[4, 13, 0, 2, 8, 7, 6, 1, 12, 3, 5, 11, 10, 9],[2, 7, 3, 9, 0, 10, 6, 5, 4, 13, 12, 11, 8, 1]⟩),
  (⟨7,8192,20,0,1⟩,⟨369,[7, 5, 14, 12, 0, 11, 8, 3, 1, 4, 2, 9, 10, 6, 13],[4, 8, 10, 7, 9, 1, 13, 0, 6, 11, 12, 5, 3, 14, 2]⟩),
  (⟨4,4096,4,0,1⟩,⟨391,[0, 4, 14, 12, 9, 10, 7, 11, 3, 6, 13, 1, 2, 5, 8],[0, 11, 12, 8, 1, 13, 9, 6, 14, 4, 5, 7, 3, 10, 2]⟩),
  (⟨2,512,0,0,1⟩,⟨490,[8, 6, 2, 13, 7, 10, 12, 11, 3, 0, 1, 14, 5, 4, 9],[9, 10, 2, 8, 13, 12, 1, 4, 0, 14, 5, 7, 6, 3, 11]⟩),
  (⟨2,1024,0,0,1⟩,⟨490,[8, 6, 2, 13, 7, 9, 12, 11, 3, 0, 1, 14, 5, 4, 10],[9, 10, 2, 8, 13, 12, 1, 4, 0, 5, 14, 7, 6, 3, 11]⟩),
  (⟨2,4096,0,0,1⟩,⟨117,[2, 5, 1, 7, 13, 0, 3, 9, 10, 6, 4, 14, 12, 8, 11],[5, 2, 0, 6, 10, 1, 9, 3, 13, 7, 8, 14, 12, 4, 11]⟩),
  (⟨2,16,0,0,1⟩,⟨20,[11, 1, 5, 2, 4, 8, 13, 14, 0, 7, 6, 12, 3, 9, 10],[8, 1, 3, 12, 4, 2, 10, 9, 5, 13, 14, 0, 11, 6, 7]⟩),
  (⟨2,128,0,0,1⟩,⟨1585,[14, 12, 13, 9, 10, 7, 4, 5, 2, 8, 11, 3, 1, 0, 6],[13, 12, 8, 11, 6, 7, 14, 5, 9, 3, 4, 10, 1, 2, 0]⟩),
  (⟨14,13312,13972,1,0⟩,⟨993,[5, 7, 9, 2, 14, 3, 6, 12, 1, 11, 13, 0, 10, 8, 4],[11, 8, 3, 5, 14, 0, 6, 1, 13, 2, 12, 9, 7, 10, 4]⟩),
  (⟨14,12800,13972,1,0⟩,⟨993,[5, 7, 10, 2, 14, 3, 6, 12, 1, 11, 13, 0, 9, 8, 4],[11, 8, 3, 5, 14, 0, 6, 1, 13, 12, 2, 9, 7, 10, 4]⟩),
  (⟨14,5248,13972,1,0⟩,⟨374,[5, 11, 9, 3, 1, 7, 2, 8, 0, 4, 10, 6, 14, 13, 12],[8, 4, 6, 3, 9, 0, 11, 5, 7, 2, 10, 1, 14, 13, 12]⟩),
  (⟨14,4736,13972,1,0⟩,⟨374,[5, 11, 10, 3, 1, 7, 2, 8, 0, 4, 9, 6, 14, 13, 12],[8, 4, 6, 3, 9, 0, 11, 5, 7, 10, 2, 1, 14, 13, 12]⟩),
  (⟨14,9220,13972,1,0⟩,⟨374,[1, 11, 9, 8, 5, 13, 12, 3, 0, 4, 10, 6, 14, 7, 2],[8, 0, 14, 7, 9, 4, 11, 13, 3, 2, 10, 1, 6, 5, 12]⟩),
  (⟨14,8708,13972,1,0⟩,⟨374,[1, 11, 10, 8, 5, 13, 12, 3, 0, 4, 9, 6, 14, 7, 2],[8, 0, 14, 7, 9, 4, 11, 13, 3, 10, 2, 1, 6, 5, 12]⟩),
  (⟨14,1156,13972,1,0⟩,⟨993,[1, 13, 9, 12, 14, 8, 6, 2, 5, 11, 7, 0, 10, 3, 4],[11, 0, 7, 13, 14, 8, 6, 10, 5, 2, 12, 9, 3, 1, 4]⟩),
  (⟨14,644,13972,1,0⟩,⟨993,[1, 13, 10, 12, 14, 8, 6, 2, 5, 11, 7, 0, 9, 3, 4],[11, 0, 7, 13, 14, 8, 6, 10, 5, 12, 2, 9, 3, 1, 4]⟩),
  (⟨12,8192,1684,0,1⟩,⟨27,[8, 12, 0, 5, 14, 13, 11, 2, 7, 4, 1, 3, 9, 10, 6],[2, 10, 7, 11, 9, 3, 14, 8, 0, 12, 13, 6, 1, 5, 4]⟩),
  (⟨10,4096,660,0,1⟩,⟨476,[5, 0, 6, 7, 11, 10, 12, 14, 8, 2, 4, 3, 9, 13, 1],[1, 14, 9, 11, 10, 0, 2, 3, 8, 12, 5, 4, 6, 13, 7]⟩),
  (⟨9,1024,148,0,1⟩,⟨851,[0, 13, 12, 9, 14, 3, 1, 10, 8, 2, 7, 5, 4, 11, 6],[0, 6, 9, 5, 12, 11, 14, 10, 8, 3, 7, 13, 2, 1, 4]⟩),
  (⟨9,4096,148,0,1⟩,⟨1304,[14, 3, 4, 7, 6, 8, 10, 1, 13, 12, 0, 2, 9, 5, 11],[10, 7, 11, 1, 2, 13, 4, 3, 5, 12, 6, 14, 9, 8, 0]⟩)]
def path7_388 : List (Audit64.Path (Codec64.parse key7_388).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_388 : Quick64.row (Codec64.parse key7_388).rows (cert7_388.map Prod.fst) path7_388 = true := by decide
theorem pass7_388 : test key7_388 keys8 cert7_388 = true := by decide +kernel
theorem row7_388 : ready key7_388 keys8 := bundle _ _ cert7_388 path7_388 audit7_388 pass7_388
def key7_225 : Key := [0, 0, 1, 5, 1, 5, 132, 0, 0, 1, 4, 132, 133, 0, 4, 5, 0, 8, 9, 1, 12, 1, 9, 132, 133, 136, 1, 9, 132, 133, 136, 140, 1, 8, 0, 4, 8, 11]
def cert7_225 : List (Raw64.Move × Ticket) := [
  (⟨6,4608,12,0,0⟩,⟨572,[6, 0, 13, 9, 7, 5, 10, 11, 4, 1, 12, 2, 3, 8],[1, 9, 11, 12, 8, 5, 0, 4, 13, 3, 6, 7, 10, 2]⟩),
  (⟨6,512,12,0,1⟩,⟨1607,[14, 2, 3, 13, 12, 0, 10, 11, 8, 5, 9, 1, 6, 7, 4],[5, 11, 1, 2, 14, 9, 12, 13, 8, 10, 6, 7, 4, 3, 0]⟩),
  (⟨6,4096,12,0,1⟩,⟨1143,[9, 4, 5, 10, 11, 2, 3, 0, 14, 13, 7, 6, 12, 1, 8],[7, 13, 5, 6, 1, 2, 11, 10, 14, 0, 3, 4, 12, 9, 8]⟩),
  (⟨3,4096,4,0,1⟩,⟨119,[8, 0, 4, 14, 10, 11, 12, 7, 5, 2, 1, 9, 13, 6, 3],[1, 10, 9, 14, 2, 8, 13, 7, 0, 11, 4, 5, 6, 12, 3]⟩),
  (⟨2,4096,0,0,1⟩,⟨81,[0, 4, 2, 14, 6, 5, 9, 10, 11, 7, 3, 8, 13, 1, 12],[0, 13, 2, 10, 1, 5, 4, 9, 11, 6, 7, 8, 14, 12, 3]⟩),
  (⟨14,6656,7756,1,0⟩,⟨49,[1, 14, 8, 4, 6, 10, 13, 9, 11, 2, 3, 7, 0, 12, 5],[12, 0, 9, 10, 3, 14, 4, 11, 2, 7, 5, 8, 13, 6, 1]⟩),
  (⟨14,5632,7756,1,0⟩,⟨49,[1, 14, 8, 4, 6, 11, 13, 9, 10, 2, 3, 7, 0, 12, 5],[12, 0, 9, 10, 3, 14, 4, 11, 2, 7, 8, 5, 13, 6, 1]⟩),
  (⟨11,4096,1612,0,1⟩,⟨382,[1, 5, 10, 8, 12, 14, 6, 13, 0, 2, 3, 9, 7, 4, 11],[8, 0, 9, 10, 13, 1, 6, 12, 3, 11, 2, 14, 4, 7, 5]⟩),
  (⟨10,4096,588,0,1⟩,⟨1316,[14, 4, 9, 2, 3, 1, 7, 13, 12, 10, 8, 11, 5, 0, 6],[13, 5, 3, 4, 1, 12, 14, 6, 10, 2, 9, 11, 8, 7, 0]⟩)]
def path7_225 : List (Audit64.Path (Codec64.parse key7_225).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_225 : Quick64.row (Codec64.parse key7_225).rows (cert7_225.map Prod.fst) path7_225 = true := by decide
theorem pass7_225 : test key7_225 keys8 cert7_225 = true := by decide +kernel
theorem row7_225 : ready key7_225 keys8 := bundle _ _ cert7_225 path7_225 audit7_225 pass7_225
def key7_686 : Key := [1, 0, 0, 5, 1, 0, 7, 0, 5, 6, 0, 5, 8, 1, 1, 0, 6, 11, 12, 1, 10, 133, 137, 138, 0, 4, 8, 9]
def cert7_686 : List (Raw64.Move × Ticket) := [
  (⟨7,256,9,0,1⟩,⟨791,[2, 3, 1, 5, 9, 0, 10, 12, 7, 8, 4, 6, 11],[5, 2, 0, 1, 10, 3, 11, 8, 9, 4, 6, 12, 7]⟩),
  (⟨0,1024,0,0,1⟩,⟨1470,[7, 8, 2, 0, 12, 11, 1, 9, 6, 4, 10, 5, 3],[3, 6, 2, 12, 9, 11, 8, 0, 1, 7, 10, 5, 4]⟩),
  (⟨7,0,1417,0,2⟩,⟨427,[1, 5, 4, 6, 11, 8, 9, 0, 10, 2, 7, 3, 12, 13],[7, 0, 9, 11, 2, 1, 3, 10, 5, 6, 8, 4, 12, 13]⟩),
  (⟨3,0,1417,0,2⟩,⟨316,[3, 2, 0, 10, 1, 5, 12, 13, 6, 11, 4, 7, 8, 9],[2, 4, 1, 0, 10, 5, 8, 11, 12, 13, 3, 9, 6, 7]⟩),
  (⟨0,0,1417,0,2⟩,⟨248,[5, 9, 3, 6, 11, 1, 7, 8, 2, 4, 0, 10, 12, 13],[10, 5, 8, 2, 9, 0, 3, 6, 7, 1, 11, 4, 12, 13]⟩),
  (⟨10,0,1417,0,2⟩,⟨248,[1, 9, 3, 11, 6, 5, 7, 8, 2, 4, 10, 0, 12, 13],[11, 0, 8, 2, 9, 5, 4, 6, 7, 1, 10, 3, 12, 13]⟩),
  (⟨8,0,1417,0,2⟩,⟨427,[1, 5, 4, 6, 11, 7, 9, 0, 10, 2, 8, 3, 12, 13],[7, 0, 9, 11, 2, 1, 3, 5, 10, 6, 8, 4, 12, 13]⟩),
  (⟨12,1024,1417,1,2⟩,⟨1020,[11, 0, 1, 12, 10, 4, 5, 9, 6, 13, 14, 3, 7, 8, 2],[1, 2, 14, 11, 5, 6, 8, 12, 13, 7, 4, 0, 3, 9, 10]⟩),
  (⟨12,256,1417,1,2⟩,⟨1774,[0, 10, 7, 2, 1, 5, 9, 3, 8, 4, 13, 14, 6, 11, 12],[0, 4, 3, 7, 9, 5, 12, 2, 8, 6, 1, 13, 14, 10, 11]⟩),
  (⟨12,128,1417,1,2⟩,⟨1774,[0, 10, 8, 2, 1, 5, 9, 3, 7, 4, 13, 14, 6, 11, 12],[0, 4, 3, 7, 9, 5, 12, 8, 2, 6, 1, 13, 14, 10, 11]⟩),
  (⟨12,8,1417,1,2⟩,⟨1691,[7, 8, 1, 5, 3, 12, 0, 10, 2, 9, 13, 14, 4, 6, 11],[6, 2, 8, 4, 12, 3, 13, 0, 1, 9, 7, 14, 5, 10, 11]⟩),
  (⟨12,1,1417,1,2⟩,⟨1020,[6, 10, 5, 12, 0, 4, 1, 9, 11, 13, 14, 3, 7, 8, 2],[4, 6, 14, 11, 5, 2, 0, 12, 13, 7, 1, 8, 3, 9, 10]⟩)]
def path7_686 : List (Audit64.Path (Codec64.parse key7_686).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_686 : Quick64.row (Codec64.parse key7_686).rows (cert7_686.map Prod.fst) path7_686 = true := by decide
theorem pass7_686 : test key7_686 keys8 cert7_686 = true := by decide +kernel
theorem row7_686 : ready key7_686 keys8 := bundle _ _ cert7_686 path7_686 audit7_686 pass7_686
def key7_138 : Key := [0, 0, 1, 0, 6, 0, 5, 0, 4, 8, 0, 4, 5, 1, 8, 1, 9, 137, 1, 7, 1, 4, 137, 138, 1, 5, 137, 138, 140, 0, 7, 10, 13]
def cert7_138 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨557,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_138 : List (Audit64.Path (Codec64.parse key7_138).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_138 : Quick64.row (Codec64.parse key7_138).rows (cert7_138.map Prod.fst) path7_138 = true := by decide
theorem pass7_138 : test key7_138 keys8 cert7_138 = true := by decide +kernel
theorem row7_138 : ready key7_138 keys8 := bundle _ _ cert7_138 path7_138 audit7_138 pass7_138
def key7_684 : Key := [1, 0, 0, 5, 1, 0, 4, 6, 1, 133, 0, 1, 0, 5, 7, 10, 0, 5, 9, 0, 10, 11, 13, 1, 8, 10, 1, 6, 133, 135]
def cert7_684 : List (Raw64.Move × Ticket) := [
  (⟨11,32,0,0,0⟩,⟨857,[6, 3, 0, 11, 8, 2, 10, 1, 12, 4, 9, 7, 5],[2, 7, 5, 1, 9, 12, 0, 11, 4, 10, 6, 3, 8]⟩),
  (⟨11,0,0,0,1⟩,⟨1265,[0, 1, 3, 10, 2, 13, 9, 4, 5, 12, 7, 11, 8, 6],[0, 1, 4, 2, 7, 8, 13, 10, 12, 6, 3, 11, 9, 5]⟩)]
def path7_684 : List (Audit64.Path (Codec64.parse key7_684).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_684 : Quick64.row (Codec64.parse key7_684).rows (cert7_684.map Prod.fst) path7_684 = true := by decide
theorem pass7_684 : test key7_684 keys8 cert7_684 = true := by decide +kernel
theorem row7_684 : ready key7_684 keys8 := bundle _ _ cert7_684 path7_684 audit7_684 pass7_684
def key7_512 : Key := [0, 1, 1, 131, 0, 0, 1, 4, 131, 1, 7, 8, 1, 7, 0, 4, 6, 0, 5, 8, 0, 7, 12, 13, 0, 4, 8, 11]
def cert7_512 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1430,[7, 3, 12, 0, 4, 6, 2, 1, 5, 8, 10, 11, 9],[3, 7, 6, 1, 4, 8, 5, 0, 9, 12, 10, 11, 2]⟩)]
def path7_512 : List (Audit64.Path (Codec64.parse key7_512).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_512 : Quick64.row (Codec64.parse key7_512).rows (cert7_512.map Prod.fst) path7_512 = true := by decide
theorem pass7_512 : test key7_512 keys8 cert7_512 = true := by decide +kernel
theorem row7_512 : ready key7_512 keys8 := bundle _ _ cert7_512 path7_512 audit7_512 pass7_512
def key7_249 : Key := [0, 0, 4, 0, 0, 5, 6, 0, 4, 6, 1, 1, 0, 8, 10, 0, 7, 9, 11, 1, 6, 1, 4, 5]
def cert7_249 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨206,[2, 10, 0, 1, 5, 6, 3, 4, 11, 9, 7, 8],[2, 3, 0, 6, 7, 4, 5, 10, 11, 9, 1, 8]⟩)]
def path7_249 : List (Audit64.Path (Codec64.parse key7_249).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_249 : Quick64.row (Codec64.parse key7_249).rows (cert7_249.map Prod.fst) path7_249 = true := by decide
theorem pass7_249 : test key7_249 keys8 cert7_249 = true := by decide +kernel
theorem row7_249 : ready key7_249 keys8 := bundle _ _ cert7_249 path7_249 audit7_249 pass7_249
def key7_914 : Key := [1, 1, 130, 0, 1, 130, 0, 6, 0, 7, 8, 1, 6, 130, 0, 6, 7, 0, 11, 0, 4, 12, 1, 9, 12, 130, 0, 5, 8, 13]
def cert7_914 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1280,[6, 11, 10, 9, 0, 12, 7, 4, 1, 3, 2, 8, 5],[4, 8, 10, 9, 7, 12, 0, 6, 11, 3, 2, 1, 5]⟩)]
def path7_914 : List (Audit64.Path (Codec64.parse key7_914).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_914 : Quick64.row (Codec64.parse key7_914).rows (cert7_914.map Prod.fst) path7_914 = true := by decide
theorem pass7_914 : test key7_914 keys8 cert7_914 = true := by decide +kernel
theorem row7_914 : ready key7_914 keys8 := bundle _ _ cert7_914 path7_914 audit7_914 pass7_914
def key7_601 : Key := [1, 0, 0, 0, 5, 0, 5, 7, 0, 4, 5, 6, 1, 8, 0, 7, 1, 11, 1, 6, 130, 138, 1, 6, 130, 138, 139, 0, 4, 10, 11]
def cert7_601 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨724,[5, 12, 4, 1, 2, 9, 10, 0, 6, 8, 3, 7, 11],[7, 3, 4, 10, 2, 0, 8, 11, 9, 5, 6, 12, 1]⟩)]
def path7_601 : List (Audit64.Path (Codec64.parse key7_601).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_601 : Quick64.row (Codec64.parse key7_601).rows (cert7_601.map Prod.fst) path7_601 = true := by decide
theorem pass7_601 : test key7_601 keys8 cert7_601 = true := by decide +kernel
theorem row7_601 : ready key7_601 keys8 := bundle _ _ cert7_601 path7_601 audit7_601 pass7_601
def key7_190 : Key := [0, 0, 1, 1, 132, 1, 0, 5, 7, 0, 4, 6, 1, 132, 133, 0, 9, 10, 11, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 139, 0, 8, 11, 0, 4, 5, 15]
def cert7_190 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1832,[2, 3, 9, 10, 7, 11, 8, 12, 0, 1, 5, 6, 4],[8, 9, 0, 1, 12, 10, 11, 4, 6, 2, 3, 5, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨1464,[4, 13, 8, 12, 0, 1, 5, 6, 7, 11, 2, 3, 9, 10],[4, 5, 10, 11, 0, 6, 7, 8, 2, 12, 13, 9, 3, 1]⟩)]
def path7_190 : List (Audit64.Path (Codec64.parse key7_190).rows) := []
theorem audit7_190 : Quick64.row (Codec64.parse key7_190).rows (cert7_190.map Prod.fst) path7_190 = true := by decide
theorem pass7_190 : test key7_190 keys8 cert7_190 = true := by decide +kernel
theorem row7_190 : ready key7_190 keys8 := bundle _ _ cert7_190 path7_190 audit7_190 pass7_190
def key7_641 : Key := [1, 0, 0, 4, 0, 4, 0, 6, 0, 5, 0, 5, 6, 1, 8, 130, 1, 8, 130, 137, 1, 7, 1, 9, 130, 137, 138, 1, 9, 130, 137, 138, 0, 5, 7, 10]
def cert7_641 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨950,[2, 7, 8, 0, 3, 1, 10, 11, 6, 12, 5, 4, 9],[3, 5, 0, 4, 11, 10, 8, 1, 2, 12, 6, 7, 9]⟩),
  (⟨0,0,0,0,1⟩,⟨431,[4, 2, 5, 6, 7, 8, 12, 13, 3, 1, 10, 11, 9, 0],[13, 9, 1, 8, 0, 2, 3, 4, 5, 12, 10, 11, 6, 7]⟩)]
def path7_641 : List (Audit64.Path (Codec64.parse key7_641).rows) := []
theorem audit7_641 : Quick64.row (Codec64.parse key7_641).rows (cert7_641.map Prod.fst) path7_641 = true := by decide
theorem pass7_641 : test key7_641 keys8 cert7_641 = true := by decide +kernel
theorem row7_641 : ready key7_641 keys8 := bundle _ _ cert7_641 path7_641 audit7_641 pass7_641
def key7_915 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 1, 8, 130, 131, 133, 1, 8, 130, 131, 133, 135, 0, 4, 5, 1, 6, 0, 5, 6, 8, 0, 11, 0, 7, 14, 0, 6, 14, 15]
def cert7_915 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1653,[5, 6, 1, 10, 0, 4, 12, 2, 13, 8, 11, 3, 9, 7],[4, 2, 7, 11, 5, 0, 1, 13, 9, 12, 3, 10, 6, 8]⟩)]
def path7_915 : List (Audit64.Path (Codec64.parse key7_915).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_915 : Quick64.row (Codec64.parse key7_915).rows (cert7_915.map Prod.fst) path7_915 = true := by decide
theorem pass7_915 : test key7_915 keys8 cert7_915 = true := by decide +kernel
theorem row7_915 : ready key7_915 keys8 := bundle _ _ cert7_915 path7_915 audit7_915 pass7_915
end Joined64
