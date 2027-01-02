import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_361 : Key := [0, 0, 4, 1, 1, 132, 1, 0, 5, 1, 4, 132, 133, 1, 4, 132, 133, 0, 0, 8, 9, 12, 1, 0, 5, 12, 14, 1, 9, 0, 6, 7, 12]
def cert7_361 : List (Raw64.Move × Ticket) := [
  (⟨4,1088,12,0,0⟩,⟨922,[1, 2, 3, 4, 8, 13, 9, 7, 0, 5, 11, 6, 12, 10],[8, 0, 1, 2, 3, 9, 11, 7, 4, 6, 13, 10, 12, 5]⟩),
  (⟨4,1152,12,0,0⟩,⟨922,[1, 2, 3, 4, 8, 13, 9, 6, 0, 5, 11, 7, 12, 10],[8, 0, 1, 2, 3, 9, 7, 11, 4, 6, 13, 10, 12, 5]⟩),
  (⟨6,128,28,0,1⟩,⟨756,[5, 14, 13, 7, 2, 3, 11, 4, 8, 12, 9, 1, 10, 6, 0],[14, 11, 4, 5, 7, 0, 13, 3, 8, 10, 12, 6, 9, 2, 1]⟩),
  (⟨4,1024,12,0,1⟩,⟨794,[8, 12, 9, 5, 1, 14, 10, 11, 13, 6, 7, 4, 0, 2, 3],[12, 4, 13, 14, 11, 3, 9, 10, 0, 2, 6, 7, 1, 8, 5]⟩),
  (⟨4,64,12,0,1⟩,⟨850,[11, 6, 12, 13, 7, 14, 5, 8, 1, 10, 9, 0, 4, 2, 3],[11, 8, 13, 14, 12, 6, 1, 4, 7, 10, 9, 0, 2, 3, 5]⟩),
  (⟨4,128,12,0,1⟩,⟨850,[11, 7, 12, 13, 6, 14, 5, 8, 1, 10, 9, 0, 4, 2, 3],[11, 8, 13, 14, 12, 6, 4, 1, 7, 10, 9, 0, 2, 3, 5]⟩),
  (⟨3,4096,4,0,1⟩,⟨480,[5, 1, 8, 4, 10, 13, 0, 9, 11, 3, 2, 6, 7, 12, 14],[6, 1, 10, 9, 3, 0, 11, 12, 2, 7, 4, 8, 13, 5, 14]⟩),
  (⟨2,4096,0,0,1⟩,⟨1583,[10, 6, 7, 4, 11, 5, 13, 12, 1, 3, 0, 9, 2, 14, 8],[10, 8, 12, 9, 3, 5, 1, 2, 14, 11, 0, 4, 7, 6, 13]⟩),
  (⟨14,5248,5340,1,0⟩,⟨1075,[14, 10, 6, 9, 0, 11, 7, 4, 8, 5, 13, 2, 3, 1, 12],[4, 13, 11, 12, 7, 9, 2, 6, 8, 3, 1, 5, 14, 10, 0]⟩),
  (⟨14,5184,5340,1,0⟩,⟨1075,[14, 10, 7, 9, 0, 11, 6, 4, 8, 5, 13, 2, 3, 1, 12],[4, 13, 11, 12, 7, 9, 6, 2, 8, 3, 1, 5, 14, 10, 0]⟩),
  (⟨14,1048,5340,1,0⟩,⟨1075,[14, 10, 2, 5, 13, 11, 3, 12, 1, 9, 0, 6, 7, 8, 4],[10, 8, 2, 6, 14, 3, 11, 12, 13, 9, 1, 5, 7, 4, 0]⟩),
  (⟨14,1044,5340,1,0⟩,⟨1075,[14, 10, 3, 5, 13, 11, 2, 12, 1, 9, 0, 6, 7, 8, 4],[10, 8, 6, 2, 14, 3, 11, 12, 13, 9, 1, 5, 7, 4, 0]⟩),
  (⟨10,4096,220,0,1⟩,⟨599,[1, 11, 14, 10, 0, 6, 7, 8, 4, 13, 5, 2, 3, 9, 12],[4, 0, 11, 12, 8, 10, 5, 6, 7, 13, 3, 1, 14, 9, 2]⟩)]
