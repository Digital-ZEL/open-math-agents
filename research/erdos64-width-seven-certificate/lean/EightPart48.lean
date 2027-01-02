import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_355 : Key := [0, 0, 4, 1, 1, 132, 0, 4, 0, 5, 6, 0, 5, 7, 9, 1, 1, 0, 4, 1, 13, 0, 11, 12, 13, 1, 8, 132, 133, 1, 8, 132, 133, 142]
def cert7_355 : List (Raw64.Move × Ticket) := [
  (⟨7,4352,12,0,0⟩,⟨1536,[8, 10, 11, 7, 0, 12, 13, 9, 1, 2, 3, 4, 5, 6],[4, 8, 9, 10, 11, 12, 13, 3, 0, 7, 1, 2, 5, 6]⟩),
  (⟨7,8448,12,0,0⟩,⟨1536,[8, 10, 11, 7, 0, 13, 12, 9, 1, 2, 3, 4, 5, 6],[4, 8, 9, 10, 11, 12, 13, 3, 0, 7, 1, 2, 6, 5]⟩),
  (⟨7,256,12,0,1⟩,⟨1700,[2, 3, 9, 14, 0, 7, 8, 12, 13, 4, 5, 6, 1, 10, 11],[4, 12, 0, 1, 9, 10, 11, 5, 6, 2, 13, 14, 7, 8, 3]⟩),
  (⟨7,4096,12,0,1⟩,⟨1433,[12, 4, 8, 7, 14, 10, 1, 2, 3, 11, 5, 6, 9, 0, 13],[13, 6, 7, 8, 1, 10, 11, 3, 2, 12, 5, 9, 0, 14, 4]⟩),
  (⟨7,8192,12,0,1⟩,⟨1433,[13, 4, 8, 7, 14, 10, 1, 2, 3, 11, 5, 6, 9, 0, 12],[13, 6, 7, 8, 1, 10, 11, 3, 2, 12, 5, 9, 14, 0, 4]⟩),
  (⟨3,1024,4,0,1⟩,⟨1277,[10, 5, 14, 3, 2, 0, 12, 13, 9, 7, 8, 11, 4, 6, 1],[5, 14, 4, 3, 12, 1, 13, 9, 10, 8, 0, 11, 6, 7, 2]⟩),
  (⟨2,1024,0,0,1⟩,⟨1467,[10, 14, 5, 0, 3, 9, 6, 11, 1, 2, 4, 7, 8, 12, 13],[3, 8, 9, 4, 10, 2, 6, 11, 12, 5, 0, 7, 13, 14, 1]⟩),
  (⟨14,9472,13708,1,0⟩,⟨637,[5, 6, 13, 10, 11, 1, 14, 7, 0, 2, 3, 4, 12, 8, 9],[8, 5, 9, 10, 11, 0, 1, 7, 13, 14, 3, 4, 12, 2, 6]⟩),
  (⟨14,5376,13708,1,0⟩,⟨637,[5, 6, 12, 10, 11, 1, 14, 7, 0, 2, 3, 4, 13, 8, 9],[8, 5, 9, 10, 11, 0, 1, 7, 13, 14, 3, 4, 2, 12, 6]⟩),
  (⟨14,9344,13708,1,0⟩,⟨637,[5, 6, 13, 10, 11, 1, 14, 8, 0, 2, 3, 4, 12, 7, 9],[8, 5, 9, 10, 11, 0, 1, 13, 7, 14, 3, 4, 12, 2, 6]⟩),
  (⟨14,5248,13708,1,0⟩,⟨637,[5, 6, 12, 10, 11, 1, 14, 8, 0, 2, 3, 4, 13, 7, 9],[8, 5, 9, 10, 11, 0, 1, 13, 7, 14, 3, 4, 2, 12, 6]⟩),
  (⟨10,4096,396,0,1⟩,⟨1033,[4, 12, 5, 6, 14, 7, 8, 2, 3, 0, 1, 9, 11, 13, 10],[9, 10, 7, 8, 0, 2, 3, 5, 6, 11, 14, 12, 1, 13, 4]⟩),
  (⟨10,8192,396,0,1⟩,⟨1033,[4, 13, 5, 6, 14, 7, 8, 2, 3, 0, 1, 9, 11, 12, 10],[9, 10, 7, 8, 0, 2, 3, 5, 6, 11, 14, 12, 13, 1, 4]⟩),
  (⟨8,4096,140,0,1⟩,⟨482,[5, 6, 11, 12, 10, 7, 1, 8, 9, 0, 14, 13, 2, 3, 4],[9, 6, 12, 13, 14, 0, 1, 5, 7, 8, 4, 2, 3, 11, 10]⟩),
  (⟨8,8192,140,0,1⟩,⟨482,[5, 6, 11, 13, 10, 7, 1, 8, 9, 0, 14, 12, 2, 3, 4],[9, 6, 12, 13, 14, 0, 1, 5, 7, 8, 4, 2, 11, 3, 10]⟩)]
