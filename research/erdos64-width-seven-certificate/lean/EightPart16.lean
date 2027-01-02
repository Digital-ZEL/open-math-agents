import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_600 : Key := [1, 0, 0, 0, 5, 0, 4, 6, 0, 8, 1, 0, 5, 6, 0, 7, 9, 10, 1, 9, 1, 7, 130, 1, 6, 140, 1, 5, 140, 141, 1, 11, 140, 141, 142]
def cert7_600 : List (Raw64.Move × Ticket) := [
  (⟨6,10240,1,0,0⟩,⟨1530,[9, 12, 4, 13, 11, 1, 0, 5, 3, 8, 2, 10, 7, 6],[6, 5, 10, 8, 2, 7, 13, 12, 9, 0, 11, 4, 1, 3]⟩),
  (⟨9,12288,65,0,0⟩,⟨1630,[10, 11, 4, 8, 5, 1, 7, 0, 6, 2, 3, 12, 13, 9],[7, 5, 9, 10, 2, 4, 8, 6, 3, 13, 0, 1, 11, 12]⟩),
  (⟨6,2048,1,0,1⟩,⟨1841,[12, 11, 13, 10, 1, 2, 5, 7, 8, 4, 3, 6, 14, 0, 9],[13, 4, 5, 10, 9, 6, 11, 7, 8, 14, 3, 1, 0, 2, 12]⟩),
  (⟨6,8192,1,0,1⟩,⟨1331,[0, 8, 11, 7, 9, 14, 1, 6, 2, 5, 13, 4, 10, 12, 3],[0, 6, 8, 14, 11, 9, 7, 3, 1, 4, 12, 2, 13, 10, 5]⟩),
  (⟨0,4096,0,0,1⟩,⟨885,[5, 10, 6, 9, 4, 11, 8, 14, 1, 12, 7, 0, 13, 3, 2],[11, 8, 14, 13, 4, 0, 2, 10, 6, 3, 1, 5, 9, 12, 7]⟩),
  (⟨14,14336,15937,1,0⟩,⟨1864,[0, 10, 11, 12, 14, 13, 6, 9, 5, 8, 1, 2, 3, 4, 7],[0, 10, 11, 12, 13, 8, 6, 14, 9, 7, 1, 2, 3, 5, 4]⟩),
  (⟨14,13312,15937,1,0⟩,⟨1845,[6, 11, 10, 13, 14, 12, 0, 9, 4, 5, 3, 7, 2, 8, 1],[6, 14, 12, 10, 8, 9, 0, 11, 13, 7, 2, 1, 5, 3, 4]⟩),
  (⟨14,5184,15937,1,0⟩,⟨1862,[9, 13, 6, 12, 14, 10, 0, 11, 2, 4, 1, 8, 5, 7, 3],[6, 10, 8, 14, 9, 12, 2, 13, 11, 0, 5, 7, 3, 1, 4]⟩),
  (⟨14,1600,15937,1,0⟩,⟨1852,[0, 12, 9, 10, 14, 6, 11, 13, 2, 7, 3, 5, 1, 4, 8],[0, 12, 8, 10, 13, 11, 5, 9, 14, 2, 3, 6, 1, 7, 4]⟩),
  (⟨14,10241,15937,1,0⟩,⟨1857,[9, 12, 0, 13, 14, 11, 6, 10, 3, 8, 4, 7, 1, 5, 2],[2, 12, 14, 8, 10, 13, 6, 11, 9, 0, 7, 5, 1, 3, 4]⟩),
  (⟨14,2561,15937,1,0⟩,⟨1863,[6, 13, 9, 11, 14, 0, 10, 12, 1, 3, 2, 5, 7, 8, 4],[5, 8, 10, 9, 14, 11, 0, 12, 13, 2, 6, 3, 7, 1, 4]⟩),
  (⟨14,577,15937,1,0⟩,⟨1846,[10, 11, 0, 6, 14, 9, 12, 13, 1, 7, 4, 8, 2, 3, 5],[2, 8, 12, 13, 10, 14, 3, 9, 11, 5, 0, 1, 6, 7, 4]⟩),
  (⟨9,4096,65,0,1⟩,⟨1205,[10, 2, 7, 8, 4, 12, 1, 11, 0, 13, 3, 6, 9, 5, 14],[8, 6, 1, 10, 4, 13, 11, 2, 3, 12, 0, 7, 5, 9, 14]⟩),
  (⟨9,8192,65,0,1⟩,⟨1205,[11, 3, 1, 4, 8, 13, 7, 10, 6, 12, 2, 0, 9, 5, 14],[11, 2, 10, 1, 3, 13, 8, 6, 4, 12, 7, 0, 9, 5, 14]⟩)]
