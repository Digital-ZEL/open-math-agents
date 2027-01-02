import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_506 : Key := [0, 1, 1, 4, 1, 0, 4, 1, 132, 1, 132, 135, 0, 5, 8, 0, 7, 11, 1, 132, 135, 136, 0, 12, 0, 4, 9, 10, 0, 8, 13, 14, 1, 14]
def cert7_506 : List (Raw64.Move × Ticket) := [
  (⟨1,544,0,0,0⟩,⟨1091,[2, 1, 11, 12, 4, 0, 5, 6, 13, 3, 10, 7, 9, 8],[5, 1, 0, 9, 4, 6, 7, 11, 13, 12, 10, 2, 3, 8]⟩),
  (⟨1,576,0,0,0⟩,⟨1091,[2, 1, 11, 12, 4, 0, 6, 5, 13, 3, 10, 7, 9, 8],[5, 1, 0, 9, 4, 7, 6, 11, 13, 12, 10, 2, 3, 8]⟩),
  (⟨3,512,6,0,1⟩,⟨272,[8, 11, 13, 10, 12, 4, 7, 5, 6, 14, 2, 0, 3, 1, 9],[11, 13, 10, 12, 5, 7, 8, 6, 0, 14, 3, 1, 4, 2, 9]⟩),
  (⟨2,8192,2,0,1⟩,⟨154,[2, 7, 8, 12, 0, 4, 5, 6, 13, 11, 3, 1, 10, 9, 14],[4, 11, 0, 10, 5, 6, 7, 1, 2, 13, 12, 9, 3, 8, 14]⟩),
  (⟨2,8,2,0,1⟩,⟨1884,[9, 1, 13, 5, 6, 12, 14, 10, 2, 0, 4, 3, 7, 8, 11],[9, 1, 8, 11, 10, 3, 4, 12, 13, 0, 7, 14, 5, 2, 6]⟩),
  (⟨1,512,0,0,1⟩,⟨1120,[14, 11, 10, 3, 4, 9, 12, 0, 2, 13, 5, 6, 8, 7, 1],[7, 14, 8, 3, 4, 10, 11, 13, 12, 5, 2, 1, 6, 9, 0]⟩),
  (⟨1,8192,0,0,1⟩,⟨983,[8, 5, 6, 3, 11, 12, 4, 9, 1, 10, 14, 7, 13, 2, 0],[14, 8, 13, 3, 6, 1, 2, 11, 0, 7, 9, 4, 5, 12, 10]⟩),
  (⟨1,32,0,0,1⟩,⟨812,[10, 9, 8, 2, 3, 14, 7, 11, 5, 4, 13, 1, 6, 12, 0],[14, 11, 3, 4, 9, 8, 12, 6, 2, 1, 0, 7, 13, 10, 5]⟩),
  (⟨1,64,0,0,1⟩,⟨812,[10, 9, 8, 2, 3, 14, 7, 11, 6, 4, 13, 1, 5, 12, 0],[14, 11, 3, 4, 9, 12, 8, 6, 2, 1, 0, 7, 13, 10, 5]⟩),
  (⟨14,580,8814,1,0⟩,⟨174,[14, 0, 4, 8, 9, 10, 12, 1, 3, 11, 5, 6, 7, 13, 2],[1, 7, 14, 8, 2, 10, 11, 12, 3, 4, 5, 9, 6, 13, 0]⟩),
  (⟨14,548,8814,1,0⟩,⟨174,[14, 0, 4, 8, 9, 10, 12, 1, 3, 11, 6, 5, 7, 13, 2],[1, 7, 14, 8, 2, 11, 10, 12, 3, 4, 5, 9, 6, 13, 0]⟩),
  (⟨14,578,8814,1,0⟩,⟨1184,[6, 4, 14, 3, 13, 5, 1, 9, 2, 11, 7, 12, 8, 10, 0],[14, 6, 8, 3, 1, 5, 0, 10, 12, 7, 13, 9, 11, 4, 2]⟩),
  (⟨14,546,8814,1,0⟩,⟨1184,[5, 4, 14, 3, 13, 6, 1, 9, 2, 11, 7, 12, 8, 10, 0],[14, 6, 8, 3, 1, 0, 5, 10, 12, 7, 13, 9, 11, 4, 2]⟩),
  (⟨14,518,8814,1,0⟩,⟨1404,[2, 0, 14, 1, 9, 4, 8, 10, 3, 13, 7, 12, 5, 6, 11],[1, 3, 0, 8, 5, 12, 13, 10, 6, 4, 7, 14, 11, 9, 2]⟩),
  (⟨14,70,8814,1,0⟩,⟨174,[14, 0, 4, 10, 1, 8, 7, 9, 13, 11, 5, 6, 12, 3, 2],[1, 4, 14, 13, 2, 10, 11, 6, 5, 7, 3, 9, 12, 8, 0]⟩),
  (⟨14,38,8814,1,0⟩,⟨174,[14, 0, 4, 10, 1, 8, 7, 9, 13, 11, 6, 5, 12, 3, 2],[1, 4, 14, 13, 2, 11, 10, 6, 5, 7, 3, 9, 12, 8, 0]⟩)]
