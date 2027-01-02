import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_149 : Key := [0, 0, 1, 1, 0, 5, 0, 0, 5, 9, 1, 8, 1, 8, 1, 9, 132, 0, 4, 6, 9, 0, 4, 5, 7, 1, 4, 1, 10, 132, 139]
def cert7_149 : List (Raw64.Move × Ticket) := [
  (⟨7,8448,12,0,0⟩,⟨126,[10, 7, 0, 3, 9, 11, 8, 6, 1, 2, 4, 12, 13, 5],[2, 8, 9, 3, 10, 13, 7, 1, 6, 4, 0, 5, 11, 12]⟩),
  (⟨3,768,4,0,0⟩,⟨155,[0, 6, 5, 4, 11, 12, 2, 3, 13, 1, 8, 7, 9, 10],[0, 9, 6, 7, 3, 2, 1, 11, 10, 12, 13, 4, 5, 8]⟩),
  (⟨3,8448,4,0,0⟩,⟨746,[3, 12, 1, 6, 2, 7, 13, 10, 11, 9, 5, 8, 0, 4],[12, 2, 4, 0, 13, 10, 3, 5, 11, 9, 7, 8, 1, 6]⟩),
  (⟨3,8704,4,0,0⟩,⟨1139,[2, 3, 1, 13, 10, 0, 9, 4, 12, 11, 5, 7, 8, 6],[5, 2, 0, 1, 7, 10, 13, 11, 12, 6, 4, 9, 8, 3]⟩),
  (⟨3,640,4,0,0⟩,⟨155,[0, 6, 5, 4, 11, 12, 2, 3, 13, 1, 7, 8, 9, 10],[0, 9, 6, 7, 3, 2, 1, 10, 11, 12, 13, 4, 5, 8]⟩),
  (⟨3,8320,4,0,0⟩,⟨746,[3, 12, 1, 6, 2, 8, 13, 10, 11, 9, 5, 7, 0, 4],[12, 2, 4, 0, 13, 10, 3, 11, 5, 9, 7, 8, 1, 6]⟩),
  (⟨2,264,0,0,0⟩,⟨818,[5, 8, 2, 1, 4, 6, 12, 13, 7, 9, 10, 11, 3, 0],[13, 3, 2, 12, 4, 0, 5, 8, 1, 9, 10, 11, 6, 7]⟩),
  (⟨2,136,0,0,0⟩,⟨818,[5, 7, 2, 1, 4, 6, 12, 13, 8, 9, 10, 11, 3, 0],[13, 3, 2, 12, 4, 0, 5, 1, 8, 9, 10, 11, 6, 7]⟩),
  (⟨7,256,12,0,1⟩,⟨1269,[8, 1, 13, 5, 14, 2, 3, 11, 7, 12, 10, 6, 0, 4, 9],[12, 1, 5, 6, 13, 3, 11, 8, 0, 14, 10, 7, 9, 2, 4]⟩),
  (⟨7,8192,12,0,1⟩,⟨1640,[12, 2, 5, 4, 14, 11, 7, 1, 8, 13, 3, 10, 6, 9, 0],[14, 7, 1, 10, 3, 2, 12, 6, 8, 13, 11, 5, 0, 9, 4]⟩),
  (⟨3,256,4,0,1⟩,⟨1573,[9, 8, 7, 6, 14, 12, 11, 13, 3, 1, 10, 4, 0, 2, 5],[12, 9, 13, 8, 11, 14, 3, 2, 1, 0, 10, 6, 5, 7, 4]⟩),
  (⟨3,512,4,0,1⟩,⟨1526,[7, 8, 1, 2, 0, 10, 3, 6, 14, 5, 4, 13, 9, 11, 12],[4, 2, 3, 6, 10, 9, 7, 0, 1, 12, 5, 13, 14, 11, 8]⟩),
  (⟨3,8192,4,0,1⟩,⟨1035,[3, 14, 6, 12, 5, 11, 9, 2, 7, 8, 4, 1, 0, 10, 13],[12, 11, 7, 0, 10, 4, 2, 8, 9, 6, 13, 5, 3, 14, 1]⟩),
  (⟨3,128,4,0,1⟩,⟨1573,[9, 7, 8, 6, 14, 12, 11, 13, 3, 1, 10, 4, 0, 2, 5],[12, 9, 13, 8, 11, 14, 3, 1, 2, 0, 10, 6, 5, 7, 4]⟩),
  (⟨2,256,0,0,1⟩,⟨1453,[3, 12, 1, 10, 0, 11, 5, 6, 8, 2, 4, 9, 13, 7, 14],[4, 2, 9, 0, 10, 6, 7, 13, 8, 11, 3, 5, 1, 12, 14]⟩),
  (⟨2,8,0,0,1⟩,⟨1584,[12, 14, 9, 3, 2, 7, 8, 4, 6, 10, 13, 0, 11, 1, 5],[11, 13, 4, 3, 7, 14, 8, 5, 6, 2, 9, 12, 0, 10, 1]⟩),
  (⟨2,128,0,0,1⟩,⟨1453,[3, 12, 1, 10, 0, 11, 5, 6, 7, 2, 4, 9, 13, 8, 14],[4, 2, 9, 0, 10, 6, 7, 8, 13, 11, 3, 5, 1, 12, 14]⟩),
  (⟨14,12544,13196,1,0⟩,⟨993,[6, 9, 7, 3, 14, 5, 10, 13, 11, 4, 12, 1, 8, 0, 2],[13, 11, 14, 3, 9, 5, 0, 2, 12, 1, 6, 8, 10, 7, 4]⟩),
  (⟨14,8960,13196,1,0⟩,⟨374,[6, 4, 7, 5, 11, 9, 3, 0, 1, 2, 8, 10, 14, 12, 13],[7, 8, 9, 6, 1, 3, 0, 2, 10, 5, 11, 4, 13, 14, 12]⟩),
  (⟨14,12416,13196,1,0⟩,⟨993,[6, 9, 8, 3, 14, 5, 10, 13, 11, 4, 12, 1, 7, 0, 2],[13, 11, 14, 3, 9, 5, 0, 12, 2, 1, 6, 8, 10, 7, 4]⟩),
  (⟨14,8832,13196,1,0⟩,⟨374,[6, 4, 8, 5, 11, 9, 3, 0, 1, 2, 7, 10, 14, 12, 13],[7, 8, 9, 6, 1, 3, 0, 10, 2, 5, 11, 4, 13, 14, 12]⟩),
  (⟨14,4360,13196,1,0⟩,⟨374,[11, 4, 7, 0, 6, 12, 13, 5, 1, 2, 8, 10, 14, 9, 3],[3, 8, 9, 14, 1, 7, 4, 2, 10, 13, 11, 0, 5, 6, 12]⟩),
  (⟨14,776,13196,1,0⟩,⟨993,[11, 12, 7, 13, 14, 0, 10, 3, 6, 4, 9, 1, 8, 5, 2],[5, 11, 14, 7, 9, 13, 8, 2, 12, 10, 6, 0, 1, 3, 4]⟩),
  (⟨14,4232,13196,1,0⟩,⟨374,[11, 4, 8, 0, 6, 12, 13, 5, 1, 2, 7, 10, 14, 9, 3],[3, 8, 9, 14, 1, 7, 4, 10, 2, 13, 11, 0, 5, 6, 12]⟩),
  (⟨14,648,13196,1,0⟩,⟨993,[11, 12, 8, 13, 14, 0, 10, 3, 6, 4, 9, 1, 7, 5, 2],[5, 11, 14, 7, 9, 13, 8, 12, 2, 10, 6, 0, 1, 3, 4]⟩),
  (⟨12,8192,908,0,1⟩,⟨1681,[9, 2, 11, 1, 3, 5, 0, 12, 6, 10, 13, 4, 14, 7, 8],[6, 3, 1, 4, 11, 5, 8, 13, 14, 0, 9, 2, 7, 10, 12]⟩),
  (⟨9,4096,396,0,1⟩,⟨118,[5, 11, 6, 2, 14, 12, 4, 3, 13, 9, 7, 8, 1, 0, 10],[13, 12, 3, 7, 6, 0, 2, 10, 11, 9, 14, 1, 5, 8, 4]⟩),
  (⟨8,8192,140,0,1⟩,⟨435,[6, 1, 8, 4, 12, 3, 14, 9, 13, 10, 2, 0, 5, 7, 11],[11, 1, 10, 5, 3, 12, 0, 13, 2, 7, 9, 14, 4, 8, 6]⟩)]
