import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_110 : Key := [1, 0, 1, 130, 1, 130, 0, 1, 8, 130, 132, 133, 1, 8, 130, 132, 133, 135, 0, 5, 1, 5, 0, 6, 7, 11, 1, 11, 0, 4, 5, 8]
def cert5_110 : List (Raw64.Move × Ticket) := [
  (⟨6,1280,45,0,0⟩,⟨268,[6, 8, 7, 4, 1, 10, 9, 5, 0, 11, 2, 3],[8, 4, 10, 11, 3, 7, 0, 2, 1, 6, 5, 9]⟩),
  (⟨5,1280,13,0,0⟩,⟨284,[9, 2, 3, 6, 11, 7, 5, 4, 8, 1, 10, 0],[11, 9, 1, 2, 7, 6, 3, 5, 8, 0, 10, 4]⟩),
  (⟨2,264,1,0,0⟩,⟨409,[8, 5, 6, 7, 11, 4, 10, 9, 0, 2, 1, 3],[8, 10, 9, 11, 5, 1, 2, 3, 0, 7, 6, 4]⟩),
  (⟨6,256,45,0,1⟩,⟨27,[9, 1, 7, 6, 11, 0, 4, 8, 2, 3, 10, 5, 12],[5, 1, 8, 9, 6, 11, 3, 2, 7, 0, 10, 4, 12]⟩),
  (⟨6,1024,45,0,1⟩,⟨326,[8, 9, 10, 4, 6, 7, 2, 3, 12, 1, 11, 5, 0],[12, 9, 6, 7, 3, 11, 4, 5, 0, 1, 2, 10, 8]⟩),
  (⟨5,256,13,0,1⟩,⟨181,[5, 4, 12, 9, 11, 0, 6, 8, 2, 3, 7, 1, 10],[5, 11, 8, 9, 1, 0, 6, 10, 7, 3, 12, 4, 2]⟩),
  (⟨5,1024,13,0,1⟩,⟨355,[10, 7, 5, 8, 9, 11, 12, 0, 2, 3, 4, 1, 6],[7, 11, 8, 9, 10, 2, 12, 1, 3, 4, 0, 5, 6]⟩),
  (⟨3,256,5,0,1⟩,⟨339,[2, 3, 0, 11, 12, 1, 7, 4, 10, 5, 6, 9, 8],[2, 5, 0, 1, 7, 9, 10, 6, 12, 11, 8, 3, 4]⟩),
  (⟨2,256,1,0,1⟩,⟨353,[12, 2, 11, 3, 0, 7, 4, 9, 10, 5, 6, 8, 1],[4, 12, 1, 3, 6, 9, 10, 5, 11, 7, 8, 2, 0]⟩),
  (⟨2,8,1,0,1⟩,⟨368,[0, 11, 3, 5, 6, 2, 1, 12, 10, 9, 8, 7, 4],[0, 6, 5, 2, 12, 3, 4, 11, 10, 9, 8, 1, 7]⟩),
  (⟨0,1024,0,0,1⟩,⟨412,[10, 5, 6, 4, 9, 8, 1, 12, 7, 0, 11, 2, 3],[9, 6, 11, 12, 3, 1, 2, 8, 5, 4, 0, 10, 7]⟩),
  (⟨12,1344,1389,1,0⟩,⟨261,[1, 6, 0, 2, 3, 10, 12, 4, 9, 11, 7, 8, 5],[2, 0, 3, 4, 7, 12, 1, 10, 11, 8, 5, 9, 6]⟩),
  (⟨12,1312,1389,1,0⟩,⟨261,[1, 5, 0, 2, 3, 10, 12, 4, 9, 11, 7, 8, 6],[2, 0, 3, 4, 7, 1, 12, 10, 11, 8, 5, 9, 6]⟩),
  (⟨12,1288,1389,1,0⟩,⟨291,[1, 8, 2, 11, 7, 0, 3, 10, 12, 9, 4, 5, 6],[5, 0, 2, 6, 10, 11, 12, 4, 1, 9, 7, 3, 8]⟩),
  (⟨12,1284,1389,1,0⟩,⟨291,[1, 8, 3, 11, 7, 0, 2, 10, 12, 9, 4, 5, 6],[5, 0, 6, 2, 10, 11, 12, 4, 1, 9, 7, 3, 8]⟩),
  (⟨12,1281,1389,1,0⟩,⟨109,[4, 9, 2, 3, 5, 6, 8, 0, 10, 1, 12, 7, 11],[7, 9, 2, 3, 0, 4, 5, 11, 6, 1, 8, 12, 10]⟩),
  (⟨12,1089,1389,1,0⟩,⟨358,[0, 11, 4, 1, 2, 3, 8, 7, 5, 9, 12, 6, 10],[0, 3, 4, 5, 2, 8, 11, 7, 6, 9, 12, 1, 10]⟩),
  (⟨12,321,1389,1,0⟩,⟨291,[1, 8, 5, 7, 11, 10, 6, 0, 12, 4, 9, 2, 3],[7, 0, 11, 12, 9, 2, 6, 3, 1, 10, 5, 4, 8]⟩),
  (⟨12,1057,1389,1,0⟩,⟨358,[0, 11, 4, 1, 2, 3, 8, 7, 6, 9, 12, 5, 10],[0, 3, 4, 5, 2, 11, 8, 7, 6, 9, 12, 1, 10]⟩),
  (⟨12,289,1389,1,0⟩,⟨291,[1, 8, 6, 7, 11, 10, 5, 0, 12, 4, 9, 2, 3],[7, 0, 11, 12, 9, 6, 2, 3, 1, 10, 5, 4, 8]⟩),
  (⟨12,1033,1389,1,0⟩,⟨358,[10, 7, 9, 1, 5, 6, 8, 11, 2, 4, 12, 3, 0],[12, 3, 8, 11, 9, 4, 5, 1, 6, 2, 0, 7, 10]⟩),
  (⟨12,265,1389,1,0⟩,⟨261,[1, 3, 10, 5, 6, 0, 12, 9, 4, 7, 11, 8, 2],[5, 0, 12, 1, 8, 3, 4, 9, 11, 7, 2, 10, 6]⟩),
  (⟨12,1029,1389,1,0⟩,⟨358,[10, 7, 9, 1, 5, 6, 8, 11, 3, 4, 12, 2, 0],[12, 3, 11, 8, 9, 4, 5, 1, 6, 2, 0, 7, 10]⟩),
  (⟨12,261,1389,1,0⟩,⟨261,[1, 2, 10, 5, 6, 0, 12, 9, 4, 7, 11, 8, 3],[5, 0, 1, 12, 8, 3, 4, 9, 11, 7, 2, 10, 6]⟩)]
