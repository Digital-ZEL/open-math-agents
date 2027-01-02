import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_906 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 4, 0, 5, 10, 0, 6, 7, 0, 12, 0, 9, 10, 13, 0, 8, 11, 13, 1, 6, 1, 6]
def cert7_906 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[0, 13, 8, 12, 3, 5, 7, 1, 10, 14, 11, 9, 4, 6, 2],[0, 7, 14, 4, 12, 5, 13, 6, 2, 11, 8, 10, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[0, 12, 8, 13, 3, 5, 7, 1, 10, 14, 11, 9, 4, 6, 2],[0, 7, 14, 4, 12, 5, 13, 6, 2, 11, 8, 10, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 0, 7, 4, 12, 9, 10, 6, 11, 8, 1, 2, 13, 14, 3],[1, 10, 11, 14, 3, 0, 7, 2, 9, 5, 6, 8, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 0, 7, 4, 13, 9, 10, 6, 11, 8, 1, 2, 12, 14, 3],[1, 10, 11, 14, 3, 0, 7, 2, 9, 5, 6, 8, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 6, 11, 2, 5, 14, 7, 8, 10, 4, 12, 13],[3, 2, 6, 1, 12, 7, 4, 9, 10, 0, 11, 5, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 5, 12, 13, 4, 11, 9, 10, 7, 6, 1, 2, 0, 14, 3],[12, 10, 11, 14, 4, 1, 9, 8, 0, 6, 7, 5, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1188,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1188,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 10, 4, 1, 2, 12, 13, 11, 0, 3],[13, 8, 9, 14, 7, 4, 5, 3, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 10, 4, 1, 2, 13, 12, 11, 0, 3],[13, 8, 9, 14, 7, 4, 5, 3, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 11, 5, 0, 2, 12, 13, 10, 1, 3],[8, 13, 9, 14, 4, 7, 3, 5, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 11, 5, 0, 2, 13, 12, 10, 1, 3],[8, 13, 9, 14, 4, 7, 3, 5, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1406,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨162,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_906 : List (Audit64.Path (Codec64.parse key7_906).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_906 : Quick64.row (Codec64.parse key7_906).rows (cert7_906.map Prod.fst) path7_906 = true := by decide
theorem pass7_906 : test key7_906 keys8 cert7_906 = true := by decide +kernel
theorem row7_906 : ready key7_906 keys8 := bundle _ _ cert7_906 path7_906 audit7_906 pass7_906
def key7_193 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 1, 9, 0, 9, 1, 11, 1, 4, 132, 133, 134, 0, 4, 7, 8, 0, 5, 6, 11, 1, 5, 133, 134, 139, 0, 4, 5, 9]
def cert7_193 : List (Raw64.Move × Ticket) := [
  (⟨8,4608,92,0,0⟩,⟨89,[0, 1, 10, 13, 9, 12, 5, 6, 11, 3, 4, 7, 2, 8],[0, 1, 12, 9, 10, 6, 7, 11, 13, 4, 2, 8, 5, 3]⟩),
  (⟨6,4096,28,0,1⟩,⟨706,[0, 14, 1, 7, 11, 12, 3, 4, 8, 10, 2, 9, 13, 6, 5],[0, 2, 10, 6, 7, 14, 13, 3, 8, 11, 9, 4, 5, 12, 1]⟩),
  (⟨4,64,12,0,1⟩,⟨830,[5, 14, 4, 10, 9, 8, 12, 7, 1, 6, 13, 3, 2, 0, 11],[13, 8, 12, 11, 2, 0, 9, 7, 5, 4, 3, 14, 6, 10, 1]⟩),
  (⟨3,64,4,0,1⟩,⟨1353,[6, 5, 10, 11, 14, 0, 4, 7, 13, 12, 2, 3, 8, 1, 9],[5, 13, 10, 11, 6, 1, 0, 7, 12, 14, 2, 3, 9, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨974,[7, 3, 4, 6, 2, 10, 12, 9, 11, 0, 13, 14, 8, 5, 1],[9, 14, 4, 1, 2, 13, 3, 0, 12, 7, 5, 8, 6, 10, 11]⟩),
  (⟨14,4672,4956,1,0⟩,⟨1411,[9, 0, 14, 6, 12, 13, 7, 11, 2, 8, 1, 5, 3, 4, 10],[1, 10, 8, 12, 13, 11, 3, 6, 9, 0, 14, 7, 4, 5, 2]⟩),
  (⟨14,4624,4956,1,0⟩,⟨174,[14, 0, 13, 7, 12, 11, 1, 6, 8, 10, 3, 4, 5, 2, 9],[1, 6, 13, 10, 11, 12, 7, 3, 8, 14, 9, 5, 4, 2, 0]⟩),
  (⟨14,4176,4956,1,0⟩,⟨1191,[4, 13, 14, 2, 8, 3, 6, 12, 9, 10, 1, 5, 7, 11, 0],[14, 10, 3, 5, 0, 11, 6, 12, 4, 8, 9, 13, 7, 1, 2]⟩),
  (⟨14,592,4956,1,0⟩,⟨174,[14, 0, 13, 11, 6, 7, 5, 12, 2, 10, 3, 4, 1, 8, 9],[1, 12, 8, 10, 11, 6, 4, 5, 13, 14, 9, 3, 7, 2, 0]⟩),
  (⟨14,4616,4956,1,0⟩,⟨174,[14, 0, 13, 7, 12, 11, 1, 6, 8, 10, 4, 3, 5, 2, 9],[1, 6, 13, 11, 10, 12, 7, 3, 8, 14, 9, 5, 4, 2, 0]⟩),
  (⟨14,4168,4956,1,0⟩,⟨1191,[3, 13, 14, 2, 8, 4, 6, 12, 9, 10, 1, 5, 7, 11, 0],[14, 10, 3, 0, 5, 11, 6, 12, 4, 8, 9, 13, 7, 1, 2]⟩),
  (⟨14,584,4956,1,0⟩,⟨174,[14, 0, 13, 11, 6, 7, 5, 12, 2, 10, 4, 3, 1, 8, 9],[1, 12, 8, 11, 10, 6, 4, 5, 13, 14, 9, 3, 7, 2, 0]⟩),
  (⟨8,512,92,0,1⟩,⟨122,[1, 10, 11, 14, 3, 4, 13, 2, 12, 8, 0, 7, 5, 6, 9],[10, 0, 7, 4, 5, 12, 13, 11, 9, 14, 1, 2, 8, 6, 3]⟩),
  (⟨8,4096,92,0,1⟩,⟨1147,[2, 8, 13, 9, 7, 6, 1, 0, 10, 3, 4, 12, 11, 14, 5],[7, 6, 0, 9, 10, 14, 5, 4, 1, 3, 8, 12, 11, 2, 13]⟩)]
def path7_193 : List (Audit64.Path (Codec64.parse key7_193).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_193 : Quick64.row (Codec64.parse key7_193).rows (cert7_193.map Prod.fst) path7_193 = true := by decide
theorem pass7_193 : test key7_193 keys8 cert7_193 = true := by decide +kernel
theorem row7_193 : ready key7_193 keys8 := bundle _ _ cert7_193 path7_193 audit7_193 pass7_193
def key7_97 : Key := [0, 0, 0, 5, 0, 5, 6, 1, 4, 1, 4, 134, 1, 1, 1, 7, 0, 4, 0, 5, 11, 13, 0, 6, 10, 13]
def cert7_97 : List (Raw64.Move × Ticket) := [
  (⟨6,128,48,0,1⟩,⟨1026,[6, 7, 0, 10, 4, 5, 2, 8, 3, 12, 9, 11, 1],[2, 12, 6, 8, 4, 5, 0, 1, 7, 10, 3, 11, 9]⟩),
  (⟨7,0,496,0,2⟩,⟨285,[3, 10, 12, 13, 0, 2, 7, 4, 5, 6, 8, 11, 1, 9],[4, 12, 5, 0, 7, 8, 9, 6, 10, 13, 1, 11, 2, 3]⟩),
  (⟨6,0,496,0,2⟩,⟨285,[3, 11, 12, 13, 0, 1, 6, 4, 5, 7, 8, 10, 2, 9],[4, 5, 12, 0, 7, 8, 6, 9, 10, 13, 11, 1, 2, 3]⟩),
  (⟨5,0,496,0,2⟩,⟨1297,[8, 9, 12, 13, 0, 6, 7, 3, 5, 10, 11, 4, 1, 2],[4, 12, 13, 7, 11, 8, 5, 6, 0, 1, 9, 10, 2, 3]⟩),
  (⟨4,0,496,0,2⟩,⟨1297,[8, 9, 12, 13, 0, 6, 7, 3, 4, 10, 11, 5, 1, 2],[4, 12, 13, 7, 8, 11, 5, 6, 0, 1, 9, 10, 2, 3]⟩),
  (⟨12,160,496,1,1⟩,⟨325,[12, 1, 8, 6, 13, 2, 0, 10, 9, 7, 11, 3, 4, 5],[6, 1, 5, 11, 12, 13, 3, 9, 2, 8, 7, 10, 0, 4]⟩),
  (⟨12,96,496,1,1⟩,⟨325,[12, 2, 8, 7, 13, 1, 0, 11, 9, 6, 10, 3, 4, 5],[6, 5, 1, 11, 12, 13, 9, 3, 2, 8, 10, 7, 0, 4]⟩),
  (⟨12,144,496,1,1⟩,⟨325,[12, 1, 8, 6, 13, 2, 0, 10, 9, 7, 11, 3, 5, 4],[6, 1, 5, 11, 13, 12, 3, 9, 2, 8, 7, 10, 0, 4]⟩),
  (⟨12,80,496,1,1⟩,⟨325,[12, 2, 8, 7, 13, 1, 0, 11, 9, 6, 10, 3, 5, 4],[6, 5, 1, 11, 13, 12, 9, 3, 2, 8, 10, 7, 0, 4]⟩),
  (⟨8,0,496,0,2⟩,⟨854,[9, 12, 13, 0, 10, 11, 1, 2, 4, 5, 3, 8, 6, 7],[3, 6, 7, 10, 8, 9, 12, 13, 11, 0, 4, 5, 1, 2]⟩),
  (⟨12,256,496,1,2⟩,⟨1501,[13, 14, 9, 10, 11, 8, 3, 4, 5, 0, 12, 6, 7, 1, 2],[9, 13, 14, 6, 7, 8, 11, 12, 5, 2, 3, 4, 10, 0, 1]⟩),
  (⟨12,128,496,1,2⟩,⟨1881,[6, 4, 5, 8, 7, 0, 2, 10, 1, 9, 12, 13, 14, 3, 11],[5, 8, 6, 13, 1, 2, 0, 4, 3, 9, 7, 14, 10, 11, 12]⟩),
  (⟨12,64,496,1,2⟩,⟨1881,[7, 4, 5, 8, 6, 0, 1, 11, 2, 9, 12, 13, 14, 3, 10],[5, 6, 8, 13, 1, 2, 4, 0, 3, 9, 14, 7, 10, 11, 12]⟩),
  (⟨12,32,496,1,2⟩,⟨132,[0, 3, 9, 6, 7, 8, 10, 11, 12, 4, 1, 2, 13, 14, 5],[0, 10, 11, 1, 9, 14, 3, 4, 5, 2, 6, 7, 8, 12, 13]⟩),
  (⟨12,16,496,1,2⟩,⟨132,[0, 3, 9, 6, 7, 8, 10, 11, 12, 5, 1, 2, 13, 14, 4],[0, 10, 11, 1, 14, 9, 3, 4, 5, 2, 6, 7, 8, 12, 13]⟩)]
def path7_97 : List (Audit64.Path (Codec64.parse key7_97).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_97 : Quick64.row (Codec64.parse key7_97).rows (cert7_97.map Prod.fst) path7_97 = true := by decide
theorem pass7_97 : test key7_97 keys8 cert7_97 = true := by decide +kernel
theorem row7_97 : ready key7_97 keys8 := bundle _ _ cert7_97 path7_97 audit7_97 pass7_97
def key7_262 : Key := [0, 0, 4, 0, 0, 6, 1, 6, 7, 1, 1, 135, 1, 135, 136, 0, 5, 7, 0, 4, 5, 6, 0, 9, 10, 11, 1, 12, 135, 136, 137, 1, 4]
def cert7_262 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,0⟩,⟨1784,[11, 6, 7, 8, 12, 9, 5, 0, 3, 10, 1, 2, 4],[7, 10, 11, 8, 12, 6, 1, 2, 3, 5, 9, 0, 4]⟩),
  (⟨4,64,0,0,0⟩,⟨1784,[11, 5, 7, 8, 12, 9, 6, 0, 3, 10, 1, 2, 4],[7, 10, 11, 8, 12, 1, 6, 2, 3, 5, 9, 0, 4]⟩),
  (⟨4,128,0,0,0⟩,⟨1784,[11, 5, 6, 8, 12, 9, 7, 0, 3, 10, 1, 2, 4],[7, 10, 11, 8, 12, 1, 2, 6, 3, 5, 9, 0, 4]⟩),
  (⟨4,0,0,0,1⟩,⟨1006,[8, 5, 6, 7, 11, 12, 13, 1, 3, 10, 0, 4, 2, 9],[10, 7, 12, 8, 11, 1, 2, 3, 0, 13, 9, 4, 5, 6]⟩)]
def path7_262 : List (Audit64.Path (Codec64.parse key7_262).rows) := [⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_262 : Quick64.row (Codec64.parse key7_262).rows (cert7_262.map Prod.fst) path7_262 = true := by decide
theorem pass7_262 : test key7_262 keys8 cert7_262 = true := by decide +kernel
theorem row7_262 : ready key7_262 keys8 := bundle _ _ cert7_262 path7_262 audit7_262 pass7_262
def key7_746 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 1, 0, 5, 8, 1, 0, 4, 0, 5, 10, 0, 9, 12, 13, 0, 5, 9, 11, 0, 6, 7, 12]
def cert7_746 : List (Raw64.Move × Ticket) := [
  (⟨5,128,0,0,0⟩,⟨1373,[4, 6, 12, 0, 1, 10, 9, 7, 2, 3, 11, 5, 8],[3, 4, 8, 9, 0, 11, 1, 7, 12, 6, 5, 10, 2]⟩),
  (⟨5,16,0,0,0⟩,⟨414,[10, 8, 6, 11, 2, 3, 1, 12, 5, 4, 9, 7, 0],[12, 6, 4, 5, 9, 8, 2, 11, 1, 10, 0, 3, 7]⟩),
  (⟨5,0,0,0,1⟩,⟨1268,[7, 1, 13, 8, 4, 5, 10, 12, 11, 0, 2, 3, 9, 6],[9, 1, 10, 11, 4, 5, 13, 0, 3, 12, 6, 8, 7, 2]⟩)]
def path7_746 : List (Audit64.Path (Codec64.parse key7_746).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_746 : Quick64.row (Codec64.parse key7_746).rows (cert7_746.map Prod.fst) path7_746 = true := by decide
theorem pass7_746 : test key7_746 keys8 cert7_746 = true := by decide +kernel
theorem row7_746 : ready key7_746 keys8 := bundle _ _ cert7_746 path7_746 audit7_746 pass7_746
def key7_628 : Key := [1, 0, 0, 1, 5, 130, 0, 4, 5, 0, 8, 0, 5, 6, 1, 6, 133, 0, 4, 6, 0, 9, 10, 1, 13, 133, 1, 12, 1, 9, 133, 137]
def cert7_628 : List (Raw64.Move × Ticket) := [
  (⟨0,1024,0,0,0⟩,⟨1423,[10, 9, 6, 2, 4, 7, 3, 0, 8, 1, 5, 12, 11],[7, 9, 3, 6, 4, 10, 2, 5, 8, 1, 0, 12, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨1372,[3, 1, 0, 13, 2, 7, 12, 9, 5, 6, 11, 8, 10, 4],[2, 1, 4, 0, 13, 8, 9, 5, 11, 7, 12, 10, 6, 3]⟩)]
def path7_628 : List (Audit64.Path (Codec64.parse key7_628).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_628 : Quick64.row (Codec64.parse key7_628).rows (cert7_628.map Prod.fst) path7_628 = true := by decide
theorem pass7_628 : test key7_628 keys8 cert7_628 = true := by decide +kernel
theorem row7_628 : ready key7_628 keys8 := bundle _ _ cert7_628 path7_628 audit7_628 pass7_628
def key7_312 : Key := [0, 0, 4, 0, 5, 0, 1, 6, 0, 1, 4, 0, 4, 5, 9, 1, 9, 136, 1, 7, 1, 7, 0, 6, 7, 12, 1, 9, 136, 138]
def cert7_312 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨226,[1, 3, 11, 13, 4, 6, 12, 0, 5, 2, 9, 10, 7, 8],[7, 0, 9, 1, 4, 8, 5, 12, 13, 10, 11, 2, 6, 3]⟩)]
def path7_312 : List (Audit64.Path (Codec64.parse key7_312).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_312 : Quick64.row (Codec64.parse key7_312).rows (cert7_312.map Prod.fst) path7_312 = true := by decide
theorem pass7_312 : test key7_312 keys8 cert7_312 = true := by decide +kernel
theorem row7_312 : ready key7_312 keys8 := bundle _ _ cert7_312 path7_312 audit7_312 pass7_312
def key7_50 : Key := [0, 0, 0, 4, 1, 0, 0, 4, 6, 7, 1, 8, 0, 5, 6, 8, 1, 5, 133, 136, 0, 4, 5, 10, 1, 8]
def cert7_50 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1250,[8, 0, 2, 3, 7, 9, 1, 10, 11, 5, 4, 6],[1, 6, 2, 3, 10, 9, 11, 4, 0, 5, 7, 8]⟩)]
def path7_50 : List (Audit64.Path (Codec64.parse key7_50).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_50 : Quick64.row (Codec64.parse key7_50).rows (cert7_50.map Prod.fst) path7_50 = true := by decide
theorem pass7_50 : test key7_50 keys8 cert7_50 = true := by decide +kernel
theorem row7_50 : ready key7_50 keys8 := bundle _ _ cert7_50 path7_50 audit7_50 pass7_50
def key7_443 : Key := [0, 1, 0, 4, 0, 4, 0, 6, 0, 5, 8, 1, 7, 1, 136, 1, 136, 137, 0, 7, 8, 9, 0, 11, 12, 1, 6, 14, 136, 137, 138, 1, 4]
def cert7_443 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1347,[6, 11, 7, 8, 1, 5, 12, 10, 2, 9, 3, 4, 0, 13],[12, 4, 8, 10, 11, 5, 0, 2, 3, 9, 7, 1, 6, 13]⟩)]
def path7_443 : List (Audit64.Path (Codec64.parse key7_443).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_443 : Quick64.row (Codec64.parse key7_443).rows (cert7_443.map Prod.fst) path7_443 = true := by decide
theorem pass7_443 : test key7_443 keys8 cert7_443 = true := by decide +kernel
theorem row7_443 : ready key7_443 keys8 := bundle _ _ cert7_443 path7_443 audit7_443 pass7_443
def key7_27 : Key := [0, 0, 0, 1, 4, 0, 5, 0, 6, 1, 8, 1, 8, 136, 1, 9, 136, 137, 1, 9, 136, 137, 138, 0, 4, 1, 5, 14, 136, 137, 138, 139, 1, 6, 14, 136, 137, 138, 139, 141, 0, 4, 5, 6]
def cert7_27 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1738,[8, 9, 3, 1, 14, 2, 0, 12, 10, 13, 11, 5, 4, 6, 7],[6, 3, 5, 2, 12, 11, 13, 14, 0, 1, 8, 10, 7, 9, 4]⟩)]
def path7_27 : List (Audit64.Path (Codec64.parse key7_27).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_27 : Quick64.row (Codec64.parse key7_27).rows (cert7_27.map Prod.fst) path7_27 = true := by decide
theorem pass7_27 : test key7_27 keys8 cert7_27 = true := by decide +kernel
theorem row7_27 : ready key7_27 keys8 := bundle _ _ cert7_27 path7_27 audit7_27 pass7_27
def key7_319 : Key := [0, 0, 4, 0, 5, 1, 1, 133, 1, 133, 134, 1, 133, 134, 0, 4, 7, 8, 0, 5, 9, 10, 1, 4, 133, 134, 135, 136, 0, 6, 9, 0, 6, 10, 14]
def cert7_319 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨414,[1, 0, 11, 5, 3, 4, 10, 7, 8, 6, 2, 12, 9],[1, 0, 10, 4, 5, 3, 9, 7, 8, 12, 6, 2, 11]⟩)]
def path7_319 : List (Audit64.Path (Codec64.parse key7_319).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_319 : Quick64.row (Codec64.parse key7_319).rows (cert7_319.map Prod.fst) path7_319 = true := by decide
theorem pass7_319 : test key7_319 keys8 cert7_319 = true := by decide +kernel
theorem row7_319 : ready key7_319 keys8 := bundle _ _ cert7_319 path7_319 audit7_319 pass7_319
def key7_834 : Key := [1, 1, 1, 130, 131, 0, 0, 6, 7, 1, 130, 131, 132, 1, 130, 131, 132, 135, 1, 8, 0, 7, 10, 0, 7, 9, 0, 4, 13, 0, 5, 12, 0, 6, 14, 15]
def cert7_834 : List (Raw64.Move × Ticket) := [
  (⟨2,128,0,0,0⟩,⟨1642,[5, 6, 10, 11, 7, 8, 9, 2, 4, 3, 0, 1, 12],[10, 11, 7, 9, 8, 0, 1, 4, 5, 6, 2, 3, 12]⟩),
  (⟨2,0,0,0,1⟩,⟨790,[12, 13, 10, 11, 7, 5, 6, 2, 4, 0, 1, 3, 8, 9],[9, 10, 7, 11, 8, 5, 6, 4, 12, 13, 2, 3, 0, 1]⟩)]
def path7_834 : List (Audit64.Path (Codec64.parse key7_834).rows) := []
theorem audit7_834 : Quick64.row (Codec64.parse key7_834).rows (cert7_834.map Prod.fst) path7_834 = true := by decide
theorem pass7_834 : test key7_834 keys8 cert7_834 = true := by decide +kernel
theorem row7_834 : ready key7_834 keys8 := bundle _ _ cert7_834 path7_834 audit7_834 pass7_834
def key7_733 : Key := [1, 0, 1, 5, 130, 1, 5, 130, 132, 0, 0, 5, 1, 8, 130, 132, 133, 1, 130, 132, 133, 136, 0, 9, 11, 0, 8, 11, 0, 8, 9, 13, 0, 4, 10, 12]
def cert7_733 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨985,[9, 2, 3, 7, 1, 6, 4, 10, 5, 11, 8, 0, 12],[11, 4, 1, 2, 6, 8, 5, 3, 10, 0, 7, 9, 12]⟩)]
def path7_733 : List (Audit64.Path (Codec64.parse key7_733).rows) := []
theorem audit7_733 : Quick64.row (Codec64.parse key7_733).rows (cert7_733.map Prod.fst) path7_733 = true := by decide
theorem pass7_733 : test key7_733 keys8 cert7_733 = true := by decide +kernel
theorem row7_733 : ready key7_733 keys8 := bundle _ _ cert7_733 path7_733 audit7_733 pass7_733
end Joined64
