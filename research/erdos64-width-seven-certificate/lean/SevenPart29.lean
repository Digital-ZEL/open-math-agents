import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_251 : Key := [0, 1, 1, 131, 1, 4, 1, 0, 4, 1, 0, 4, 8, 0, 10, 11, 0, 9, 12, 1, 13, 131, 132, 0, 5, 6, 9]
def cert6_251 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,14,0,1⟩,⟨584,[11, 1, 2, 4, 9, 12, 8, 7, 3, 6, 5, 0, 10],[11, 1, 2, 8, 3, 10, 9, 7, 6, 4, 12, 0, 5]⟩),
  (⟨3,1024,6,0,1⟩,⟨916,[1, 2, 5, 10, 11, 9, 8, 3, 0, 12, 6, 4, 7],[8, 0, 1, 7, 11, 2, 10, 12, 6, 5, 3, 4, 9]⟩),
  (⟨3,64,6,0,1⟩,⟨748,[4, 7, 9, 3, 6, 12, 8, 10, 0, 1, 2, 5, 11],[8, 9, 10, 3, 0, 11, 4, 1, 6, 2, 7, 12, 5]⟩),
  (⟨2,16,2,0,1⟩,⟨102,[0, 11, 2, 6, 10, 9, 5, 4, 7, 12, 8, 1, 3],[0, 11, 2, 12, 7, 6, 3, 8, 10, 5, 4, 1, 9]⟩),
  (⟨2,64,2,0,1⟩,⟨102,[9, 11, 2, 4, 3, 0, 5, 6, 8, 12, 7, 1, 10],[5, 11, 2, 4, 3, 6, 7, 10, 8, 0, 12, 1, 9]⟩),
  (⟨1,16,0,0,1⟩,⟨847,[6, 10, 2, 0, 5, 7, 4, 11, 12, 3, 9, 1, 8],[3, 11, 2, 9, 6, 4, 0, 5, 12, 10, 1, 7, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨813,[2, 3, 11, 12, 1, 5, 0, 8, 10, 4, 9, 7, 6],[6, 4, 0, 1, 9, 5, 12, 11, 7, 10, 8, 2, 3]⟩),
  (⟨12,1036,1118,1,0⟩,⟨170,[0, 9, 4, 6, 11, 2, 7, 8, 3, 10, 1, 12, 5],[0, 10, 5, 8, 2, 12, 3, 6, 7, 1, 9, 4, 11]⟩),
  (⟨12,1034,1118,1,0⟩,⟨170,[0, 9, 4, 6, 11, 1, 7, 8, 3, 10, 2, 12, 5],[0, 5, 10, 8, 2, 12, 3, 6, 7, 1, 9, 4, 11]⟩),
  (⟨6,0,1118,0,2⟩,⟨335,[11, 5, 12, 13, 7, 10, 8, 1, 2, 0, 6, 4, 9, 3],[9, 7, 8, 13, 11, 1, 10, 4, 6, 12, 5, 0, 2, 3]⟩),
  (⟨4,0,1118,0,2⟩,⟨335,[11, 5, 12, 13, 8, 3, 7, 1, 2, 9, 4, 6, 0, 10],[12, 7, 8, 5, 10, 1, 11, 6, 4, 9, 13, 0, 2, 3]⟩),
  (⟨3,0,1118,0,2⟩,⟨793,[12, 13, 5, 11, 1, 2, 9, 8, 7, 3, 0, 10, 4, 6],[10, 4, 5, 9, 12, 2, 13, 8, 7, 6, 11, 3, 0, 1]⟩),
  (⟨2,0,1118,0,2⟩,⟨363,[7, 8, 3, 10, 12, 13, 2, 1, 5, 0, 9, 11, 4, 6],[9, 7, 6, 2, 12, 8, 13, 0, 1, 10, 3, 11, 4, 5]⟩),
  (⟨1,0,1118,0,2⟩,⟨363,[7, 8, 3, 10, 12, 13, 1, 2, 5, 0, 9, 11, 4, 6],[9, 6, 7, 2, 12, 8, 13, 0, 1, 10, 3, 11, 4, 5]⟩),
  (⟨12,1040,1118,1,1⟩,⟨535,[0, 6, 4, 3, 8, 12, 10, 11, 1, 2, 13, 9, 7, 5],[0, 8, 9, 3, 2, 13, 1, 12, 4, 11, 6, 7, 5, 10]⟩),
  (⟨12,1032,1118,1,1⟩,⟨835,[13, 1, 2, 0, 9, 7, 8, 5, 11, 4, 6, 12, 3, 10],[3, 1, 2, 12, 9, 7, 10, 5, 6, 4, 13, 8, 11, 0]⟩),
  (⟨12,72,1118,1,1⟩,⟨535,[9, 4, 6, 10, 7, 12, 3, 11, 1, 2, 13, 0, 8, 5],[11, 8, 9, 6, 1, 13, 2, 4, 12, 0, 3, 7, 5, 10]⟩),
  (⟨12,1028,1118,1,1⟩,⟨770,[2, 12, 3, 9, 0, 6, 11, 8, 13, 10, 4, 5, 7, 1],[4, 13, 0, 2, 10, 11, 5, 12, 7, 3, 9, 6, 1, 8]⟩),
  (⟨12,12,1118,1,1⟩,⟨770,[2, 12, 10, 0, 9, 4, 11, 7, 13, 3, 6, 5, 8, 1],[3, 13, 0, 9, 5, 11, 10, 7, 12, 4, 2, 6, 1, 8]⟩),
  (⟨12,1026,1118,1,1⟩,⟨770,[1, 12, 3, 9, 0, 6, 11, 8, 13, 10, 4, 5, 7, 2],[4, 0, 13, 2, 10, 11, 5, 12, 7, 3, 9, 6, 1, 8]⟩),
  (⟨12,10,1118,1,1⟩,⟨770,[1, 12, 10, 0, 9, 4, 11, 7, 13, 3, 6, 5, 8, 2],[3, 0, 13, 9, 5, 11, 10, 7, 12, 4, 2, 6, 1, 8]⟩),
  (⟨10,0,1118,0,2⟩,⟨793,[12, 13, 5, 11, 1, 2, 0, 7, 8, 10, 9, 3, 6, 4],[6, 4, 5, 11, 13, 2, 12, 7, 8, 10, 9, 3, 0, 1]⟩)]