def path7_506 : List (Audit64.Path (Codec64.parse key7_506).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_506 : Quick64.row (Codec64.parse key7_506).rows (cert7_506.map Prod.fst) path7_506 = true := by decide
theorem pass7_506 : test key7_506 keys8 cert7_506 = true := by decide +kernel
theorem row7_506 : ready key7_506 keys8 := bundle _ _ cert7_506 path7_506 audit7_506 pass7_506
def key7_329 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 5, 132, 1, 4, 132, 134, 0, 6, 1, 132, 134, 135, 0, 7, 10, 1, 1, 0, 10, 11, 1, 12, 132, 134, 135, 137, 0, 13, 14, 15]
def cert7_329 : List (Raw64.Move × Ticket) := [
  (⟨9,5120,180,0,0⟩,⟨1005,[13, 4, 5, 7, 10, 9, 0, 1, 12, 11, 8, 6, 3, 2],[6, 7, 13, 12, 1, 2, 11, 3, 10, 5, 4, 9, 8, 0]⟩),
  (⟨2,512,0,0,1⟩,⟨1369,[9, 2, 3, 10, 0, 1, 7, 13, 11, 8, 4, 5, 6, 12, 14],[4, 5, 1, 2, 10, 11, 12, 6, 9, 0, 3, 8, 13, 7, 14]⟩),
  (⟨2,1024,0,0,1⟩,⟨1369,[10, 2, 3, 9, 0, 1, 7, 13, 11, 8, 4, 5, 6, 12, 14],[4, 5, 1, 2, 10, 11, 12, 6, 9, 3, 0, 8, 13, 7, 14]⟩),
  (⟨14,5248,5812,1,0⟩,⟨1684,[2, 9, 0, 1, 4, 5, 11, 14, 13, 10, 12, 6, 7, 8, 3],[2, 3, 0, 14, 4, 5, 11, 12, 13, 1, 9, 6, 10, 8, 7]⟩),
  (⟨14,4736,5812,1,0⟩,⟨1684,[2, 10, 0, 1, 4, 5, 11, 14, 13, 9, 12, 6, 7, 8, 3],[2, 3, 0, 14, 4, 5, 11, 12, 13, 9, 1, 6, 10, 8, 7]⟩),
  (⟨14,5152,5812,1,0⟩,⟨1345,[2, 8, 10, 9, 3, 14, 6, 7, 1, 11, 4, 0, 5, 12, 13],[11, 8, 0, 4, 10, 12, 6, 7, 1, 3, 2, 9, 13, 14, 5]⟩),
  (⟨14,4640,5812,1,0⟩,⟨1345,[2, 8, 9, 10, 3, 14, 6, 7, 1, 11, 4, 0, 5, 12, 13],[11, 8, 0, 4, 10, 12, 6, 7, 1, 2, 3, 9, 13, 14, 5]⟩),
  (⟨14,5136,5812,1,0⟩,⟨1345,[2, 8, 10, 9, 3, 14, 6, 7, 0, 11, 5, 1, 4, 12, 13],[8, 11, 0, 4, 12, 10, 6, 7, 1, 3, 2, 9, 13, 14, 5]⟩),
  (⟨14,4624,5812,1,0⟩,⟨1345,[2, 8, 9, 10, 3, 14, 6, 7, 0, 11, 5, 1, 4, 12, 13],[8, 11, 0, 4, 12, 10, 6, 7, 1, 2, 3, 9, 13, 14, 5]⟩),
  (⟨14,4144,5812,1,0⟩,⟨1766,[12, 4, 5, 13, 14, 6, 2, 0, 1, 7, 8, 3, 9, 10, 11],[7, 8, 6, 11, 1, 2, 5, 9, 10, 12, 13, 14, 0, 3, 4]⟩),
  (⟨14,1072,5812,1,0⟩,⟨1627,[7, 12, 6, 13, 11, 14, 2, 9, 0, 1, 3, 4, 5, 10, 8],[8, 9, 6, 10, 11, 12, 2, 0, 14, 7, 13, 4, 1, 3, 5]⟩),
  (⟨14,560,5812,1,0⟩,⟨1627,[7, 12, 6, 13, 11, 14, 2, 10, 0, 1, 3, 4, 5, 9, 8],[8, 9, 6, 10, 11, 12, 2, 0, 14, 13, 7, 4, 1, 3, 5]⟩),
  (⟨14,5124,5812,1,0⟩,⟨1619,[4, 5, 13, 14, 8, 2, 6, 0, 1, 3, 11, 9, 10, 12, 7],[7, 8, 5, 9, 0, 1, 6, 14, 4, 11, 12, 10, 13, 2, 3]⟩),
  (⟨14,4612,5812,1,0⟩,⟨1619,[4, 5, 13, 14, 8, 2, 6, 0, 1, 3, 11, 10, 9, 12, 7],[7, 8, 5, 9, 0, 1, 6, 14, 4, 12, 11, 10, 13, 2, 3]⟩),
  (⟨14,4228,5812,1,0⟩,⟨492,[13, 11, 3, 7, 2, 9, 10, 12, 6, 8, 0, 1, 14, 4, 5],[10, 11, 4, 2, 13, 14, 8, 3, 9, 5, 6, 1, 7, 0, 12]⟩),
  (⟨14,1156,5812,1,0⟩,⟨1084,[14, 2, 4, 5, 0, 1, 12, 10, 11, 8, 6, 9, 3, 13, 7],[4, 5, 1, 12, 2, 3, 10, 14, 9, 11, 7, 8, 6, 13, 0]⟩),
  (⟨14,644,5812,1,0⟩,⟨1084,[14, 2, 4, 5, 0, 1, 12, 9, 11, 8, 6, 10, 3, 13, 7],[4, 5, 1, 12, 2, 3, 10, 14, 9, 7, 11, 8, 6, 13, 0]⟩),
  (⟨10,4096,692,0,1⟩,⟨101,[8, 10, 3, 13, 11, 12, 9, 4, 5, 7, 6, 2, 0, 1, 14],[12, 13, 11, 2, 7, 8, 10, 9, 0, 6, 1, 4, 5, 3, 14]⟩),
  (⟨9,1024,180,0,1⟩,⟨319,[9, 8, 4, 5, 6, 0, 1, 14, 13, 7, 3, 2, 12, 10, 11],[5, 6, 11, 10, 2, 3, 4, 9, 1, 0, 13, 14, 12, 8, 7]⟩),
  (⟨9,4096,180,0,1⟩,⟨536,[0, 1, 3, 2, 13, 10, 6, 14, 11, 8, 7, 12, 9, 4, 5],[0, 1, 3, 2, 13, 14, 6, 10, 9, 12, 5, 8, 11, 4, 7]⟩)]