def path5_110 : List (Audit64.Path (Codec64.parse key5_110).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_110 : Quick64.row (Codec64.parse key5_110).rows (cert5_110.map Prod.fst) path5_110 = true := by decide
theorem pass5_110 : test key5_110 keys6 cert5_110 = true := by decide +kernel
theorem row5_110 : ready key5_110 keys6 := bundle _ _ cert5_110 path5_110 audit5_110 pass5_110
def key5_46 : Key := [0, 0, 4, 1, 4, 1, 4, 132, 1, 5, 132, 133, 1, 132, 133, 134, 1, 1, 0, 0, 10, 11, 12, 1, 12, 132, 133, 134, 135, 0, 5, 9, 12]
def cert5_46 : List (Raw64.Move × Ticket) := [
  (⟨6,128,60,0,1⟩,⟨25,[8, 1, 9, 4, 2, 3, 0, 12, 7, 11, 6, 10, 5],[6, 1, 4, 5, 3, 12, 10, 8, 0, 2, 11, 9, 7]⟩),
  (⟨5,64,28,0,1⟩,⟨255,[8, 2, 3, 7, 10, 5, 0, 6, 12, 4, 1, 11, 9],[6, 10, 1, 2, 9, 5, 7, 3, 0, 12, 4, 11, 8]⟩),
  (⟨5,128,28,0,1⟩,⟨255,[8, 2, 3, 6, 10, 5, 0, 7, 12, 4, 1, 11, 9],[6, 10, 1, 2, 9, 5, 3, 7, 0, 12, 4, 11, 8]⟩),
  (⟨4,64,12,0,1⟩,⟨418,[10, 5, 0, 1, 9, 2, 3, 7, 11, 8, 12, 6, 4],[2, 3, 5, 6, 12, 1, 11, 7, 9, 4, 0, 8, 10]⟩),
  (⟨4,128,12,0,1⟩,⟨418,[10, 5, 0, 1, 9, 2, 3, 6, 11, 8, 12, 7, 4],[2, 3, 5, 6, 12, 1, 7, 11, 9, 4, 0, 8, 10]⟩),
  (⟨3,64,4,0,1⟩,⟨262,[8, 5, 4, 2, 7, 12, 9, 6, 3, 11, 0, 10, 1],[10, 12, 3, 8, 2, 1, 7, 4, 0, 6, 11, 9, 5]⟩),
  (⟨3,128,4,0,1⟩,⟨262,[8, 5, 4, 2, 6, 12, 9, 7, 3, 11, 0, 10, 1],[10, 12, 3, 8, 2, 1, 4, 7, 0, 6, 11, 9, 5]⟩),
  (⟨2,64,0,0,1⟩,⟨18,[2, 9, 0, 8, 4, 5, 7, 12, 1, 11, 3, 10, 6],[2, 8, 0, 10, 4, 5, 12, 6, 3, 1, 11, 9, 7]⟩),
  (⟨2,128,0,0,1⟩,⟨18,[2, 9, 0, 8, 4, 5, 6, 12, 1, 11, 3, 10, 7],[2, 8, 0, 10, 4, 5, 6, 12, 3, 1, 11, 9, 7]⟩),
  (⟨12,1184,1276,1,0⟩,⟨291,[11, 5, 6, 1, 8, 4, 7, 10, 12, 9, 0, 2, 3],[10, 3, 11, 12, 5, 1, 2, 6, 4, 9, 7, 0, 8]⟩),
  (⟨12,1120,1276,1,0⟩,⟨291,[11, 5, 7, 1, 8, 4, 6, 10, 12, 9, 0, 2, 3],[10, 3, 11, 12, 5, 1, 6, 2, 4, 9, 7, 0, 8]⟩),
  (⟨12,1168,1276,1,0⟩,⟨358,[10, 8, 9, 11, 2, 3, 5, 1, 6, 0, 12, 7, 4],[9, 7, 4, 5, 12, 6, 8, 11, 1, 2, 0, 3, 10]⟩),
  (⟨12,1104,1276,1,0⟩,⟨358,[10, 8, 9, 11, 2, 3, 5, 1, 7, 0, 12, 6, 4],[9, 7, 4, 5, 12, 6, 11, 8, 1, 2, 0, 3, 10]⟩),
  (⟨12,1072,1276,1,0⟩,⟨85,[0, 9, 2, 3, 6, 7, 5, 4, 10, 11, 12, 1, 8],[0, 11, 2, 3, 7, 6, 4, 5, 12, 1, 8, 9, 10]⟩),
  (⟨12,176,1276,1,0⟩,⟨261,[11, 7, 10, 2, 3, 4, 12, 9, 0, 8, 1, 5, 6],[8, 10, 3, 4, 5, 11, 12, 1, 9, 7, 2, 0, 6]⟩),
  (⟨12,112,1276,1,0⟩,⟨261,[11, 6, 10, 2, 3, 4, 12, 9, 0, 8, 1, 5, 7],[8, 10, 3, 4, 5, 11, 1, 12, 9, 7, 2, 0, 6]⟩),
  (⟨12,1064,1276,1,0⟩,⟨261,[11, 3, 4, 6, 7, 10, 12, 0, 9, 1, 8, 5, 2],[7, 9, 12, 1, 2, 11, 3, 4, 10, 8, 5, 0, 6]⟩),
  (⟨12,1048,1276,1,0⟩,⟨358,[4, 1, 0, 11, 6, 7, 5, 8, 2, 9, 12, 3, 10],[2, 1, 8, 11, 0, 6, 4, 5, 7, 9, 12, 3, 10]⟩),
  (⟨12,56,1276,1,0⟩,⟨291,[11, 5, 2, 8, 1, 10, 3, 4, 12, 0, 9, 6, 7],[9, 4, 2, 6, 7, 1, 11, 12, 3, 10, 5, 0, 8]⟩),
  (⟨12,1060,1276,1,0⟩,⟨261,[11, 2, 4, 6, 7, 10, 12, 0, 9, 1, 8, 5, 3],[7, 9, 1, 12, 2, 11, 3, 4, 10, 8, 5, 0, 6]⟩),
  (⟨12,1044,1276,1,0⟩,⟨358,[4, 1, 0, 11, 6, 7, 5, 8, 3, 9, 12, 2, 10],[2, 1, 11, 8, 0, 6, 4, 5, 7, 9, 12, 3, 10]⟩),
  (⟨12,52,1276,1,0⟩,⟨291,[11, 5, 3, 8, 1, 10, 2, 4, 12, 0, 9, 6, 7],[9, 4, 6, 2, 7, 1, 11, 12, 3, 10, 5, 0, 8]⟩)]
def path5_46 : List (Audit64.Path (Codec64.parse key5_46).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_46 : Quick64.row (Codec64.parse key5_46).rows (cert5_46.map Prod.fst) path5_46 = true := by decide
theorem pass5_46 : test key5_46 keys6 cert5_46 = true := by decide +kernel
theorem row5_46 : ready key5_46 keys6 := bundle _ _ cert5_46 path5_46 audit5_46 pass5_46
def key5_81 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 0, 6, 7, 0, 4, 9, 1, 10, 0, 4, 5, 0, 4, 8, 12]
def cert5_81 : List (Raw64.Move × Ticket) := [
  (⟨4,128,14,0,1⟩,⟨203,[9, 1, 0, 2, 3, 6, 7, 5, 8, 10, 4],[2, 1, 3, 4, 10, 7, 5, 6, 8, 0, 9]⟩),
  (⟨3,16,6,0,1⟩,⟨170,[6, 0, 10, 4, 8, 2, 9, 1, 3, 5, 7],[1, 7, 5, 8, 3, 9, 0, 10, 4, 6, 2]⟩),
  (⟨2,16,2,0,1⟩,⟨338,[1, 0, 4, 2, 8, 10, 3, 7, 5, 9, 6],[1, 0, 3, 6, 2, 8, 10, 7, 4, 9, 5]⟩),
  (⟨1,128,0,0,1⟩,⟨14,[0, 1, 9, 5, 2, 3, 7, 8, 10, 6, 4],[0, 1, 4, 5, 10, 3, 9, 6, 7, 2, 8]⟩),
  (⟨10,146,158,1,0⟩,⟨307,[7, 0, 10, 1, 4, 6, 5, 8, 9, 2, 3],[1, 3, 9, 10, 4, 6, 5, 0, 7, 8, 2]⟩),
  (⟨7,0,158,0,2⟩,⟨238,[6, 1, 4, 0, 10, 11, 2, 3, 8, 9, 7, 5],[3, 1, 6, 7, 2, 11, 0, 10, 8, 9, 4, 5]⟩),
  (⟨4,0,158,0,2⟩,⟨163,[4, 9, 0, 1, 6, 10, 11, 8, 7, 2, 3, 5],[2, 3, 9, 10, 0, 11, 4, 8, 7, 1, 5, 6]⟩),
  (⟨3,0,158,0,2⟩,⟨253,[5, 1, 4, 7, 0, 8, 9, 3, 6, 2, 10, 11],[4, 1, 9, 7, 2, 0, 8, 3, 5, 6, 10, 11]⟩),
  (⟨2,0,158,0,2⟩,⟨253,[5, 1, 4, 7, 0, 8, 9, 2, 6, 3, 10, 11],[4, 1, 7, 9, 2, 0, 8, 3, 5, 6, 10, 11]⟩),
  (⟨1,0,158,0,2⟩,⟨163,[1, 8, 0, 4, 6, 10, 11, 9, 7, 2, 3, 5],[2, 0, 9, 10, 3, 11, 4, 8, 1, 7, 5, 6]⟩),
  (⟨10,144,158,1,1⟩,⟨10,[5, 10, 0, 4, 6, 1, 8, 9, 2, 3, 11, 7],[2, 5, 8, 9, 3, 0, 4, 11, 6, 7, 1, 10]⟩),
  (⟨10,136,158,1,1⟩,⟨343,[7, 5, 1, 4, 2, 11, 10, 0, 3, 8, 9, 6],[7, 2, 4, 8, 3, 1, 11, 0, 9, 10, 6, 5]⟩),
  (⟨10,132,158,1,1⟩,⟨343,[7, 5, 1, 4, 3, 11, 10, 0, 2, 8, 9, 6],[7, 2, 8, 4, 3, 1, 11, 0, 9, 10, 6, 5]⟩),
  (⟨10,130,158,1,1⟩,⟨10,[5, 10, 0, 1, 6, 4, 9, 8, 2, 3, 11, 7],[2, 3, 8, 9, 5, 0, 4, 11, 7, 6, 1, 10]⟩),
  (⟨10,18,158,1,1⟩,⟨313,[11, 8, 9, 5, 7, 0, 1, 4, 10, 2, 3, 6],[5, 6, 9, 10, 7, 3, 11, 4, 1, 2, 8, 0]⟩),
  (⟨10,128,158,1,2⟩,⟨440,[2, 3, 11, 12, 0, 6, 7, 5, 8, 9, 10, 1, 4],[4, 11, 0, 1, 12, 7, 5, 6, 8, 9, 10, 2, 3]⟩),
  (⟨10,16,158,1,2⟩,⟨439,[2, 3, 11, 12, 9, 10, 6, 1, 5, 4, 8, 0, 7],[11, 7, 0, 1, 9, 8, 6, 12, 10, 4, 5, 2, 3]⟩),
  (⟨10,8,158,1,2⟩,⟨457,[1, 4, 3, 7, 0, 8, 9, 11, 12, 10, 5, 6, 2],[4, 0, 12, 2, 1, 10, 11, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,4,158,1,2⟩,⟨457,[1, 4, 2, 7, 0, 8, 9, 11, 12, 10, 5, 6, 3],[4, 0, 2, 12, 1, 10, 11, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,2,158,1,2⟩,⟨439,[2, 3, 11, 12, 8, 10, 6, 4, 5, 1, 9, 0, 7],[11, 9, 0, 1, 7, 8, 6, 12, 4, 10, 5, 2, 3]⟩)]
def path5_81 : List (Audit64.Path (Codec64.parse key5_81).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_81 : Quick64.row (Codec64.parse key5_81).rows (cert5_81.map Prod.fst) path5_81 = true := by decide
theorem pass5_81 : test key5_81 keys6 cert5_81 = true := by decide +kernel
theorem row5_81 : ready key5_81 keys6 := bundle _ _ cert5_81 path5_81 audit5_81 pass5_81
def key5_160 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 7, 0, 4, 7, 8, 0, 0, 5, 6, 10, 1, 8, 10, 131, 132, 1, 7, 10, 131, 132]
def cert5_160 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨71,[5, 8, 1, 2, 0, 9, 7, 10, 4, 6, 3],[4, 2, 3, 10, 8, 0, 9, 6, 1, 5, 7]⟩)]
def path5_160 : List (Audit64.Path (Codec64.parse key5_160).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_160 : Quick64.row (Codec64.parse key5_160).rows (cert5_160.map Prod.fst) path5_160 = true := by decide
theorem pass5_160 : test key5_160 keys6 cert5_160 = true := by decide +kernel
theorem row5_160 : ready key5_160 keys6 := bundle _ _ cert5_160 path5_160 audit5_160 pass5_160
def key5_119 : Key := [1, 0, 4, 1, 1, 132, 0, 5, 1, 132, 133, 1, 132, 133, 135, 0, 7, 8, 10, 0, 6, 8, 9, 0, 5, 9, 10]
def cert5_119 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨328,[2, 4, 10, 8, 0, 6, 9, 3, 7, 1, 5],[4, 9, 0, 7, 1, 10, 5, 8, 3, 6, 2]⟩)]
def path5_119 : List (Audit64.Path (Codec64.parse key5_119).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit5_119 : Quick64.row (Codec64.parse key5_119).rows (cert5_119.map Prod.fst) path5_119 = true := by decide
theorem pass5_119 : test key5_119 keys6 cert5_119 = true := by decide +kernel
theorem row5_119 : ready key5_119 keys6 := bundle _ _ cert5_119 path5_119 audit5_119 pass5_119
def key5_38 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 4, 132, 1, 5, 132, 134, 0, 6, 7, 0, 8, 9, 10]
def cert5_38 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨230,[4, 2, 8, 5, 7, 0, 6, 1, 3],[5, 7, 1, 8, 0, 3, 6, 4, 2]⟩)]
def path5_38 : List (Audit64.Path (Codec64.parse key5_38).rows) := []
theorem audit5_38 : Quick64.row (Codec64.parse key5_38).rows (cert5_38.map Prod.fst) path5_38 = true := by decide
theorem pass5_38 : test key5_38 keys6 cert5_38 = true := by decide +kernel
theorem row5_38 : ready key5_38 keys6 := bundle _ _ cert5_38 path5_38 audit5_38 pass5_38
def key5_91 : Key := [0, 1, 4, 1, 4, 131, 1, 4, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 8, 9, 10, 0, 9, 0, 8, 12, 0, 10, 12, 13]
def cert5_91 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨364,[11, 4, 1, 2, 3, 7, 5, 6, 0, 9, 8, 10],[8, 2, 3, 4, 1, 6, 7, 5, 10, 9, 11, 0]⟩)]
def path5_91 : List (Audit64.Path (Codec64.parse key5_91).rows) := []
theorem audit5_91 : Quick64.row (Codec64.parse key5_91).rows (cert5_91.map Prod.fst) path5_91 = true := by decide
theorem pass5_91 : test key5_91 keys6 cert5_91 = true := by decide +kernel
theorem row5_91 : ready key5_91 keys6 := bundle _ _ cert5_91 path5_91 audit5_91 pass5_91
end Joined64