def path7_600 : List (Audit64.Path (Codec64.parse key7_600).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_600 : Quick64.row (Codec64.parse key7_600).rows (cert7_600.map Prod.fst) path7_600 = true := by decide
theorem pass7_600 : test key7_600 keys8 cert7_600 = true := by decide +kernel
theorem row7_600 : ready key7_600 keys8 := bundle _ _ cert7_600 path7_600 audit7_600 pass7_600
def key7_745 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 6, 0, 0, 4, 9, 1, 5, 130, 132, 133, 134, 0, 5, 11, 0, 5, 10, 13, 0, 7, 8, 9, 1, 10, 1, 10]
def cert7_745 : List (Raw64.Move × Ticket) := [
  (⟨0,4096,0,0,1⟩,⟨1794,[3, 4, 8, 13, 1, 0, 6, 10, 9, 11, 12, 14, 7, 5, 2],[5, 4, 14, 0, 1, 13, 6, 12, 2, 8, 7, 9, 10, 3, 11]⟩),
  (⟨0,8192,0,0,1⟩,⟨1794,[3, 4, 8, 12, 1, 0, 6, 10, 9, 11, 13, 14, 7, 5, 2],[5, 4, 14, 0, 1, 13, 6, 12, 2, 8, 7, 9, 3, 10, 11]⟩),
  (⟨14,21,12573,1,0⟩,⟨49,[6, 14, 5, 7, 8, 3, 9, 2, 4, 12, 13, 10, 1, 0, 11],[13, 12, 7, 5, 8, 2, 0, 3, 4, 6, 11, 14, 9, 10, 1]⟩),
  (⟨14,13,12573,1,0⟩,⟨49,[6, 14, 5, 7, 8, 4, 9, 2, 3, 12, 13, 10, 1, 0, 11],[13, 12, 7, 8, 5, 2, 0, 3, 4, 6, 11, 14, 9, 10, 1]⟩),
  (⟨12,8192,285,0,1⟩,⟨777,[1, 0, 9, 12, 5, 6, 13, 3, 4, 11, 14, 10, 8, 2, 7],[1, 0, 13, 7, 8, 4, 5, 14, 12, 2, 11, 9, 3, 6, 10]⟩),
  (⟨8,4096,29,0,1⟩,⟨1562,[12, 14, 13, 7, 11, 9, 8, 5, 0, 6, 10, 3, 4, 2, 1],[8, 14, 13, 11, 12, 7, 9, 3, 6, 5, 10, 4, 0, 2, 1]⟩),
  (⟨8,8192,29,0,1⟩,⟨1562,[13, 14, 12, 7, 11, 9, 8, 5, 0, 6, 10, 3, 4, 2, 1],[8, 14, 13, 11, 12, 7, 9, 3, 6, 5, 10, 4, 2, 0, 1]⟩)]