def path6_251 : List (Audit64.Path (Codec64.parse key6_251).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_251 : Quick64.row (Codec64.parse key6_251).rows (cert6_251.map Prod.fst) path6_251 = true := by decide
theorem pass6_251 : test key6_251 keys7 cert6_251 = true := by decide +kernel
theorem row6_251 : ready key6_251 keys7 := bundle _ _ cert6_251 path6_251 audit6_251 pass6_251
def key6_56 : Key := [0, 0, 1, 0, 4, 0, 5, 7, 1, 0, 6, 7, 8, 1, 5, 1, 4, 0, 4, 5, 9]
def cert6_56 : List (Raw64.Move × Ticket) := [
  (⟨7,256,36,0,1⟩,⟨917,[5, 2, 4, 8, 6, 9, 3, 7, 10, 1, 0],[10, 9, 1, 6, 2, 0, 4, 7, 3, 5, 8]⟩),
  (⟨2,32,0,0,1⟩,⟨66,[0, 1, 9, 10, 7, 8, 3, 4, 6, 5, 2],[0, 1, 10, 6, 7, 9, 8, 4, 5, 2, 3]⟩),
  (⟨7,0,420,0,2⟩,⟨583,[7, 10, 11, 5, 8, 3, 6, 9, 4, 0, 1, 2],[9, 10, 11, 5, 8, 3, 6, 0, 4, 7, 1, 2]⟩),
  (⟨5,0,420,0,2⟩,⟨186,[6, 9, 7, 8, 5, 10, 11, 3, 4, 0, 1, 2],[9, 10, 11, 7, 8, 4, 0, 2, 3, 1, 5, 6]⟩),
  (⟨2,0,420,0,2⟩,⟨70,[0, 1, 9, 7, 8, 3, 4, 2, 10, 11, 6, 5],[0, 1, 7, 5, 6, 11, 10, 3, 4, 2, 8, 9]⟩),
  (⟨8,0,420,0,2⟩,⟨583,[8, 10, 11, 5, 7, 4, 6, 9, 3, 1, 0, 2],[10, 9, 11, 8, 5, 3, 6, 4, 0, 7, 1, 2]⟩),
  (⟨10,256,420,1,2⟩,⟨543,[4, 8, 5, 2, 0, 10, 1, 3, 9, 11, 12, 7, 6],[4, 6, 3, 7, 0, 2, 12, 11, 1, 8, 5, 9, 10]⟩),
  (⟨10,128,420,1,2⟩,⟨543,[3, 7, 5, 2, 1, 10, 0, 4, 9, 11, 12, 8, 6],[6, 4, 3, 0, 7, 2, 12, 1, 11, 8, 5, 9, 10]⟩),
  (⟨10,32,420,1,2⟩,⟨340,[3, 4, 11, 12, 10, 2, 5, 6, 9, 7, 8, 0, 1],[11, 12, 5, 0, 1, 6, 7, 9, 10, 8, 4, 2, 3]⟩),
  (⟨10,4,420,1,2⟩,⟨280,[9, 0, 1, 10, 6, 3, 4, 5, 11, 12, 2, 7, 8],[1, 2, 10, 5, 6, 7, 4, 11, 12, 0, 3, 8, 9]⟩),
  (⟨10,0,420,1,3⟩,⟨653,[2, 3, 4, 9, 7, 8, 0, 1, 11, 12, 13, 5, 10, 6],[6, 7, 0, 1, 2, 11, 13, 4, 5, 3, 12, 8, 9, 10]⟩)]
def path6_56 : List (Audit64.Path (Codec64.parse key6_56).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_56 : Quick64.row (Codec64.parse key6_56).rows (cert6_56.map Prod.fst) path6_56 = true := by decide
theorem pass6_56 : test key6_56 keys7 cert6_56 = true := by decide +kernel
theorem row6_56 : ready key6_56 keys7 := bundle _ _ cert6_56 path6_56 audit6_56 pass6_56
def key6_273 : Key := [0, 1, 4, 0, 4, 1, 0, 4, 5, 7, 0, 0, 9, 0, 9, 10, 1, 6, 131, 1, 6, 131, 138, 1, 10, 138, 139, 1, 9, 138, 139, 140, 1, 11, 138, 139, 140, 141]
def cert6_273 : List (Raw64.Move × Ticket) := [
  (⟨1,1024,0,0,0⟩,⟨284,[0, 2, 4, 1, 10, 5, 7, 8, 9, 11, 12, 6, 3],[0, 3, 1, 12, 2, 5, 11, 6, 7, 8, 4, 9, 10]⟩),
  (⟨1,2048,0,0,0⟩,⟨284,[0, 2, 4, 1, 11, 6, 7, 8, 9, 10, 12, 5, 3],[0, 3, 1, 12, 2, 11, 5, 6, 7, 8, 9, 4, 10]⟩),
  (⟨1,4096,0,0,0⟩,⟨285,[0, 2, 4, 1, 12, 5, 6, 8, 9, 10, 11, 7, 3],[0, 3, 1, 12, 2, 5, 6, 11, 7, 8, 9, 10, 4]⟩),
  (⟨1,0,0,0,1⟩,⟨303,[5, 6, 7, 3, 13, 8, 9, 1, 4, 0, 10, 11, 12, 2],[9, 7, 13, 3, 8, 0, 1, 2, 5, 6, 10, 11, 12, 4]⟩)]
def path6_273 : List (Audit64.Path (Codec64.parse key6_273).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_273 : Quick64.row (Codec64.parse key6_273).rows (cert6_273.map Prod.fst) path6_273 = true := by decide
theorem pass6_273 : test key6_273 keys7 cert6_273 = true := by decide +kernel
theorem row6_273 : ready key6_273 keys7 := bundle _ _ cert6_273 path6_273 audit6_273 pass6_273
def key6_445 : Key := [1, 1, 130, 1, 130, 0, 4, 0, 0, 5, 6, 0, 5, 7, 8, 0, 6, 7, 1, 11, 130, 132, 1, 8, 130, 1, 130, 0, 8, 9, 14]
def cert6_445 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨472,[7, 10, 9, 5, 11, 4, 3, 8, 12, 6, 0, 1, 2],[10, 11, 12, 6, 5, 3, 9, 0, 7, 2, 1, 4, 8]⟩)]
def path6_445 : List (Audit64.Path (Codec64.parse key6_445).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_445 : Quick64.row (Codec64.parse key6_445).rows (cert6_445.map Prod.fst) path6_445 = true := by decide
theorem pass6_445 : test key6_445 keys7 cert6_445 = true := by decide +kernel
theorem row6_445 : ready key6_445 keys7 := bundle _ _ cert6_445 path6_445 audit6_445 pass6_445
def key6_210 : Key := [0, 1, 0, 5, 0, 4, 6, 0, 1, 131, 1, 4, 135, 0, 4, 8, 10, 0, 6, 8, 9, 1, 8, 1, 7, 131, 135]
def cert6_210 : List (Raw64.Move × Ticket) := [
  (⟨6,2,0,0,0⟩,⟨757,[1, 6, 7, 9, 4, 3, 5, 0, 8, 2, 10],[7, 0, 9, 5, 4, 6, 1, 2, 8, 3, 10]⟩),
  (⟨6,0,0,0,1⟩,⟨479,[8, 9, 11, 2, 0, 1, 6, 5, 4, 3, 10, 7],[4, 5, 3, 9, 8, 7, 6, 11, 0, 1, 10, 2]⟩)]
def path6_210 : List (Audit64.Path (Codec64.parse key6_210).rows) := [⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_210 : Quick64.row (Codec64.parse key6_210).rows (cert6_210.map Prod.fst) path6_210 = true := by decide
theorem pass6_210 : test key6_210 keys7 cert6_210 = true := by decide +kernel
theorem row6_210 : ready key6_210 keys7 := bundle _ _ cert6_210 path6_210 audit6_210 pass6_210
def key6_21 : Key := [0, 0, 0, 4, 1, 1, 133, 1, 0, 6, 7, 8, 1, 4, 133, 134, 0, 5, 6, 9, 0, 4, 5, 1, 5, 13, 133, 134]
def cert6_21 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨387,[9, 0, 7, 6, 2, 8, 3, 4, 11, 1, 5, 10],[1, 9, 4, 6, 7, 10, 3, 2, 5, 0, 11, 8]⟩)]
def path6_21 : List (Audit64.Path (Codec64.parse key6_21).rows) := [⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_21 : Quick64.row (Codec64.parse key6_21).rows (cert6_21.map Prod.fst) path6_21 = true := by decide
theorem pass6_21 : test key6_21 keys7 cert6_21 = true := by decide +kernel
theorem row6_21 : ready key6_21 keys7 := bundle _ _ cert6_21 path6_21 audit6_21 pass6_21
def key6_180 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 1, 4, 0, 6, 7, 8, 1, 132, 133, 134, 1, 5, 0, 11, 0, 5, 13, 1, 4, 132, 133, 134, 137, 0, 13, 14, 15]
def cert6_180 : List (Raw64.Move × Ticket) := [
  (⟨11,32,0,0,0⟩,⟨706,[7, 0, 8, 11, 1, 2, 3, 4, 6, 5, 10, 12, 9],[1, 4, 5, 6, 7, 9, 8, 0, 2, 12, 10, 3, 11]⟩),
  (⟨11,0,0,0,1⟩,⟨195,[1, 11, 2, 3, 4, 0, 6, 7, 9, 8, 13, 10, 12, 5],[5, 0, 2, 3, 4, 13, 6, 7, 9, 8, 11, 1, 12, 10]⟩)]
def path6_180 : List (Audit64.Path (Codec64.parse key6_180).rows) := [⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_180 : Quick64.row (Codec64.parse key6_180).rows (cert6_180.map Prod.fst) path6_180 = true := by decide
theorem pass6_180 : test key6_180 keys7 cert6_180 = true := by decide +kernel
theorem row6_180 : ready key6_180 keys7 := bundle _ _ cert6_180 path6_180 audit6_180 pass6_180
def key6_449 : Key := [1, 1, 130, 1, 130, 131, 0, 4, 1, 0, 4, 1, 9, 0, 9, 0, 11, 0, 7, 8, 11, 0, 5, 6, 7, 1, 12, 130, 131, 132, 1, 12, 130, 131, 132, 141]
def cert6_449 : List (Raw64.Move × Ticket) := [
  (⟨0,64,0,0,0⟩,⟨42,[3, 7, 0, 5, 4, 9, 8, 10, 6, 1, 2, 11, 12],[2, 9, 10, 0, 4, 3, 8, 1, 6, 5, 7, 11, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨598,[4, 3, 7, 9, 6, 13, 0, 5, 8, 10, 1, 2, 11, 12],[6, 10, 11, 1, 0, 7, 4, 2, 8, 3, 9, 12, 13, 5]⟩)]
def path6_449 : List (Audit64.Path (Codec64.parse key6_449).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_449 : Quick64.row (Codec64.parse key6_449).rows (cert6_449.map Prod.fst) path6_449 = true := by decide
theorem pass6_449 : test key6_449 keys7 cert6_449 = true := by decide +kernel
theorem row6_449 : ready key6_449 keys7 := bundle _ _ cert6_449 path6_449 audit6_449 pass6_449
def key6_310 : Key := [1, 0, 0, 4, 5, 1, 130, 0, 1, 6, 8, 130, 133, 1, 130, 133, 135, 1, 130, 133, 135, 136, 1, 8, 133, 0, 5, 11, 0, 5, 10, 13, 0, 7, 8, 12]
def cert6_310 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨721,[8, 5, 12, 0, 11, 6, 7, 4, 9, 10, 3, 1, 2],[3, 11, 12, 10, 7, 1, 5, 6, 0, 8, 9, 4, 2]⟩)]
def path6_310 : List (Audit64.Path (Codec64.parse key6_310).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_310 : Quick64.row (Codec64.parse key6_310).rows (cert6_310.map Prod.fst) path6_310 = true := by decide
theorem pass6_310 : test key6_310 keys7 cert6_310 = true := by decide +kernel
theorem row6_310 : ready key6_310 keys7 := bundle _ _ cert6_310 path6_310 audit6_310 pass6_310
def key6_220 : Key := [0, 1, 1, 0, 5, 0, 6, 0, 7, 8, 0, 4, 7, 0, 4, 8, 10, 1, 4, 9, 131, 132]
def cert6_220 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨33,[3, 4, 8, 1, 2, 9, 0, 6, 7, 5],[6, 3, 4, 0, 1, 9, 7, 8, 2, 5]⟩)]
def path6_220 : List (Audit64.Path (Codec64.parse key6_220).rows) := []
theorem audit6_220 : Quick64.row (Codec64.parse key6_220).rows (cert6_220.map Prod.fst) path6_220 = true := by decide
theorem pass6_220 : test key6_220 keys7 cert6_220 = true := by decide +kernel
theorem row6_220 : ready key6_220 keys7 := bundle _ _ cert6_220 path6_220 audit6_220 pass6_220
end Joined64