def path7_149 : List (Audit64.Path (Codec64.parse key7_149).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_149 : Quick64.row (Codec64.parse key7_149).rows (cert7_149.map Prod.fst) path7_149 = true := by decide
theorem pass7_149 : test key7_149 keys8 cert7_149 = true := by decide +kernel
theorem row7_149 : ready key7_149 keys8 := bundle _ _ cert7_149 path7_149 audit7_149 pass7_149
def key7_579 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 7, 10, 0, 6, 10, 0, 8, 11, 12, 0, 9, 11, 13]
def cert7_579 : List (Raw64.Move × Ticket) := [
  (⟨3,32,6,0,1⟩,⟨633,[8, 3, 4, 12, 0, 11, 2, 6, 1, 7, 9, 10, 5],[4, 8, 6, 1, 2, 12, 7, 9, 0, 10, 11, 5, 3]⟩),
  (⟨2,16,2,0,1⟩,⟨1261,[12, 0, 3, 11, 10, 6, 4, 9, 7, 1, 2, 5, 8],[1, 9, 10, 2, 6, 11, 5, 8, 12, 7, 4, 3, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[4, 12, 13, 5, 11, 7, 9, 3, 2, 6, 0, 8, 10, 1],[10, 13, 8, 7, 0, 3, 9, 5, 11, 6, 12, 4, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[5, 12, 13, 4, 10, 7, 8, 2, 3, 6, 0, 9, 11, 1],[10, 13, 7, 8, 3, 0, 9, 5, 6, 11, 4, 12, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[2, 12, 13, 3, 8, 6, 10, 5, 4, 7, 0, 11, 9, 1],[10, 13, 0, 3, 8, 7, 5, 9, 4, 12, 6, 11, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[3, 12, 13, 2, 9, 6, 11, 4, 5, 7, 0, 10, 8, 1],[10, 13, 3, 0, 7, 8, 5, 9, 12, 4, 11, 6, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1806,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[4, 5, 2, 8, 13, 0, 6, 7, 1, 10, 3, 9, 11, 12],[5, 8, 2, 10, 0, 1, 6, 7, 3, 11, 9, 12, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[5, 4, 3, 9, 13, 0, 6, 7, 1, 11, 2, 8, 10, 12],[5, 8, 10, 2, 1, 0, 6, 7, 11, 3, 12, 9, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[2, 3, 4, 11, 13, 0, 7, 6, 1, 9, 5, 10, 8, 12],[5, 8, 0, 1, 2, 10, 7, 6, 12, 9, 11, 3, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[3, 2, 5, 10, 13, 0, 7, 6, 1, 8, 4, 11, 9, 12],[5, 8, 1, 0, 10, 2, 7, 6, 9, 12, 3, 11, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[3, 4, 1, 7, 0, 12, 5, 6, 10, 9, 2, 13, 14, 11, 8],[4, 2, 10, 0, 1, 6, 7, 3, 14, 9, 8, 13, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[2, 5, 1, 7, 0, 12, 4, 6, 11, 8, 3, 13, 14, 10, 9],[4, 2, 0, 10, 6, 1, 7, 3, 9, 14, 13, 8, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[5, 2, 1, 6, 0, 12, 3, 7, 9, 10, 4, 13, 14, 8, 11],[4, 2, 1, 6, 10, 0, 3, 7, 13, 8, 9, 14, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[4, 3, 1, 6, 0, 12, 2, 7, 8, 11, 5, 13, 14, 9, 10],[4, 2, 6, 1, 0, 10, 3, 7, 8, 13, 14, 9, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1377,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_579 : List (Audit64.Path (Codec64.parse key7_579).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_579 : Quick64.row (Codec64.parse key7_579).rows (cert7_579.map Prod.fst) path7_579 = true := by decide
theorem pass7_579 : test key7_579 keys8 cert7_579 = true := by decide +kernel
theorem row7_579 : ready key7_579 keys8 := bundle _ _ cert7_579 path7_579 audit7_579 pass7_579
def key7_295 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 1, 134, 1, 4, 1, 5, 0, 8, 9, 0, 7, 12, 0, 6, 7, 13, 1, 7, 134, 135]
def cert7_295 : List (Raw64.Move × Ticket) := [
  (⟨7,0,2288,0,2⟩,⟨245,[9, 7, 11, 2, 8, 3, 1, 4, 5, 0, 6, 10, 12, 13],[9, 6, 3, 5, 7, 8, 10, 1, 4, 0, 11, 2, 12, 13]⟩),
  (⟨6,0,2288,0,2⟩,⟨245,[9, 6, 11, 2, 8, 3, 0, 4, 5, 1, 7, 10, 12, 13],[6, 9, 3, 5, 7, 8, 1, 10, 4, 0, 11, 2, 12, 13]⟩),
  (⟨5,0,2288,0,2⟩,⟨862,[8, 12, 13, 5, 4, 6, 7, 10, 0, 1, 11, 3, 9, 2],[8, 9, 13, 11, 4, 3, 5, 6, 0, 12, 7, 10, 1, 2]⟩),
  (⟨4,0,2288,0,2⟩,⟨862,[8, 12, 13, 4, 5, 6, 7, 10, 0, 1, 11, 3, 9, 2],[8, 9, 13, 11, 3, 4, 5, 6, 0, 12, 7, 10, 1, 2]⟩),
  (⟨12,192,2288,1,1⟩,⟨1066,[12, 6, 7, 9, 0, 1, 8, 2, 4, 5, 10, 3, 11, 13],[4, 5, 7, 11, 8, 9, 1, 2, 6, 3, 10, 12, 0, 13]⟩),
  (⟨12,2080,2288,1,1⟩,⟨1761,[6, 7, 4, 2, 3, 13, 10, 0, 1, 9, 5, 11, 8, 12],[7, 8, 3, 4, 2, 10, 0, 1, 12, 9, 6, 11, 13, 5]⟩),
  (⟨12,2064,2288,1,1⟩,⟨1761,[6, 7, 5, 2, 3, 13, 10, 0, 1, 9, 4, 11, 8, 12],[7, 8, 3, 4, 10, 2, 0, 1, 12, 9, 6, 11, 13, 5]⟩),
  (⟨11,0,2288,0,2⟩,⟨925,[3, 6, 7, 8, 10, 12, 13, 4, 5, 9, 11, 0, 1, 2],[11, 12, 13, 0, 7, 8, 1, 2, 3, 9, 4, 10, 5, 6]⟩),
  (⟨12,2048,2288,1,2⟩,⟨795,[10, 11, 9, 8, 13, 14, 6, 7, 2, 3, 0, 1, 12, 4, 5],[10, 11, 8, 9, 13, 14, 6, 7, 3, 2, 0, 1, 12, 4, 5]⟩),
  (⟨12,128,2288,1,2⟩,⟨2,[0, 10, 8, 12, 6, 11, 2, 7, 1, 4, 5, 13, 14, 9, 3],[0, 8, 6, 14, 9, 10, 4, 7, 2, 13, 1, 5, 3, 11, 12]⟩),
  (⟨12,64,2288,1,2⟩,⟨2,[1, 10, 8, 12, 7, 11, 2, 6, 0, 4, 5, 13, 14, 9, 3],[8, 0, 6, 14, 9, 10, 7, 4, 2, 13, 1, 5, 3, 11, 12]⟩),
  (⟨12,32,2288,1,2⟩,⟨915,[3, 5, 11, 10, 6, 7, 13, 14, 2, 4, 0, 1, 8, 12, 9],[10, 11, 8, 0, 9, 1, 4, 5, 12, 14, 3, 2, 13, 6, 7]⟩),
  (⟨12,16,2288,1,2⟩,⟨915,[3, 4, 11, 10, 6, 7, 13, 14, 2, 5, 0, 1, 8, 12, 9],[10, 11, 8, 0, 1, 9, 4, 5, 12, 14, 3, 2, 13, 6, 7]⟩)]
def path7_295 : List (Audit64.Path (Codec64.parse key7_295).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_295 : Quick64.row (Codec64.parse key7_295).rows (cert7_295.map Prod.fst) path7_295 = true := by decide
theorem pass7_295 : test key7_295 keys8 cert7_295 = true := by decide +kernel
theorem row7_295 : ready key7_295 keys8 := bundle _ _ cert7_295 path7_295 audit7_295 pass7_295
def key7_467 : Key := [0, 1, 0, 5, 1, 0, 1, 0, 4, 6, 8, 0, 4, 9, 1, 8, 1, 8, 0, 7, 1, 4, 14, 0, 6, 11, 14]
def cert7_467 : List (Raw64.Move × Ticket) := [
  (⟨11,8,0,0,0⟩,⟨68,[4, 7, 2, 8, 9, 10, 11, 1, 6, 12, 0, 3, 5],[10, 7, 2, 11, 0, 12, 8, 1, 3, 4, 5, 6, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨869,[2, 5, 3, 10, 6, 1, 7, 4, 0, 12, 11, 13, 8, 9],[8, 5, 0, 2, 7, 1, 4, 6, 12, 13, 3, 10, 9, 11]⟩)]
def path7_467 : List (Audit64.Path (Codec64.parse key7_467).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_467 : Quick64.row (Codec64.parse key7_467).rows (cert7_467.map Prod.fst) path7_467 = true := by decide
theorem pass7_467 : test key7_467 keys8 cert7_467 = true := by decide +kernel
theorem row7_467 : ready key7_467 keys8 := bundle _ _ cert7_467 path7_467 audit7_467 pass7_467
def key7_884 : Key := [1, 1, 130, 0, 0, 0, 6, 7, 1, 7, 0, 0, 10, 0, 6, 8, 10, 1, 7, 10, 1, 11, 130, 131, 1, 11, 130, 131, 140, 0, 4, 5, 6]
def cert7_884 : List (Raw64.Move × Ticket) := [
  (⟨9,32,0,0,0⟩,⟨125,[12, 6, 2, 10, 11, 7, 4, 9, 5, 8, 0, 1, 3],[10, 11, 2, 12, 6, 8, 1, 5, 9, 7, 3, 4, 0]⟩),
  (⟨9,2,0,0,0⟩,⟨1028,[12, 1, 6, 7, 8, 3, 9, 2, 10, 11, 4, 0, 5],[11, 1, 7, 5, 10, 12, 2, 3, 4, 6, 8, 9, 0]⟩),
  (⟨9,1,0,0,0⟩,⟨1028,[12, 0, 6, 7, 8, 3, 9, 2, 10, 11, 4, 1, 5],[1, 11, 7, 5, 10, 12, 2, 3, 4, 6, 8, 9, 0]⟩),
  (⟨9,0,0,0,1⟩,⟨652,[2, 4, 0, 1, 5, 8, 7, 12, 13, 3, 10, 11, 9, 6],[2, 3, 0, 9, 1, 4, 13, 6, 5, 12, 10, 11, 7, 8]⟩)]
def path7_884 : List (Audit64.Path (Codec64.parse key7_884).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_884 : Quick64.row (Codec64.parse key7_884).rows (cert7_884.map Prod.fst) path7_884 = true := by decide
theorem pass7_884 : test key7_884 keys8 cert7_884 = true := by decide +kernel
theorem row7_884 : ready key7_884 keys8 := bundle _ _ cert7_884 path7_884 audit7_884 pass7_884
def key7_796 : Key := [1, 1, 0, 1, 0, 6, 0, 4, 6, 7, 1, 8, 0, 7, 0, 4, 8, 11, 0, 11, 0, 5, 6, 13, 1, 13, 131]
def cert7_796 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1541,[3, 11, 7, 1, 9, 5, 0, 2, 12, 10, 6, 4, 8],[6, 3, 7, 0, 11, 5, 10, 2, 12, 4, 9, 1, 8]⟩)]
def path7_796 : List (Audit64.Path (Codec64.parse key7_796).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_796 : Quick64.row (Codec64.parse key7_796).rows (cert7_796.map Prod.fst) path7_796 = true := by decide
theorem pass7_796 : test key7_796 keys8 cert7_796 = true := by decide +kernel
theorem row7_796 : ready key7_796 keys8 := bundle _ _ cert7_796 path7_796 audit7_796 pass7_796
def key7_554 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 132, 133, 0, 4, 6, 0, 8, 0, 4, 5, 10, 0, 4, 7, 1, 132, 133, 0, 9, 10, 13, 0, 12, 13, 1, 15]
def cert7_554 : List (Raw64.Move × Ticket) := [
  (⟨9,2,0,0,0⟩,⟨999,[10, 3, 2, 4, 12, 6, 1, 0, 5, 8, 7, 9, 11],[7, 6, 2, 1, 3, 8, 5, 10, 9, 11, 0, 12, 4]⟩),
  (⟨9,0,0,0,1⟩,⟨1517,[4, 12, 8, 1, 7, 3, 10, 6, 2, 9, 5, 13, 0, 11],[12, 3, 8, 5, 0, 10, 7, 4, 2, 9, 6, 13, 1, 11]⟩)]
def path7_554 : List (Audit64.Path (Codec64.parse key7_554).rows) := [⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_554 : Quick64.row (Codec64.parse key7_554).rows (cert7_554.map Prod.fst) path7_554 = true := by decide
theorem pass7_554 : test key7_554 keys8 cert7_554 = true := by decide +kernel
theorem row7_554 : ready key7_554 keys8 := bundle _ _ cert7_554 path7_554 audit7_554 pass7_554
def key7_222 : Key := [0, 0, 1, 5, 0, 5, 1, 4, 0, 5, 0, 8, 9, 0, 4, 9, 0, 4, 7, 1, 11, 132, 134, 1, 10, 12, 139, 1, 7, 134, 139, 140]
def cert7_222 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1550,[12, 10, 8, 3, 7, 4, 5, 2, 9, 6, 1, 0, 11],[11, 10, 7, 3, 5, 6, 9, 4, 2, 8, 1, 12, 0]⟩)]
def path7_222 : List (Audit64.Path (Codec64.parse key7_222).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_222 : Quick64.row (Codec64.parse key7_222).rows (cert7_222.map Prod.fst) path7_222 = true := by decide
theorem pass7_222 : test key7_222 keys8 cert7_222 = true := by decide +kernel
theorem row7_222 : ready key7_222 keys8 := bundle _ _ cert7_222 path7_222 audit7_222 pass7_222
def key7_693 : Key := [1, 0, 1, 0, 0, 4, 0, 6, 7, 8, 1, 5, 1, 5, 136, 0, 7, 1, 8, 136, 137, 0, 7, 12, 0, 5, 13, 14, 1, 12, 136, 137, 139]
def cert7_693 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨287,[10, 1, 12, 2, 8, 11, 0, 6, 7, 4, 9, 3, 5, 13],[6, 1, 3, 11, 9, 12, 7, 8, 4, 10, 0, 5, 2, 13]⟩)]
def path7_693 : List (Audit64.Path (Codec64.parse key7_693).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_693 : Quick64.row (Codec64.parse key7_693).rows (cert7_693.map Prod.fst) path7_693 = true := by decide
theorem pass7_693 : test key7_693 keys8 cert7_693 = true := by decide +kernel
theorem row7_693 : ready key7_693 keys8 := bundle _ _ cert7_693 path7_693 audit7_693 pass7_693
def key7_223 : Key := [0, 0, 1, 5, 1, 1, 133, 0, 4, 1, 133, 134, 1, 133, 134, 136, 0, 10, 11, 1, 4, 133, 134, 136, 137, 0, 8, 9, 12, 0, 5, 7, 9, 0, 4, 5, 8]
def cert7_223 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1344,[9, 5, 6, 7, 12, 1, 0, 11, 8, 4, 13, 10, 3, 2],[6, 5, 13, 12, 9, 1, 2, 3, 8, 0, 11, 7, 4, 10]⟩)]
def path7_223 : List (Audit64.Path (Codec64.parse key7_223).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_223 : Quick64.row (Codec64.parse key7_223).rows (cert7_223.map Prod.fst) path7_223 = true := by decide
theorem pass7_223 : test key7_223 keys8 cert7_223 = true := by decide +kernel
theorem row7_223 : ready key7_223 keys8 := bundle _ _ cert7_223 path7_223 audit7_223 pass7_223
def key7_689 : Key := [1, 0, 0, 5, 1, 1, 130, 1, 130, 134, 0, 5, 9, 0, 4, 5, 0, 4, 7, 0, 6, 8, 1, 11, 130, 134, 135, 0, 10, 12, 13, 1, 6, 130, 134, 135, 140]
def cert7_689 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨58,[1, 8, 9, 10, 7, 4, 13, 6, 2, 5, 3, 11, 12, 0],[13, 0, 8, 10, 5, 9, 7, 4, 1, 2, 3, 11, 12, 6]⟩)]
def path7_689 : List (Audit64.Path (Codec64.parse key7_689).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_689 : Quick64.row (Codec64.parse key7_689).rows (cert7_689.map Prod.fst) path7_689 = true := by decide
theorem pass7_689 : test key7_689 keys8 cert7_689 = true := by decide +kernel
theorem row7_689 : ready key7_689 keys8 := bundle _ _ cert7_689 path7_689 audit7_689 pass7_689
def key7_170 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 4, 6, 0, 5, 7, 10, 1, 4, 132, 133, 135, 1, 5, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_170 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨521,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_170 : List (Audit64.Path (Codec64.parse key7_170).rows) := []
theorem audit7_170 : Quick64.row (Codec64.parse key7_170).rows (cert7_170.map Prod.fst) path7_170 = true := by decide
theorem pass7_170 : test key7_170 keys8 cert7_170 = true := by decide +kernel
theorem row7_170 : ready key7_170 keys8 := bundle _ _ cert7_170 path7_170 audit7_170 pass7_170
end Joined64
