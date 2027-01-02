import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_739 : Key := [1, 0, 1, 130, 1, 0, 7, 0, 8, 0, 5, 0, 5, 8, 1, 9, 1, 10, 130, 132, 1, 10, 130, 132, 139, 0, 4, 9, 1, 11, 0, 5, 6, 15]
def cert7_739 : List (Raw64.Move × Ticket) := [
  (⟨2,264,1,0,0⟩,⟨984,[5, 9, 10, 8, 3, 12, 2, 0, 7, 6, 13, 1, 4, 11],[7, 11, 6, 4, 12, 0, 9, 8, 3, 1, 2, 13, 5, 10]⟩),
  (⟨2,4104,1,0,0⟩,⟨660,[5, 11, 9, 10, 0, 6, 2, 8, 3, 7, 1, 12, 4, 13],[4, 10, 6, 8, 12, 0, 5, 9, 7, 2, 3, 1, 11, 13]⟩),
  (⟨0,4104,0,0,0⟩,⟨111,[5, 7, 11, 0, 13, 6, 4, 3, 12, 8, 9, 10, 2, 1],[3, 13, 12, 7, 6, 0, 5, 1, 9, 10, 11, 2, 8, 4]⟩),
  (⟨8,4608,13,0,0⟩,⟨955,[1, 9, 3, 7, 0, 4, 6, 10, 8, 12, 5, 13, 2, 11],[4, 0, 12, 2, 5, 10, 6, 3, 8, 1, 7, 13, 9, 11]⟩),
  (⟨8,5120,13,0,0⟩,⟨955,[1, 10, 3, 7, 0, 4, 6, 9, 8, 12, 5, 13, 2, 11],[4, 0, 12, 2, 5, 10, 6, 3, 8, 7, 1, 13, 9, 11]⟩),
  (⟨2,256,1,0,1⟩,⟨257,[4, 1, 12, 11, 3, 0, 13, 8, 6, 9, 10, 5, 2, 14, 7],[5, 1, 12, 4, 0, 11, 8, 14, 7, 9, 10, 3, 2, 6, 13]⟩),
  (⟨2,4096,1,0,1⟩,⟨980,[2, 9, 10, 14, 1, 0, 12, 13, 3, 6, 7, 5, 8, 11, 4],[5, 4, 0, 8, 14, 11, 9, 10, 12, 1, 2, 13, 6, 7, 3]⟩),
  (⟨2,8,1,0,1⟩,⟨1123,[14, 1, 11, 12, 5, 6, 9, 10, 0, 4, 7, 8, 13, 3, 2],[8, 1, 14, 13, 9, 4, 5, 10, 11, 6, 7, 2, 3, 12, 0]⟩),
  (⟨0,4096,0,0,1⟩,⟨1036,[5, 8, 1, 12, 6, 2, 0, 11, 4, 14, 13, 7, 3, 9, 10],[6, 2, 5, 12, 8, 0, 4, 11, 1, 13, 14, 7, 3, 10, 9]⟩),
  (⟨0,8,0,0,1⟩,⟨65,[0, 7, 5, 9, 10, 1, 14, 11, 8, 12, 3, 4, 13, 2, 6],[0, 5, 13, 10, 11, 2, 14, 1, 8, 3, 4, 7, 9, 12, 6]⟩),
  (⟨14,5128,5901,1,0⟩,⟨374,[7, 6, 9, 4, 13, 3, 2, 11, 1, 8, 10, 5, 14, 0, 12],[13, 8, 6, 5, 3, 11, 1, 0, 9, 2, 10, 7, 14, 4, 12]⟩),
  (⟨14,4616,5901,1,0⟩,⟨374,[7, 6, 10, 4, 13, 3, 2, 11, 1, 8, 9, 5, 14, 0, 12],[13, 8, 6, 5, 3, 11, 1, 0, 9, 10, 2, 7, 14, 4, 12]⟩),
  (⟨14,1036,5901,1,0⟩,⟨993,[13, 0, 9, 12, 14, 11, 5, 2, 7, 6, 3, 1, 10, 4, 8],[1, 11, 7, 10, 13, 6, 9, 8, 14, 2, 12, 5, 3, 0, 4]⟩),
  (⟨14,524,5901,1,0⟩,⟨993,[13, 0, 10, 12, 14, 11, 5, 2, 7, 6, 3, 1, 9, 4, 8],[1, 11, 7, 10, 13, 6, 9, 8, 14, 12, 2, 5, 3, 0, 4]⟩),
  (⟨14,5121,5901,1,0⟩,⟨993,[7, 3, 9, 2, 14, 4, 5, 12, 13, 6, 0, 1, 10, 11, 8],[10, 11, 3, 1, 5, 6, 9, 0, 14, 2, 12, 13, 7, 8, 4]⟩),
  (⟨14,4609,5901,1,0⟩,⟨993,[7, 3, 10, 2, 14, 4, 5, 12, 13, 6, 0, 1, 9, 11, 8],[10, 11, 3, 1, 5, 6, 9, 0, 14, 12, 2, 13, 7, 8, 4]⟩),
  (⟨14,1029,5901,1,0⟩,⟨374,[13, 6, 9, 11, 7, 0, 12, 4, 1, 8, 10, 5, 14, 3, 2],[5, 8, 14, 13, 7, 11, 1, 4, 9, 2, 10, 3, 6, 0, 12]⟩),
  (⟨14,517,5901,1,0⟩,⟨374,[13, 6, 10, 11, 7, 0, 12, 4, 1, 8, 9, 5, 14, 3, 2],[5, 8, 14, 13, 7, 11, 1, 4, 9, 10, 2, 3, 6, 0, 12]⟩),
  (⟨10,4096,781,0,1⟩,⟨1303,[2, 7, 14, 12, 0, 9, 8, 1, 5, 4, 3, 11, 10, 6, 13],[4, 7, 0, 10, 9, 8, 13, 1, 6, 5, 12, 11, 3, 14, 2]⟩),
  (⟨9,4096,269,0,1⟩,⟨322,[9, 1, 0, 8, 5, 7, 11, 10, 3, 12, 13, 14, 6, 2, 4],[2, 1, 13, 8, 14, 4, 12, 5, 3, 0, 7, 6, 9, 10, 11]⟩),
  (⟨8,512,13,0,1⟩,⟨949,[4, 0, 9, 7, 6, 1, 12, 3, 10, 14, 5, 11, 2, 13, 8],[1, 5, 12, 7, 0, 10, 4, 3, 14, 2, 8, 11, 6, 13, 9]⟩),
  (⟨8,1024,13,0,1⟩,⟨949,[4, 0, 10, 7, 6, 1, 12, 3, 9, 14, 5, 11, 2, 13, 8],[1, 5, 12, 7, 0, 10, 4, 3, 14, 8, 2, 11, 6, 13, 9]⟩),
  (⟨8,4096,13,0,1⟩,⟨1792,[0, 9, 10, 6, 14, 8, 12, 3, 13, 11, 2, 1, 7, 5, 4],[0, 11, 10, 7, 14, 13, 3, 12, 5, 1, 2, 9, 6, 8, 4]⟩)]
