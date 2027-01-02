import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_356 : Key := [0, 0, 4, 1, 1, 132, 0, 4, 0, 5, 7, 0, 5, 6, 9, 1, 1, 0, 4, 1, 13, 0, 11, 12, 13, 1, 8, 132, 133, 1, 8, 132, 133, 142]
def cert7_356 : List (Raw64.Move × Ticket) := [
  (⟨7,4352,12,0,0⟩,⟨1537,[8, 10, 11, 7, 0, 12, 13, 9, 1, 2, 3, 4, 5, 6],[4, 8, 9, 10, 11, 12, 13, 3, 0, 7, 1, 2, 5, 6]⟩),
  (⟨7,8448,12,0,0⟩,⟨1537,[8, 10, 11, 7, 0, 13, 12, 9, 1, 2, 3, 4, 5, 6],[4, 8, 9, 10, 11, 12, 13, 3, 0, 7, 1, 2, 6, 5]⟩),
  (⟨7,256,12,0,1⟩,⟨1701,[2, 3, 9, 14, 0, 7, 8, 12, 13, 4, 5, 6, 1, 10, 11],[4, 12, 0, 1, 9, 10, 11, 5, 6, 2, 13, 14, 7, 8, 3]⟩),
  (⟨7,4096,12,0,1⟩,⟨1434,[12, 4, 8, 7, 14, 10, 1, 2, 3, 11, 5, 6, 9, 0, 13],[13, 6, 7, 8, 1, 10, 11, 3, 2, 12, 5, 9, 0, 14, 4]⟩),
  (⟨7,8192,12,0,1⟩,⟨1434,[13, 4, 8, 7, 14, 10, 1, 2, 3, 11, 5, 6, 9, 0, 12],[13, 6, 7, 8, 1, 10, 11, 3, 2, 12, 5, 9, 14, 0, 4]⟩),
  (⟨3,1024,4,0,1⟩,⟨1277,[10, 6, 14, 3, 2, 0, 12, 13, 9, 7, 8, 11, 4, 5, 1],[5, 14, 4, 3, 12, 13, 1, 9, 10, 8, 0, 11, 6, 7, 2]⟩),
  (⟨2,1024,0,0,1⟩,⟨1467,[10, 14, 6, 0, 3, 9, 5, 11, 1, 2, 4, 7, 8, 12, 13],[3, 8, 9, 4, 10, 6, 2, 11, 12, 5, 0, 7, 13, 14, 1]⟩),
  (⟨14,9472,13708,1,0⟩,⟨638,[5, 6, 13, 10, 11, 1, 14, 7, 0, 2, 3, 4, 12, 8, 9],[8, 5, 9, 10, 11, 0, 1, 7, 13, 14, 3, 4, 12, 2, 6]⟩),
  (⟨14,5376,13708,1,0⟩,⟨638,[5, 6, 12, 10, 11, 1, 14, 7, 0, 2, 3, 4, 13, 8, 9],[8, 5, 9, 10, 11, 0, 1, 7, 13, 14, 3, 4, 2, 12, 6]⟩),
  (⟨14,9344,13708,1,0⟩,⟨638,[5, 6, 13, 10, 11, 1, 14, 8, 0, 2, 3, 4, 12, 7, 9],[8, 5, 9, 10, 11, 0, 1, 13, 7, 14, 3, 4, 12, 2, 6]⟩),
  (⟨14,5248,13708,1,0⟩,⟨638,[5, 6, 12, 10, 11, 1, 14, 8, 0, 2, 3, 4, 13, 7, 9],[8, 5, 9, 10, 11, 0, 1, 13, 7, 14, 3, 4, 2, 12, 6]⟩),
  (⟨10,4096,396,0,1⟩,⟨1034,[4, 12, 5, 6, 14, 7, 8, 2, 3, 0, 1, 9, 11, 13, 10],[9, 10, 7, 8, 0, 2, 3, 5, 6, 11, 14, 12, 1, 13, 4]⟩),
  (⟨10,8192,396,0,1⟩,⟨1034,[4, 13, 5, 6, 14, 7, 8, 2, 3, 0, 1, 9, 11, 12, 10],[9, 10, 7, 8, 0, 2, 3, 5, 6, 11, 14, 12, 13, 1, 4]⟩),
  (⟨8,4096,140,0,1⟩,⟨483,[5, 6, 11, 12, 10, 7, 1, 8, 9, 0, 14, 13, 2, 3, 4],[9, 6, 12, 13, 14, 0, 1, 5, 7, 8, 4, 2, 3, 11, 10]⟩),
  (⟨8,8192,140,0,1⟩,⟨483,[5, 6, 11, 13, 10, 7, 1, 8, 9, 0, 14, 12, 2, 3, 4],[9, 6, 12, 13, 14, 0, 1, 5, 7, 8, 4, 2, 11, 3, 10]⟩)]
