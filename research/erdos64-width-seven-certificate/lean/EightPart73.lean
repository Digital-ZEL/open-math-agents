import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_653 : Key := [1, 0, 0, 5, 0, 1, 130, 1, 130, 134, 0, 5, 7, 9, 0, 6, 7, 8, 1, 1, 1, 1, 7, 130, 134, 135, 0, 12, 13, 14, 0, 4, 5, 6]
def cert7_653 : List (Raw64.Move × Ticket) := [
  (⟨9,3072,305,0,0⟩,⟨500,[3, 6, 7, 9, 13, 10, 0, 4, 5, 8, 12, 11, 1, 2],[6, 12, 13, 0, 7, 8, 1, 2, 9, 3, 5, 11, 10, 4]⟩),
  (⟨8,2560,49,0,0⟩,⟨1087,[11, 12, 6, 7, 13, 3, 1, 2, 0, 9, 4, 5, 8, 10],[8, 6, 7, 5, 10, 11, 2, 3, 12, 9, 13, 0, 1, 4]⟩),
  (⟨8,3072,49,0,0⟩,⟨1087,[11, 12, 6, 7, 13, 3, 1, 2, 0, 10, 4, 5, 8, 9],[8, 6, 7, 5, 10, 11, 2, 3, 12, 13, 9, 0, 1, 4]⟩),
  (⟨5,256,17,0,1⟩,⟨840,[2, 9, 10, 3, 1, 5, 12, 13, 7, 0, 11, 8, 4, 6, 14],[9, 4, 0, 3, 12, 5, 13, 8, 11, 1, 2, 10, 6, 7, 14]⟩),
  (⟨5,512,17,0,1⟩,⟨840,[2, 8, 10, 3, 1, 5, 12, 13, 7, 0, 11, 9, 4, 6, 14],[9, 4, 0, 3, 12, 5, 13, 8, 1, 11, 2, 10, 6, 7, 14]⟩),
  (⟨5,1024,17,0,1⟩,⟨840,[2, 8, 9, 3, 1, 5, 12, 13, 7, 0, 11, 10, 4, 6, 14],[9, 4, 0, 3, 12, 5, 13, 8, 1, 2, 11, 10, 6, 7, 14]⟩),
  (⟨4,256,1,0,1⟩,⟨274,[4, 13, 11, 1, 7, 9, 10, 5, 2, 14, 12, 0, 8, 3, 6],[11, 3, 8, 13, 0, 7, 14, 4, 12, 5, 6, 2, 10, 1, 9]⟩),
  (⟨4,512,1,0,1⟩,⟨274,[4, 13, 11, 1, 7, 8, 10, 5, 2, 14, 12, 0, 9, 3, 6],[11, 3, 8, 13, 0, 7, 14, 4, 5, 12, 6, 2, 10, 1, 9]⟩),
  (⟨4,1024,1,0,1⟩,⟨274,[4, 13, 11, 1, 7, 8, 9, 5, 2, 14, 12, 0, 10, 3, 6],[11, 3, 8, 13, 0, 7, 14, 4, 5, 6, 12, 2, 10, 1, 9]⟩),
  (⟨0,256,0,0,1⟩,⟨1578,[14, 9, 10, 12, 11, 3, 1, 2, 13, 6, 7, 8, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 11, 1, 2, 4, 3, 8, 0]⟩),
  (⟨0,512,0,0,1⟩,⟨1578,[14, 8, 10, 12, 11, 3, 1, 2, 13, 6, 7, 9, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 11, 2, 4, 3, 8, 0]⟩),
  (⟨0,1024,0,0,1⟩,⟨1578,[14, 8, 9, 12, 11, 3, 1, 2, 13, 6, 7, 10, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 2, 11, 4, 3, 8, 0]⟩),
  (⟨10,2048,817,0,1⟩,⟨1667,[4, 5, 13, 6, 7, 12, 0, 10, 14, 3, 11, 8, 9, 1, 2],[6, 13, 14, 9, 0, 1, 3, 4, 11, 12, 7, 10, 5, 2, 8]⟩),
  (⟨9,1024,305,0,1⟩,⟨1830,[8, 10, 4, 5, 1, 2, 3, 9, 6, 7, 12, 11, 14, 0, 13],[13, 4, 5, 6, 2, 3, 8, 9, 0, 7, 1, 11, 10, 14, 12]⟩),
  (⟨9,2048,305,0,1⟩,⟨903,[3, 14, 10, 4, 5, 6, 7, 13, 0, 9, 12, 11, 8, 1, 2],[8, 13, 14, 0, 3, 4, 5, 6, 12, 9, 2, 11, 10, 7, 1]⟩),
  (⟨8,512,49,0,1⟩,⟨640,[1, 2, 0, 9, 3, 13, 8, 12, 6, 7, 11, 10, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 3, 11, 10, 7, 5, 12]⟩),
  (⟨8,1024,49,0,1⟩,⟨640,[1, 2, 0, 10, 3, 13, 8, 12, 6, 7, 11, 9, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 11, 3, 10, 7, 5, 12]⟩),
  (⟨8,2048,49,0,1⟩,⟨1697,[4, 5, 13, 14, 6, 7, 0, 9, 10, 12, 11, 3, 1, 2, 8],[6, 12, 13, 11, 0, 1, 4, 5, 14, 7, 8, 10, 9, 2, 3]⟩)]
