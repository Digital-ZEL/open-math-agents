import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_428 : Key := [0, 1, 0, 1, 131, 0, 1, 6, 0, 4, 8, 1, 0, 6, 8, 11, 0, 5, 6, 0, 7, 8, 10, 1, 4, 131, 133, 1, 4, 131, 133, 141, 1, 13, 131]
def cert7_428 : List (Raw64.Move × Ticket) := [
  (⟨7,10240,42,0,0⟩,⟨716,[8, 11, 10, 2, 7, 4, 6, 1, 0, 3, 13, 9, 12, 5],[8, 7, 3, 9, 5, 13, 6, 4, 0, 11, 2, 1, 12, 10]⟩),
  (⟨7,12288,42,0,0⟩,⟨716,[8, 12, 10, 2, 7, 4, 6, 1, 0, 3, 13, 9, 11, 5],[8, 7, 3, 9, 5, 13, 6, 4, 0, 11, 2, 12, 1, 10]⟩),
  (⟨3,160,2,0,0⟩,⟨69,[3, 0, 2, 7, 11, 12, 10, 5, 13, 4, 1, 6, 8, 9],[1, 10, 2, 0, 9, 7, 11, 3, 12, 13, 6, 4, 5, 8]⟩),
  (⟨7,2048,42,0,1⟩,⟨1709,[13, 5, 0, 12, 11, 14, 7, 10, 6, 1, 4, 2, 3, 9, 8],[2, 9, 11, 12, 10, 1, 8, 6, 14, 13, 7, 4, 3, 0, 5]⟩),
  (⟨7,4096,42,0,1⟩,⟨1709,[13, 5, 0, 11, 12, 14, 7, 10, 6, 1, 4, 2, 3, 9, 8],[2, 9, 11, 12, 10, 1, 8, 6, 14, 13, 7, 3, 4, 0, 5]⟩),
  (⟨7,8192,42,0,1⟩,⟨222,[6, 8, 7, 3, 10, 9, 13, 14, 4, 1, 0, 2, 5, 11, 12],[10, 9, 11, 3, 8, 12, 0, 2, 1, 5, 4, 13, 14, 6, 7]⟩),
  (⟨3,32,2,0,1⟩,⟨1680,[11, 12, 10, 6, 5, 0, 13, 14, 4, 7, 9, 8, 2, 3, 1],[5, 14, 12, 13, 8, 4, 3, 9, 11, 10, 2, 0, 1, 6, 7]⟩),
  (⟨3,128,2,0,1⟩,⟨1744,[13, 1, 14, 9, 8, 5, 11, 12, 6, 7, 2, 3, 10, 4, 0],[14, 1, 10, 11, 13, 5, 8, 9, 4, 3, 12, 6, 7, 0, 2]⟩),
  (⟨1,128,0,0,1⟩,⟨270,[6, 9, 3, 10, 4, 5, 0, 1, 14, 8, 11, 12, 13, 7, 2],[6, 7, 14, 2, 4, 5, 0, 13, 9, 1, 3, 10, 11, 12, 8]⟩),
  (⟨14,8352,14506,1,0⟩,⟨49,[0, 14, 2, 8, 3, 1, 4, 5, 13, 11, 12, 6, 10, 7, 9],[0, 5, 2, 4, 6, 7, 11, 13, 3, 14, 12, 9, 10, 8, 1]⟩),
  (⟨14,162,14506,1,0⟩,⟨49,[0, 14, 2, 8, 3, 13, 4, 5, 1, 11, 12, 6, 10, 7, 9],[0, 8, 2, 4, 6, 7, 11, 13, 3, 14, 12, 9, 10, 5, 1]⟩)]