def path7_329 : List (Audit64.Path (Codec64.parse key7_329).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_329 : Quick64.row (Codec64.parse key7_329).rows (cert7_329.map Prod.fst) path7_329 = true := by decide
theorem pass7_329 : test key7_329 keys8 cert7_329 = true := by decide +kernel
theorem row7_329 : ready key7_329 keys8 := bundle _ _ cert7_329 path7_329 audit7_329 pass7_329
def key7_623 : Key := [1, 0, 0, 1, 0, 7, 0, 6, 0, 5, 6, 8, 1, 5, 130, 1, 130, 137, 1, 6, 0, 8, 9, 12, 0, 4, 5, 9]
def cert7_623 : List (Raw64.Move × Ticket) := [
  (⟨0,8,0,0,1⟩,⟨148,[10, 6, 4, 5, 9, 8, 3, 1, 12, 11, 7, 2, 0],[12, 7, 11, 6, 2, 3, 1, 10, 5, 4, 0, 9, 8]⟩),
  (⟨7,0,905,0,2⟩,⟨1576,[3, 12, 13, 7, 1, 6, 11, 8, 0, 5, 2, 10, 4, 9],[8, 4, 10, 0, 12, 9, 5, 3, 7, 13, 11, 6, 1, 2]⟩),
  (⟨3,0,905,0,2⟩,⟨1576,[7, 12, 13, 3, 4, 6, 10, 0, 8, 5, 2, 11, 1, 9],[7, 12, 10, 3, 4, 9, 5, 0, 8, 13, 6, 11, 1, 2]⟩),
  (⟨0,0,905,0,2⟩,⟨1576,[8, 12, 13, 0, 11, 5, 1, 3, 7, 6, 2, 4, 10, 9],[3, 6, 10, 7, 11, 5, 9, 8, 0, 13, 12, 4, 1, 2]⟩),
  (⟨12,768,905,1,1⟩,⟨1777,[0, 8, 3, 1, 13, 2, 6, 5, 9, 11, 7, 4, 10, 12],[0, 3, 5, 2, 11, 7, 6, 10, 1, 8, 12, 9, 13, 4]⟩),
  (⟨12,640,905,1,1⟩,⟨1777,[3, 7, 0, 10, 13, 2, 5, 6, 9, 4, 8, 11, 1, 12],[2, 12, 5, 0, 9, 6, 7, 1, 10, 8, 3, 11, 13, 4]⟩),
  (⟨12,520,905,1,1⟩,⟨1777,[7, 3, 8, 11, 13, 2, 5, 6, 9, 1, 0, 10, 4, 12],[10, 9, 5, 1, 12, 6, 7, 0, 2, 8, 11, 3, 13, 4]⟩),
  (⟨12,513,905,1,1⟩,⟨1777,[8, 0, 7, 4, 13, 2, 6, 5, 9, 10, 3, 1, 11, 12],[1, 11, 5, 10, 3, 7, 6, 2, 0, 8, 9, 12, 13, 4]⟩),
  (⟨9,0,905,0,2⟩,⟨1816,[0, 3, 7, 8, 5, 6, 12, 13, 2, 1, 4, 10, 11, 9],[0, 9, 8, 1, 10, 4, 5, 2, 3, 13, 11, 12, 6, 7]⟩),
  (⟨8,0,905,0,2⟩,⟨1576,[0, 12, 13, 8, 10, 5, 4, 7, 3, 6, 2, 1, 11, 9],[0, 11, 10, 8, 6, 5, 9, 7, 3, 13, 4, 12, 1, 2]⟩),
  (⟨12,512,905,1,2⟩,⟨1385,[9, 12, 2, 1, 4, 10, 11, 13, 14, 0, 3, 7, 8, 5, 6],[9, 3, 2, 10, 4, 13, 14, 11, 12, 0, 5, 6, 1, 7, 8]⟩),
  (⟨12,256,905,1,2⟩,⟨1767,[7, 0, 9, 5, 2, 12, 8, 6, 11, 4, 3, 13, 14, 10, 1],[1, 14, 4, 10, 9, 3, 7, 0, 6, 2, 13, 8, 5, 11, 12]⟩),
  (⟨12,128,905,1,2⟩,⟨1767,[8, 3, 9, 6, 2, 12, 7, 5, 4, 11, 0, 13, 14, 1, 10],[10, 13, 4, 1, 8, 7, 3, 6, 0, 2, 14, 9, 5, 11, 12]⟩),
  (⟨12,8,905,1,2⟩,⟨1767,[0, 7, 9, 6, 2, 12, 3, 5, 1, 10, 8, 13, 14, 4, 11],[0, 8, 4, 6, 13, 7, 3, 1, 10, 2, 9, 14, 5, 11, 12]⟩),
  (⟨12,1,905,1,2⟩,⟨1767,[3, 8, 9, 5, 2, 12, 0, 6, 10, 1, 7, 13, 14, 11, 4],[6, 9, 4, 0, 14, 3, 7, 10, 1, 2, 8, 13, 5, 11, 12]⟩)]
def path7_623 : List (Audit64.Path (Codec64.parse key7_623).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_623 : Quick64.row (Codec64.parse key7_623).rows (cert7_623.map Prod.fst) path7_623 = true := by decide
theorem pass7_623 : test key7_623 keys8 cert7_623 = true := by decide +kernel
theorem row7_623 : ready key7_623 keys8 := bundle _ _ cert7_623 path7_623 audit7_623 pass7_623
def key7_955 : Key := [1, 1, 130, 1, 130, 131, 1, 131, 132, 0, 1, 0, 0, 8, 10, 0, 7, 8, 0, 4, 10, 12, 0, 9, 10, 11, 0, 5, 6, 8]
def cert7_955 : List (Raw64.Move × Ticket) := [
  (⟨3,32,7,0,1⟩,⟨1175,[0, 7, 9, 6, 10, 12, 1, 2, 5, 8, 11, 4, 3],[0, 6, 7, 12, 11, 8, 3, 1, 9, 2, 4, 10, 5]⟩),
  (⟨5,0,47,0,2⟩,⟨571,[5, 10, 7, 0, 12, 13, 6, 8, 4, 1, 2, 11, 3, 9],[3, 9, 10, 12, 8, 0, 6, 2, 7, 13, 1, 11, 4, 5]⟩),
  (⟨3,0,47,0,2⟩,⟨1564,[5, 12, 13, 6, 11, 9, 0, 1, 2, 3, 7, 4, 10, 8],[6, 7, 8, 9, 11, 0, 3, 10, 13, 5, 12, 4, 1, 2]⟩),
  (⟨2,0,47,0,2⟩,⟨357,[8, 11, 3, 9, 6, 1, 10, 12, 13, 7, 2, 4, 5, 0],[13, 5, 10, 2, 11, 12, 4, 9, 0, 3, 6, 1, 7, 8]⟩),
  (⟨1,0,47,0,2⟩,⟨357,[8, 11, 3, 9, 6, 2, 10, 12, 13, 7, 1, 4, 5, 0],[13, 10, 5, 2, 11, 12, 4, 9, 0, 3, 6, 1, 7, 8]⟩),
  (⟨0,0,47,0,2⟩,⟨1728,[1, 2, 11, 0, 9, 6, 3, 10, 7, 5, 12, 13, 4, 8],[3, 0, 1, 6, 12, 9, 5, 8, 13, 4, 7, 2, 10, 11]⟩),
  (⟨12,12,47,1,1⟩,⟨1882,[3, 0, 2, 5, 1, 11, 8, 12, 7, 6, 9, 4, 10, 13],[1, 4, 2, 0, 11, 3, 9, 8, 6, 10, 12, 5, 7, 13]⟩),
  (⟨12,10,47,1,1⟩,⟨1882,[3, 0, 1, 5, 2, 11, 8, 12, 7, 6, 9, 4, 10, 13],[1, 2, 4, 0, 11, 3, 9, 8, 6, 10, 12, 5, 7, 13]⟩),
  (⟨12,32,47,1,2⟩,⟨516,[6, 9, 7, 5, 3, 1, 2, 8, 11, 0, 10, 12, 4, 13, 14],[9, 5, 6, 4, 12, 3, 0, 2, 7, 1, 10, 8, 11, 13, 14]⟩),
  (⟨12,8,47,1,2⟩,⟨1678,[1, 2, 4, 7, 11, 6, 10, 12, 0, 13, 14, 8, 5, 3, 9],[8, 0, 1, 13, 2, 12, 5, 3, 11, 14, 6, 4, 7, 9, 10]⟩),
  (⟨12,4,47,1,2⟩,⟨705,[12, 3, 9, 11, 8, 4, 13, 14, 2, 6, 0, 5, 7, 1, 10],[10, 13, 8, 1, 5, 11, 9, 12, 4, 2, 14, 3, 0, 6, 7]⟩),
  (⟨12,2,47,1,2⟩,⟨705,[12, 3, 9, 11, 8, 4, 13, 14, 1, 6, 0, 5, 7, 2, 10],[10, 8, 13, 1, 5, 11, 9, 12, 4, 2, 14, 3, 0, 6, 7]⟩),
  (⟨12,1,47,1,2⟩,⟨624,[10, 7, 0, 13, 14, 3, 1, 2, 4, 5, 9, 11, 6, 12, 8],[2, 6, 7, 5, 8, 9, 12, 1, 14, 10, 0, 11, 13, 3, 4]⟩)]
def path7_955 : List (Audit64.Path (Codec64.parse key7_955).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_955 : Quick64.row (Codec64.parse key7_955).rows (cert7_955.map Prod.fst) path7_955 = true := by decide
theorem pass7_955 : test key7_955 keys8 cert7_955 = true := by decide +kernel
theorem row7_955 : ready key7_955 keys8 := bundle _ _ cert7_955 path7_955 audit7_955 pass7_955
def key7_310 : Key := [0, 0, 4, 0, 4, 5, 1, 6, 0, 4, 0, 5, 0, 1, 10, 133, 1, 10, 133, 137, 1, 10, 133, 137, 138, 0, 7, 8, 9, 1, 8, 1, 9]
def cert7_310 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨3,[3, 4, 5, 6, 11, 12, 13, 0, 1, 2, 7, 8, 9, 10],[7, 8, 9, 0, 1, 2, 3, 10, 11, 12, 13, 4, 5, 6]⟩)]
def path7_310 : List (Audit64.Path (Codec64.parse key7_310).rows) := [⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_310 : Quick64.row (Codec64.parse key7_310).rows (cert7_310.map Prod.fst) path7_310 = true := by decide
theorem pass7_310 : test key7_310 keys8 cert7_310 = true := by decide +kernel
theorem row7_310 : ready key7_310 keys8 := bundle _ _ cert7_310 path7_310 audit7_310 pass7_310
def key7_742 : Key := [1, 0, 1, 130, 1, 130, 132, 0, 4, 5, 0, 5, 1, 8, 132, 133, 1, 132, 133, 0, 6, 7, 0, 9, 10, 0, 5, 9, 11, 0, 4, 12, 13]
def cert7_742 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨324,[5, 11, 2, 3, 12, 0, 8, 1, 7, 4, 9, 6, 10],[5, 7, 2, 3, 9, 0, 11, 8, 6, 10, 12, 1, 4]⟩)]
def path7_742 : List (Audit64.Path (Codec64.parse key7_742).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_742 : Quick64.row (Codec64.parse key7_742).rows (cert7_742.map Prod.fst) path7_742 = true := by decide
theorem pass7_742 : test key7_742 keys8 cert7_742 = true := by decide +kernel
theorem row7_742 : ready key7_742 keys8 := bundle _ _ cert7_742 path7_742 audit7_742 pass7_742
def key7_270 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 6, 1, 4, 6, 133, 134, 135, 136, 1, 5, 6, 133, 134, 135, 136, 138, 0, 0, 9, 10, 14, 0, 7, 8, 14, 0, 4, 5, 14]
def cert7_270 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨1274,[9, 0, 7, 1, 2, 8, 11, 12, 10, 13, 3, 4, 5, 6],[1, 3, 4, 10, 11, 12, 13, 2, 5, 0, 8, 6, 7, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨1168,[9, 10, 1, 11, 12, 8, 7, 14, 2, 0, 3, 4, 5, 6, 13],[9, 2, 8, 10, 11, 12, 13, 6, 5, 0, 1, 3, 4, 14, 7]⟩)]
def path7_270 : List (Audit64.Path (Codec64.parse key7_270).rows) := []
theorem audit7_270 : Quick64.row (Codec64.parse key7_270).rows (cert7_270.map Prod.fst) path7_270 = true := by decide
theorem pass7_270 : test key7_270 keys8 cert7_270 = true := by decide +kernel
theorem row7_270 : ready key7_270 keys8 := bundle _ _ cert7_270 path7_270 audit7_270 pass7_270
def key7_777 : Key := [1, 1, 0, 0, 0, 7, 0, 4, 7, 8, 0, 6, 7, 0, 6, 8, 0, 4, 5, 6, 1, 10, 130, 1, 11, 130, 139]
def cert7_777 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1208,[1, 3, 4, 0, 9, 10, 11, 6, 7, 5, 8, 2],[3, 0, 11, 1, 2, 9, 7, 8, 10, 4, 5, 6]⟩)]
def path7_777 : List (Audit64.Path (Codec64.parse key7_777).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_777 : Quick64.row (Codec64.parse key7_777).rows (cert7_777.map Prod.fst) path7_777 = true := by decide
theorem pass7_777 : test key7_777 keys8 cert7_777 = true := by decide +kernel
theorem row7_777 : ready key7_777 keys8 := bundle _ _ cert7_777 path7_777 audit7_777 pass7_777
def key7_304 : Key := [0, 0, 4, 0, 4, 5, 1, 1, 5, 133, 1, 4, 133, 134, 0, 0, 10, 1, 10, 133, 134, 135, 1, 11, 133, 134, 135, 138, 0, 6, 10, 11, 0, 7, 8, 9]
def cert7_304 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨456,[6, 7, 0, 1, 3, 10, 2, 12, 5, 4, 11, 8, 9],[2, 3, 6, 4, 9, 8, 0, 1, 11, 12, 5, 10, 7]⟩)]
def path7_304 : List (Audit64.Path (Codec64.parse key7_304).rows) := []
theorem audit7_304 : Quick64.row (Codec64.parse key7_304).rows (cert7_304.map Prod.fst) path7_304 = true := by decide
theorem pass7_304 : test key7_304 keys8 cert7_304 = true := by decide +kernel
theorem row7_304 : ready key7_304 keys8 := bundle _ _ cert7_304 path7_304 audit7_304 pass7_304
end Joined64