def path7_361 : List (Audit64.Path (Codec64.parse key7_361).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_361 : Quick64.row (Codec64.parse key7_361).rows (cert7_361.map Prod.fst) path7_361 = true := by decide
theorem pass7_361 : test key7_361 keys8 cert7_361 = true := by decide +kernel
theorem row7_361 : ready key7_361 keys8 := bundle _ _ cert7_361 path7_361 audit7_361 pass7_361
def key7_26 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 5, 133, 134, 135, 1, 4, 133, 134, 135, 139, 0, 4, 5, 7, 0, 5, 9, 12, 0, 4, 8, 12]
def cert7_26 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨701,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[12, 9, 10, 1, 14, 5, 0, 6, 11, 7, 4, 13, 8, 3, 2],[6, 3, 14, 13, 10, 5, 7, 9, 12, 1, 2, 8, 0, 11, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[12, 9, 10, 1, 14, 5, 0, 7, 11, 6, 4, 13, 8, 3, 2],[6, 3, 14, 13, 10, 5, 9, 7, 12, 1, 2, 8, 0, 11, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[1, 0, 7, 9, 10, 12, 6, 8, 3, 5, 14, 11, 2, 13, 4],[1, 0, 12, 8, 14, 9, 6, 2, 7, 3, 4, 11, 5, 13, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[1, 0, 6, 9, 10, 12, 7, 8, 3, 5, 14, 11, 2, 13, 4],[1, 0, 12, 8, 14, 9, 2, 6, 7, 3, 4, 11, 5, 13, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨179,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨179,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨993,[12, 9, 6, 4, 14, 1, 11, 5, 13, 2, 10, 8, 7, 0, 3],[13, 5, 9, 14, 3, 7, 2, 12, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,672,1784,1,0⟩,⟨374,[12, 2, 6, 1, 13, 9, 4, 0, 8, 3, 7, 11, 14, 10, 5],[7, 3, 1, 9, 6, 14, 2, 10, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1120,1784,1,0⟩,⟨993,[12, 9, 7, 4, 14, 1, 11, 5, 13, 2, 10, 8, 6, 0, 3],[13, 5, 9, 14, 3, 7, 12, 2, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,608,1784,1,0⟩,⟨374,[12, 2, 7, 1, 13, 9, 4, 0, 8, 3, 6, 11, 14, 10, 5],[7, 3, 1, 9, 6, 14, 10, 2, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1168,1784,1,0⟩,⟨374,[13, 2, 6, 0, 12, 10, 5, 1, 8, 3, 7, 11, 14, 9, 4],[3, 7, 1, 9, 14, 6, 2, 10, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,656,1784,1,0⟩,⟨993,[13, 10, 6, 5, 14, 0, 11, 4, 12, 2, 9, 8, 7, 1, 3],[5, 13, 9, 14, 7, 3, 2, 12, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1104,1784,1,0⟩,⟨374,[13, 2, 7, 0, 12, 10, 5, 1, 8, 3, 6, 11, 14, 9, 4],[3, 7, 1, 9, 14, 6, 10, 2, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,592,1784,1,0⟩,⟨993,[13, 10, 7, 5, 14, 0, 11, 4, 12, 2, 9, 8, 6, 1, 3],[5, 13, 9, 14, 7, 3, 12, 2, 11, 10, 1, 6, 8, 0, 4]⟩)]
def path7_26 : List (Audit64.Path (Codec64.parse key7_26).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_26 : Quick64.row (Codec64.parse key7_26).rows (cert7_26.map Prod.fst) path7_26 = true := by decide
theorem pass7_26 : test key7_26 keys8 cert7_26 = true := by decide +kernel
theorem row7_26 : ready key7_26 keys8 := bundle _ _ cert7_26 path7_26 audit7_26 pass7_26
def key7_850 : Key := [1, 1, 1, 131, 0, 6, 0, 5, 0, 7, 0, 8, 0, 8, 9, 0, 7, 10, 0, 4, 11, 12, 1, 10, 1, 9]
def cert7_850 : List (Raw64.Move × Ticket) := [
  (⟨10,2048,7,0,1⟩,⟨1093,[1, 5, 9, 6, 12, 3, 10, 2, 8, 11, 0, 7, 4],[10, 0, 7, 5, 12, 1, 3, 11, 8, 2, 6, 9, 4]⟩),
  (⟨2,0,3079,0,2⟩,⟨1576,[10, 12, 13, 2, 3, 8, 5, 1, 11, 7, 9, 4, 6, 0],[13, 7, 3, 4, 11, 6, 12, 9, 5, 10, 0, 8, 1, 2]⟩),
  (⟨1,0,3079,0,2⟩,⟨1576,[11, 12, 13, 1, 4, 7, 6, 2, 10, 8, 9, 3, 5, 0],[13, 3, 7, 11, 4, 12, 6, 5, 9, 10, 8, 0, 1, 2]⟩),
  (⟨0,0,3079,0,2⟩,⟨1808,[1, 2, 10, 11, 7, 8, 12, 13, 9, 3, 4, 5, 6, 0],[13, 0, 1, 9, 10, 11, 12, 4, 5, 8, 2, 3, 6, 7]⟩),
  (⟨12,2049,3079,1,1⟩,⟨1777,[1, 11, 2, 6, 13, 9, 8, 7, 0, 4, 10, 3, 5, 12],[8, 0, 2, 11, 9, 12, 3, 7, 6, 5, 10, 1, 13, 4]⟩),
  (⟨12,1025,3079,1,1⟩,⟨1777,[2, 10, 1, 5, 13, 9, 7, 8, 0, 3, 11, 4, 6, 12],[8, 2, 0, 9, 11, 3, 12, 6, 7, 5, 1, 10, 13, 4]⟩),
  (⟨12,5,3079,1,1⟩,⟨1777,[10, 2, 11, 4, 13, 9, 7, 8, 0, 6, 1, 5, 3, 12],[8, 10, 1, 12, 3, 11, 9, 6, 7, 5, 0, 2, 13, 4]⟩),
  (⟨12,3,3079,1,1⟩,⟨1777,[11, 1, 10, 3, 13, 9, 8, 7, 0, 5, 2, 6, 4, 12],[8, 1, 10, 3, 12, 9, 11, 7, 6, 5, 2, 0, 13, 4]⟩),
  (⟨11,0,3079,0,2⟩,⟨1576,[1, 12, 13, 11, 5, 7, 3, 10, 2, 8, 9, 6, 4, 0],[13, 0, 8, 6, 12, 4, 11, 5, 9, 10, 7, 3, 1, 2]⟩),
  (⟨10,0,3079,0,2⟩,⟨1576,[2, 12, 13, 10, 6, 8, 4, 11, 1, 7, 9, 5, 3, 0],[13, 8, 0, 12, 6, 11, 4, 9, 5, 10, 3, 7, 1, 2]⟩),
  (⟨12,2048,3079,1,2⟩,⟨1767,[10, 1, 0, 7, 9, 12, 11, 8, 4, 3, 2, 13, 14, 5, 6],[2, 1, 10, 9, 8, 13, 14, 3, 7, 4, 0, 6, 5, 11, 12]⟩),
  (⟨12,1024,3079,1,2⟩,⟨1767,[11, 2, 0, 8, 9, 12, 10, 7, 3, 4, 1, 13, 14, 6, 5],[2, 10, 1, 8, 9, 14, 13, 7, 3, 4, 6, 0, 5, 11, 12]⟩),
  (⟨12,4,3079,1,2⟩,⟨1767,[1, 10, 0, 8, 9, 12, 2, 7, 6, 5, 11, 13, 14, 3, 4],[2, 0, 6, 13, 14, 9, 8, 7, 3, 4, 1, 10, 5, 11, 12]⟩),
  (⟨12,2,3079,1,2⟩,⟨1767,[2, 11, 0, 7, 9, 12, 1, 8, 5, 6, 10, 13, 14, 4, 3],[2, 6, 0, 14, 13, 8, 9, 3, 7, 4, 10, 1, 5, 11, 12]⟩),
  (⟨12,1,3079,1,2⟩,⟨1379,[0, 12, 9, 3, 4, 5, 6, 13, 14, 1, 2, 10, 11, 7, 8],[0, 9, 10, 3, 4, 5, 6, 13, 14, 2, 11, 12, 1, 7, 8]⟩)]
def path7_850 : List (Audit64.Path (Codec64.parse key7_850).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_850 : Quick64.row (Codec64.parse key7_850).rows (cert7_850.map Prod.fst) path7_850 = true := by decide
theorem pass7_850 : test key7_850 keys8 cert7_850 = true := by decide +kernel
theorem row7_850 : ready key7_850 keys8 := bundle _ _ cert7_850 path7_850 audit7_850 pass7_850
def key7_407 : Key := [0, 1, 0, 0, 5, 1, 6, 1, 131, 0, 7, 9, 1, 135, 0, 6, 7, 0, 10, 11, 1, 4, 0, 4, 6, 13, 1, 4, 12]
def cert7_407 : List (Raw64.Move × Ticket) := [
  (⟨12,128,0,0,0⟩,⟨19,[0, 9, 2, 6, 7, 4, 11, 12, 8, 5, 1, 3, 10],[0, 10, 2, 11, 5, 9, 3, 4, 8, 1, 12, 6, 7]⟩),
  (⟨12,0,0,0,1⟩,⟨150,[8, 11, 2, 1, 7, 10, 13, 3, 9, 4, 5, 6, 0, 12],[12, 3, 2, 7, 9, 10, 11, 4, 0, 8, 5, 1, 13, 6]⟩)]
def path7_407 : List (Audit64.Path (Codec64.parse key7_407).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_407 : Quick64.row (Codec64.parse key7_407).rows (cert7_407.map Prod.fst) path7_407 = true := by decide
theorem pass7_407 : test key7_407 keys8 cert7_407 = true := by decide +kernel
theorem row7_407 : ready key7_407 keys8 := bundle _ _ cert7_407 path7_407 audit7_407 pass7_407
def key7_823 : Key := [1, 1, 1, 0, 1, 1, 0, 0, 4, 10, 0, 9, 10, 0, 8, 10, 1, 7, 11, 0, 5, 7, 12, 0, 6, 7, 13]
def cert7_823 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨612,[9, 12, 0, 1, 3, 6, 7, 11, 5, 2, 4, 8, 10],[2, 3, 9, 4, 10, 8, 5, 6, 11, 0, 12, 7, 1]⟩),
  (⟨10,16,0,0,0⟩,⟨612,[8, 11, 0, 2, 3, 6, 7, 12, 4, 1, 5, 9, 10],[2, 9, 3, 4, 8, 10, 5, 6, 0, 11, 12, 1, 7]⟩),
  (⟨10,1,0,0,0⟩,⟨197,[3, 6, 8, 9, 11, 12, 7, 10, 0, 1, 2, 4, 5],[8, 9, 10, 0, 11, 12, 1, 6, 2, 3, 7, 4, 5]⟩),
  (⟨10,0,0,0,1⟩,⟨5,[7, 8, 9, 10, 11, 12, 3, 6, 0, 1, 2, 4, 5, 13],[8, 9, 10, 6, 11, 12, 7, 0, 1, 2, 3, 4, 5, 13]⟩)]
def path7_823 : List (Audit64.Path (Codec64.parse key7_823).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_823 : Quick64.row (Codec64.parse key7_823).rows (cert7_823.map Prod.fst) path7_823 = true := by decide
theorem pass7_823 : test key7_823 keys8 cert7_823 = true := by decide +kernel
theorem row7_823 : ready key7_823 keys8 := bundle _ _ cert7_823 path7_823 audit7_823 pass7_823
def key7_722 : Key := [1, 0, 1, 5, 1, 0, 5, 0, 5, 1, 132, 133, 0, 7, 9, 0, 8, 10, 1, 133, 136, 0, 8, 11, 13, 0, 4, 12, 1, 9, 15, 136]
def cert7_722 : List (Raw64.Move × Ticket) := [
  (⟨12,512,0,0,0⟩,⟨1330,[9, 8, 3, 1, 6, 7, 2, 0, 12, 5, 4, 11, 10],[7, 3, 6, 2, 10, 9, 4, 5, 1, 0, 12, 11, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨355,[1, 8, 2, 10, 0, 9, 5, 11, 6, 12, 13, 7, 4, 3],[4, 0, 2, 13, 12, 6, 8, 11, 1, 5, 3, 7, 9, 10]⟩)]
def path7_722 : List (Audit64.Path (Codec64.parse key7_722).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_722 : Quick64.row (Codec64.parse key7_722).rows (cert7_722.map Prod.fst) path7_722 = true := by decide
theorem pass7_722 : test key7_722 keys8 cert7_722 = true := by decide +kernel
theorem row7_722 : ready key7_722 keys8 := bundle _ _ cert7_722 path7_722 audit7_722 pass7_722
def key7_447 : Key := [0, 1, 0, 4, 0, 5, 0, 4, 7, 1, 1, 0, 6, 9, 1, 4, 131, 135, 0, 7, 11, 1, 13, 131, 138, 1, 8, 138, 0, 6, 10, 14]
def cert7_447 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨804,[0, 13, 4, 8, 1, 2, 3, 9, 6, 5, 11, 12, 10, 7],[0, 4, 5, 6, 2, 9, 8, 13, 3, 7, 12, 10, 11, 1]⟩)]
def path7_447 : List (Audit64.Path (Codec64.parse key7_447).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_447 : Quick64.row (Codec64.parse key7_447).rows (cert7_447.map Prod.fst) path7_447 = true := by decide
theorem pass7_447 : test key7_447 keys8 cert7_447 = true := by decide +kernel
theorem row7_447 : ready key7_447 keys8 := bundle _ _ cert7_447 path7_447 audit7_447 pass7_447
def key7_159 : Key := [0, 0, 1, 1, 1, 133, 0, 7, 8, 1, 133, 134, 0, 5, 9, 1, 4, 136, 0, 4, 6, 0, 4, 5, 10, 0, 5, 11, 1, 13, 15, 133, 134, 136]
def cert7_159 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨24,[0, 5, 1, 7, 11, 10, 3, 4, 9, 2, 6, 8, 12, 13],[0, 2, 9, 6, 7, 1, 10, 3, 11, 8, 5, 4, 12, 13]⟩)]
def path7_159 : List (Audit64.Path (Codec64.parse key7_159).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_159 : Quick64.row (Codec64.parse key7_159).rows (cert7_159.map Prod.fst) path7_159 = true := by decide
theorem pass7_159 : test key7_159 keys8 cert7_159 = true := by decide +kernel
theorem row7_159 : ready key7_159 keys8 := bundle _ _ cert7_159 path7_159 audit7_159 pass7_159
def key7_617 : Key := [1, 0, 0, 0, 6, 0, 6, 1, 130, 1, 1, 5, 130, 1, 7, 130, 135, 137, 0, 5, 7, 9, 0, 4, 5, 8, 1, 6, 130, 0, 8, 10, 12]
def cert7_617 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨804,[10, 13, 1, 0, 5, 4, 9, 3, 6, 11, 7, 12, 8, 2],[3, 2, 13, 7, 5, 4, 8, 10, 12, 6, 0, 9, 11, 1]⟩)]
def path7_617 : List (Audit64.Path (Codec64.parse key7_617).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_617 : Quick64.row (Codec64.parse key7_617).rows (cert7_617.map Prod.fst) path7_617 = true := by decide
theorem pass7_617 : test key7_617 keys8 cert7_617 = true := by decide +kernel
theorem row7_617 : ready key7_617 keys8 := bundle _ _ cert7_617 path7_617 audit7_617 pass7_617
def key7_198 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 5, 8, 0, 5, 0, 5, 10, 1, 4, 10, 132, 133, 134, 1, 4, 11, 132, 133, 134, 0, 4, 9, 0, 6, 7, 14]
def cert7_198 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1654,[2, 3, 6, 5, 9, 11, 0, 7, 1, 8, 12, 10, 4],[6, 8, 0, 1, 12, 3, 2, 7, 9, 4, 11, 5, 10]⟩)]
def path7_198 : List (Audit64.Path (Codec64.parse key7_198).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_198 : Quick64.row (Codec64.parse key7_198).rows (cert7_198.map Prod.fst) path7_198 = true := by decide
theorem pass7_198 : test key7_198 keys8 cert7_198 = true := by decide +kernel
theorem row7_198 : ready key7_198 keys8 := bundle _ _ cert7_198 path7_198 audit7_198 pass7_198
def key7_663 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 10, 0, 5, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 14, 0, 12, 15, 16]
def cert7_663 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 7, 11, 6, 5, 3, 10, 4, 9, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 3, 1, 0, 8, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 11, 1, 10, 12, 7, 2, 8, 3, 14, 0, 13, 4, 6, 5],[10, 2, 6, 8, 12, 14, 13, 5, 7, 0, 3, 1, 4, 11, 9]⟩)]
def path7_663 : List (Audit64.Path (Codec64.parse key7_663).rows) := []
theorem audit7_663 : Quick64.row (Codec64.parse key7_663).rows (cert7_663.map Prod.fst) path7_663 = true := by decide
theorem pass7_663 : test key7_663 keys8 cert7_663 = true := by decide +kernel
theorem row7_663 : ready key7_663 keys8 := bundle _ _ cert7_663 path7_663 audit7_663 pass7_663
def key7_945 : Key := [1, 1, 130, 1, 130, 131, 0, 4, 1, 1, 130, 131, 132, 1, 130, 131, 132, 135, 0, 10, 0, 7, 11, 0, 9, 0, 11, 12, 13, 0, 5, 6, 13, 0, 7, 8, 9]
def cert7_945 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨973,[9, 1, 2, 13, 5, 10, 11, 4, 8, 3, 12, 6, 0, 7],[12, 1, 2, 9, 7, 4, 11, 13, 8, 0, 5, 6, 10, 3]⟩)]
def path7_945 : List (Audit64.Path (Codec64.parse key7_945).rows) := [⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_945 : Quick64.row (Codec64.parse key7_945).rows (cert7_945.map Prod.fst) path7_945 = true := by decide
theorem pass7_945 : test key7_945 keys8 cert7_945 = true := by decide +kernel
theorem row7_945 : ready key7_945 keys8 := bundle _ _ cert7_945 path7_945 audit7_945 pass7_945
end Joined64
