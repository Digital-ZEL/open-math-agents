import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_855 : Key := [1, 1, 1, 131, 1, 131, 132, 0, 0, 0, 9, 1, 9, 130, 131, 132, 133, 0, 4, 10, 0, 5, 6, 7, 1, 0, 8, 9, 14, 0, 8, 10, 12, 1, 8]
def cert7_855 : List (Raw64.Move × Ticket) := [
  (⟨0,1026,0,0,0⟩,⟨113,[8, 11, 6, 7, 9, 1, 4, 13, 10, 2, 3, 12, 0, 5],[12, 5, 9, 10, 6, 13, 2, 3, 0, 4, 8, 1, 11, 7]⟩),
  (⟨0,1028,0,0,0⟩,⟨113,[8, 11, 6, 7, 9, 2, 4, 13, 10, 1, 3, 12, 0, 5],[12, 9, 5, 10, 6, 13, 2, 3, 0, 4, 8, 1, 11, 7]⟩),
  (⟨0,1032,0,0,0⟩,⟨113,[8, 11, 6, 7, 9, 3, 4, 13, 10, 1, 2, 12, 0, 5],[12, 9, 10, 5, 6, 13, 2, 3, 0, 4, 8, 1, 11, 7]⟩),
  (⟨7,8192,15,0,1⟩,⟨1162,[0, 4, 8, 7, 12, 9, 6, 13, 1, 2, 3, 10, 5, 11, 14],[0, 8, 9, 10, 1, 12, 6, 3, 2, 5, 11, 13, 4, 7, 14]⟩),
  (⟨3,1024,7,0,1⟩,⟨194,[4, 5, 6, 12, 10, 1, 2, 9, 8, 0, 11, 7, 13, 14, 3],[9, 5, 6, 14, 0, 1, 2, 11, 8, 7, 4, 10, 3, 12, 13]⟩),
  (⟨3,8192,7,0,1⟩,⟨1267,[13, 11, 14, 6, 5, 7, 8, 3, 12, 10, 9, 0, 1, 2, 4],[11, 12, 13, 7, 14, 4, 3, 5, 6, 10, 9, 1, 8, 0, 2]⟩),
  (⟨2,1024,3,0,1⟩,⟨1023,[9, 3, 11, 8, 7, 13, 4, 2, 14, 10, 0, 6, 1, 5, 12],[10, 12, 7, 1, 6, 13, 11, 4, 3, 0, 9, 2, 14, 5, 8]⟩),
  (⟨2,8192,3,0,1⟩,⟨1778,[7, 3, 1, 12, 14, 4, 11, 5, 10, 8, 2, 13, 6, 9, 0],[14, 2, 10, 1, 5, 7, 12, 0, 9, 13, 8, 6, 3, 11, 4]⟩),
  (⟨1,1024,1,0,1⟩,⟨1151,[13, 1, 5, 0, 14, 12, 9, 4, 8, 10, 2, 3, 6, 11, 7],[3, 1, 10, 11, 7, 2, 12, 14, 8, 6, 9, 13, 5, 0, 4]⟩),
  (⟨1,8192,1,0,1⟩,⟨1716,[7, 0, 4, 2, 3, 8, 12, 5, 11, 6, 9, 10, 1, 13, 14],[1, 12, 3, 4, 2, 7, 9, 0, 5, 10, 11, 8, 6, 13, 14]⟩),
  (⟨0,1024,0,0,1⟩,⟨1090,[13, 9, 5, 0, 4, 6, 8, 12, 10, 1, 2, 3, 14, 7, 11],[3, 9, 10, 11, 4, 2, 5, 13, 6, 1, 8, 14, 7, 0, 12]⟩),
  (⟨0,2,0,0,1⟩,⟨1142,[10, 12, 9, 1, 4, 11, 14, 7, 0, 6, 13, 2, 3, 8, 5],[8, 3, 11, 12, 4, 14, 9, 7, 13, 2, 0, 5, 1, 10, 6]⟩),
  (⟨0,4,0,0,1⟩,⟨1142,[10, 12, 9, 2, 4, 11, 14, 7, 0, 6, 13, 1, 3, 8, 5],[8, 11, 3, 12, 4, 14, 9, 7, 13, 2, 0, 5, 1, 10, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨1142,[10, 12, 9, 3, 4, 11, 14, 7, 0, 6, 13, 1, 2, 8, 5],[8, 11, 12, 3, 4, 14, 9, 7, 13, 2, 0, 5, 1, 10, 6]⟩)]
def path7_855 : List (Audit64.Path (Codec64.parse key7_855).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_855 : Quick64.row (Codec64.parse key7_855).rows (cert7_855.map Prod.fst) path7_855 = true := by decide
theorem pass7_855 : test key7_855 keys8 cert7_855 = true := by decide +kernel
theorem row7_855 : ready key7_855 keys8 := bundle _ _ cert7_855 path7_855 audit7_855 pass7_855
def key7_365 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 4, 7, 12, 0, 5, 6, 12, 0, 10, 11, 12, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 142]
def cert7_365 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1438,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 1, 14, 13, 4, 3, 2, 12, 9, 0, 5, 6, 10, 8, 7],[9, 1, 6, 5, 4, 10, 11, 14, 13, 8, 12, 0, 7, 3, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 1, 14, 13, 5, 3, 2, 12, 9, 0, 4, 6, 10, 8, 7],[9, 1, 6, 5, 10, 4, 11, 14, 13, 8, 12, 0, 7, 3, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 9, 3, 0, 6, 4, 1, 14, 12, 13, 7, 2, 11, 10, 8],[3, 6, 11, 2, 5, 0, 4, 10, 14, 1, 13, 12, 8, 9, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 9, 3, 0, 6, 5, 1, 14, 12, 13, 7, 2, 11, 10, 8],[3, 6, 11, 2, 0, 5, 4, 10, 14, 1, 13, 12, 8, 9, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 9, 2, 13, 6, 4, 5, 10, 12, 7],[5, 3, 7, 4, 10, 11, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 1, 3, 0, 9, 2, 13, 6, 5, 4, 10, 12, 7],[5, 3, 7, 4, 11, 10, 9, 14, 2, 6, 12, 1, 13, 8, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 10, 3, 12, 6, 4, 5, 9, 13, 7],[3, 5, 4, 7, 10, 11, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 0, 2, 1, 10, 3, 12, 6, 5, 4, 9, 13, 7],[3, 5, 4, 7, 11, 10, 9, 14, 2, 12, 6, 1, 8, 13, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1406,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1188,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1188,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_365 : List (Audit64.Path (Codec64.parse key7_365).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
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
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_365 : Quick64.row (Codec64.parse key7_365).rows (cert7_365.map Prod.fst) path7_365 = true := by decide
theorem pass7_365 : test key7_365 keys8 cert7_365 = true := by decide +kernel
theorem row7_365 : ready key7_365 keys8 := bundle _ _ cert7_365 path7_365 audit7_365 pass7_365
def key7_343 : Key := [0, 0, 4, 1, 1, 0, 7, 0, 6, 8, 1, 1, 136, 1, 5, 136, 137, 0, 4, 11, 0, 4, 10, 13, 0, 5, 8, 9]
def cert7_343 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1747,[2, 8, 12, 3, 5, 9, 10, 1, 11, 0, 4, 6, 7],[9, 7, 0, 3, 10, 4, 11, 12, 1, 5, 6, 8, 2]⟩),
  (⟨2,256,0,0,1⟩,⟨471,[9, 10, 5, 4, 3, 2, 1, 12, 0, 8, 11, 6, 7],[8, 6, 5, 4, 3, 2, 11, 12, 9, 0, 1, 10, 7]⟩),
  (⟨12,448,460,1,0⟩,⟨1689,[2, 3, 0, 1, 8, 6, 7, 12, 4, 5, 9, 10, 11],[2, 3, 0, 1, 8, 9, 5, 6, 4, 10, 11, 12, 7]⟩),
  (⟨12,268,460,1,0⟩,⟨1689,[6, 7, 11, 1, 8, 2, 3, 12, 9, 10, 4, 5, 0],[12, 3, 5, 6, 10, 11, 0, 1, 4, 8, 9, 2, 7]⟩),
  (⟨7,0,460,0,2⟩,⟨1750,[2, 3, 12, 13, 1, 10, 0, 9, 11, 7, 4, 5, 8, 6],[6, 4, 0, 1, 10, 11, 13, 9, 12, 7, 5, 8, 2, 3]⟩),
  (⟨6,0,460,0,2⟩,⟨1750,[2, 3, 12, 13, 1, 9, 0, 10, 11, 6, 4, 5, 8, 7],[6, 4, 0, 1, 10, 11, 9, 13, 12, 5, 7, 8, 2, 3]⟩),
  (⟨3,0,460,0,2⟩,⟨1750,[6, 7, 12, 13, 1, 5, 11, 4, 0, 3, 9, 10, 8, 2],[8, 4, 13, 9, 7, 5, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨2,0,460,0,2⟩,⟨1750,[6, 7, 12, 13, 1, 4, 11, 5, 0, 2, 9, 10, 8, 3],[8, 4, 9, 13, 5, 7, 0, 1, 12, 10, 11, 6, 2, 3]⟩),
  (⟨12,384,460,1,1⟩,⟨1157,[6, 12, 9, 2, 3, 4, 5, 8, 0, 10, 7, 13, 1, 11],[8, 12, 3, 4, 5, 6, 0, 10, 7, 2, 9, 13, 1, 11]⟩),
  (⟨12,320,460,1,1⟩,⟨1157,[7, 12, 10, 2, 3, 4, 5, 8, 0, 9, 6, 13, 1, 11],[8, 12, 3, 4, 5, 6, 10, 0, 7, 9, 2, 13, 1, 11]⟩),
  (⟨12,192,460,1,1⟩,⟨466,[4, 5, 9, 10, 2, 3, 13, 6, 7, 12, 11, 1, 0, 8],[12, 11, 4, 5, 0, 1, 7, 8, 13, 2, 3, 10, 9, 6]⟩),
  (⟨12,264,460,1,1⟩,⟨1157,[2, 12, 4, 6, 7, 9, 10, 8, 11, 5, 3, 13, 1, 0],[13, 12, 0, 10, 2, 9, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,260,460,1,1⟩,⟨1157,[3, 12, 5, 6, 7, 9, 10, 8, 11, 4, 2, 13, 1, 0],[13, 12, 10, 0, 9, 2, 3, 4, 7, 5, 6, 8, 1, 11]⟩),
  (⟨12,12,460,1,1⟩,⟨466,[9, 10, 4, 5, 6, 7, 13, 2, 3, 12, 0, 1, 11, 8],[10, 11, 7, 8, 2, 3, 4, 5, 13, 0, 1, 12, 9, 6]⟩),
  (⟨8,0,460,0,2⟩,⟨1811,[2, 3, 6, 7, 0, 11, 12, 13, 1, 4, 5, 9, 10, 8],[4, 8, 0, 1, 9, 10, 2, 3, 13, 11, 12, 5, 6, 7]⟩),
  (⟨12,256,460,1,2⟩,⟨1396,[8, 12, 1, 4, 5, 9, 10, 13, 14, 2, 3, 6, 7, 0, 11],[13, 2, 9, 10, 3, 4, 11, 12, 0, 5, 6, 14, 1, 7, 8]⟩),
  (⟨12,128,460,1,2⟩,⟨418,[11, 1, 9, 4, 5, 12, 2, 3, 8, 13, 14, 7, 0, 6, 10],[12, 1, 6, 7, 3, 4, 13, 11, 8, 2, 14, 0, 5, 9, 10]⟩),
  (⟨12,64,460,1,2⟩,⟨418,[11, 1, 10, 4, 5, 12, 2, 3, 8, 13, 14, 6, 0, 7, 9],[12, 1, 6, 7, 3, 4, 11, 13, 8, 14, 2, 0, 5, 9, 10]⟩),
  (⟨12,8,460,1,2⟩,⟨418,[0, 1, 4, 9, 10, 12, 6, 7, 8, 13, 14, 3, 11, 2, 5],[0, 1, 13, 11, 2, 14, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩),
  (⟨12,4,460,1,2⟩,⟨418,[0, 1, 5, 9, 10, 12, 6, 7, 8, 13, 14, 2, 11, 3, 4],[0, 1, 11, 13, 14, 2, 6, 7, 8, 3, 4, 12, 5, 9, 10]⟩)]
def path7_343 : List (Audit64.Path (Codec64.parse key7_343).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_343 : Quick64.row (Codec64.parse key7_343).rows (cert7_343.map Prod.fst) path7_343 = true := by decide
theorem pass7_343 : test key7_343 keys8 cert7_343 = true := by decide +kernel
theorem row7_343 : ready key7_343 keys8 := bundle _ _ cert7_343 path7_343 audit7_343 pass7_343
def key7_297 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 7, 0, 6, 0, 7, 1, 9, 1, 10, 1, 10, 138, 1, 4, 138, 139, 1, 5, 138, 139, 140, 0, 7, 8, 9]
def cert7_297 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨172,[6, 4, 12, 2, 10, 11, 13, 3, 8, 9, 0, 1, 7, 5],[10, 11, 3, 7, 1, 13, 0, 12, 8, 9, 4, 5, 2, 6]⟩)]
def path7_297 : List (Audit64.Path (Codec64.parse key7_297).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_297 : Quick64.row (Codec64.parse key7_297).rows (cert7_297.map Prod.fst) path7_297 = true := by decide
theorem pass7_297 : test key7_297 keys8 cert7_297 = true := by decide +kernel
theorem row7_297 : ready key7_297 keys8 := bundle _ _ cert7_297 path7_297 audit7_297 pass7_297
def key7_779 : Key := [1, 1, 0, 0, 1, 7, 131, 0, 6, 7, 1, 0, 5, 7, 0, 6, 9, 10, 1, 131, 134, 1, 131, 134, 0, 4, 10, 11, 0, 6, 13, 14]
def cert7_779 : List (Raw64.Move × Ticket) := [
  (⟨6,16,0,0,0⟩,⟨1447,[4, 6, 1, 11, 3, 5, 8, 12, 0, 7, 2, 9, 10],[8, 2, 10, 4, 0, 5, 1, 9, 6, 11, 12, 3, 7]⟩),
  (⟨6,0,0,0,1⟩,⟨569,[5, 3, 7, 11, 1, 9, 10, 2, 13, 4, 8, 0, 12, 6],[11, 4, 7, 1, 9, 0, 13, 2, 10, 5, 6, 3, 12, 8]⟩)]
def path7_779 : List (Audit64.Path (Codec64.parse key7_779).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_779 : Quick64.row (Codec64.parse key7_779).rows (cert7_779.map Prod.fst) path7_779 = true := by decide
theorem pass7_779 : test key7_779 keys8 cert7_779 = true := by decide +kernel
theorem row7_779 : ready key7_779 keys8 := bundle _ _ cert7_779 path7_779 audit7_779 pass7_779
def key7_694 : Key := [1, 0, 1, 0, 0, 4, 1, 7, 1, 0, 5, 7, 8, 0, 6, 8, 1, 130, 132, 135, 0, 5, 12, 13, 0, 6, 7, 10, 1, 5, 139]
def cert7_694 : List (Raw64.Move × Ticket) := [
  (⟨2,4096,0,0,0⟩,⟨436,[3, 7, 10, 1, 5, 2, 9, 4, 11, 8, 12, 6, 0],[12, 3, 5, 0, 7, 4, 11, 1, 9, 6, 2, 8, 10]⟩),
  (⟨2,0,0,0,1⟩,⟨1327,[0, 10, 9, 5, 12, 13, 4, 7, 6, 8, 3, 11, 2, 1],[0, 13, 12, 10, 6, 3, 8, 7, 9, 2, 1, 11, 4, 5]⟩)]
def path7_694 : List (Audit64.Path (Codec64.parse key7_694).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_694 : Quick64.row (Codec64.parse key7_694).rows (cert7_694.map Prod.fst) path7_694 = true := by decide
theorem pass7_694 : test key7_694 keys8 cert7_694 = true := by decide +kernel
theorem row7_694 : ready key7_694 keys8 := bundle _ _ cert7_694 path7_694 audit7_694 pass7_694
def key7_360 : Key := [0, 0, 4, 1, 1, 132, 0, 6, 1, 8, 0, 5, 6, 0, 0, 7, 10, 11, 1, 5, 132, 133, 1, 11, 133, 1, 4, 133, 139, 0, 4, 8, 11]
def cert7_360 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,0⟩,⟨192,[4, 1, 6, 2, 8, 11, 12, 7, 3, 5, 0, 10, 9],[10, 1, 3, 8, 0, 9, 2, 7, 4, 12, 11, 5, 6]⟩),
  (⟨2,2048,0,0,0⟩,⟨917,[0, 3, 11, 8, 4, 6, 5, 12, 10, 7, 9, 1, 2],[0, 11, 12, 1, 4, 6, 5, 9, 3, 10, 8, 2, 7]⟩),
  (⟨2,32,0,0,0⟩,⟨276,[12, 6, 10, 1, 11, 5, 2, 9, 4, 0, 7, 8, 3],[9, 3, 6, 12, 8, 5, 1, 10, 11, 7, 2, 4, 0]⟩),
  (⟨2,0,0,0,1⟩,⟨371,[7, 1, 10, 3, 11, 0, 13, 5, 4, 12, 2, 9, 8, 6],[5, 1, 10, 3, 8, 7, 13, 0, 12, 11, 2, 4, 9, 6]⟩)]
def path7_360 : List (Audit64.Path (Codec64.parse key7_360).rows) := []
theorem audit7_360 : Quick64.row (Codec64.parse key7_360).rows (cert7_360.map Prod.fst) path7_360 = true := by decide
theorem pass7_360 : test key7_360 keys8 cert7_360 = true := by decide +kernel
theorem row7_360 : ready key7_360 keys8 := bundle _ _ cert7_360 path7_360 audit7_360 pass7_360
def key7_107 : Key := [0, 0, 0, 5, 1, 5, 0, 4, 5, 6, 1, 133, 0, 4, 0, 4, 7, 1, 10, 135, 1, 10, 135, 138, 0, 6, 9, 11]
def cert7_107 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨76,[4, 10, 3, 11, 2, 0, 7, 1, 8, 9, 5, 6],[5, 7, 4, 2, 0, 10, 11, 6, 8, 9, 1, 3]⟩)]
def path7_107 : List (Audit64.Path (Codec64.parse key7_107).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_107 : Quick64.row (Codec64.parse key7_107).rows (cert7_107.map Prod.fst) path7_107 = true := by decide
theorem pass7_107 : test key7_107 keys8 cert7_107 = true := by decide +kernel
theorem row7_107 : ready key7_107 keys8 := bundle _ _ cert7_107 path7_107 audit7_107 pass7_107
def key7_507 : Key := [0, 1, 1, 4, 1, 4, 132, 0, 0, 4, 8, 0, 5, 0, 8, 9, 10, 0, 10, 1, 1, 12, 131, 132, 133, 0, 12, 13, 1, 8, 15, 132, 133, 140]
def cert7_507 : List (Raw64.Move × Ticket) := [
  (⟨12,2,0,0,0⟩,⟨237,[8, 4, 7, 10, 11, 9, 0, 5, 1, 6, 12, 2, 3],[6, 8, 11, 12, 1, 7, 9, 2, 0, 5, 3, 4, 10]⟩),
  (⟨12,0,0,0,1⟩,⟨986,[8, 2, 3, 10, 9, 5, 6, 0, 1, 13, 11, 7, 12, 4],[7, 8, 1, 2, 13, 5, 6, 11, 0, 4, 3, 10, 12, 9]⟩)]
def path7_507 : List (Audit64.Path (Codec64.parse key7_507).rows) := [⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_507 : Quick64.row (Codec64.parse key7_507).rows (cert7_507.map Prod.fst) path7_507 = true := by decide
theorem pass7_507 : test key7_507 keys8 cert7_507 = true := by decide +kernel
theorem row7_507 : ready key7_507 keys8 := bundle _ _ cert7_507 path7_507 audit7_507 pass7_507
def key7_80 : Key := [0, 0, 0, 5, 0, 4, 5, 1, 6, 0, 5, 6, 1, 1, 136, 0, 10, 11, 1, 7, 136, 137, 1, 4, 136, 137, 139, 0, 4, 12, 1, 9, 15, 136, 137, 139, 140]
def cert7_80 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨271,[5, 11, 4, 2, 8, 13, 9, 3, 10, 12, 0, 1, 6, 7],[10, 11, 3, 7, 2, 0, 12, 13, 4, 6, 8, 1, 9, 5]⟩)]
def path7_80 : List (Audit64.Path (Codec64.parse key7_80).rows) := [⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_80 : Quick64.row (Codec64.parse key7_80).rows (cert7_80.map Prod.fst) path7_80 = true := by decide
theorem pass7_80 : test key7_80 keys8 cert7_80 = true := by decide +kernel
theorem row7_80 : ready key7_80 keys8 := bundle _ _ cert7_80 path7_80 audit7_80 pass7_80
def key7_457 : Key := [0, 1, 0, 4, 5, 0, 4, 0, 4, 6, 1, 131, 1, 131, 135, 0, 8, 10, 0, 7, 9, 0, 5, 11, 12, 1, 7, 136]
def cert7_457 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨909,[8, 10, 5, 3, 6, 4, 0, 9, 2, 11, 7, 1],[6, 11, 8, 3, 5, 2, 4, 10, 0, 7, 1, 9]⟩)]
def path7_457 : List (Audit64.Path (Codec64.parse key7_457).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_457 : Quick64.row (Codec64.parse key7_457).rows (cert7_457.map Prod.fst) path7_457 = true := by decide
theorem pass7_457 : test key7_457 keys8 cert7_457 = true := by decide +kernel
theorem row7_457 : ready key7_457 keys8 := bundle _ _ cert7_457 path7_457 audit7_457 pass7_457
def key7_862 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 6, 12, 0, 5, 12, 14, 0, 7, 13, 0, 8, 13, 16]
def cert7_862 : List (Raw64.Move × Ticket) := [
  (⟨5,1,0,0,0⟩,⟨578,[12, 13, 6, 5, 10, 11, 3, 4, 1, 2, 0, 8, 7, 9],[10, 8, 9, 6, 7, 3, 2, 12, 11, 13, 4, 5, 0, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨649,[10, 11, 3, 4, 8, 1, 2, 14, 0, 7, 5, 12, 13, 6, 9],[8, 5, 6, 2, 3, 10, 13, 9, 4, 14, 0, 1, 11, 12, 7]⟩)]
def path7_862 : List (Audit64.Path (Codec64.parse key7_862).rows) := []
theorem audit7_862 : Quick64.row (Codec64.parse key7_862).rows (cert7_862.map Prod.fst) path7_862 = true := by decide
theorem pass7_862 : test key7_862 keys8 cert7_862 = true := by decide +kernel
theorem row7_862 : ready key7_862 keys8 := bundle _ _ cert7_862 path7_862 audit7_862 pass7_862
end Joined64