def path7_745 : List (Audit64.Path (Codec64.parse key7_745).rows) := [⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_745 : Quick64.row (Codec64.parse key7_745).rows (cert7_745.map Prod.fst) path7_745 = true := by decide
theorem pass7_745 : test key7_745 keys8 cert7_745 = true := by decide +kernel
theorem row7_745 : ready key7_745 keys8 := bundle _ _ cert7_745 path7_745 audit7_745 pass7_745
def key7_164 : Key := [0, 0, 1, 1, 4, 132, 1, 5, 0, 4, 5, 1, 133, 1, 133, 136, 0, 6, 0, 10, 11, 0, 4, 12, 13, 0, 5, 9, 12]
def cert7_164 : List (Raw64.Move × Ticket) := [
  (⟨7,0,220,0,2⟩,⟨1297,[4, 10, 12, 13, 9, 2, 3, 1, 7, 0, 8, 6, 5, 11],[9, 7, 5, 6, 0, 12, 11, 8, 10, 4, 1, 13, 2, 3]⟩),
  (⟨6,0,220,0,2⟩,⟨1297,[4, 10, 12, 13, 9, 2, 3, 1, 6, 0, 8, 7, 5, 11],[9, 7, 5, 6, 0, 12, 8, 11, 10, 4, 1, 13, 2, 3]⟩),
  (⟨4,0,220,0,2⟩,⟨854,[10, 12, 13, 9, 0, 8, 5, 11, 6, 7, 1, 4, 2, 3],[4, 10, 12, 13, 11, 6, 8, 9, 5, 3, 0, 7, 1, 2]⟩),
  (⟨3,0,220,0,2⟩,⟨285,[1, 0, 12, 13, 9, 11, 3, 6, 7, 2, 4, 8, 5, 10],[1, 0, 9, 6, 10, 12, 7, 8, 11, 4, 13, 5, 2, 3]⟩),
  (⟨2,0,220,0,2⟩,⟨285,[1, 8, 12, 13, 9, 5, 2, 6, 7, 3, 4, 0, 11, 10],[11, 0, 6, 9, 10, 5, 7, 8, 1, 4, 13, 12, 2, 3]⟩),
  (⟨12,136,220,1,1⟩,⟨325,[12, 5, 4, 2, 13, 11, 9, 0, 10, 3, 8, 1, 6, 7],[7, 11, 3, 9, 2, 1, 12, 13, 10, 6, 8, 5, 0, 4]⟩),
  (⟨12,72,220,1,1⟩,⟨325,[12, 5, 4, 2, 13, 11, 9, 0, 10, 3, 8, 1, 7, 6],[7, 11, 3, 9, 2, 1, 13, 12, 10, 6, 8, 5, 0, 4]⟩),
  (⟨12,132,220,1,1⟩,⟨325,[12, 11, 4, 3, 13, 5, 9, 8, 10, 2, 0, 1, 6, 7],[10, 11, 9, 3, 2, 5, 12, 13, 7, 6, 8, 1, 0, 4]⟩),
  (⟨12,68,220,1,1⟩,⟨325,[12, 11, 4, 3, 13, 5, 9, 8, 10, 2, 0, 1, 7, 6],[10, 11, 9, 3, 2, 5, 13, 12, 7, 6, 8, 1, 0, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨132,[9, 1, 10, 2, 3, 4, 0, 8, 12, 6, 5, 11, 13, 14, 7],[6, 1, 3, 4, 5, 10, 9, 14, 7, 0, 2, 11, 8, 12, 13]⟩),
  (⟨12,64,220,1,2⟩,⟨132,[9, 1, 10, 2, 3, 4, 0, 8, 12, 7, 5, 11, 13, 14, 6],[6, 1, 3, 4, 5, 10, 14, 9, 7, 0, 2, 11, 8, 12, 13]⟩),
  (⟨12,16,220,1,2⟩,⟨1501,[13, 14, 10, 0, 8, 4, 1, 6, 7, 9, 12, 2, 3, 5, 11],[3, 6, 11, 12, 5, 13, 7, 8, 4, 9, 2, 14, 10, 0, 1]⟩),
  (⟨12,8,220,1,2⟩,⟨1881,[2, 6, 7, 4, 3, 9, 11, 0, 5, 10, 12, 13, 14, 1, 8],[7, 13, 0, 4, 3, 8, 1, 2, 14, 5, 9, 6, 10, 11, 12]⟩),
  (⟨12,4,220,1,2⟩,⟨1881,[3, 6, 7, 4, 2, 9, 5, 8, 11, 10, 12, 13, 14, 1, 0],[14, 13, 4, 0, 3, 6, 1, 2, 7, 5, 9, 8, 10, 11, 12]⟩)]
def path7_164 : List (Audit64.Path (Codec64.parse key7_164).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_164 : Quick64.row (Codec64.parse key7_164).rows (cert7_164.map Prod.fst) path7_164 = true := by decide
theorem pass7_164 : test key7_164 keys8 cert7_164 = true := by decide +kernel
theorem row7_164 : ready key7_164 keys8 := bundle _ _ cert7_164 path7_164 audit7_164 pass7_164
def key7_81 : Key := [0, 0, 0, 5, 0, 4, 6, 0, 1, 5, 1, 4, 0, 4, 5, 9, 1, 7, 1, 8, 136, 1, 8, 136, 139, 0, 6, 8, 1, 15, 136, 138, 139, 140]
def cert7_81 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨826,[11, 8, 5, 3, 2, 6, 4, 0, 7, 1, 12, 9, 10],[7, 9, 4, 3, 6, 2, 5, 8, 1, 11, 12, 0, 10]⟩),
  (⟨5,0,0,0,1⟩,⟨911,[5, 6, 13, 12, 3, 8, 7, 9, 10, 0, 2, 1, 11, 4],[9, 11, 10, 4, 13, 0, 1, 6, 5, 7, 8, 12, 3, 2]⟩)]
def path7_81 : List (Audit64.Path (Codec64.parse key7_81).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_81 : Quick64.row (Codec64.parse key7_81).rows (cert7_81.map Prod.fst) path7_81 = true := by decide
theorem pass7_81 : test key7_81 keys8 cert7_81 = true := by decide +kernel
theorem row7_81 : ready key7_81 keys8 := bundle _ _ cert7_81 path7_81 audit7_81 pass7_81
def key7_618 : Key := [1, 0, 0, 0, 6, 1, 6, 7, 0, 0, 4, 5, 9, 1, 9, 130, 1, 9, 130, 137, 0, 5, 6, 0, 5, 7, 1, 13, 130, 137, 138, 1, 14, 130, 137, 138, 141]
def cert7_618 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨1089,[0, 9, 10, 5, 4, 1, 2, 3, 6, 11, 12, 7, 8],[0, 5, 6, 7, 4, 3, 8, 11, 12, 1, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨6,[9, 10, 5, 2, 3, 0, 11, 12, 7, 8, 6, 4, 13, 1],[5, 13, 3, 4, 11, 2, 10, 8, 9, 0, 1, 6, 7, 12]⟩)]
def path7_618 : List (Audit64.Path (Codec64.parse key7_618).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_618 : Quick64.row (Codec64.parse key7_618).rows (cert7_618.map Prod.fst) path7_618 = true := by decide
theorem pass7_618 : test key7_618 keys8 cert7_618 = true := by decide +kernel
theorem row7_618 : ready key7_618 keys8 := bundle _ _ cert7_618 path7_618 audit7_618 pass7_618
def key7_391 : Key := [0, 0, 4, 1, 5, 0, 6, 1, 5, 1, 0, 7, 8, 0, 4, 1, 0, 4, 10, 12, 1, 11, 134, 138, 0, 7, 9, 11]
def cert7_391 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1722,[8, 10, 9, 12, 5, 7, 1, 3, 11, 2, 0, 4, 6],[10, 6, 9, 7, 11, 4, 12, 5, 0, 2, 1, 8, 3]⟩)]
def path7_391 : List (Audit64.Path (Codec64.parse key7_391).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_391 : Quick64.row (Codec64.parse key7_391).rows (cert7_391.map Prod.fst) path7_391 = true := by decide
theorem pass7_391 : test key7_391 keys8 cert7_391 = true := by decide +kernel
theorem row7_391 : ready key7_391 keys8 := bundle _ _ cert7_391 path7_391 audit7_391 pass7_391
def key7_194 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 4, 1, 9, 132, 133, 0, 9, 1, 5, 11, 132, 133, 0, 5, 8, 0, 4, 6, 7, 0, 4, 5, 13, 1, 11]
def cert7_194 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨769,[11, 4, 10, 2, 3, 6, 1, 5, 7, 12, 8, 9, 13, 0],[13, 6, 3, 4, 1, 7, 5, 8, 10, 11, 2, 0, 9, 12]⟩)]
def path7_194 : List (Audit64.Path (Codec64.parse key7_194).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_194 : Quick64.row (Codec64.parse key7_194).rows (cert7_194.map Prod.fst) path7_194 = true := by decide
theorem pass7_194 : test key7_194 keys8 cert7_194 = true := by decide +kernel
theorem row7_194 : ready key7_194 keys8 := bundle _ _ cert7_194 path7_194 audit7_194 pass7_194
def key7_794 : Key := [1, 1, 0, 1, 0, 0, 6, 0, 7, 8, 0, 6, 8, 0, 4, 5, 9, 0, 6, 9, 10, 1, 8, 11]
def cert7_794 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨90,[7, 8, 10, 4, 9, 5, 11, 0, 1, 3, 2, 6],[7, 8, 10, 9, 3, 5, 11, 0, 1, 4, 2, 6]⟩)]
def path7_794 : List (Audit64.Path (Codec64.parse key7_794).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_794 : Quick64.row (Codec64.parse key7_794).rows (cert7_794.map Prod.fst) path7_794 = true := by decide
theorem pass7_794 : test key7_794 keys8 cert7_794 = true := by decide +kernel
theorem row7_794 : ready key7_794 keys8 := bundle _ _ cert7_794 path7_794 audit7_794 pass7_794
def key7_518 : Key := [0, 1, 1, 131, 0, 1, 131, 132, 1, 131, 132, 134, 0, 7, 8, 0, 4, 10, 1, 7, 131, 132, 135, 0, 4, 5, 6, 1, 0, 4, 7, 9, 0, 11, 12, 14]
def cert7_518 : List (Raw64.Move × Ticket) := [
  (⟨8,1024,0,0,0⟩,⟨1017,[6, 4, 9, 11, 12, 0, 7, 3, 8, 10, 5, 1, 2],[5, 11, 12, 7, 1, 10, 0, 6, 8, 2, 9, 3, 4]⟩),
  (⟨8,0,0,0,1⟩,⟨403,[0, 9, 12, 6, 8, 5, 1, 2, 3, 13, 11, 10, 4, 7],[0, 6, 7, 8, 12, 5, 3, 13, 4, 1, 11, 10, 2, 9]⟩)]
def path7_518 : List (Audit64.Path (Codec64.parse key7_518).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_518 : Quick64.row (Codec64.parse key7_518).rows (cert7_518.map Prod.fst) path7_518 = true := by decide
theorem pass7_518 : test key7_518 keys8 cert7_518 = true := by decide +kernel
theorem row7_518 : ready key7_518 keys8 := bundle _ _ cert7_518 path7_518 audit7_518 pass7_518
def key7_108 : Key := [0, 0, 0, 5, 1, 5, 0, 5, 1, 133, 1, 6, 133, 135, 1, 6, 133, 135, 136, 0, 4, 8, 1, 4, 0, 4, 12, 1, 14, 133, 135, 136, 137, 0, 8, 9, 15]
def cert7_108 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨8,[11, 8, 1, 10, 9, 6, 7, 5, 3, 4, 2, 12, 0, 13],[12, 2, 10, 8, 9, 7, 5, 6, 1, 4, 3, 0, 11, 13]⟩)]
def path7_108 : List (Audit64.Path (Codec64.parse key7_108).rows) := [⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_108 : Quick64.row (Codec64.parse key7_108).rows (cert7_108.map Prod.fst) path7_108 = true := by decide
theorem pass7_108 : test key7_108 keys8 cert7_108 = true := by decide +kernel
theorem row7_108 : ready key7_108 keys8 := bundle _ _ cert7_108 path7_108 audit7_108 pass7_108
def key7_539 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 5, 0, 6, 7, 1, 0, 7, 0, 4, 9, 0, 12, 1, 4, 11, 131, 132, 133, 1, 13, 131, 132, 133, 140, 1, 13, 131, 132, 133, 140, 141, 0, 8, 10, 11]
def cert7_539 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1076,[4, 1, 10, 13, 5, 3, 0, 11, 12, 6, 9, 14, 7, 8, 2],[6, 1, 14, 5, 0, 4, 9, 12, 13, 10, 2, 7, 8, 3, 11]⟩)]
def path7_539 : List (Audit64.Path (Codec64.parse key7_539).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_539 : Quick64.row (Codec64.parse key7_539).rows (cert7_539.map Prod.fst) path7_539 = true := by decide
theorem pass7_539 : test key7_539 keys8 cert7_539 = true := by decide +kernel
theorem row7_539 : ready key7_539 keys8 := bundle _ _ cert7_539 path7_539 audit7_539 pass7_539
def key7_873 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 6, 12, 0, 5, 12, 0, 7, 13, 14, 0, 8, 13, 15]
def cert7_873 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨331,[7, 9, 1, 2, 6, 5, 10, 11, 12, 13, 8, 14, 3, 4, 0],[14, 2, 3, 12, 13, 5, 4, 0, 10, 1, 6, 7, 8, 9, 11]⟩)]
def path7_873 : List (Audit64.Path (Codec64.parse key7_873).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_873 : Quick64.row (Codec64.parse key7_873).rows (cert7_873.map Prod.fst) path7_873 = true := by decide
theorem pass7_873 : test key7_873 keys8 cert7_873 = true := by decide +kernel
theorem row7_873 : ready key7_873 keys8 := bundle _ _ cert7_873 path7_873 audit7_873 pass7_873
end Joined64