def path7_355 : List (Audit64.Path (Codec64.parse key7_355).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_355 : Quick64.row (Codec64.parse key7_355).rows (cert7_355.map Prod.fst) path7_355 = true := by decide
theorem pass7_355 : test key7_355 keys8 cert7_355 = true := by decide +kernel
theorem row7_355 : ready key7_355 keys8 := bundle _ _ cert7_355 path7_355 audit7_355 pass7_355
def key7_21 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 4, 133, 134, 135, 1, 5, 133, 134, 135, 139, 0, 4, 5, 7, 0, 5, 8, 12, 0, 4, 9, 12]
def cert7_21 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨696,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[13, 9, 10, 0, 14, 5, 1, 6, 11, 7, 4, 12, 8, 3, 2],[3, 6, 14, 13, 10, 5, 7, 9, 12, 1, 2, 8, 11, 0, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[13, 9, 10, 0, 14, 5, 1, 7, 11, 6, 4, 12, 8, 3, 2],[3, 6, 14, 13, 10, 5, 9, 7, 12, 1, 2, 8, 11, 0, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[0, 1, 7, 9, 10, 13, 6, 8, 3, 5, 14, 11, 2, 12, 4],[0, 1, 12, 8, 14, 9, 6, 2, 7, 3, 4, 11, 13, 5, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[0, 1, 6, 9, 10, 13, 7, 8, 3, 5, 14, 11, 2, 12, 4],[0, 1, 12, 8, 14, 9, 2, 6, 7, 3, 4, 11, 13, 5, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨176,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨176,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨993,[13, 9, 6, 4, 14, 0, 11, 5, 12, 2, 10, 8, 7, 1, 3],[5, 13, 9, 14, 3, 7, 2, 12, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,672,1784,1,0⟩,⟨374,[13, 2, 6, 0, 12, 9, 4, 1, 8, 3, 7, 11, 14, 10, 5],[3, 7, 1, 9, 6, 14, 2, 10, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1120,1784,1,0⟩,⟨993,[13, 9, 7, 4, 14, 0, 11, 5, 12, 2, 10, 8, 6, 1, 3],[5, 13, 9, 14, 3, 7, 12, 2, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,608,1784,1,0⟩,⟨374,[13, 2, 7, 0, 12, 9, 4, 1, 8, 3, 6, 11, 14, 10, 5],[3, 7, 1, 9, 6, 14, 10, 2, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1168,1784,1,0⟩,⟨374,[12, 2, 6, 1, 13, 10, 5, 0, 8, 3, 7, 11, 14, 9, 4],[7, 3, 1, 9, 14, 6, 2, 10, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,656,1784,1,0⟩,⟨993,[12, 10, 6, 5, 14, 1, 11, 4, 13, 2, 9, 8, 7, 0, 3],[13, 5, 9, 14, 7, 3, 2, 12, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1104,1784,1,0⟩,⟨374,[12, 2, 7, 1, 13, 10, 5, 0, 8, 3, 6, 11, 14, 9, 4],[7, 3, 1, 9, 14, 6, 10, 2, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,592,1784,1,0⟩,⟨993,[12, 10, 7, 5, 14, 1, 11, 4, 13, 2, 9, 8, 6, 0, 3],[13, 5, 9, 14, 7, 3, 12, 2, 11, 10, 1, 6, 0, 8, 4]⟩)]
def path7_21 : List (Audit64.Path (Codec64.parse key7_21).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_21 : Quick64.row (Codec64.parse key7_21).rows (cert7_21.map Prod.fst) path7_21 = true := by decide
theorem pass7_21 : test key7_21 keys8 cert7_21 = true := by decide +kernel
theorem row7_21 : ready key7_21 keys8 := bundle _ _ cert7_21 path7_21 audit7_21 pass7_21
def key7_287 : Key := [0, 0, 4, 0, 4, 0, 5, 0, 6, 7, 1, 7, 1, 6, 1, 1, 0, 8, 11, 12, 0, 4, 5, 1, 14, 137, 138]
def cert7_287 : List (Raw64.Move × Ticket) := [
  (⟨7,256,96,0,1⟩,⟨1374,[11, 10, 4, 8, 5, 6, 7, 12, 2, 3, 0, 1, 9],[10, 11, 8, 9, 2, 4, 5, 6, 3, 12, 1, 0, 7]⟩),
  (⟨5,64,0,0,1⟩,⟨1527,[7, 8, 4, 11, 1, 12, 6, 2, 5, 9, 3, 0, 10],[11, 4, 7, 10, 2, 8, 6, 0, 1, 9, 12, 3, 5]⟩),
  (⟨7,0,2528,0,2⟩,⟨1297,[11, 4, 12, 13, 9, 5, 6, 10, 7, 2, 3, 8, 0, 1],[12, 13, 9, 10, 1, 5, 6, 8, 11, 4, 7, 0, 2, 3]⟩),
  (⟨6,0,2528,0,2⟩,⟨285,[10, 2, 12, 13, 9, 1, 6, 7, 8, 5, 11, 3, 0, 4],[12, 5, 1, 11, 13, 9, 6, 7, 8, 4, 0, 10, 2, 3]⟩),
  (⟨5,0,2528,0,2⟩,⟨285,[10, 3, 12, 13, 9, 0, 5, 7, 8, 6, 11, 2, 1, 4],[5, 12, 11, 1, 13, 6, 9, 7, 8, 4, 0, 10, 2, 3]⟩),
  (⟨12,320,2528,1,1⟩,⟨325,[12, 0, 11, 5, 13, 1, 9, 2, 4, 6, 3, 10, 7, 8],[1, 5, 7, 10, 8, 3, 9, 12, 13, 6, 11, 2, 0, 4]⟩),
  (⟨12,192,2528,1,1⟩,⟨325,[12, 0, 11, 5, 13, 1, 9, 2, 4, 6, 3, 10, 8, 7],[1, 5, 7, 10, 8, 3, 9, 13, 12, 6, 11, 2, 0, 4]⟩),
  (⟨12,288,2528,1,1⟩,⟨325,[12, 1, 11, 6, 13, 0, 9, 3, 4, 5, 2, 10, 7, 8],[5, 1, 10, 7, 8, 9, 3, 12, 13, 6, 11, 2, 0, 4]⟩),
  (⟨12,160,2528,1,1⟩,⟨325,[12, 1, 11, 6, 13, 0, 9, 3, 4, 5, 2, 10, 8, 7],[5, 1, 10, 7, 8, 9, 3, 13, 12, 6, 11, 2, 0, 4]⟩),
  (⟨11,0,2528,0,2⟩,⟨854,[4, 12, 13, 9, 2, 3, 0, 1, 7, 8, 10, 11, 5, 6],[6, 7, 4, 5, 0, 12, 13, 8, 9, 3, 10, 11, 1, 2]⟩),
  (⟨8,0,2528,0,2⟩,⟨1297,[11, 4, 12, 13, 9, 5, 6, 10, 8, 2, 3, 7, 0, 1],[12, 13, 9, 10, 1, 5, 6, 11, 8, 4, 7, 0, 2, 3]⟩),
  (⟨12,2048,2528,1,2⟩,⟨1501,[13, 14, 4, 2, 3, 11, 10, 7, 8, 9, 12, 5, 6, 0, 1],[13, 14, 3, 4, 2, 11, 12, 7, 8, 9, 6, 5, 10, 0, 1]⟩),
  (⟨12,256,2528,1,2⟩,⟨132,[9, 10, 4, 5, 6, 11, 2, 3, 12, 7, 0, 1, 13, 14, 8],[10, 11, 6, 7, 2, 3, 4, 9, 14, 0, 1, 5, 8, 12, 13]⟩),
  (⟨12,128,2528,1,2⟩,⟨132,[9, 10, 4, 5, 6, 11, 2, 3, 12, 8, 0, 1, 13, 14, 7],[10, 11, 6, 7, 2, 3, 4, 14, 9, 0, 1, 5, 8, 12, 13]⟩),
  (⟨12,64,2528,1,2⟩,⟨1881,[5, 7, 8, 11, 6, 9, 1, 2, 0, 4, 12, 13, 14, 10, 3],[8, 6, 7, 14, 9, 0, 4, 1, 2, 5, 13, 3, 10, 11, 12]⟩),
  (⟨12,32,2528,1,2⟩,⟨1881,[6, 7, 8, 11, 5, 9, 0, 3, 1, 4, 12, 13, 14, 10, 2],[6, 8, 14, 7, 9, 4, 0, 1, 2, 5, 13, 3, 10, 11, 12]⟩)]
def path7_287 : List (Audit64.Path (Codec64.parse key7_287).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_287 : Quick64.row (Codec64.parse key7_287).rows (cert7_287.map Prod.fst) path7_287 = true := by decide
theorem pass7_287 : test key7_287 keys8 cert7_287 = true := by decide +kernel
theorem row7_287 : ready key7_287 keys8 := bundle _ _ cert7_287 path7_287 audit7_287 pass7_287
def key7_150 : Key := [0, 0, 1, 1, 1, 0, 5, 1, 9, 1, 4, 1, 4, 137, 0, 5, 6, 0, 4, 9, 0, 6, 7, 14, 0, 5, 8, 13]
def cert7_150 : List (Raw64.Move × Ticket) := [
  (⟨2,64,0,0,0⟩,⟨1217,[6, 12, 1, 2, 10, 0, 9, 7, 8, 11, 3, 4, 5],[5, 2, 3, 10, 11, 12, 0, 7, 8, 6, 4, 9, 1]⟩),
  (⟨2,0,0,0,1⟩,⟨153,[12, 5, 1, 6, 9, 10, 13, 3, 7, 8, 11, 0, 2, 4],[11, 2, 12, 7, 13, 1, 3, 8, 9, 4, 5, 10, 0, 6]⟩)]
def path7_150 : List (Audit64.Path (Codec64.parse key7_150).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_150 : Quick64.row (Codec64.parse key7_150).rows (cert7_150.map Prod.fst) path7_150 = true := by decide
theorem pass7_150 : test key7_150 keys8 cert7_150 = true := by decide +kernel
theorem row7_150 : ready key7_150 keys8 := bundle _ _ cert7_150 path7_150 audit7_150 pass7_150
def key7_716 : Key := [1, 0, 1, 1, 132, 0, 4, 1, 132, 133, 1, 8, 0, 9, 0, 5, 11, 0, 4, 8, 11, 1, 12, 132, 133, 135, 0, 5, 6, 0, 5, 7, 15]
def cert7_716 : List (Raw64.Move × Ticket) := [
  (⟨0,1024,0,0,0⟩,⟨259,[9, 1, 6, 7, 0, 5, 4, 2, 3, 11, 12, 10, 8],[4, 1, 7, 8, 6, 5, 2, 3, 12, 0, 11, 9, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨1290,[10, 1, 6, 13, 9, 2, 3, 11, 12, 7, 5, 0, 4, 8],[11, 1, 5, 6, 12, 10, 2, 9, 13, 4, 0, 7, 8, 3]⟩)]
def path7_716 : List (Audit64.Path (Codec64.parse key7_716).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_716 : Quick64.row (Codec64.parse key7_716).rows (cert7_716.map Prod.fst) path7_716 = true := by decide
theorem pass7_716 : test key7_716 keys8 cert7_716 = true := by decide +kernel
theorem row7_716 : ready key7_716 keys8 := bundle _ _ cert7_716 path7_716 audit7_716 pass7_716
def key7_542 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 7, 0, 5, 6, 0, 0, 10, 1, 4, 11, 1, 4, 10, 0, 8, 9, 0, 10, 11, 14]
def cert7_542 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1309,[12, 4, 1, 2, 7, 0, 10, 3, 6, 11, 5, 9, 8],[5, 2, 3, 7, 1, 10, 8, 4, 12, 11, 6, 9, 0]⟩)]
def path7_542 : List (Audit64.Path (Codec64.parse key7_542).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_542 : Quick64.row (Codec64.parse key7_542).rows (cert7_542.map Prod.fst) path7_542 = true := by decide
theorem pass7_542 : test key7_542 keys8 cert7_542 = true := by decide +kernel
theorem row7_542 : ready key7_542 keys8 := bundle _ _ cert7_542 path7_542 audit7_542 pass7_542
def key7_254 : Key := [0, 0, 4, 0, 0, 6, 0, 1, 4, 5, 0, 5, 7, 8, 0, 4, 6, 8, 1, 7, 1, 6, 138, 1, 8, 138, 139]
def cert7_254 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨734,[5, 10, 2, 3, 4, 8, 9, 11, 0, 1, 6, 7],[8, 9, 2, 3, 4, 0, 10, 11, 5, 6, 1, 7]⟩)]
def path7_254 : List (Audit64.Path (Codec64.parse key7_254).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_254 : Quick64.row (Codec64.parse key7_254).rows (cert7_254.map Prod.fst) path7_254 = true := by decide
theorem pass7_254 : test key7_254 keys8 cert7_254 = true := by decide +kernel
theorem row7_254 : ready key7_254 keys8 := bundle _ _ cert7_254 path7_254 audit7_254 pass7_254
def key7_5 : Key := [0, 0, 0, 0, 6, 1, 7, 1, 6, 134, 1, 5, 134, 135, 0, 5, 10, 1, 4, 11, 134, 135, 0, 4, 5, 1, 4, 134, 135, 138, 0, 6, 7, 13]
def cert7_5 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,0,0,0⟩,⟨1010,[1, 8, 10, 4, 5, 9, 2, 3, 11, 6, 7, 0],[11, 0, 6, 7, 3, 4, 9, 10, 1, 5, 2, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨1204,[10, 6, 7, 9, 0, 8, 1, 12, 4, 5, 11, 2, 3],[4, 6, 11, 12, 8, 9, 1, 2, 5, 3, 0, 10, 7]⟩)]
def path7_5 : List (Audit64.Path (Codec64.parse key7_5).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_5 : Quick64.row (Codec64.parse key7_5).rows (cert7_5.map Prod.fst) path7_5 = true := by decide
theorem pass7_5 : test key7_5 keys8 cert7_5 = true := by decide +kernel
theorem row7_5 : ready key7_5 keys8 := bundle _ _ cert7_5 path7_5 audit7_5 pass7_5
def key7_417 : Key := [0, 1, 0, 0, 6, 1, 7, 131, 1, 134, 0, 9, 0, 4, 6, 9, 0, 5, 7, 10, 1, 1, 4, 131, 134, 135, 1, 4, 131, 134, 135, 140, 0, 6, 10, 13]
def cert7_417 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨816,[6, 9, 12, 7, 13, 4, 8, 10, 11, 3, 0, 2, 1, 5],[10, 12, 11, 9, 5, 13, 0, 3, 6, 1, 7, 8, 2, 4]⟩)]
def path7_417 : List (Audit64.Path (Codec64.parse key7_417).rows) := [⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_417 : Quick64.row (Codec64.parse key7_417).rows (cert7_417.map Prod.fst) path7_417 = true := by decide
theorem pass7_417 : test key7_417 keys8 cert7_417 = true := by decide +kernel
theorem row7_417 : ready key7_417 keys8 := bundle _ _ cert7_417 path7_417 audit7_417 pass7_417
def key7_937 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 4, 0, 5, 7, 0, 6, 7, 8, 1, 130, 0, 7, 11, 0, 8, 0, 5, 12, 13, 1, 9, 130, 131, 132, 1, 13]
def cert7_937 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1145,[2, 3, 10, 0, 5, 4, 6, 9, 8, 11, 7, 12, 1, 13],[3, 12, 0, 1, 5, 4, 6, 10, 8, 7, 2, 9, 11, 13]⟩)]
def path7_937 : List (Audit64.Path (Codec64.parse key7_937).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_937 : Quick64.row (Codec64.parse key7_937).rows (cert7_937.map Prod.fst) path7_937 = true := by decide
theorem pass7_937 : test key7_937 keys8 cert7_937 = true := by decide +kernel
theorem row7_937 : ready key7_937 keys8 := bundle _ _ cert7_937 path7_937 audit7_937 pass7_937
def key7_665 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 11, 0, 5, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 14, 0, 12, 15, 16]
def cert7_665 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 6, 11, 7, 5, 3, 10, 4, 9, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 1, 3, 0, 8, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 11, 1, 10, 12, 6, 2, 8, 3, 14, 0, 13, 4, 7, 5],[10, 2, 6, 8, 12, 14, 5, 13, 7, 0, 3, 1, 4, 11, 9]⟩)]
def path7_665 : List (Audit64.Path (Codec64.parse key7_665).rows) := []
theorem audit7_665 : Quick64.row (Codec64.parse key7_665).rows (cert7_665.map Prod.fst) path7_665 = true := by decide
theorem pass7_665 : test key7_665 keys8 cert7_665 = true := by decide +kernel
theorem row7_665 : ready key7_665 keys8 := bundle _ _ cert7_665 path7_665 audit7_665 pass7_665
def key7_949 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 8, 0, 8, 0, 8, 10, 1, 0, 4, 6, 9, 0, 5, 7, 9, 1, 11, 130, 131, 132, 133, 1, 10, 130, 131, 132, 133, 141, 0, 4, 5, 12]
def cert7_949 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨585,[6, 7, 2, 10, 9, 8, 4, 11, 12, 1, 5, 3, 13, 0],[13, 9, 2, 11, 6, 10, 0, 1, 5, 4, 3, 7, 8, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨739,[13, 3, 5, 9, 14, 10, 11, 12, 4, 0, 6, 7, 1, 8, 2],[9, 12, 14, 1, 8, 2, 10, 11, 13, 3, 5, 6, 7, 0, 4]⟩)]
def path7_949 : List (Audit64.Path (Codec64.parse key7_949).rows) := []
theorem audit7_949 : Quick64.row (Codec64.parse key7_949).rows (cert7_949.map Prod.fst) path7_949 = true := by decide
theorem pass7_949 : test key7_949 keys8 cert7_949 = true := by decide +kernel
theorem row7_949 : ready key7_949 keys8 := bundle _ _ cert7_949 path7_949 audit7_949 pass7_949
end Joined64