def path7_428 : List (Audit64.Path (Codec64.parse key7_428).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_428 : Quick64.row (Codec64.parse key7_428).rows (cert7_428.map Prod.fst) path7_428 = true := by decide
theorem pass7_428 : test key7_428 keys8 cert7_428 = true := by decide +kernel
theorem row7_428 : ready key7_428 keys8 := bundle _ _ cert7_428 path7_428 audit7_428 pass7_428
def key7_514 : Key := [0, 1, 1, 131, 0, 1, 1, 131, 132, 1, 131, 132, 135, 0, 4, 8, 1, 4, 0, 7, 10, 1, 135, 136, 0, 7, 9, 11, 0, 4, 13, 14, 0, 5, 6, 7]
def cert7_514 : List (Raw64.Move × Ticket) := [
  (⟨4,1088,6,0,0⟩,⟨773,[13, 10, 7, 6, 1, 2, 11, 4, 0, 3, 9, 12, 5, 8],[8, 4, 5, 9, 7, 12, 3, 2, 13, 10, 1, 6, 11, 0]⟩),
  (⟨6,256,54,0,1⟩,⟨703,[12, 4, 13, 11, 9, 8, 5, 14, 7, 1, 2, 3, 0, 10, 6],[12, 9, 10, 11, 1, 6, 14, 8, 5, 4, 13, 3, 0, 2, 7]⟩),
  (⟨5,256,22,0,1⟩,⟨7,[0, 11, 13, 12, 8, 10, 4, 9, 6, 3, 1, 2, 7, 5, 14],[0, 10, 11, 9, 6, 13, 8, 12, 4, 7, 5, 1, 3, 2, 14]⟩),
  (⟨4,1024,6,0,1⟩,⟨1601,[8, 5, 1, 2, 14, 13, 4, 10, 3, 9, 7, 0, 6, 12, 11],[11, 2, 3, 8, 6, 1, 12, 10, 0, 9, 7, 14, 13, 5, 4]⟩),
  (⟨4,64,6,0,1⟩,⟨1001,[9, 1, 2, 8, 14, 0, 13, 10, 7, 11, 3, 12, 6, 5, 4],[5, 1, 2, 10, 14, 13, 12, 8, 3, 0, 7, 9, 11, 6, 4]⟩),
  (⟨2,256,2,0,1⟩,⟨751,[3, 14, 7, 10, 0, 6, 5, 1, 4, 2, 12, 9, 8, 13, 11],[4, 7, 9, 0, 8, 6, 5, 2, 12, 11, 3, 14, 10, 13, 1]⟩),
  (⟨1,256,0,0,1⟩,⟨1575,[10, 14, 2, 12, 8, 11, 6, 9, 4, 3, 7, 5, 13, 1, 0],[14, 13, 2, 9, 8, 11, 6, 10, 4, 7, 0, 5, 3, 12, 1]⟩),
  (⟨14,1092,1398,1,0⟩,⟨374,[9, 13, 1, 12, 11, 10, 5, 7, 3, 8, 2, 0, 14, 4, 6],[11, 2, 10, 8, 13, 6, 14, 7, 9, 0, 5, 4, 3, 1, 12]⟩),
  (⟨14,1060,1398,1,0⟩,⟨993,[11, 4, 1, 6, 14, 7, 0, 5, 9, 13, 10, 3, 2, 12, 8],[6, 2, 12, 11, 1, 7, 3, 5, 14, 8, 10, 0, 13, 9, 4]⟩),
  (⟨14,84,1398,1,0⟩,⟨993,[9, 10, 1, 5, 14, 12, 0, 6, 11, 13, 4, 3, 2, 7, 8],[6, 2, 12, 11, 10, 3, 7, 13, 14, 0, 1, 8, 5, 9, 4]⟩),
  (⟨14,52,1398,1,0⟩,⟨374,[11, 13, 1, 7, 9, 4, 6, 12, 3, 8, 2, 0, 14, 10, 5],[11, 2, 10, 8, 5, 14, 6, 3, 9, 4, 13, 0, 7, 1, 12]⟩),
  (⟨14,1090,1398,1,0⟩,⟨374,[9, 13, 2, 12, 11, 10, 5, 7, 3, 8, 1, 0, 14, 4, 6],[11, 10, 2, 8, 13, 6, 14, 7, 9, 0, 5, 4, 3, 1, 12]⟩),
  (⟨14,1058,1398,1,0⟩,⟨993,[11, 4, 2, 6, 14, 7, 0, 5, 9, 13, 10, 3, 1, 12, 8],[6, 12, 2, 11, 1, 7, 3, 5, 14, 8, 10, 0, 13, 9, 4]⟩),
  (⟨14,82,1398,1,0⟩,⟨993,[9, 10, 2, 5, 14, 12, 0, 6, 11, 13, 4, 3, 1, 7, 8],[6, 12, 2, 11, 10, 3, 7, 13, 14, 0, 1, 8, 5, 9, 4]⟩),
  (⟨14,50,1398,1,0⟩,⟨374,[11, 13, 2, 7, 9, 4, 6, 12, 3, 8, 1, 0, 14, 10, 5],[11, 10, 2, 8, 5, 14, 6, 3, 9, 4, 13, 0, 7, 1, 12]⟩)]
def path7_514 : List (Audit64.Path (Codec64.parse key7_514).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_514 : Quick64.row (Codec64.parse key7_514).rows (cert7_514.map Prod.fst) path7_514 = true := by decide
theorem pass7_514 : test key7_514 keys8 cert7_514 = true := by decide +kernel
theorem row7_514 : ready key7_514 keys8 := bundle _ _ cert7_514 path7_514 audit7_514 pass7_514
def key7_153 : Key := [0, 0, 1, 1, 1, 1, 132, 1, 132, 135, 0, 4, 5, 0, 5, 7, 0, 4, 8, 11, 0, 4, 6, 12, 0, 5, 9, 10]
def cert7_153 : List (Raw64.Move × Ticket) := [
  (⟨3,16,4,0,1⟩,⟨1674,[5, 6, 7, 9, 8, 10, 4, 1, 0, 3, 11, 12, 2],[8, 7, 12, 9, 6, 0, 1, 2, 4, 3, 5, 10, 11]⟩),
  (⟨6,0,124,0,2⟩,⟨357,[8, 11, 3, 10, 0, 5, 9, 12, 13, 7, 6, 1, 4, 2],[4, 11, 13, 2, 12, 5, 10, 9, 0, 6, 3, 1, 7, 8]⟩),
  (⟨5,0,124,0,2⟩,⟨357,[8, 11, 3, 10, 0, 6, 9, 12, 13, 7, 5, 1, 4, 2],[4, 11, 13, 2, 12, 10, 5, 9, 0, 6, 3, 1, 7, 8]⟩),
  (⟨4,0,124,0,2⟩,⟨571,[4, 9, 7, 2, 12, 13, 0, 8, 1, 5, 6, 11, 3, 10],[6, 8, 3, 12, 0, 9, 10, 2, 7, 1, 13, 11, 4, 5]⟩),
  (⟨3,0,124,0,2⟩,⟨1564,[4, 12, 13, 0, 11, 10, 2, 5, 6, 3, 7, 1, 9, 8],[3, 11, 6, 9, 0, 7, 8, 10, 13, 12, 5, 4, 1, 2]⟩),
  (⟨2,0,124,0,2⟩,⟨1728,[5, 6, 11, 2, 10, 0, 3, 9, 7, 4, 12, 13, 1, 8],[5, 12, 3, 6, 9, 0, 1, 8, 13, 7, 4, 2, 10, 11]⟩),
  (⟨12,72,124,1,1⟩,⟨1882,[3, 2, 6, 4, 5, 11, 8, 12, 7, 0, 10, 1, 9, 13],[9, 11, 1, 0, 3, 4, 2, 8, 6, 12, 10, 5, 7, 13]⟩),
  (⟨12,40,124,1,1⟩,⟨1882,[3, 2, 5, 4, 6, 11, 8, 12, 7, 0, 10, 1, 9, 13],[9, 11, 1, 0, 3, 2, 4, 8, 6, 12, 10, 5, 7, 13]⟩),
  (⟨12,64,124,1,2⟩,⟨705,[12, 3, 10, 11, 8, 1, 13, 14, 6, 0, 2, 4, 7, 5, 9],[9, 5, 10, 1, 11, 13, 8, 12, 4, 14, 2, 3, 0, 6, 7]⟩),
  (⟨12,32,124,1,2⟩,⟨705,[12, 3, 10, 11, 8, 1, 13, 14, 5, 0, 2, 4, 7, 6, 9],[9, 5, 10, 1, 11, 8, 13, 12, 4, 14, 2, 3, 0, 6, 7]⟩),
  (⟨12,16,124,1,2⟩,⟨516,[0, 10, 7, 4, 3, 5, 6, 8, 11, 2, 9, 12, 1, 13, 14],[0, 12, 9, 4, 3, 5, 6, 2, 7, 10, 1, 8, 11, 13, 14]⟩),
  (⟨12,8,124,1,2⟩,⟨1678,[5, 6, 1, 7, 11, 0, 9, 12, 2, 13, 14, 8, 4, 3, 10],[5, 2, 8, 13, 12, 0, 1, 3, 11, 6, 14, 4, 7, 9, 10]⟩),
  (⟨12,4,124,1,2⟩,⟨624,[9, 7, 2, 13, 14, 3, 5, 6, 1, 4, 10, 11, 0, 12, 8],[12, 8, 2, 5, 9, 6, 7, 1, 14, 0, 10, 11, 13, 3, 4]⟩)]
def path7_153 : List (Audit64.Path (Codec64.parse key7_153).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_153 : Quick64.row (Codec64.parse key7_153).rows (cert7_153.map Prod.fst) path7_153 = true := by decide
theorem pass7_153 : test key7_153 keys8 cert7_153 = true := by decide +kernel
theorem row7_153 : ready key7_153 keys8 := bundle _ _ cert7_153 path7_153 audit7_153 pass7_153
def key7_37 : Key := [0, 0, 0, 1, 6, 1, 4, 1, 5, 0, 4, 0, 5, 10, 0, 6, 10, 11, 0, 4, 5, 6]
def cert7_37 : List (Raw64.Move × Ticket) := [
  (⟨5,0,56,0,2⟩,⟨1543,[10, 11, 5, 7, 6, 8, 9, 1, 3, 4, 0, 2],[10, 7, 11, 8, 9, 2, 4, 3, 5, 6, 0, 1]⟩),
  (⟨4,0,56,0,2⟩,⟨1543,[10, 11, 4, 6, 7, 8, 9, 0, 3, 5, 1, 2],[7, 10, 11, 8, 2, 9, 3, 4, 5, 6, 0, 1]⟩),
  (⟨3,0,56,0,2⟩,⟨1542,[10, 11, 3, 8, 6, 7, 9, 2, 4, 5, 0, 1],[10, 11, 7, 2, 8, 9, 4, 5, 3, 6, 0, 1]⟩),
  (⟨10,32,56,1,2⟩,⟨1044,[1, 5, 9, 6, 8, 7, 0, 2, 3, 4, 11, 12, 10],[6, 0, 7, 8, 9, 1, 3, 5, 4, 2, 12, 10, 11]⟩),
  (⟨10,16,56,1,2⟩,⟨1044,[0, 4, 9, 7, 8, 6, 1, 2, 3, 5, 11, 12, 10],[0, 6, 7, 8, 1, 9, 5, 3, 4, 2, 12, 10, 11]⟩),
  (⟨10,8,56,1,2⟩,⟨1043,[2, 3, 9, 6, 7, 8, 0, 1, 4, 5, 11, 12, 10],[6, 7, 0, 1, 8, 9, 3, 4, 5, 2, 12, 10, 11]⟩),
  (⟨10,0,56,1,3⟩,⟨544,[6, 7, 8, 3, 4, 5, 0, 1, 2, 11, 12, 13, 9, 10],[6, 7, 8, 3, 4, 5, 0, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path7_37 : List (Audit64.Path (Codec64.parse key7_37).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_37 : Quick64.row (Codec64.parse key7_37).rows (cert7_37.map Prod.fst) path7_37 = true := by decide
theorem pass7_37 : test key7_37 keys8 cert7_37 = true := by decide +kernel
theorem row7_37 : ready key7_37 keys8 := bundle _ _ cert7_37 path7_37 audit7_37 pass7_37
def key7_111 : Key := [0, 0, 1, 0, 0, 5, 7, 1, 132, 1, 132, 135, 0, 4, 8, 1, 11, 132, 135, 136, 1, 5, 1, 4, 5, 132, 0, 7, 9, 10, 0, 4, 6, 7]
def cert7_111 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨1017,[7, 8, 11, 12, 1, 3, 4, 0, 10, 9, 2, 5, 6],[7, 4, 10, 5, 6, 11, 12, 0, 1, 9, 8, 2, 3]⟩),
  (⟨10,64,0,0,0⟩,⟨1721,[2, 6, 12, 10, 8, 1, 0, 7, 9, 4, 11, 5, 3],[6, 5, 0, 12, 9, 11, 1, 7, 4, 8, 3, 10, 2]⟩),
  (⟨10,32,0,0,0⟩,⟨1721,[2, 5, 12, 10, 8, 1, 0, 7, 9, 4, 11, 6, 3],[6, 5, 0, 12, 9, 1, 11, 7, 4, 8, 3, 10, 2]⟩),
  (⟨10,0,0,0,1⟩,⟨403,[3, 11, 1, 7, 10, 2, 5, 6, 0, 13, 12, 9, 8, 4],[8, 2, 5, 0, 13, 6, 7, 3, 12, 11, 4, 1, 10, 9]⟩)]
def path7_111 : List (Audit64.Path (Codec64.parse key7_111).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_111 : Quick64.row (Codec64.parse key7_111).rows (cert7_111.map Prod.fst) path7_111 = true := by decide
theorem pass7_111 : test key7_111 keys8 cert7_111 = true := by decide +kernel
theorem row7_111 : ready key7_111 keys8 := bundle _ _ cert7_111 path7_111 audit7_111 pass7_111
def key7_90 : Key := [0, 0, 0, 5, 0, 5, 0, 4, 5, 6, 1, 1, 135, 0, 4, 7, 1, 6, 11, 0, 4, 9, 10, 1, 7]
def cert7_90 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨53,[3, 8, 4, 0, 10, 11, 9, 7, 1, 2, 5, 6],[3, 8, 9, 0, 2, 10, 11, 7, 1, 6, 4, 5]⟩)]
def path7_90 : List (Audit64.Path (Codec64.parse key7_90).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_90 : Quick64.row (Codec64.parse key7_90).rows (cert7_90.map Prod.fst) path7_90 = true := by decide
theorem pass7_90 : test key7_90 keys8 cert7_90 = true := by decide +kernel
theorem row7_90 : ready key7_90 keys8 := bundle _ _ cert7_90 path7_90 audit7_90 pass7_90
def key7_614 : Key := [1, 0, 0, 0, 6, 0, 5, 6, 1, 0, 4, 0, 5, 8, 1, 5, 1, 6, 10, 0, 9, 10, 11, 1, 7, 135, 139, 1, 7, 135, 139, 141]
def cert7_614 : List (Raw64.Move × Ticket) := [
  (⟨9,256,0,0,0⟩,⟨70,[9, 10, 3, 5, 4, 1, 8, 11, 12, 7, 6, 0, 2],[11, 5, 12, 2, 4, 3, 10, 9, 6, 0, 1, 7, 8]⟩),
  (⟨9,0,0,0,1⟩,⟨136,[1, 9, 4, 11, 12, 5, 6, 3, 2, 10, 8, 7, 13, 0],[13, 0, 8, 7, 2, 5, 6, 11, 10, 1, 9, 3, 4, 12]⟩)]
def path7_614 : List (Audit64.Path (Codec64.parse key7_614).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_614 : Quick64.row (Codec64.parse key7_614).rows (cert7_614.map Prod.fst) path7_614 = true := by decide
theorem pass7_614 : test key7_614 keys8 cert7_614 = true := by decide +kernel
theorem row7_614 : ready key7_614 keys8 := bundle _ _ cert7_614 path7_614 audit7_614 pass7_614
def key7_341 : Key := [0, 0, 4, 1, 1, 0, 6, 7, 1, 1, 8, 135, 0, 4, 5, 9, 0, 10, 1, 135, 136, 1, 135, 136, 139, 0, 5, 12, 13, 0, 4, 12, 14]
def cert7_341 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨1264,[2, 6, 5, 11, 12, 3, 8, 7, 4, 0, 1, 9, 10],[9, 10, 0, 5, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,4,0,0,0⟩,⟨1264,[3, 6, 5, 11, 12, 2, 8, 7, 4, 0, 1, 9, 10],[9, 10, 5, 0, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,0,0,0,1⟩,⟨183,[7, 6, 8, 0, 1, 11, 12, 5, 13, 4, 9, 10, 2, 3],[3, 4, 12, 13, 9, 7, 1, 0, 2, 10, 11, 5, 6, 8]⟩)]
def path7_341 : List (Audit64.Path (Codec64.parse key7_341).rows) := []
theorem audit7_341 : Quick64.row (Codec64.parse key7_341).rows (cert7_341.map Prod.fst) path7_341 = true := by decide
theorem pass7_341 : test key7_341 keys8 cert7_341 = true := by decide +kernel
theorem row7_341 : ready key7_341 keys8 := bundle _ _ cert7_341 path7_341 audit7_341 pass7_341
def key7_809 : Key := [1, 1, 0, 4, 0, 1, 7, 0, 6, 0, 5, 7, 9, 0, 4, 7, 1, 130, 131, 134, 0, 11, 12, 0, 6, 9, 13]
def cert7_809 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨909,[3, 1, 4, 6, 8, 10, 5, 7, 2, 11, 9, 0],[11, 1, 8, 0, 2, 6, 3, 7, 4, 10, 5, 9]⟩)]
def path7_809 : List (Audit64.Path (Codec64.parse key7_809).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_809 : Quick64.row (Codec64.parse key7_809).rows (cert7_809.map Prod.fst) path7_809 = true := by decide
theorem pass7_809 : test key7_809 keys8 cert7_809 = true := by decide +kernel
theorem row7_809 : ready key7_809 keys8 := bundle _ _ cert7_809 path7_809 audit7_809 pass7_809
def key7_488 : Key := [0, 1, 1, 0, 4, 1, 4, 131, 0, 4, 7, 0, 6, 7, 0, 5, 8, 10, 1, 131, 134, 1, 131, 134, 138, 1, 131, 134, 138, 139, 0, 5, 9, 0, 12, 13, 14, 1, 15, 131, 134, 138, 139, 140]
def cert7_488 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨213,[5, 6, 7, 1, 11, 2, 4, 12, 3, 0, 8, 9, 10, 14, 13],[9, 3, 5, 8, 6, 0, 1, 2, 10, 11, 12, 4, 7, 14, 13]⟩)]
def path7_488 : List (Audit64.Path (Codec64.parse key7_488).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_488 : Quick64.row (Codec64.parse key7_488).rows (cert7_488.map Prod.fst) path7_488 = true := by decide
theorem pass7_488 : test key7_488 keys8 cert7_488 = true := by decide +kernel
theorem row7_488 : ready key7_488 keys8 := bundle _ _ cert7_488 path7_488 audit7_488 pass7_488
def key7_864 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 6, 13, 0, 8, 12, 0, 7, 13, 15, 0, 5, 12, 14]
def cert7_864 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨330,[7, 8, 2, 3, 6, 5, 10, 12, 11, 13, 9, 14, 1, 4, 0],[14, 12, 2, 3, 13, 5, 4, 0, 1, 10, 6, 8, 7, 9, 11]⟩)]
def path7_864 : List (Audit64.Path (Codec64.parse key7_864).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_864 : Quick64.row (Codec64.parse key7_864).rows (cert7_864.map Prod.fst) path7_864 = true := by decide
theorem pass7_864 : test key7_864 keys8 cert7_864 = true := by decide +kernel
theorem row7_864 : ready key7_864 keys8 := bundle _ _ cert7_864 path7_864 audit7_864 pass7_864
end Joined64