def path7_739 : List (Audit64.Path (Codec64.parse key7_739).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_739 : Quick64.row (Codec64.parse key7_739).rows (cert7_739.map Prod.fst) path7_739 = true := by decide
theorem pass7_739 : test key7_739 keys8 cert7_739 = true := by decide +kernel
theorem row7_739 : ready key7_739 keys8 := bundle _ _ cert7_739 path7_739 audit7_739 pass7_739
def key7_20 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 4, 133, 134, 135, 1, 5, 133, 134, 135, 139, 0, 4, 5, 7, 0, 4, 9, 12, 0, 5, 8, 12]
def cert7_20 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨695,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[12, 9, 10, 0, 14, 5, 1, 6, 11, 7, 4, 13, 8, 3, 2],[3, 6, 14, 13, 10, 5, 7, 9, 12, 1, 2, 8, 0, 11, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[12, 9, 10, 0, 14, 5, 1, 7, 11, 6, 4, 13, 8, 3, 2],[3, 6, 14, 13, 10, 5, 9, 7, 12, 1, 2, 8, 0, 11, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[0, 1, 7, 9, 10, 12, 6, 8, 3, 5, 14, 11, 2, 13, 4],[0, 1, 12, 8, 14, 9, 6, 2, 7, 3, 4, 11, 5, 13, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[0, 1, 6, 9, 10, 12, 7, 8, 3, 5, 14, 11, 2, 13, 4],[0, 1, 12, 8, 14, 9, 2, 6, 7, 3, 4, 11, 5, 13, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨97,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨97,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨993,[12, 9, 6, 4, 14, 0, 11, 5, 13, 2, 10, 8, 7, 1, 3],[5, 13, 9, 14, 3, 7, 2, 12, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,672,1784,1,0⟩,⟨374,[12, 2, 6, 0, 13, 9, 4, 1, 8, 3, 7, 11, 14, 10, 5],[3, 7, 1, 9, 6, 14, 2, 10, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1120,1784,1,0⟩,⟨993,[12, 9, 7, 4, 14, 0, 11, 5, 13, 2, 10, 8, 6, 1, 3],[5, 13, 9, 14, 3, 7, 12, 2, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,608,1784,1,0⟩,⟨374,[12, 2, 7, 0, 13, 9, 4, 1, 8, 3, 6, 11, 14, 10, 5],[3, 7, 1, 9, 6, 14, 10, 2, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1168,1784,1,0⟩,⟨374,[13, 2, 6, 1, 12, 10, 5, 0, 8, 3, 7, 11, 14, 9, 4],[7, 3, 1, 9, 14, 6, 2, 10, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,656,1784,1,0⟩,⟨993,[13, 10, 6, 5, 14, 1, 11, 4, 12, 2, 9, 8, 7, 0, 3],[13, 5, 9, 14, 7, 3, 2, 12, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1104,1784,1,0⟩,⟨374,[13, 2, 7, 1, 12, 10, 5, 0, 8, 3, 6, 11, 14, 9, 4],[7, 3, 1, 9, 14, 6, 10, 2, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,592,1784,1,0⟩,⟨993,[13, 10, 7, 5, 14, 1, 11, 4, 12, 2, 9, 8, 6, 0, 3],[13, 5, 9, 14, 7, 3, 12, 2, 11, 10, 1, 6, 8, 0, 4]⟩)]
def path7_20 : List (Audit64.Path (Codec64.parse key7_20).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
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
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_20 : Quick64.row (Codec64.parse key7_20).rows (cert7_20.map Prod.fst) path7_20 = true := by decide
theorem pass7_20 : test key7_20 keys8 cert7_20 = true := by decide +kernel
theorem row7_20 : ready key7_20 keys8 := bundle _ _ cert7_20 path7_20 audit7_20 pass7_20
def key7_775 : Key := [1, 1, 0, 0, 0, 6, 7, 1, 6, 1, 7, 135, 0, 8, 1, 11, 0, 11, 0, 5, 7, 13, 0, 4, 6, 13]
def cert7_775 : List (Raw64.Move × Ticket) := [
  (⟨1,32,1,0,1⟩,⟨1736,[0, 6, 3, 8, 12, 11, 4, 5, 1, 9, 10, 7, 2],[0, 8, 12, 2, 6, 7, 1, 11, 3, 9, 10, 5, 4]⟩),
  (⟨0,64,0,0,1⟩,⟨1473,[1, 5, 0, 10, 9, 6, 7, 12, 8, 2, 11, 3, 4],[2, 0, 9, 11, 12, 1, 5, 6, 8, 4, 3, 10, 7]⟩),
  (⟨6,0,355,0,2⟩,⟨1576,[5, 12, 13, 6, 3, 4, 10, 0, 1, 9, 7, 11, 2, 8],[7, 8, 12, 4, 5, 0, 3, 10, 13, 9, 6, 11, 1, 2]⟩),
  (⟨5,0,355,0,2⟩,⟨1576,[6, 12, 13, 5, 2, 4, 11, 1, 0, 9, 7, 10, 3, 8],[8, 7, 4, 12, 5, 3, 0, 10, 13, 9, 11, 6, 1, 2]⟩),
  (⟨1,0,355,0,2⟩,⟨1576,[0, 12, 13, 1, 10, 9, 3, 5, 6, 4, 7, 2, 11, 8],[0, 3, 11, 6, 9, 7, 8, 10, 13, 5, 4, 12, 1, 2]⟩),
  (⟨0,0,355,0,2⟩,⟨1576,[1, 12, 13, 0, 11, 9, 2, 6, 5, 4, 7, 3, 10, 8],[3, 0, 6, 11, 9, 8, 7, 10, 13, 5, 12, 4, 1, 2]⟩),
  (⟨12,320,355,1,1⟩,⟨1777,[5, 6, 1, 11, 13, 7, 9, 4, 8, 2, 0, 10, 3, 12],[10, 2, 9, 12, 7, 0, 1, 5, 8, 6, 11, 3, 13, 4]⟩),
  (⟨12,288,355,1,1⟩,⟨1777,[6, 5, 0, 10, 13, 7, 9, 4, 8, 3, 1, 11, 2, 12],[2, 10, 12, 9, 7, 1, 0, 5, 8, 6, 3, 11, 13, 4]⟩),
  (⟨12,258,355,1,1⟩,⟨1777,[0, 1, 6, 2, 13, 7, 4, 9, 8, 11, 5, 3, 10, 12],[0, 1, 3, 11, 6, 10, 2, 5, 8, 7, 12, 9, 13, 4]⟩),
  (⟨12,257,355,1,1⟩,⟨1777,[1, 0, 5, 3, 13, 7, 4, 9, 8, 10, 6, 2, 11, 12],[1, 0, 11, 3, 6, 2, 10, 5, 8, 7, 9, 12, 13, 4]⟩),
  (⟨8,0,355,0,2⟩,⟨1814,[0, 1, 5, 6, 4, 9, 12, 13, 7, 2, 3, 10, 11, 8],[0, 1, 9, 10, 4, 2, 3, 8, 13, 5, 11, 12, 6, 7]⟩),
  (⟨12,256,355,1,2⟩,⟨1386,[8, 12, 7, 2, 3, 10, 11, 13, 14, 0, 1, 5, 6, 4, 9],[9, 10, 3, 4, 13, 11, 12, 2, 0, 14, 5, 6, 1, 7, 8]⟩),
  (⟨12,64,355,1,2⟩,⟨1767,[0, 5, 8, 4, 7, 12, 6, 9, 2, 10, 1, 13, 14, 3, 11],[0, 10, 8, 13, 3, 1, 6, 4, 2, 7, 9, 14, 5, 11, 12]⟩),
  (⟨12,32,355,1,2⟩,⟨1767,[1, 6, 8, 4, 7, 12, 5, 9, 3, 11, 0, 13, 14, 2, 10],[10, 0, 13, 8, 3, 6, 1, 4, 2, 7, 14, 9, 5, 11, 12]⟩),
  (⟨12,2,355,1,2⟩,⟨1767,[5, 0, 8, 9, 7, 12, 1, 4, 11, 3, 6, 13, 14, 10, 2],[1, 6, 14, 9, 7, 0, 10, 4, 2, 3, 13, 8, 5, 11, 12]⟩),
  (⟨12,1,355,1,2⟩,⟨1767,[6, 1, 8, 9, 7, 12, 0, 4, 10, 2, 5, 13, 14, 11, 3],[6, 1, 9, 14, 7, 10, 0, 4, 2, 3, 8, 13, 5, 11, 12]⟩)]
def path7_775 : List (Audit64.Path (Codec64.parse key7_775).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_775 : Quick64.row (Codec64.parse key7_775).rows (cert7_775.map Prod.fst) path7_775 = true := by decide
theorem pass7_775 : test key7_775 keys8 cert7_775 = true := by decide +kernel
theorem row7_775 : ready key7_775 keys8 := bundle _ _ cert7_775 path7_775 audit7_775 pass7_775
def key7_226 : Key := [0, 0, 1, 5, 1, 5, 132, 1, 0, 4, 1, 132, 133, 1, 132, 133, 136, 0, 5, 8, 0, 8, 12, 1, 4, 136, 137, 0, 4, 9, 13, 0, 9, 10, 11]
def cert7_226 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨158,[12, 11, 9, 1, 5, 4, 8, 2, 3, 6, 7, 10, 0],[12, 3, 7, 8, 5, 4, 9, 10, 6, 2, 11, 1, 0]⟩),
  (⟨4,0,0,0,1⟩,⟨12,[4, 0, 1, 8, 9, 5, 6, 7, 11, 10, 13, 12, 2, 3],[1, 2, 12, 13, 0, 5, 6, 7, 3, 4, 9, 8, 11, 10]⟩)]
def path7_226 : List (Audit64.Path (Codec64.parse key7_226).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_226 : Quick64.row (Codec64.parse key7_226).rows (cert7_226.map Prod.fst) path7_226 = true := by decide
theorem pass7_226 : test key7_226 keys8 cert7_226 = true := by decide +kernel
theorem row7_226 : ready key7_226 keys8 := bundle _ _ cert7_226 path7_226 audit7_226 pass7_226
def key7_736 : Key := [1, 0, 1, 130, 0, 0, 7, 0, 5, 8, 1, 1, 0, 6, 9, 1, 5, 1, 5, 7, 0, 4, 7, 12, 0, 8, 10, 11]
def cert7_736 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨11,[3, 5, 12, 4, 9, 8, 11, 1, 10, 6, 7, 0, 2],[11, 7, 12, 0, 3, 1, 9, 10, 5, 4, 8, 6, 2]⟩),
  (⟨10,0,0,0,1⟩,⟨615,[8, 11, 9, 13, 1, 10, 3, 5, 4, 0, 2, 12, 6, 7],[9, 4, 10, 6, 8, 7, 12, 13, 0, 2, 5, 1, 11, 3]⟩)]
def path7_736 : List (Audit64.Path (Codec64.parse key7_736).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_736 : Quick64.row (Codec64.parse key7_736).rows (cert7_736.map Prod.fst) path7_736 = true := by decide
theorem pass7_736 : test key7_736 keys8 cert7_736 = true := by decide +kernel
theorem row7_736 : ready key7_736 keys8 := bundle _ _ cert7_736 path7_736 audit7_736 pass7_736
def key7_620 : Key := [1, 0, 0, 1, 0, 5, 0, 4, 0, 6, 1, 8, 133, 1, 6, 9, 1, 10, 133, 0, 7, 9, 10, 0, 5, 6, 8, 1, 5, 133, 137, 138, 139]
def cert7_620 : List (Raw64.Move × Ticket) := [
  (⟨8,1,0,0,0⟩,⟨78,[2, 5, 4, 7, 10, 6, 9, 3, 11, 1, 12, 8, 0],[12, 9, 0, 7, 2, 1, 5, 3, 11, 6, 4, 8, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨1236,[13, 1, 11, 7, 9, 5, 8, 12, 3, 4, 2, 0, 6, 10],[11, 1, 10, 8, 9, 5, 12, 3, 6, 4, 13, 2, 7, 0]⟩)]
def path7_620 : List (Audit64.Path (Codec64.parse key7_620).rows) := [⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_620 : Quick64.row (Codec64.parse key7_620).rows (cert7_620.map Prod.fst) path7_620 = true := by decide
theorem pass7_620 : test key7_620 keys8 cert7_620 = true := by decide +kernel
theorem row7_620 : ready key7_620 keys8 := bundle _ _ cert7_620 path7_620 audit7_620 pass7_620
def key7_301 : Key := [0, 0, 4, 0, 4, 5, 1, 0, 0, 7, 1, 0, 9, 10, 1, 5, 8, 133, 1, 4, 8, 133, 0, 6, 8, 11, 1, 9, 133]
def cert7_301 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨806,[8, 11, 4, 9, 3, 2, 6, 10, 12, 0, 5, 1, 7],[9, 11, 5, 4, 2, 10, 6, 12, 0, 3, 7, 1, 8]⟩)]
def path7_301 : List (Audit64.Path (Codec64.parse key7_301).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_301 : Quick64.row (Codec64.parse key7_301).rows (cert7_301.map Prod.fst) path7_301 = true := by decide
theorem pass7_301 : test key7_301 keys8 cert7_301 = true := by decide +kernel
theorem row7_301 : ready key7_301 keys8 := bundle _ _ cert7_301 path7_301 audit7_301 pass7_301
def key7_48 : Key := [0, 0, 0, 4, 0, 6, 0, 5, 7, 1, 1, 8, 0, 6, 7, 0, 4, 5, 9, 1, 5, 11, 1, 4, 136, 139]
def cert7_48 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨441,[8, 1, 7, 3, 0, 6, 9, 4, 10, 5, 11, 2],[4, 1, 11, 3, 7, 9, 5, 2, 0, 6, 8, 10]⟩)]
def path7_48 : List (Audit64.Path (Codec64.parse key7_48).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_48 : Quick64.row (Codec64.parse key7_48).rows (cert7_48.map Prod.fst) path7_48 = true := by decide
theorem pass7_48 : test key7_48 keys8 cert7_48 = true := by decide +kernel
theorem row7_48 : ready key7_48 keys8 := bundle _ _ cert7_48 path7_48 audit7_48 pass7_48
def key7_441 : Key := [0, 1, 0, 4, 0, 4, 0, 0, 4, 7, 8, 1, 7, 0, 5, 6, 0, 8, 11, 1, 12, 136, 1, 6, 8, 136]
def cert7_441 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨266,[7, 4, 6, 8, 10, 11, 5, 2, 1, 9, 3, 0],[11, 8, 7, 10, 1, 6, 2, 0, 3, 9, 4, 5]⟩)]
def path7_441 : List (Audit64.Path (Codec64.parse key7_441).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_441 : Quick64.row (Codec64.parse key7_441).rows (cert7_441.map Prod.fst) path7_441 = true := by decide
theorem pass7_441 : test key7_441 keys8 cert7_441 = true := by decide +kernel
theorem row7_441 : ready key7_441 keys8 := bundle _ _ cert7_441 path7_441 audit7_441 pass7_441
def key7_16 : Key := [0, 0, 0, 1, 1, 4, 133, 1, 0, 4, 6, 9, 0, 6, 1, 4, 11, 133, 134, 0, 5, 8, 0, 6, 7, 11, 1, 13, 133, 134, 138, 1, 5, 133, 134, 138, 141, 1, 5, 133, 134, 138, 141, 142]
def cert7_16 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1024,[4, 14, 2, 9, 1, 3, 7, 11, 5, 8, 10, 6, 12, 13, 0],[14, 4, 2, 5, 0, 8, 11, 6, 9, 3, 10, 7, 12, 13, 1]⟩)]
def path7_16 : List (Audit64.Path (Codec64.parse key7_16).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_16 : Quick64.row (Codec64.parse key7_16).rows (cert7_16.map Prod.fst) path7_16 = true := by decide
theorem pass7_16 : test key7_16 keys8 cert7_16 = true := by decide +kernel
theorem row7_16 : ready key7_16 keys8 := bundle _ _ cert7_16 path7_16 audit7_16 pass7_16
def key7_309 : Key := [0, 0, 4, 0, 4, 5, 1, 4, 1, 0, 0, 9, 0, 9, 10, 0, 8, 1, 6, 12, 133, 1, 5, 12, 133, 139, 1, 10, 133, 139, 140, 1, 9, 133, 139, 140, 141, 1, 11, 133, 139, 140, 141, 142]
def cert7_309 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨737,[2, 3, 5, 6, 7, 0, 1, 10, 11, 12, 13, 4, 8, 9],[5, 6, 0, 1, 11, 2, 3, 4, 12, 13, 7, 8, 9, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨1870,[10, 11, 12, 13, 4, 0, 2, 8, 3, 5, 6, 7, 9, 14, 1],[5, 14, 6, 8, 4, 9, 10, 11, 7, 12, 0, 1, 2, 3, 13]⟩)]
def path7_309 : List (Audit64.Path (Codec64.parse key7_309).rows) := []
theorem audit7_309 : Quick64.row (Codec64.parse key7_309).rows (cert7_309.map Prod.fst) path7_309 = true := by decide
theorem pass7_309 : test key7_309 keys8 cert7_309 = true := by decide +kernel
theorem row7_309 : ready key7_309 keys8 := bundle _ _ cert7_309 path7_309 audit7_309 pass7_309
def key7_831 : Key := [1, 1, 1, 130, 0, 6, 0, 7, 1, 130, 132, 0, 8, 0, 8, 9, 0, 5, 11, 1, 10, 130, 132, 135, 0, 7, 0, 4, 10, 14, 1, 12, 14, 130, 132, 135, 139]
def cert7_831 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨58,[4, 12, 11, 5, 7, 0, 1, 3, 6, 2, 13, 10, 9, 8],[5, 6, 9, 7, 0, 3, 8, 4, 13, 12, 11, 2, 1, 10]⟩)]
def path7_831 : List (Audit64.Path (Codec64.parse key7_831).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_831 : Quick64.row (Codec64.parse key7_831).rows (cert7_831.map Prod.fst) path7_831 = true := by decide
theorem pass7_831 : test key7_831 keys8 cert7_831 = true := by decide +kernel
theorem row7_831 : ready key7_831 keys8 := bundle _ _ cert7_831 path7_831 audit7_831 pass7_831
def key7_563 : Key := [0, 1, 4, 0, 0, 5, 0, 6, 7, 0, 0, 9, 1, 8, 131, 1, 6, 131, 137, 1, 6, 131, 137, 138, 0, 7, 9, 10, 1, 4, 10, 131, 137, 138, 139, 1, 4, 9, 131, 137, 138, 139, 141]
def cert7_563 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1878,[8, 9, 7, 11, 12, 10, 3, 0, 13, 2, 4, 5, 6, 1],[7, 13, 9, 6, 10, 11, 12, 2, 0, 1, 5, 3, 4, 8]⟩)]
def path7_563 : List (Audit64.Path (Codec64.parse key7_563).rows) := []
theorem audit7_563 : Quick64.row (Codec64.parse key7_563).rows (cert7_563.map Prod.fst) path7_563 = true := by decide
theorem pass7_563 : test key7_563 keys8 cert7_563 = true := by decide +kernel
theorem row7_563 : ready key7_563 keys8 := bundle _ _ cert7_563 path7_563 audit7_563 pass7_563
end Joined64
