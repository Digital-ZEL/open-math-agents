import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_654 : Key := [1, 0, 0, 5, 0, 1, 130, 1, 130, 134, 0, 6, 7, 8, 0, 5, 7, 9, 1, 1, 1, 1, 7, 130, 134, 135, 0, 12, 13, 14, 0, 4, 5, 6]
def cert7_654 : List (Raw64.Move × Ticket) := [
  (⟨9,3072,305,0,0⟩,⟨499,[3, 6, 7, 9, 13, 10, 0, 4, 5, 8, 12, 11, 1, 2],[6, 12, 13, 0, 7, 8, 1, 2, 9, 3, 5, 11, 10, 4]⟩),
  (⟨8,2560,49,0,0⟩,⟨1088,[11, 12, 6, 7, 13, 3, 1, 2, 0, 9, 4, 5, 8, 10],[8, 6, 7, 5, 10, 11, 2, 3, 12, 9, 13, 0, 1, 4]⟩),
  (⟨8,3072,49,0,0⟩,⟨1088,[11, 12, 6, 7, 13, 3, 1, 2, 0, 10, 4, 5, 8, 9],[8, 6, 7, 5, 10, 11, 2, 3, 12, 13, 9, 0, 1, 4]⟩),
  (⟨5,256,17,0,1⟩,⟨840,[2, 9, 10, 3, 1, 5, 12, 13, 6, 0, 11, 8, 4, 7, 14],[9, 4, 0, 3, 12, 5, 8, 13, 11, 1, 2, 10, 6, 7, 14]⟩),
  (⟨5,512,17,0,1⟩,⟨840,[2, 8, 10, 3, 1, 5, 12, 13, 6, 0, 11, 9, 4, 7, 14],[9, 4, 0, 3, 12, 5, 8, 13, 1, 11, 2, 10, 6, 7, 14]⟩),
  (⟨5,1024,17,0,1⟩,⟨840,[2, 8, 9, 3, 1, 5, 12, 13, 6, 0, 11, 10, 4, 7, 14],[9, 4, 0, 3, 12, 5, 8, 13, 1, 2, 11, 10, 6, 7, 14]⟩),
  (⟨4,256,1,0,1⟩,⟨274,[4, 13, 11, 1, 6, 9, 10, 5, 2, 14, 12, 0, 8, 3, 7],[11, 3, 8, 13, 0, 7, 4, 14, 12, 5, 6, 2, 10, 1, 9]⟩),
  (⟨4,512,1,0,1⟩,⟨274,[4, 13, 11, 1, 6, 8, 10, 5, 2, 14, 12, 0, 9, 3, 7],[11, 3, 8, 13, 0, 7, 4, 14, 5, 12, 6, 2, 10, 1, 9]⟩),
  (⟨4,1024,1,0,1⟩,⟨274,[4, 13, 11, 1, 6, 8, 9, 5, 2, 14, 12, 0, 10, 3, 7],[11, 3, 8, 13, 0, 7, 4, 14, 5, 6, 12, 2, 10, 1, 9]⟩),
  (⟨0,256,0,0,1⟩,⟨1579,[14, 9, 10, 12, 11, 3, 1, 2, 13, 6, 7, 8, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 11, 1, 2, 4, 3, 8, 0]⟩),
  (⟨0,512,0,0,1⟩,⟨1579,[14, 8, 10, 12, 11, 3, 1, 2, 13, 6, 7, 9, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 11, 2, 4, 3, 8, 0]⟩),
  (⟨0,1024,0,0,1⟩,⟨1579,[14, 8, 9, 12, 11, 3, 1, 2, 13, 6, 7, 10, 0, 4, 5],[12, 6, 7, 5, 13, 14, 9, 10, 1, 2, 11, 4, 3, 8, 0]⟩),
  (⟨10,2048,817,0,1⟩,⟨1659,[4, 5, 13, 6, 7, 12, 0, 10, 14, 3, 11, 8, 9, 1, 2],[6, 13, 14, 9, 0, 1, 3, 4, 11, 12, 7, 10, 5, 2, 8]⟩),
  (⟨9,1024,305,0,1⟩,⟨1829,[8, 10, 4, 5, 1, 2, 3, 9, 6, 7, 12, 11, 14, 0, 13],[13, 4, 5, 6, 2, 3, 8, 9, 0, 7, 1, 11, 10, 14, 12]⟩),
  (⟨9,2048,305,0,1⟩,⟨902,[3, 14, 10, 4, 5, 6, 7, 13, 0, 9, 12, 11, 8, 1, 2],[8, 13, 14, 0, 3, 4, 5, 6, 12, 9, 2, 11, 10, 7, 1]⟩),
  (⟨8,512,49,0,1⟩,⟨641,[1, 2, 0, 9, 3, 13, 8, 12, 6, 7, 11, 10, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 3, 11, 10, 7, 5, 12]⟩),
  (⟨8,1024,49,0,1⟩,⟨641,[1, 2, 0, 10, 3, 13, 8, 12, 6, 7, 11, 9, 14, 4, 5],[2, 0, 1, 4, 13, 14, 8, 9, 6, 11, 3, 10, 7, 5, 12]⟩),
  (⟨8,2048,49,0,1⟩,⟨1696,[4, 5, 13, 14, 6, 7, 0, 9, 10, 12, 11, 3, 1, 2, 8],[6, 12, 13, 11, 0, 1, 4, 5, 14, 7, 8, 10, 9, 2, 3]⟩)]
