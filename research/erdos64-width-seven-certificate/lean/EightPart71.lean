import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_433 : Key := [0, 1, 0, 4, 0, 0, 4, 1, 7, 1, 7, 0, 7, 8, 1, 6, 135, 136, 1, 4, 135, 136, 138, 1, 1, 11, 135, 136, 138, 139, 0, 6, 14, 0, 5, 8, 16]
def cert7_433 : List (Raw64.Move × Ticket) := [
  (⟨1,544,0,0,0⟩,⟨900,[2, 10, 11, 5, 1, 9, 6, 13, 3, 12, 0, 4, 8, 7],[10, 4, 0, 8, 11, 3, 6, 13, 12, 5, 1, 2, 9, 7]⟩),
  (⟨1,576,0,0,0⟩,⟨900,[2, 10, 11, 6, 1, 9, 5, 13, 3, 12, 0, 4, 8, 7],[10, 4, 0, 8, 11, 6, 3, 13, 12, 5, 1, 2, 9, 7]⟩),
  (⟨5,64,2,0,1⟩,⟨1326,[6, 0, 9, 1, 4, 5, 8, 13, 14, 2, 10, 12, 7, 11, 3],[1, 3, 9, 14, 4, 5, 0, 12, 6, 2, 10, 13, 11, 7, 8]⟩),
  (⟨1,256,0,0,1⟩,⟨434,[0, 4, 1, 13, 5, 6, 11, 8, 10, 12, 2, 7, 9, 3, 14],[0, 2, 10, 13, 1, 4, 5, 11, 7, 12, 8, 6, 9, 3, 14]⟩),
  (⟨1,512,0,0,1⟩,⟨1235,[8, 4, 0, 10, 7, 5, 6, 14, 11, 9, 3, 13, 1, 12, 2],[2, 12, 14, 10, 1, 5, 6, 4, 0, 9, 3, 8, 13, 11, 7]⟩),
  (⟨1,32,0,0,1⟩,⟨1531,[10, 6, 0, 11, 5, 4, 8, 3, 14, 1, 9, 12, 7, 2, 13],[2, 9, 13, 7, 5, 4, 1, 12, 6, 10, 0, 3, 11, 14, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨1531,[10, 5, 0, 11, 6, 4, 8, 3, 14, 1, 9, 12, 7, 2, 13],[2, 9, 13, 7, 5, 1, 4, 12, 6, 10, 0, 3, 11, 14, 8]⟩),
  (⟨14,2624,3938,1,0⟩,⟨174,[14, 7, 4, 12, 9, 2, 0, 1, 10, 3, 5, 6, 13, 8, 11],[6, 7, 5, 9, 2, 10, 11, 1, 13, 4, 8, 14, 3, 12, 0]⟩),
  (⟨14,2592,3938,1,0⟩,⟨174,[14, 7, 4, 12, 9, 2, 0, 1, 10, 3, 6, 5, 13, 8, 11],[6, 7, 5, 9, 2, 11, 10, 1, 13, 4, 8, 14, 3, 12, 0]⟩),
  (⟨14,2562,3938,1,0⟩,⟨1406,[11, 7, 14, 1, 9, 4, 2, 12, 8, 10, 0, 13, 5, 6, 3],[10, 3, 6, 14, 5, 12, 13, 1, 8, 4, 9, 0, 7, 11, 2]⟩),
  (⟨14,2114,3938,1,0⟩,⟨174,[14, 7, 4, 2, 1, 12, 13, 9, 8, 3, 5, 6, 0, 10, 11],[12, 4, 3, 9, 2, 10, 11, 1, 8, 7, 13, 14, 5, 6, 0]⟩),
  (⟨14,578,3938,1,0⟩,⟨1188,[6, 4, 14, 8, 10, 5, 1, 9, 11, 3, 0, 13, 2, 12, 7],[10, 6, 12, 9, 1, 5, 0, 14, 3, 7, 4, 8, 13, 11, 2]⟩),
  (⟨14,2082,3938,1,0⟩,⟨174,[14, 7, 4, 2, 1, 12, 13, 9, 8, 3, 6, 5, 0, 10, 11],[12, 4, 3, 9, 2, 11, 10, 1, 8, 7, 13, 14, 5, 6, 0]⟩),
  (⟨14,546,3938,1,0⟩,⟨1188,[5, 4, 14, 8, 10, 6, 1, 9, 11, 3, 0, 13, 2, 12, 7],[10, 6, 12, 9, 1, 0, 5, 14, 3, 7, 4, 8, 13, 11, 2]⟩),
  (⟨10,2048,866,0,1⟩,⟨122,[0, 3, 2, 14, 5, 6, 4, 8, 9, 10, 7, 12, 13, 1, 11],[0, 13, 2, 1, 6, 4, 5, 10, 7, 8, 9, 14, 11, 12, 3]⟩),
  (⟨9,1024,354,0,1⟩,⟨576,[13, 4, 7, 11, 10, 3, 14, 0, 1, 9, 5, 6, 12, 2, 8],[7, 8, 13, 5, 1, 10, 11, 2, 14, 9, 4, 3, 12, 0, 6]⟩)]
def path7_433 : List (Audit64.Path (Codec64.parse key7_433).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_433 : Quick64.row (Codec64.parse key7_433).rows (cert7_433.map Prod.fst) path7_433 = true := by decide
theorem pass7_433 : test key7_433 keys8 cert7_433 = true := by decide +kernel
theorem row7_433 : ready key7_433 keys8 := bundle _ _ cert7_433 path7_433 audit7_433 pass7_433
def key7_168 : Key := [0, 0, 1, 1, 132, 0, 0, 8, 0, 4, 5, 0, 5, 8, 9, 1, 4, 1, 4, 1, 10, 132, 133, 1, 8, 132, 133, 140, 1, 9, 132, 133, 140, 141, 0, 5, 6, 7]
def cert7_168 : List (Raw64.Move × Ticket) := [
  (⟨3,256,4,0,1⟩,⟨1597,[8, 10, 2, 7, 14, 13, 4, 5, 11, 12, 6, 3, 0, 1, 9],[12, 13, 2, 11, 6, 7, 10, 3, 0, 14, 1, 8, 9, 5, 4]⟩),
  (⟨3,512,4,0,1⟩,⟨1597,[9, 10, 2, 7, 14, 13, 4, 5, 11, 12, 6, 3, 0, 1, 8],[12, 13, 2, 11, 6, 7, 10, 3, 14, 0, 1, 8, 9, 5, 4]⟩),
  (⟨2,256,0,0,1⟩,⟨1740,[3, 10, 8, 7, 11, 12, 4, 5, 6, 13, 9, 14, 1, 0, 2],[13, 12, 14, 0, 6, 7, 8, 3, 2, 10, 1, 4, 5, 9, 11]⟩),
  (⟨2,512,0,0,1⟩,⟨1740,[3, 10, 9, 7, 11, 12, 4, 5, 6, 13, 8, 14, 1, 0, 2],[13, 12, 14, 0, 6, 7, 8, 3, 10, 2, 1, 4, 5, 9, 11]⟩),
  (⟨14,1544,7948,1,0⟩,⟨637,[4, 5, 3, 10, 0, 7, 14, 8, 1, 11, 12, 13, 2, 9, 6],[4, 8, 12, 2, 0, 1, 14, 5, 7, 13, 3, 9, 10, 11, 6]⟩),
  (⟨14,1288,7948,1,0⟩,⟨637,[4, 5, 3, 10, 0, 7, 14, 9, 1, 11, 12, 13, 2, 8, 6],[4, 8, 12, 2, 0, 1, 14, 5, 13, 7, 3, 9, 10, 11, 6]⟩),
  (⟨14,1540,7948,1,0⟩,⟨637,[4, 5, 2, 10, 0, 7, 14, 8, 1, 11, 12, 13, 3, 9, 6],[4, 8, 2, 12, 0, 1, 14, 5, 7, 13, 3, 9, 10, 11, 6]⟩),
  (⟨14,1284,7948,1,0⟩,⟨637,[4, 5, 2, 10, 0, 7, 14, 9, 1, 11, 12, 13, 3, 8, 6],[4, 8, 2, 12, 0, 1, 14, 5, 13, 7, 3, 9, 10, 11, 6]⟩),
  (⟨8,512,12,0,1⟩,⟨15,[13, 0, 7, 6, 8, 14, 2, 3, 10, 11, 12, 4, 5, 1, 9],[1, 13, 6, 7, 11, 12, 3, 2, 4, 14, 8, 9, 10, 0, 5]⟩)]
def path7_168 : List (Audit64.Path (Codec64.parse key7_168).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_168 : Quick64.row (Codec64.parse key7_168).rows (cert7_168.map Prod.fst) path7_168 = true := by decide
theorem pass7_168 : test key7_168 keys8 cert7_168 = true := by decide +kernel
theorem row7_168 : ready key7_168 keys8 := bundle _ _ cert7_168 path7_168 audit7_168 pass7_168
def key7_98 : Key := [0, 0, 0, 5, 0, 5, 6, 1, 4, 1, 4, 134, 1, 1, 1, 7, 0, 4, 0, 6, 10, 13, 0, 5, 11, 13]
def cert7_98 : List (Raw64.Move × Ticket) := [
  (⟨6,128,48,0,1⟩,⟨1026,[6, 7, 0, 11, 4, 5, 2, 8, 3, 12, 9, 10, 1],[2, 12, 6, 8, 4, 5, 0, 1, 7, 10, 11, 3, 9]⟩),
  (⟨7,0,496,0,2⟩,⟨285,[3, 11, 12, 13, 0, 2, 7, 4, 5, 6, 8, 10, 1, 9],[4, 12, 5, 0, 7, 8, 9, 6, 10, 13, 11, 1, 2, 3]⟩),
  (⟨6,0,496,0,2⟩,⟨285,[3, 10, 12, 13, 0, 1, 6, 4, 5, 7, 8, 11, 2, 9],[4, 5, 12, 0, 7, 8, 6, 9, 10, 13, 1, 11, 2, 3]⟩),
  (⟨5,0,496,0,2⟩,⟨1296,[8, 9, 12, 13, 0, 6, 7, 3, 5, 10, 11, 4, 1, 2],[4, 12, 13, 7, 11, 8, 5, 6, 0, 1, 9, 10, 2, 3]⟩),
  (⟨4,0,496,0,2⟩,⟨1296,[8, 9, 12, 13, 0, 6, 7, 3, 4, 10, 11, 5, 1, 2],[4, 12, 13, 7, 8, 11, 5, 6, 0, 1, 9, 10, 2, 3]⟩),
  (⟨12,160,496,1,1⟩,⟨325,[12, 1, 8, 6, 13, 2, 0, 11, 9, 7, 10, 3, 4, 5],[6, 1, 5, 11, 12, 13, 3, 9, 2, 8, 10, 7, 0, 4]⟩),
  (⟨12,96,496,1,1⟩,⟨325,[12, 2, 8, 7, 13, 1, 0, 10, 9, 6, 11, 3, 4, 5],[6, 5, 1, 11, 12, 13, 9, 3, 2, 8, 7, 10, 0, 4]⟩),
  (⟨12,144,496,1,1⟩,⟨325,[12, 1, 8, 6, 13, 2, 0, 11, 9, 7, 10, 3, 5, 4],[6, 1, 5, 11, 13, 12, 3, 9, 2, 8, 10, 7, 0, 4]⟩),
  (⟨12,80,496,1,1⟩,⟨325,[12, 2, 8, 7, 13, 1, 0, 10, 9, 6, 11, 3, 5, 4],[6, 5, 1, 11, 13, 12, 9, 3, 2, 8, 7, 10, 0, 4]⟩),
  (⟨8,0,496,0,2⟩,⟨855,[9, 12, 13, 0, 10, 11, 1, 2, 4, 5, 3, 8, 6, 7],[3, 6, 7, 10, 8, 9, 12, 13, 11, 0, 4, 5, 1, 2]⟩),
  (⟨12,256,496,1,2⟩,⟨1500,[13, 14, 9, 10, 11, 8, 3, 4, 5, 0, 12, 6, 7, 1, 2],[9, 13, 14, 6, 7, 8, 11, 12, 5, 2, 3, 4, 10, 0, 1]⟩),
  (⟨12,128,496,1,2⟩,⟨1881,[6, 4, 5, 8, 7, 0, 2, 11, 1, 9, 12, 13, 14, 3, 10],[5, 8, 6, 13, 1, 2, 0, 4, 3, 9, 14, 7, 10, 11, 12]⟩),
  (⟨12,64,496,1,2⟩,⟨1881,[7, 4, 5, 8, 6, 0, 1, 10, 2, 9, 12, 13, 14, 3, 11],[5, 6, 8, 13, 1, 2, 4, 0, 3, 9, 7, 14, 10, 11, 12]⟩),
  (⟨12,32,496,1,2⟩,⟨131,[0, 3, 9, 6, 7, 8, 10, 11, 12, 4, 1, 2, 13, 14, 5],[0, 10, 11, 1, 9, 14, 3, 4, 5, 2, 6, 7, 8, 12, 13]⟩),
  (⟨12,16,496,1,2⟩,⟨131,[0, 3, 9, 6, 7, 8, 10, 11, 12, 5, 1, 2, 13, 14, 4],[0, 10, 11, 1, 14, 9, 3, 4, 5, 2, 6, 7, 8, 12, 13]⟩)]
def path7_98 : List (Audit64.Path (Codec64.parse key7_98).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_98 : Quick64.row (Codec64.parse key7_98).rows (cert7_98.map Prod.fst) path7_98 = true := by decide
theorem pass7_98 : test key7_98 keys8 cert7_98 = true := by decide +kernel
theorem row7_98 : ready key7_98 keys8 := bundle _ _ cert7_98 path7_98 audit7_98 pass7_98
def key7_265 : Key := [0, 0, 4, 0, 0, 6, 1, 6, 7, 1, 6, 0, 5, 0, 4, 1, 11, 1, 11, 138, 1, 10, 138, 139, 1, 10, 138, 139, 140, 0, 4, 5, 7]
def cert7_265 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1459,[5, 13, 6, 7, 0, 1, 3, 2, 4, 12, 8, 9, 10, 11],[4, 5, 7, 6, 8, 0, 2, 3, 10, 11, 12, 13, 9, 1]⟩)]
def path7_265 : List (Audit64.Path (Codec64.parse key7_265).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_265 : Quick64.row (Codec64.parse key7_265).rows (cert7_265.map Prod.fst) path7_265 = true := by decide
theorem pass7_265 : test key7_265 keys8 cert7_265 = true := by decide +kernel
theorem row7_265 : ready key7_265 keys8 := bundle _ _ cert7_265 path7_265 audit7_265 pass7_265
def key7_752 : Key := [1, 0, 4, 0, 1, 130, 0, 5, 6, 7, 0, 1, 6, 133, 1, 133, 136, 1, 133, 136, 137, 0, 11, 12, 0, 6, 9, 1, 9, 14, 0, 5, 9, 13]
def cert7_752 : List (Raw64.Move × Ticket) := [
  (⟨11,8,0,0,0⟩,⟨1092,[0, 4, 9, 11, 10, 12, 2, 3, 5, 6, 1, 7, 8],[0, 10, 6, 7, 1, 8, 9, 11, 12, 2, 4, 3, 5]⟩),
  (⟨11,1,0,0,0⟩,⟨972,[12, 7, 8, 0, 9, 5, 4, 6, 2, 1, 3, 11, 10],[3, 9, 8, 10, 6, 5, 7, 1, 2, 4, 12, 11, 0]⟩),
  (⟨11,0,0,0,1⟩,⟨1196,[13, 10, 11, 5, 2, 7, 8, 3, 4, 12, 0, 9, 1, 6],[10, 12, 4, 7, 8, 3, 13, 5, 6, 11, 1, 2, 9, 0]⟩)]
def path7_752 : List (Audit64.Path (Codec64.parse key7_752).rows) := [⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_752 : Quick64.row (Codec64.parse key7_752).rows (cert7_752.map Prod.fst) path7_752 = true := by decide
theorem pass7_752 : test key7_752 keys8 cert7_752 = true := by decide +kernel
theorem row7_752 : ready key7_752 keys8 := bundle _ _ cert7_752 path7_752 audit7_752 pass7_752
def key7_633 : Key := [1, 0, 0, 1, 130, 0, 5, 1, 5, 6, 130, 0, 8, 0, 6, 7, 1, 5, 0, 4, 10, 11, 1, 130, 0, 6, 8, 14, 1, 10, 130]
def cert7_633 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,0,0,0⟩,⟨1280,[10, 7, 12, 9, 0, 8, 4, 2, 3, 1, 11, 6, 5],[4, 9, 7, 8, 6, 12, 11, 1, 5, 3, 0, 10, 2]⟩),
  (⟨5,0,0,0,1⟩,⟨1080,[9, 0, 3, 12, 8, 13, 6, 7, 1, 5, 10, 2, 4, 11],[1, 8, 11, 2, 12, 9, 6, 7, 4, 0, 10, 13, 3, 5]⟩)]
def path7_633 : List (Audit64.Path (Codec64.parse key7_633).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_633 : Quick64.row (Codec64.parse key7_633).rows (cert7_633.map Prod.fst) path7_633 = true := by decide
theorem pass7_633 : test key7_633 keys8 cert7_633 = true := by decide +kernel
theorem row7_633 : ready key7_633 keys8 := bundle _ _ cert7_633 path7_633 audit7_633 pass7_633
def key7_351 : Key := [0, 0, 4, 1, 1, 5, 0, 0, 5, 1, 9, 0, 4, 8, 1, 8, 132, 0, 4, 6, 12, 1, 11, 0, 6, 8, 9]
def cert7_351 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨608,[1, 5, 10, 12, 0, 11, 2, 7, 8, 3, 6, 4, 9],[4, 0, 6, 9, 11, 1, 10, 7, 8, 12, 2, 5, 3]⟩)]
def path7_351 : List (Audit64.Path (Codec64.parse key7_351).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_351 : Quick64.row (Codec64.parse key7_351).rows (cert7_351.map Prod.fst) path7_351 = true := by decide
theorem pass7_351 : test key7_351 keys8 cert7_351 = true := by decide +kernel
theorem row7_351 : ready key7_351 keys8 := bundle _ _ cert7_351 path7_351 audit7_351 pass7_351
def key7_61 : Key := [0, 0, 0, 4, 5, 0, 5, 1, 4, 0, 4, 7, 0, 1, 10, 1, 10, 137, 1, 137, 138, 1, 7, 137, 138, 139, 0, 9, 10, 13, 1, 5, 6, 137, 138, 140]
def cert7_61 : List (Raw64.Move × Ticket) := [
  (⟨12,512,0,0,0⟩,⟨1739,[7, 8, 4, 3, 9, 2, 12, 11, 5, 6, 10, 0, 1],[11, 12, 5, 3, 2, 8, 9, 0, 1, 4, 10, 7, 6]⟩),
  (⟨12,0,0,0,1⟩,⟨1176,[4, 3, 0, 5, 9, 12, 2, 6, 11, 13, 10, 7, 8, 1],[2, 13, 6, 1, 0, 3, 7, 11, 12, 4, 10, 8, 5, 9]⟩)]
def path7_61 : List (Audit64.Path (Codec64.parse key7_61).rows) := [⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_61 : Quick64.row (Codec64.parse key7_61).rows (cert7_61.map Prod.fst) path7_61 = true := by decide
theorem pass7_61 : test key7_61 keys8 cert7_61 = true := by decide +kernel
theorem row7_61 : ready key7_61 keys8 := bundle _ _ cert7_61 path7_61 audit7_61 pass7_61
def key7_499 : Key := [0, 1, 1, 1, 131, 1, 131, 133, 1, 131, 133, 134, 0, 0, 4, 6, 10, 0, 5, 10, 0, 7, 10, 0, 8, 9, 12, 0, 4, 13, 1, 4, 15, 131, 134, 135]
def cert7_499 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1176,[2, 9, 7, 6, 1, 12, 0, 10, 8, 13, 3, 4, 5, 11],[6, 4, 0, 10, 11, 12, 3, 2, 8, 1, 7, 13, 5, 9]⟩)]
def path7_499 : List (Audit64.Path (Codec64.parse key7_499).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_499 : Quick64.row (Codec64.parse key7_499).rows (cert7_499.map Prod.fst) path7_499 = true := by decide
theorem pass7_499 : test key7_499 keys8 cert7_499 = true := by decide +kernel
theorem row7_499 : ready key7_499 keys8 := bundle _ _ cert7_499 path7_499 audit7_499 pass7_499
def key7_46 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 5, 1, 4, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 7, 134, 135, 138, 1, 6, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_46 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨508,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_46 : List (Audit64.Path (Codec64.parse key7_46).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_46 : Quick64.row (Codec64.parse key7_46).rows (cert7_46.map Prod.fst) path7_46 = true := by decide
theorem pass7_46 : test key7_46 keys8 cert7_46 = true := by decide +kernel
theorem row7_46 : ready key7_46 keys8 := bundle _ _ cert7_46 path7_46 audit7_46 pass7_46
def key7_427 : Key := [0, 1, 0, 1, 6, 131, 0, 5, 6, 0, 1, 131, 133, 1, 9, 1, 131, 133, 136, 1, 4, 9, 131, 133, 136, 138, 0, 4, 8, 10, 0, 6, 9, 0, 4, 12, 15]
def cert7_427 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨682,[5, 9, 7, 13, 2, 10, 8, 1, 0, 11, 12, 3, 6, 4],[8, 7, 4, 11, 13, 0, 12, 2, 6, 1, 5, 9, 10, 3]⟩)]
def path7_427 : List (Audit64.Path (Codec64.parse key7_427).rows) := [⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_427 : Quick64.row (Codec64.parse key7_427).rows (cert7_427.map Prod.fst) path7_427 = true := by decide
theorem pass7_427 : test key7_427 keys8 cert7_427 = true := by decide +kernel
theorem row7_427 : ready key7_427 keys8 := bundle _ _ cert7_427 path7_427 audit7_427 pass7_427
def key7_858 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 5, 12, 0, 6, 12, 14, 0, 7, 13, 0, 8, 13, 16]
def cert7_858 : List (Raw64.Move × Ticket) := [
  (⟨5,1,0,0,0⟩,⟨577,[12, 13, 6, 5, 10, 11, 3, 4, 1, 2, 0, 8, 7, 9],[10, 8, 9, 6, 7, 3, 2, 12, 11, 13, 4, 5, 0, 1]⟩),
  (⟨5,0,0,0,1⟩,⟨647,[10, 11, 3, 4, 8, 1, 2, 14, 0, 7, 5, 12, 13, 6, 9],[8, 5, 6, 2, 3, 10, 13, 9, 4, 14, 0, 1, 11, 12, 7]⟩)]
def path7_858 : List (Audit64.Path (Codec64.parse key7_858).rows) := []
theorem audit7_858 : Quick64.row (Codec64.parse key7_858).rows (cert7_858.map Prod.fst) path7_858 = true := by decide
theorem pass7_858 : test key7_858 keys8 cert7_858 = true := by decide +kernel
theorem row7_858 : ready key7_858 keys8 := bundle _ _ cert7_858 path7_858 audit7_858 pass7_858
end Joined64