def path7_653 : List (Audit64.Path (Codec64.parse key7_653).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_653 : Quick64.row (Codec64.parse key7_653).rows (cert7_653.map Prod.fst) path7_653 = true := by decide
theorem pass7_653 : test key7_653 keys8 cert7_653 = true := by decide +kernel
theorem row7_653 : ready key7_653 keys8 := bundle _ _ cert7_653 path7_653 audit7_653 pass7_653
def key7_363 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 4, 6, 12, 0, 5, 7, 12, 0, 10, 11, 12, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 142]
def cert7_363 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1437,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 0, 14, 12, 4, 3, 2, 13, 10, 1, 5, 6, 9, 8, 7],[1, 9, 6, 5, 4, 10, 11, 14, 13, 12, 8, 0, 3, 7, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 0, 14, 12, 5, 3, 2, 13, 10, 1, 4, 6, 9, 8, 7],[1, 9, 6, 5, 10, 4, 11, 14, 13, 12, 8, 0, 3, 7, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 10, 3, 1, 6, 4, 0, 14, 13, 12, 7, 2, 11, 9, 8],[6, 3, 11, 2, 5, 0, 4, 10, 14, 13, 1, 12, 9, 8, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 10, 3, 1, 6, 5, 0, 14, 13, 12, 7, 2, 11, 9, 8],[6, 3, 11, 2, 0, 5, 4, 10, 14, 13, 1, 12, 9, 8, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 10, 2, 12, 6, 4, 5, 9, 13, 7],[3, 5, 7, 4, 10, 11, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 10, 2, 12, 6, 5, 4, 9, 13, 7],[3, 5, 7, 4, 11, 10, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 9, 3, 13, 6, 4, 5, 10, 12, 7],[5, 3, 4, 7, 10, 11, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 9, 3, 13, 6, 5, 4, 10, 12, 7],[5, 3, 4, 7, 11, 10, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1404,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1184,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1184,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_363 : List (Audit64.Path (Codec64.parse key7_363).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_363 : Quick64.row (Codec64.parse key7_363).rows (cert7_363.map Prod.fst) path7_363 = true := by decide
theorem pass7_363 : test key7_363 keys8 cert7_363 = true := by decide +kernel
theorem row7_363 : ready key7_363 keys8 := bundle _ _ cert7_363 path7_363 audit7_363 pass7_363
def key7_338 : Key := [0, 0, 4, 1, 1, 0, 6, 0, 7, 8, 1, 1, 136, 1, 5, 136, 137, 0, 4, 11, 0, 4, 10, 13, 0, 5, 8, 9]
def cert7_338 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1747,[2, 8, 12, 3, 4, 9, 10, 1, 11, 0, 5, 6, 7],[9, 7, 0, 3, 4, 10, 11, 12, 1, 5, 6, 8, 2]⟩),
  (⟨2,256,0,0,1⟩,⟨471,[9, 10, 4, 5, 3, 2, 1, 12, 0, 8, 11, 6, 7],[8, 6, 5, 4, 2, 3, 11, 12, 9, 0, 1, 10, 7]⟩),
  (⟨12,448,460,1,0⟩,⟨1687,[2, 3, 0, 1, 8, 6, 7, 12, 4, 5, 9, 10, 11],[2, 3, 0, 1, 8, 9, 5, 6, 4, 10, 11, 12, 7]⟩),
  (⟨12,268,460,1,0⟩,⟨1688,[6, 7, 11, 1, 8, 2, 3, 12, 9, 10, 4, 5, 0],[12, 3, 5, 6, 10, 11, 0, 1, 4, 8, 9, 2, 7]⟩),
  (⟨7,0,460,0,2⟩,⟨1749,[2, 3, 12, 13, 1, 10, 0, 9, 11, 7, 4, 5, 8, 6],[6, 4, 0, 1, 10, 11, 13, 9, 12, 7, 5, 8, 2, 3]⟩),
  (⟨6,0,460,0,2⟩,⟨1749,[2, 3, 12, 13, 1, 9, 0, 10, 11, 6, 4, 5, 8, 7],[6, 4, 0, 1, 10, 11, 9, 13, 12, 5, 7, 8, 2, 3]⟩),
  (⟨3,0,460,0,2⟩,⟨1750,[6, 7, 12, 13, 1, 4, 11, 5, 0, 3, 9, 10, 8, 2],[8, 4, 13, 9, 5, 7, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨2,0,460,0,2⟩,⟨1750,[6, 7, 12, 13, 1, 5, 11, 4, 0, 2, 9, 10, 8, 3],[8, 4, 9, 13, 7, 5, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨12,384,460,1,1⟩,⟨1155,[6, 12, 9, 2, 3, 4, 5, 8, 0, 10, 7, 13, 1, 11],[8, 12, 3, 4, 5, 6, 0, 10, 7, 2, 9, 13, 1, 11]⟩),
  (⟨12,320,460,1,1⟩,⟨1155,[7, 12, 10, 2, 3, 4, 5, 8, 0, 9, 6, 13, 1, 11],[8, 12, 3, 4, 5, 6, 10, 0, 7, 9, 2, 13, 1, 11]⟩),
  (⟨12,192,460,1,1⟩,⟨463,[4, 5, 9, 10, 2, 3, 13, 6, 7, 12, 11, 1, 0, 8],[12, 11, 4, 5, 0, 1, 7, 8, 13, 2, 3, 10, 9, 6]⟩),
  (⟨12,264,460,1,1⟩,⟨1157,[2, 12, 5, 6, 7, 9, 10, 8, 11, 4, 3, 13, 1, 0],[13, 12, 0, 10, 9, 2, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,260,460,1,1⟩,⟨1157,[3, 12, 4, 6, 7, 9, 10, 8, 11, 5, 2, 13, 1, 0],[13, 12, 10, 0, 2, 9, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,12,460,1,1⟩,⟨465,[9, 10, 4, 5, 6, 7, 13, 2, 3, 12, 0, 1, 11, 8],[10, 11, 7, 8, 2, 3, 4, 5, 13, 0, 1, 12, 9, 6]⟩),
  (⟨8,0,460,0,2⟩,⟨1805,[2, 3, 6, 7, 0, 11, 12, 13, 1, 4, 5, 9, 10, 8],[4, 8, 0, 1, 9, 10, 2, 3, 13, 11, 12, 5, 6, 7]⟩),
  (⟨12,256,460,1,2⟩,⟨1392,[8, 12, 1, 4, 5, 9, 10, 13, 14, 2, 3, 6, 7, 0, 11],[13, 2, 9, 10, 3, 4, 11, 12, 0, 5, 6, 14, 1, 7, 8]⟩),
  (⟨12,128,460,1,2⟩,⟨417,[11, 1, 9, 4, 5, 12, 2, 3, 8, 13, 14, 7, 0, 6, 10],[12, 1, 6, 7, 3, 4, 13, 11, 8, 2, 14, 0, 5, 9, 10]⟩),
  (⟨12,64,460,1,2⟩,⟨417,[11, 1, 10, 4, 5, 12, 2, 3, 8, 13, 14, 6, 0, 7, 9],[12, 1, 6, 7, 3, 4, 11, 13, 8, 14, 2, 0, 5, 9, 10]⟩),
  (⟨12,8,460,1,2⟩,⟨418,[0, 1, 5, 9, 10, 12, 6, 7, 8, 13, 14, 3, 11, 2, 4],[0, 1, 13, 11, 14, 2, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩),
  (⟨12,4,460,1,2⟩,⟨418,[0, 1, 4, 9, 10, 12, 6, 7, 8, 13, 14, 2, 11, 3, 5],[0, 1, 11, 13, 2, 14, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩)]
def path7_338 : List (Audit64.Path (Codec64.parse key7_338).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_338 : Quick64.row (Codec64.parse key7_338).rows (cert7_338.map Prod.fst) path7_338 = true := by decide
theorem pass7_338 : test key7_338 keys8 cert7_338 = true := by decide +kernel
theorem row7_338 : ready key7_338 keys8 := bundle _ _ cert7_338 path7_338 audit7_338 pass7_338
def key7_289 : Key := [0, 0, 4, 0, 4, 1, 0, 4, 0, 5, 0, 7, 9, 1, 5, 9, 1, 6, 0, 6, 10, 1, 13, 1, 8, 1, 8, 141]
def cert7_289 : List (Raw64.Move × Ticket) := [
  (⟨7,256,0,0,0⟩,⟨142,[1, 9, 7, 10, 6, 0, 8, 2, 4, 3, 5, 11, 12],[5, 0, 7, 9, 8, 10, 4, 2, 6, 1, 3, 11, 12]⟩),
  (⟨7,1024,0,0,0⟩,⟨231,[0, 5, 6, 11, 12, 7, 4, 10, 3, 2, 8, 1, 9],[0, 11, 9, 8, 6, 1, 2, 5, 10, 12, 7, 3, 4]⟩),
  (⟨7,0,0,0,1⟩,⟨1122,[10, 0, 5, 3, 4, 9, 13, 6, 2, 11, 12, 1, 7, 8],[1, 11, 8, 3, 4, 2, 7, 12, 13, 5, 0, 9, 10, 6]⟩)]
def path7_289 : List (Audit64.Path (Codec64.parse key7_289).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_289 : Quick64.row (Codec64.parse key7_289).rows (cert7_289.map Prod.fst) path7_289 = true := by decide
theorem pass7_289 : test key7_289 keys8 cert7_289 = true := by decide +kernel
theorem row7_289 : ready key7_289 keys8 := bundle _ _ cert7_289 path7_289 audit7_289 pass7_289
def key7_762 : Key := [1, 0, 4, 1, 0, 5, 6, 1, 132, 0, 7, 8, 0, 1, 10, 134, 0, 1, 12, 132, 134, 137, 1, 12, 132, 134, 137, 139, 0, 9, 10, 12, 0, 4, 5, 10]
def cert7_762 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,0⟩,⟨810,[6, 2, 11, 4, 0, 12, 1, 8, 9, 10, 3, 5, 7],[4, 6, 1, 10, 3, 11, 0, 12, 7, 8, 9, 2, 5]⟩),
  (⟨0,0,0,0,1⟩,⟨493,[12, 0, 3, 2, 6, 8, 4, 7, 5, 1, 9, 10, 13, 11],[1, 9, 3, 2, 6, 8, 4, 7, 5, 10, 11, 13, 0, 12]⟩)]
def path7_762 : List (Audit64.Path (Codec64.parse key7_762).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_762 : Quick64.row (Codec64.parse key7_762).rows (cert7_762.map Prod.fst) path7_762 = true := by decide
theorem pass7_762 : test key7_762 keys8 cert7_762 = true := by decide +kernel
theorem row7_762 : ready key7_762 keys8 := bundle _ _ cert7_762 path7_762 audit7_762 pass7_762
def key7_678 : Key := [1, 0, 0, 5, 0, 5, 6, 1, 6, 130, 1, 7, 130, 1, 0, 5, 0, 4, 1, 0, 10, 11, 12, 1, 12, 130, 0, 11, 13, 15]
def cert7_678 : List (Raw64.Move × Ticket) := [
  (⟨11,512,0,0,0⟩,⟨408,[11, 12, 10, 2, 3, 9, 0, 1, 7, 4, 5, 8, 6],[6, 7, 3, 4, 9, 10, 12, 8, 11, 5, 2, 0, 1]⟩),
  (⟨11,0,0,0,1⟩,⟨1757,[0, 4, 5, 9, 11, 12, 7, 10, 8, 6, 13, 1, 2, 3],[0, 11, 12, 13, 1, 2, 9, 6, 8, 3, 7, 4, 5, 10]⟩)]
def path7_678 : List (Audit64.Path (Codec64.parse key7_678).rows) := [⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_678 : Quick64.row (Codec64.parse key7_678).rows (cert7_678.map Prod.fst) path7_678 = true := by decide
theorem pass7_678 : test key7_678 keys8 cert7_678 = true := by decide +kernel
theorem row7_678 : ready key7_678 keys8 := bundle _ _ cert7_678 path7_678 audit7_678 pass7_678
def key7_357 : Key := [0, 0, 4, 1, 1, 132, 0, 5, 0, 8, 0, 8, 9, 0, 4, 1, 9, 11, 1, 10, 11, 0, 5, 6, 7, 1, 4, 132, 133, 138, 139]
def cert7_357 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨533,[4, 5, 6, 10, 9, 7, 2, 3, 11, 1, 0, 8, 12],[10, 9, 6, 7, 0, 1, 2, 5, 11, 4, 3, 8, 12]⟩)]
def path7_357 : List (Audit64.Path (Codec64.parse key7_357).rows) := [⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_357 : Quick64.row (Codec64.parse key7_357).rows (cert7_357.map Prod.fst) path7_357 = true := by decide
theorem pass7_357 : test key7_357 keys8 cert7_357 = true := by decide +kernel
theorem row7_357 : ready key7_357 keys8 := bundle _ _ cert7_357 path7_357 audit7_357 pass7_357
def key7_99 : Key := [0, 0, 0, 5, 0, 6, 0, 1, 4, 1, 6, 1, 135, 0, 4, 5, 8, 1, 7, 8, 135, 1, 8, 135, 139, 1, 5, 135, 137, 139, 140, 0, 4, 7, 11]
def cert7_99 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨306,[2, 9, 10, 6, 11, 0, 13, 3, 5, 1, 12, 7, 4, 8],[5, 9, 0, 7, 12, 8, 3, 11, 13, 1, 2, 4, 10, 6]⟩)]
def path7_99 : List (Audit64.Path (Codec64.parse key7_99).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_99 : Quick64.row (Codec64.parse key7_99).rows (cert7_99.map Prod.fst) path7_99 = true := by decide
theorem pass7_99 : test key7_99 keys8 cert7_99 = true := by decide +kernel
theorem row7_99 : ready key7_99 keys8 := bundle _ _ cert7_99 path7_99 audit7_99 pass7_99
def key7_501 : Key := [0, 1, 1, 1, 131, 132, 1, 131, 132, 133, 0, 4, 0, 4, 1, 9, 133, 134, 0, 4, 7, 8, 0, 6, 10, 0, 5, 10, 13, 0, 5, 6, 9]
def cert7_501 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1111,[7, 11, 6, 9, 0, 10, 1, 12, 8, 3, 4, 2, 5],[4, 6, 11, 9, 10, 12, 2, 0, 8, 3, 5, 1, 7]⟩)]
def path7_501 : List (Audit64.Path (Codec64.parse key7_501).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_501 : Quick64.row (Codec64.parse key7_501).rows (cert7_501.map Prod.fst) path7_501 = true := by decide
theorem pass7_501 : test key7_501 keys8 cert7_501 = true := by decide +kernel
theorem row7_501 : ready key7_501 keys8 := bundle _ _ cert7_501 path7_501 audit7_501 pass7_501
def key7_62 : Key := [0, 0, 0, 4, 5, 1, 0, 5, 7, 0, 4, 1, 5, 9, 0, 6, 1, 11, 136, 1, 11, 136, 138, 0, 4, 8, 9]
def cert7_62 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨54,[4, 6, 0, 2, 3, 11, 7, 1, 5, 10, 8, 9],[2, 7, 3, 4, 0, 8, 1, 6, 10, 11, 9, 5]⟩)]
def path7_62 : List (Audit64.Path (Codec64.parse key7_62).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_62 : Quick64.row (Codec64.parse key7_62).rows (cert7_62.map Prod.fst) path7_62 = true := by decide
theorem pass7_62 : test key7_62 keys8 cert7_62 = true := by decide +kernel
theorem row7_62 : ready key7_62 keys8 := bundle _ _ cert7_62 path7_62 audit7_62 pass7_62
def key7_446 : Key := [0, 1, 0, 4, 0, 5, 0, 1, 131, 0, 8, 9, 0, 5, 6, 8, 1, 4, 8, 0, 4, 6, 10, 1, 7, 131, 135, 1, 7, 131, 135, 140]
def cert7_446 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨461,[3, 1, 2, 0, 10, 11, 6, 12, 4, 7, 9, 5, 8],[3, 1, 2, 0, 8, 11, 6, 9, 12, 10, 4, 5, 7]⟩)]
def path7_446 : List (Audit64.Path (Codec64.parse key7_446).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_446 : Quick64.row (Codec64.parse key7_446).rows (cert7_446.map Prod.fst) path7_446 = true := by decide
theorem pass7_446 : test key7_446 keys8 cert7_446 = true := by decide +kernel
theorem row7_446 : ready key7_446 keys8 := bundle _ _ cert7_446 path7_446 audit7_446 pass7_446
def key7_860 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 5, 12, 0, 7, 12, 0, 8, 13, 15, 0, 6, 13, 14]
def cert7_860 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨333,[7, 8, 2, 4, 6, 5, 12, 13, 10, 11, 9, 14, 1, 3, 0],[14, 12, 2, 13, 3, 5, 4, 0, 1, 10, 8, 9, 6, 7, 11]⟩)]
def path7_860 : List (Audit64.Path (Codec64.parse key7_860).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_860 : Quick64.row (Codec64.parse key7_860).rows (cert7_860.map Prod.fst) path7_860 = true := by decide
theorem pass7_860 : test key7_860 keys8 cert7_860 = true := by decide +kernel
theorem row7_860 : ready key7_860 keys8 := bundle _ _ cert7_860 path7_860 audit7_860 pass7_860
end Joined64