def path7_654 : List (Audit64.Path (Codec64.parse key7_654).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_654 : Quick64.row (Codec64.parse key7_654).rows (cert7_654.map Prod.fst) path7_654 = true := by decide
theorem pass7_654 : test key7_654 keys8 cert7_654 = true := by decide +kernel
theorem row7_654 : ready key7_654 keys8 := bundle _ _ cert7_654 path7_654 audit7_654 pass7_654
def key7_364 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 4, 6, 12, 0, 5, 7, 12, 0, 10, 11, 12, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 142]
def cert7_364 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1439,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 0, 14, 13, 4, 3, 2, 12, 10, 1, 5, 6, 9, 8, 7],[1, 9, 6, 5, 4, 10, 11, 14, 13, 12, 8, 0, 7, 3, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 0, 14, 13, 5, 3, 2, 12, 10, 1, 4, 6, 9, 8, 7],[1, 9, 6, 5, 10, 4, 11, 14, 13, 12, 8, 0, 7, 3, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 10, 3, 1, 6, 4, 0, 14, 12, 13, 7, 2, 11, 9, 8],[6, 3, 11, 2, 5, 0, 4, 10, 14, 13, 1, 12, 8, 9, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 10, 3, 1, 6, 5, 0, 14, 12, 13, 7, 2, 11, 9, 8],[6, 3, 11, 2, 0, 5, 4, 10, 14, 13, 1, 12, 8, 9, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 10, 2, 13, 6, 4, 5, 9, 12, 7],[3, 5, 7, 4, 10, 11, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 10, 2, 13, 6, 5, 4, 9, 12, 7],[3, 5, 7, 4, 11, 10, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 9, 3, 12, 6, 4, 5, 10, 13, 7],[5, 3, 4, 7, 10, 11, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 9, 3, 12, 6, 5, 4, 10, 13, 7],[5, 3, 4, 7, 11, 10, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1408,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1186,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1186,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_364 : List (Audit64.Path (Codec64.parse key7_364).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_364 : Quick64.row (Codec64.parse key7_364).rows (cert7_364.map Prod.fst) path7_364 = true := by decide
theorem pass7_364 : test key7_364 keys8 cert7_364 = true := by decide +kernel
theorem row7_364 : ready key7_364 keys8 := bundle _ _ cert7_364 path7_364 audit7_364 pass7_364
def key7_342 : Key := [0, 0, 4, 1, 1, 0, 7, 0, 6, 8, 1, 1, 136, 1, 5, 136, 137, 0, 4, 10, 0, 4, 11, 13, 0, 5, 8, 9]
def cert7_342 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1746,[2, 8, 12, 3, 5, 9, 10, 1, 11, 0, 4, 6, 7],[9, 7, 0, 3, 10, 4, 11, 12, 1, 5, 6, 8, 2]⟩),
  (⟨2,256,0,0,1⟩,⟨470,[9, 10, 5, 4, 3, 2, 1, 12, 0, 8, 11, 6, 7],[8, 6, 5, 4, 3, 2, 11, 12, 9, 0, 1, 10, 7]⟩),
  (⟨12,448,460,1,0⟩,⟨1688,[2, 3, 0, 1, 8, 6, 7, 12, 4, 5, 9, 10, 11],[2, 3, 0, 1, 8, 9, 5, 6, 4, 10, 11, 12, 7]⟩),
  (⟨12,268,460,1,0⟩,⟨1687,[6, 7, 11, 1, 8, 2, 3, 12, 9, 10, 4, 5, 0],[12, 3, 5, 6, 10, 11, 0, 1, 4, 8, 9, 2, 7]⟩),
  (⟨7,0,460,0,2⟩,⟨1750,[2, 3, 12, 13, 1, 9, 0, 10, 11, 7, 4, 5, 8, 6],[6, 4, 0, 1, 10, 11, 13, 9, 12, 5, 7, 8, 2, 3]⟩),
  (⟨6,0,460,0,2⟩,⟨1750,[2, 3, 12, 13, 1, 10, 0, 9, 11, 6, 4, 5, 8, 7],[6, 4, 0, 1, 10, 11, 9, 13, 12, 7, 5, 8, 2, 3]⟩),
  (⟨3,0,460,0,2⟩,⟨1749,[6, 7, 12, 13, 1, 5, 11, 4, 0, 3, 9, 10, 8, 2],[8, 4, 13, 9, 7, 5, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨2,0,460,0,2⟩,⟨1749,[6, 7, 12, 13, 1, 4, 11, 5, 0, 2, 9, 10, 8, 3],[8, 4, 9, 13, 5, 7, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨12,384,460,1,1⟩,⟨1157,[6, 12, 10, 2, 3, 4, 5, 8, 0, 9, 7, 13, 1, 11],[8, 12, 3, 4, 5, 6, 0, 10, 7, 9, 2, 13, 1, 11]⟩),
  (⟨12,320,460,1,1⟩,⟨1157,[7, 12, 9, 2, 3, 4, 5, 8, 0, 10, 6, 13, 1, 11],[8, 12, 3, 4, 5, 6, 10, 0, 7, 2, 9, 13, 1, 11]⟩),
  (⟨12,192,460,1,1⟩,⟨465,[4, 5, 9, 10, 2, 3, 13, 6, 7, 12, 11, 1, 0, 8],[12, 11, 4, 5, 0, 1, 7, 8, 13, 2, 3, 10, 9, 6]⟩),
  (⟨12,264,460,1,1⟩,⟨1155,[2, 12, 4, 6, 7, 9, 10, 8, 11, 5, 3, 13, 1, 0],[13, 12, 0, 10, 2, 9, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,260,460,1,1⟩,⟨1155,[3, 12, 5, 6, 7, 9, 10, 8, 11, 4, 2, 13, 1, 0],[13, 12, 10, 0, 9, 2, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,12,460,1,1⟩,⟨463,[9, 10, 4, 5, 6, 7, 13, 2, 3, 12, 0, 1, 11, 8],[10, 11, 7, 8, 2, 3, 4, 5, 13, 0, 1, 12, 9, 6]⟩),
  (⟨8,0,460,0,2⟩,⟨1810,[2, 3, 6, 7, 0, 11, 12, 13, 1, 4, 5, 9, 10, 8],[4, 8, 0, 1, 9, 10, 2, 3, 13, 11, 12, 5, 6, 7]⟩),
  (⟨12,256,460,1,2⟩,⟨1394,[8, 12, 1, 4, 5, 9, 10, 13, 14, 2, 3, 6, 7, 0, 11],[13, 2, 9, 10, 3, 4, 11, 12, 0, 5, 6, 14, 1, 7, 8]⟩),
  (⟨12,128,460,1,2⟩,⟨418,[11, 1, 10, 4, 5, 12, 2, 3, 8, 13, 14, 7, 0, 6, 9],[12, 1, 6, 7, 3, 4, 13, 11, 8, 14, 2, 0, 5, 9, 10]⟩),
  (⟨12,64,460,1,2⟩,⟨418,[11, 1, 9, 4, 5, 12, 2, 3, 8, 13, 14, 6, 0, 7, 10],[12, 1, 6, 7, 3, 4, 11, 13, 8, 2, 14, 0, 5, 9, 10]⟩),
  (⟨12,8,460,1,2⟩,⟨417,[0, 1, 4, 9, 10, 12, 6, 7, 8, 13, 14, 3, 11, 2, 5],[0, 1, 13, 11, 2, 14, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩),
  (⟨12,4,460,1,2⟩,⟨417,[0, 1, 5, 9, 10, 12, 6, 7, 8, 13, 14, 2, 11, 3, 4],[0, 1, 11, 13, 14, 2, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩)]
def path7_342 : List (Audit64.Path (Codec64.parse key7_342).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_342 : Quick64.row (Codec64.parse key7_342).rows (cert7_342.map Prod.fst) path7_342 = true := by decide
theorem pass7_342 : test key7_342 keys8 cert7_342 = true := by decide +kernel
theorem row7_342 : ready key7_342 keys8 := bundle _ _ cert7_342 path7_342 audit7_342 pass7_342
def key7_290 : Key := [0, 0, 4, 0, 4, 1, 0, 5, 7, 0, 6, 1, 5, 133, 0, 1, 11, 133, 136, 1, 11, 133, 136, 138, 1, 4, 133, 136, 138, 139, 1, 6, 9, 0, 8, 9, 11]
def cert7_290 : List (Raw64.Move × Ticket) := [
  (⟨11,64,0,0,0⟩,⟨914,[1, 3, 6, 2, 11, 4, 5, 8, 9, 7, 10, 0, 12],[11, 0, 3, 1, 5, 6, 2, 9, 7, 8, 10, 4, 12]⟩),
  (⟨11,8,0,0,0⟩,⟨1334,[3, 2, 6, 4, 8, 9, 12, 11, 1, 7, 0, 10, 5],[10, 8, 1, 0, 3, 12, 2, 9, 4, 5, 11, 7, 6]⟩),
  (⟨11,0,0,0,1⟩,⟨689,[5, 11, 13, 3, 4, 0, 2, 6, 1, 10, 7, 8, 9, 12],[5, 8, 6, 3, 4, 0, 7, 10, 11, 12, 9, 1, 13, 2]⟩)]
def path7_290 : List (Audit64.Path (Codec64.parse key7_290).rows) := [⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_290 : Quick64.row (Codec64.parse key7_290).rows (cert7_290.map Prod.fst) path7_290 = true := by decide
theorem pass7_290 : test key7_290 keys8 cert7_290 = true := by decide +kernel
theorem row7_290 : ready key7_290 keys8 := bundle _ _ cert7_290 path7_290 audit7_290 pass7_290
def key7_764 : Key := [1, 0, 4, 1, 5, 0, 4, 0, 1, 0, 5, 1, 8, 1, 8, 137, 0, 7, 8, 0, 9, 10, 13, 0, 7, 10, 1, 15]
def cert7_764 : List (Raw64.Move × Ticket) := [
  (⟨0,4,0,0,0⟩,⟨753,[6, 5, 9, 2, 0, 7, 8, 3, 11, 10, 12, 1, 4],[4, 11, 3, 7, 12, 1, 0, 5, 6, 2, 9, 8, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨704,[10, 12, 1, 4, 6, 9, 11, 2, 3, 7, 8, 0, 5, 13],[11, 2, 7, 8, 3, 12, 4, 9, 10, 5, 0, 6, 1, 13]⟩)]
def path7_764 : List (Audit64.Path (Codec64.parse key7_764).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_764 : Quick64.row (Codec64.parse key7_764).rows (cert7_764.map Prod.fst) path7_764 = true := by decide
theorem pass7_764 : test key7_764 keys8 cert7_764 = true := by decide +kernel
theorem row7_764 : ready key7_764 keys8 := bundle _ _ cert7_764 path7_764 audit7_764 pass7_764
def key7_679 : Key := [1, 0, 0, 5, 0, 5, 6, 1, 7, 130, 1, 6, 130, 1, 0, 5, 0, 4, 1, 0, 10, 11, 12, 1, 12, 130, 0, 11, 13, 15]
def cert7_679 : List (Raw64.Move × Ticket) := [
  (⟨11,512,0,0,0⟩,⟨409,[11, 12, 10, 2, 3, 9, 0, 1, 7, 4, 5, 8, 6],[6, 7, 3, 4, 9, 10, 12, 8, 11, 5, 2, 0, 1]⟩),
  (⟨11,0,0,0,1⟩,⟨1758,[0, 4, 5, 9, 11, 12, 7, 10, 8, 6, 13, 1, 2, 3],[0, 11, 12, 13, 1, 2, 9, 6, 8, 3, 7, 4, 5, 10]⟩)]
def path7_679 : List (Audit64.Path (Codec64.parse key7_679).rows) := [⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_679 : Quick64.row (Codec64.parse key7_679).rows (cert7_679.map Prod.fst) path7_679 = true := by decide
theorem pass7_679 : test key7_679 keys8 cert7_679 = true := by decide +kernel
theorem row7_679 : ready key7_679 keys8 := bundle _ _ cert7_679 path7_679 audit7_679 pass7_679
def key7_358 : Key := [0, 0, 4, 1, 1, 132, 0, 5, 0, 8, 0, 8, 9, 0, 4, 1, 10, 11, 1, 9, 11, 0, 5, 6, 7, 1, 4, 132, 133, 138, 139]
def cert7_358 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨533,[4, 6, 5, 10, 9, 7, 2, 3, 11, 1, 0, 8, 12],[10, 9, 6, 7, 0, 2, 1, 5, 11, 4, 3, 8, 12]⟩)]
def path7_358 : List (Audit64.Path (Codec64.parse key7_358).rows) := [⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_358 : Quick64.row (Codec64.parse key7_358).rows (cert7_358.map Prod.fst) path7_358 = true := by decide
theorem pass7_358 : test key7_358 keys8 cert7_358 = true := by decide +kernel
theorem row7_358 : ready key7_358 keys8 := bundle _ _ cert7_358 path7_358 audit7_358 pass7_358
def key7_104 : Key := [0, 0, 0, 5, 1, 1, 1, 4, 0, 9, 0, 4, 5, 6, 0, 5, 8, 10, 0, 6, 7, 10, 1, 4, 135]
def cert7_104 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1052,[5, 11, 6, 10, 8, 9, 7, 3, 4, 1, 2, 0],[11, 9, 10, 7, 8, 0, 2, 6, 4, 5, 3, 1]⟩)]
def path7_104 : List (Audit64.Path (Codec64.parse key7_104).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_104 : Quick64.row (Codec64.parse key7_104).rows (cert7_104.map Prod.fst) path7_104 = true := by decide
theorem pass7_104 : test key7_104 keys8 cert7_104 = true := by decide +kernel
theorem row7_104 : ready key7_104 keys8 := bundle _ _ cert7_104 path7_104 audit7_104 pass7_104
def key7_505 : Key := [0, 1, 1, 4, 0, 4, 0, 7, 1, 1, 7, 131, 135, 0, 9, 0, 8, 0, 4, 9, 12, 1, 11, 135, 136, 1, 11, 135, 136, 140, 0, 5, 8, 12]
def cert7_505 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨710,[7, 6, 9, 12, 13, 1, 10, 11, 5, 3, 4, 8, 2, 0],[13, 5, 12, 9, 10, 8, 1, 0, 11, 2, 6, 7, 3, 4]⟩)]
def path7_505 : List (Audit64.Path (Codec64.parse key7_505).rows) := [⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_505 : Quick64.row (Codec64.parse key7_505).rows (cert7_505.map Prod.fst) path7_505 = true := by decide
theorem pass7_505 : test key7_505 keys8 cert7_505 = true := by decide +kernel
theorem row7_505 : ready key7_505 keys8 := bundle _ _ cert7_505 path7_505 audit7_505 pass7_505
def key7_71 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 1, 6, 1, 1, 7, 135, 1, 7, 135, 137, 0, 6, 8, 10, 0, 4, 8, 9, 1, 5, 135, 137, 138, 1, 5, 135, 137, 138, 141]
def cert7_71 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1012,[0, 11, 12, 7, 8, 3, 1, 5, 9, 6, 13, 2, 4, 10],[0, 6, 11, 5, 12, 7, 9, 3, 4, 8, 13, 1, 2, 10]⟩)]
def path7_71 : List (Audit64.Path (Codec64.parse key7_71).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_71 : Quick64.row (Codec64.parse key7_71).rows (cert7_71.map Prod.fst) path7_71 = true := by decide
theorem pass7_71 : test key7_71 keys8 cert7_71 = true := by decide +kernel
theorem row7_71 : ready key7_71 keys8 := bundle _ _ cert7_71 path7_71 audit7_71 pass7_71
def key7_451 : Key := [0, 1, 0, 4, 1, 6, 0, 5, 0, 4, 1, 133, 1, 133, 136, 1, 133, 136, 137, 0, 7, 8, 9, 0, 4, 6, 8, 1, 9, 133, 136, 137, 138, 0, 10, 11, 12]
def cert7_451 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨18,[12, 3, 4, 2, 10, 6, 7, 8, 5, 0, 9, 11, 1, 13],[9, 12, 3, 1, 2, 8, 5, 6, 7, 10, 4, 11, 0, 13]⟩)]
def path7_451 : List (Audit64.Path (Codec64.parse key7_451).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_451 : Quick64.row (Codec64.parse key7_451).rows (cert7_451.map Prod.fst) path7_451 = true := by decide
theorem pass7_451 : test key7_451 keys8 cert7_451 = true := by decide +kernel
theorem row7_451 : ready key7_451 keys8 := bundle _ _ cert7_451 path7_451 audit7_451 pass7_451
def key7_861 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 5, 13, 0, 8, 12, 14, 0, 6, 13, 0, 7, 12, 16]
def cert7_861 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨328,[7, 8, 1, 2, 6, 5, 10, 12, 11, 13, 9, 14, 3, 4, 0],[14, 2, 3, 12, 13, 5, 4, 0, 1, 10, 6, 8, 7, 9, 11]⟩)]
def path7_861 : List (Audit64.Path (Codec64.parse key7_861).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_861 : Quick64.row (Codec64.parse key7_861).rows (cert7_861.map Prod.fst) path7_861 = true := by decide
theorem pass7_861 : test key7_861 keys8 cert7_861 = true := by decide +kernel
theorem row7_861 : ready key7_861 keys8 := bundle _ _ cert7_861 path7_861 audit7_861 pass7_861
end Joined64