def path7_356 : List (Audit64.Path (Codec64.parse key7_356).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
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
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_356 : Quick64.row (Codec64.parse key7_356).rows (cert7_356.map Prod.fst) path7_356 = true := by decide
theorem pass7_356 : test key7_356 keys8 cert7_356 = true := by decide +kernel
theorem row7_356 : ready key7_356 keys8 := bundle _ _ cert7_356 path7_356 audit7_356 pass7_356
def key7_22 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 4, 133, 134, 135, 1, 5, 133, 134, 135, 139, 0, 4, 5, 7, 0, 5, 9, 12, 0, 4, 8, 12]
def cert7_22 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨697,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[12, 10, 9, 1, 14, 5, 0, 6, 11, 7, 4, 13, 8, 3, 2],[6, 3, 14, 13, 10, 5, 7, 9, 12, 2, 1, 8, 0, 11, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[12, 10, 9, 1, 14, 5, 0, 7, 11, 6, 4, 13, 8, 3, 2],[6, 3, 14, 13, 10, 5, 9, 7, 12, 2, 1, 8, 0, 11, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[1, 0, 7, 10, 9, 12, 6, 8, 3, 5, 14, 11, 2, 13, 4],[1, 0, 12, 8, 14, 9, 6, 2, 7, 4, 3, 11, 5, 13, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[1, 0, 6, 10, 9, 12, 7, 8, 3, 5, 14, 11, 2, 13, 4],[1, 0, 12, 8, 14, 9, 2, 6, 7, 4, 3, 11, 5, 13, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨178,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨178,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨374,[12, 2, 6, 1, 13, 10, 4, 0, 8, 3, 7, 11, 14, 9, 5],[7, 3, 1, 9, 6, 14, 2, 10, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,672,1784,1,0⟩,⟨993,[12, 10, 6, 4, 14, 1, 11, 5, 13, 2, 9, 8, 7, 0, 3],[13, 5, 9, 14, 3, 7, 2, 12, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1120,1784,1,0⟩,⟨374,[12, 2, 7, 1, 13, 10, 4, 0, 8, 3, 6, 11, 14, 9, 5],[7, 3, 1, 9, 6, 14, 10, 2, 8, 13, 5, 11, 0, 4, 12]⟩),
  (⟨14,608,1784,1,0⟩,⟨993,[12, 10, 7, 4, 14, 1, 11, 5, 13, 2, 9, 8, 6, 0, 3],[13, 5, 9, 14, 3, 7, 12, 2, 11, 10, 1, 6, 0, 8, 4]⟩),
  (⟨14,1168,1784,1,0⟩,⟨993,[13, 9, 6, 5, 14, 0, 11, 4, 12, 2, 10, 8, 7, 1, 3],[5, 13, 9, 14, 7, 3, 2, 12, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,656,1784,1,0⟩,⟨374,[13, 2, 6, 0, 12, 9, 5, 1, 8, 3, 7, 11, 14, 10, 4],[3, 7, 1, 9, 14, 6, 2, 10, 8, 5, 13, 11, 4, 0, 12]⟩),
  (⟨14,1104,1784,1,0⟩,⟨993,[13, 9, 7, 5, 14, 0, 11, 4, 12, 2, 10, 8, 6, 1, 3],[5, 13, 9, 14, 7, 3, 12, 2, 11, 1, 10, 6, 8, 0, 4]⟩),
  (⟨14,592,1784,1,0⟩,⟨374,[13, 2, 7, 0, 12, 9, 5, 1, 8, 3, 6, 11, 14, 10, 4],[3, 7, 1, 9, 14, 6, 10, 2, 8, 5, 13, 11, 4, 0, 12]⟩)]
def path7_22 : List (Audit64.Path (Codec64.parse key7_22).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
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
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_22 : Quick64.row (Codec64.parse key7_22).rows (cert7_22.map Prod.fst) path7_22 = true := by decide
theorem pass7_22 : test key7_22 keys8 cert7_22 = true := by decide +kernel
theorem row7_22 : ready key7_22 keys8 := bundle _ _ cert7_22 path7_22 audit7_22 pass7_22
def key7_331 : Key := [0, 0, 4, 1, 0, 4, 6, 1, 1, 134, 0, 4, 7, 0, 10, 1, 5, 1, 5, 0, 8, 11, 0, 9, 11, 14]
def cert7_331 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,1⟩,⟨617,[10, 11, 8, 9, 12, 0, 3, 4, 5, 6, 1, 2, 7],[5, 10, 11, 6, 7, 8, 9, 12, 2, 3, 0, 1, 4]⟩),
  (⟨2,512,0,0,1⟩,⟨617,[10, 11, 9, 8, 12, 0, 3, 4, 5, 6, 1, 2, 7],[5, 10, 11, 6, 7, 8, 9, 12, 3, 2, 0, 1, 4]⟩),
  (⟨8,512,52,0,1⟩,⟨943,[0, 4, 5, 1, 6, 10, 11, 2, 8, 3, 12, 9, 7],[0, 3, 7, 9, 1, 2, 4, 12, 8, 11, 5, 6, 10]⟩),
  (⟨5,0,820,0,2⟩,⟨245,[0, 5, 2, 7, 1, 3, 11, 8, 9, 10, 4, 6, 12, 13],[0, 4, 2, 5, 10, 1, 11, 3, 7, 8, 9, 6, 12, 13]⟩),
  (⟨4,0,820,0,2⟩,⟨245,[0, 4, 2, 7, 1, 3, 10, 8, 9, 11, 5, 6, 12, 13],[0, 4, 2, 5, 1, 10, 11, 3, 7, 8, 6, 9, 12, 13]⟩),
  (⟨2,0,820,0,2⟩,⟨925,[3, 4, 5, 1, 6, 12, 13, 8, 9, 0, 2, 10, 11, 7],[9, 3, 10, 0, 1, 2, 4, 13, 7, 8, 11, 12, 5, 6]⟩),
  (⟨12,48,820,1,1⟩,⟨1066,[12, 4, 5, 0, 10, 11, 1, 7, 8, 9, 6, 3, 2, 13],[3, 6, 12, 11, 1, 2, 10, 7, 8, 9, 4, 5, 0, 13]⟩),
  (⟨12,516,820,1,1⟩,⟨1761,[4, 5, 8, 7, 3, 13, 6, 10, 11, 0, 9, 2, 1, 12],[9, 12, 11, 4, 0, 1, 6, 3, 2, 10, 7, 8, 13, 5]⟩),
  (⟨12,260,820,1,1⟩,⟨1761,[4, 5, 9, 7, 3, 13, 6, 10, 11, 0, 8, 2, 1, 12],[9, 12, 11, 4, 0, 1, 6, 3, 10, 2, 7, 8, 13, 5]⟩),
  (⟨9,0,820,0,2⟩,⟨862,[1, 12, 13, 9, 8, 4, 5, 6, 10, 11, 2, 3, 0, 7],[12, 0, 10, 11, 5, 6, 7, 13, 4, 3, 8, 9, 1, 2]⟩),
  (⟨8,0,820,0,2⟩,⟨862,[1, 12, 13, 8, 9, 4, 5, 6, 10, 11, 2, 3, 0, 7],[12, 0, 10, 11, 5, 6, 7, 13, 3, 4, 8, 9, 1, 2]⟩),
  (⟨12,512,820,1,2⟩,⟨915,[3, 9, 2, 6, 4, 5, 13, 14, 7, 8, 10, 11, 1, 12, 0],[14, 12, 2, 0, 4, 5, 3, 8, 9, 1, 10, 11, 13, 6, 7]⟩),
  (⟨12,256,820,1,2⟩,⟨915,[3, 8, 2, 6, 4, 5, 13, 14, 7, 9, 10, 11, 1, 12, 0],[14, 12, 2, 0, 4, 5, 3, 8, 1, 9, 10, 11, 13, 6, 7]⟩),
  (⟨12,32,820,1,2⟩,⟨2,[10, 6, 1, 12, 4, 2, 7, 5, 11, 8, 9, 13, 14, 0, 3],[13, 2, 5, 14, 4, 7, 1, 6, 9, 10, 0, 8, 3, 11, 12]⟩),
  (⟨12,16,820,1,2⟩,⟨2,[11, 6, 1, 12, 5, 2, 7, 4, 10, 8, 9, 13, 14, 0, 3],[13, 2, 5, 14, 7, 4, 1, 6, 9, 10, 8, 0, 3, 11, 12]⟩),
  (⟨12,4,820,1,2⟩,⟨795,[6, 2, 0, 1, 13, 14, 4, 5, 7, 3, 10, 11, 12, 8, 9],[2, 3, 1, 9, 6, 7, 0, 8, 13, 14, 10, 11, 12, 4, 5]⟩)]
def path7_331 : List (Audit64.Path (Codec64.parse key7_331).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_331 : Quick64.row (Codec64.parse key7_331).rows (cert7_331.map Prod.fst) path7_331 = true := by decide
theorem pass7_331 : test key7_331 keys8 cert7_331 = true := by decide +kernel
theorem row7_331 : ready key7_331 keys8 := bundle _ _ cert7_331 path7_331 audit7_331 pass7_331
def key7_156 : Key := [0, 0, 1, 1, 1, 132, 1, 132, 134, 0, 5, 7, 0, 4, 6, 1, 4, 0, 5, 0, 8, 9, 13, 1, 4, 10, 0, 5, 11, 13]
def cert7_156 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨860,[1, 3, 8, 12, 4, 5, 0, 7, 6, 11, 9, 10, 13, 2],[6, 0, 13, 1, 4, 5, 8, 7, 2, 10, 11, 9, 3, 12]⟩)]
def path7_156 : List (Audit64.Path (Codec64.parse key7_156).rows) := [⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_156 : Quick64.row (Codec64.parse key7_156).rows (cert7_156.map Prod.fst) path7_156 = true := by decide
theorem pass7_156 : test key7_156 keys8 cert7_156 = true := by decide +kernel
theorem row7_156 : ready key7_156 keys8 := bundle _ _ cert7_156 path7_156 audit7_156 pass7_156
def key7_717 : Key := [1, 0, 1, 1, 132, 0, 4, 1, 132, 133, 1, 8, 0, 9, 0, 5, 11, 0, 4, 8, 11, 1, 12, 132, 133, 135, 0, 5, 7, 0, 5, 6, 15]
def cert7_717 : List (Raw64.Move × Ticket) := [
  (⟨0,1024,0,0,0⟩,⟨260,[9, 1, 6, 7, 0, 5, 4, 2, 3, 11, 12, 10, 8],[4, 1, 7, 8, 6, 5, 2, 3, 12, 0, 11, 9, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨1291,[10, 1, 6, 13, 9, 2, 3, 11, 12, 7, 5, 0, 4, 8],[11, 1, 5, 6, 12, 10, 2, 9, 13, 4, 0, 7, 8, 3]⟩)]
def path7_717 : List (Audit64.Path (Codec64.parse key7_717).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_717 : Quick64.row (Codec64.parse key7_717).rows (cert7_717.map Prod.fst) path7_717 = true := by decide
theorem pass7_717 : test key7_717 keys8 cert7_717 = true := by decide +kernel
theorem row7_717 : ready key7_717 keys8 := bundle _ _ cert7_717 path7_717 audit7_717 pass7_717
def key7_556 : Key := [0, 1, 4, 0, 0, 0, 4, 6, 7, 1, 6, 0, 7, 0, 4, 1, 135, 0, 6, 11, 12, 1, 7, 10, 138, 1, 11, 1, 10]
def cert7_556 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨887,[3, 8, 1, 5, 12, 13, 0, 4, 6, 10, 7, 9, 11, 2],[6, 2, 13, 0, 7, 3, 8, 10, 1, 11, 9, 12, 4, 5]⟩)]
def path7_556 : List (Audit64.Path (Codec64.parse key7_556).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_556 : Quick64.row (Codec64.parse key7_556).rows (cert7_556.map Prod.fst) path7_556 = true := by decide
theorem pass7_556 : test key7_556 keys8 cert7_556 = true := by decide +kernel
theorem row7_556 : ready key7_556 keys8 := bundle _ _ cert7_556 path7_556 audit7_556 pass7_556
def key7_267 : Key := [0, 0, 4, 0, 1, 1, 5, 6, 0, 1, 6, 0, 5, 7, 9, 1, 134, 1, 134, 138, 0, 4, 12, 13, 1, 9, 0, 4, 6, 9]
def cert7_267 : List (Raw64.Move × Ticket) := [
  (⟨4,64,0,0,0⟩,⟨509,[0, 1, 12, 2, 4, 10, 3, 11, 8, 9, 5, 7, 6],[0, 1, 3, 6, 4, 10, 12, 11, 8, 9, 5, 7, 2]⟩),
  (⟨4,0,0,0,1⟩,⟨876,[0, 3, 6, 11, 13, 1, 12, 10, 8, 9, 2, 4, 5, 7],[0, 5, 10, 1, 11, 12, 2, 13, 8, 9, 7, 3, 6, 4]⟩)]
def path7_267 : List (Audit64.Path (Codec64.parse key7_267).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_267 : Quick64.row (Codec64.parse key7_267).rows (cert7_267.map Prod.fst) path7_267 = true := by decide
theorem pass7_267 : test key7_267 keys8 cert7_267 = true := by decide +kernel
theorem row7_267 : ready key7_267 keys8 := bundle _ _ cert7_267 path7_267 audit7_267 pass7_267
def key7_15 : Key := [0, 0, 0, 1, 1, 4, 5, 133, 1, 4, 133, 134, 0, 5, 1, 1, 6, 133, 134, 135, 0, 5, 11, 0, 6, 7, 10, 0, 4, 6, 13, 1, 10]
def cert7_15 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨216,[1, 2, 10, 13, 0, 11, 8, 3, 5, 4, 9, 7, 6, 12],[4, 0, 1, 7, 9, 8, 12, 11, 6, 10, 2, 5, 13, 3]⟩)]
def path7_15 : List (Audit64.Path (Codec64.parse key7_15).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_15 : Quick64.row (Codec64.parse key7_15).rows (cert7_15.map Prod.fst) path7_15 = true := by decide
theorem pass7_15 : test key7_15 keys8 cert7_15 = true := by decide +kernel
theorem row7_15 : ready key7_15 keys8 := bundle _ _ cert7_15 path7_15 audit7_15 pass7_15
def key7_419 : Key := [0, 1, 0, 1, 0, 6, 0, 4, 7, 0, 7, 8, 1, 0, 4, 5, 6, 1, 6, 131, 133, 137, 1, 4, 10, 133, 139, 0, 8, 9, 11]
def cert7_419 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1104,[1, 6, 5, 3, 9, 8, 12, 11, 2, 0, 4, 10, 7],[9, 0, 8, 3, 10, 2, 1, 12, 5, 4, 11, 7, 6]⟩)]
def path7_419 : List (Audit64.Path (Codec64.parse key7_419).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_419 : Quick64.row (Codec64.parse key7_419).rows (cert7_419.map Prod.fst) path7_419 = true := by decide
theorem pass7_419 : test key7_419 keys8 cert7_419 = true := by decide +kernel
theorem row7_419 : ready key7_419 keys8 := bundle _ _ cert7_419 path7_419 audit7_419 pass7_419
def key7_938 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 7, 0, 6, 1, 8, 130, 131, 1, 130, 131, 132, 136, 1, 9, 0, 7, 8, 9, 0, 7, 11, 0, 6, 14, 0, 4, 5, 15]
def cert7_938 : List (Raw64.Move × Ticket) := [
  (⟨2,64,0,0,0⟩,⟨1654,[0, 1, 9, 10, 6, 12, 2, 4, 3, 5, 8, 11, 7],[0, 1, 6, 8, 7, 9, 4, 12, 10, 2, 3, 11, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨443,[4, 9, 11, 10, 2, 0, 1, 3, 12, 7, 8, 6, 5, 13],[5, 6, 4, 7, 0, 12, 11, 9, 10, 1, 3, 2, 8, 13]⟩)]
def path7_938 : List (Audit64.Path (Codec64.parse key7_938).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_938 : Quick64.row (Codec64.parse key7_938).rows (cert7_938.map Prod.fst) path7_938 = true := by decide
theorem pass7_938 : test key7_938 keys8 cert7_938 = true := by decide +kernel
theorem row7_938 : ready key7_938 keys8 := bundle _ _ cert7_938 path7_938 audit7_938 pass7_938
def key7_666 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 11, 0, 5, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 15, 0, 12, 14, 16]
def cert7_666 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 6, 10, 7, 5, 3, 11, 4, 9, 12, 13, 1, 0, 2],[12, 11, 13, 5, 7, 4, 1, 3, 0, 8, 2, 6, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 10, 1, 11, 12, 6, 2, 8, 3, 14, 0, 13, 4, 7, 5],[10, 2, 6, 8, 12, 14, 5, 13, 7, 0, 1, 3, 4, 11, 9]⟩)]
def path7_666 : List (Audit64.Path (Codec64.parse key7_666).rows) := []
theorem audit7_666 : Quick64.row (Codec64.parse key7_666).rows (cert7_666.map Prod.fst) path7_666 = true := by decide
theorem pass7_666 : test key7_666 keys8 cert7_666 = true := by decide +kernel
theorem row7_666 : ready key7_666 keys8 := bundle _ _ cert7_666 path7_666 audit7_666 pass7_666
def key7_950 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 8, 0, 8, 0, 8, 10, 1, 0, 5, 7, 9, 0, 4, 6, 9, 1, 10, 130, 131, 132, 133, 1, 11, 130, 131, 132, 133, 141, 0, 4, 5, 12]
def cert7_950 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨584,[6, 7, 2, 9, 10, 8, 4, 11, 12, 1, 5, 3, 13, 0],[13, 9, 2, 11, 6, 10, 0, 1, 5, 3, 4, 7, 8, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨738,[13, 3, 5, 10, 14, 9, 11, 12, 4, 0, 6, 7, 1, 8, 2],[9, 12, 14, 1, 8, 2, 10, 11, 13, 5, 3, 6, 7, 0, 4]⟩)]
def path7_950 : List (Audit64.Path (Codec64.parse key7_950).rows) := []
theorem audit7_950 : Quick64.row (Codec64.parse key7_950).rows (cert7_950.map Prod.fst) path7_950 = true := by decide
theorem pass7_950 : test key7_950 keys8 cert7_950 = true := by decide +kernel
theorem row7_950 : ready key7_950 keys8 := bundle _ _ cert7_950 path7_950 audit7_950 pass7_950
end Joined64
