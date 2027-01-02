import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_911 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 5, 0, 4, 10, 0, 6, 7, 0, 12, 0, 9, 11, 13, 0, 8, 10, 13, 1, 6, 1, 6]
def cert7_911 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[0, 13, 8, 12, 3, 5, 6, 1, 10, 14, 11, 9, 4, 7, 2],[0, 7, 14, 4, 12, 5, 6, 13, 2, 11, 8, 10, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[0, 12, 8, 13, 3, 5, 6, 1, 10, 14, 11, 9, 4, 7, 2],[0, 7, 14, 4, 12, 5, 6, 13, 2, 11, 8, 10, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 0, 6, 4, 12, 9, 10, 7, 11, 8, 1, 2, 13, 14, 3],[1, 10, 11, 14, 3, 0, 2, 7, 9, 5, 6, 8, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 0, 6, 4, 13, 9, 10, 7, 11, 8, 1, 2, 12, 14, 3],[1, 10, 11, 14, 3, 0, 2, 7, 9, 5, 6, 8, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 7, 11, 2, 5, 14, 6, 8, 10, 4, 12, 13],[3, 2, 6, 1, 12, 7, 9, 4, 10, 0, 11, 5, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 5, 12, 13, 4, 11, 9, 10, 6, 7, 1, 2, 0, 14, 3],[12, 10, 11, 14, 4, 1, 8, 9, 0, 6, 7, 5, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1191,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1191,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 10, 4, 1, 2, 12, 13, 11, 0, 3],[13, 8, 9, 14, 7, 4, 3, 5, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 10, 4, 1, 2, 13, 12, 11, 0, 3],[13, 8, 9, 14, 7, 4, 3, 5, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 11, 5, 0, 2, 12, 13, 10, 1, 3],[8, 13, 9, 14, 4, 7, 5, 3, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 11, 5, 0, 2, 13, 12, 10, 1, 3],[8, 13, 9, 14, 4, 7, 5, 3, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1411,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨167,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_911 : List (Audit64.Path (Codec64.parse key7_911).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_911 : Quick64.row (Codec64.parse key7_911).rows (cert7_911.map Prod.fst) path7_911 = true := by decide
theorem pass7_911 : test key7_911 keys8 cert7_911 = true := by decide +kernel
theorem row7_911 : ready key7_911 keys8 := bundle _ _ cert7_911 path7_911 audit7_911 pass7_911
def key7_893 : Key := [1, 1, 130, 0, 0, 5, 1, 6, 0, 6, 0, 7, 1, 130, 131, 1, 10, 130, 131, 137, 1, 10, 130, 131, 137, 138, 0, 7, 9, 0, 11, 14, 1, 9, 0, 4, 6, 15]
def cert7_893 : List (Raw64.Move × Ticket) := [
  (⟨7,4096,19,0,1⟩,⟨680,[6, 3, 8, 9, 5, 2, 0, 13, 4, 10, 12, 11, 1, 14, 7],[6, 12, 5, 1, 8, 4, 0, 14, 2, 3, 9, 11, 10, 7, 13]⟩),
  (⟨4,128,3,0,1⟩,⟨1312,[14, 3, 12, 0, 11, 7, 1, 13, 5, 10, 2, 4, 6, 8, 9],[3, 6, 10, 1, 11, 8, 12, 5, 13, 14, 9, 4, 2, 7, 0]⟩),
  (⟨1,16,1,0,1⟩,⟨1121,[12, 6, 11, 14, 5, 0, 10, 13, 8, 9, 4, 3, 1, 7, 2],[5, 12, 14, 11, 10, 4, 1, 13, 8, 9, 6, 2, 0, 7, 3]⟩),
  (⟨0,4096,0,0,1⟩,⟨974,[2, 8, 9, 12, 0, 6, 7, 1, 13, 3, 10, 14, 4, 5, 11],[4, 7, 0, 9, 12, 13, 5, 6, 1, 2, 10, 14, 3, 8, 11]⟩),
  (⟨14,4736,5011,1,0⟩,⟨1190,[9, 10, 14, 0, 4, 8, 7, 12, 1, 6, 5, 11, 2, 13, 3],[3, 8, 12, 14, 4, 10, 9, 6, 5, 0, 1, 11, 7, 13, 2]⟩),
  (⟨14,4480,5011,1,0⟩,⟨1190,[8, 10, 14, 0, 4, 9, 7, 12, 1, 6, 5, 11, 2, 13, 3],[3, 8, 12, 14, 4, 10, 9, 6, 0, 5, 1, 11, 7, 13, 2]⟩),
  (⟨14,4610,5011,1,0⟩,⟨174,[14, 3, 10, 13, 12, 2, 5, 7, 0, 6, 8, 9, 11, 4, 1],[8, 14, 5, 1, 13, 6, 9, 7, 10, 11, 2, 12, 4, 3, 0]⟩),
  (⟨14,4354,5011,1,0⟩,⟨174,[14, 3, 10, 13, 12, 2, 5, 7, 0, 6, 9, 8, 11, 4, 1],[8, 14, 5, 1, 13, 6, 9, 7, 11, 10, 2, 12, 4, 3, 0]⟩),
  (⟨14,4226,5011,1,0⟩,⟨1410,[1, 3, 14, 7, 12, 10, 2, 13, 0, 4, 5, 11, 8, 9, 6],[8, 0, 6, 1, 9, 10, 14, 3, 12, 13, 5, 11, 4, 7, 2]⟩),
  (⟨14,642,5011,1,0⟩,⟨174,[14, 3, 10, 2, 7, 13, 11, 12, 4, 6, 8, 9, 5, 0, 1],[13, 14, 3, 1, 8, 12, 9, 4, 10, 11, 2, 6, 7, 5, 0]⟩),
  (⟨14,386,5011,1,0⟩,⟨174,[14, 3, 10, 2, 7, 13, 11, 12, 4, 6, 9, 8, 5, 0, 1],[13, 14, 3, 1, 8, 12, 9, 4, 11, 10, 2, 6, 7, 5, 0]⟩),
  (⟨9,4096,403,0,1⟩,⟨1340,[4, 3, 7, 14, 6, 10, 2, 1, 5, 8, 13, 9, 0, 11, 12],[12, 7, 6, 1, 0, 8, 4, 2, 9, 11, 5, 13, 14, 10, 3]⟩),
  (⟨8,4096,147,0,1⟩,⟨779,[6, 4, 8, 13, 11, 3, 12, 14, 10, 9, 2, 0, 7, 1, 5],[11, 13, 10, 5, 1, 14, 0, 12, 2, 9, 8, 4, 6, 3, 7]⟩)]
def path7_893 : List (Audit64.Path (Codec64.parse key7_893).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_893 : Quick64.row (Codec64.parse key7_893).rows (cert7_893.map Prod.fst) path7_893 = true := by decide
theorem pass7_893 : test key7_893 keys8 cert7_893 = true := by decide +kernel
theorem row7_893 : ready key7_893 keys8 := bundle _ _ cert7_893 path7_893 audit7_893 pass7_893
def key7_286 : Key := [0, 0, 4, 0, 4, 0, 5, 0, 4, 6, 1, 1, 5, 1, 8, 1, 7, 0, 6, 9, 1, 137, 138, 0, 7, 13, 14]
def cert7_286 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,1⟩,⟨534,[0, 4, 2, 1, 12, 10, 5, 6, 11, 3, 9, 7, 8],[0, 3, 2, 9, 1, 6, 7, 11, 12, 10, 5, 8, 4]⟩),
  (⟨7,0,1504,0,2⟩,⟨1488,[12, 13, 3, 11, 7, 0, 2, 8, 10, 1, 9, 4, 5, 6],[5, 9, 6, 2, 11, 12, 13, 4, 7, 10, 8, 3, 0, 1]⟩),
  (⟨6,0,1504,0,2⟩,⟨868,[4, 12, 13, 6, 1, 5, 9, 11, 8, 10, 7, 2, 3, 0],[13, 4, 11, 12, 0, 5, 3, 10, 8, 6, 9, 7, 1, 2]⟩),
  (⟨5,0,1504,0,2⟩,⟨868,[4, 12, 13, 5, 9, 6, 1, 3, 10, 8, 7, 0, 11, 2],[11, 6, 13, 7, 0, 3, 5, 10, 9, 4, 8, 12, 1, 2]⟩),
  (⟨12,1280,1504,1,1⟩,⟨656,[3, 11, 5, 6, 8, 10, 13, 7, 4, 1, 9, 0, 2, 12],[11, 9, 12, 0, 8, 2, 3, 7, 4, 10, 5, 1, 13, 6]⟩),
  (⟨12,320,1504,1,1⟩,⟨1332,[10, 3, 6, 0, 7, 12, 13, 9, 1, 2, 4, 8, 5, 11],[3, 8, 9, 1, 10, 12, 2, 4, 11, 7, 0, 13, 5, 6]⟩),
  (⟨12,192,1504,1,1⟩,⟨866,[0, 13, 6, 1, 7, 8, 5, 4, 12, 10, 11, 3, 9, 2],[0, 3, 13, 11, 7, 6, 2, 4, 5, 12, 9, 10, 8, 1]⟩),
  (⟨12,1056,1504,1,1⟩,⟨1332,[8, 11, 5, 2, 7, 12, 13, 1, 9, 0, 4, 10, 6, 3],[9, 7, 3, 13, 10, 2, 12, 4, 0, 8, 11, 1, 5, 6]⟩),
  (⟨12,160,1504,1,1⟩,⟨866,[2, 13, 5, 9, 7, 10, 6, 4, 12, 8, 3, 11, 1, 0],[13, 12, 0, 10, 7, 2, 6, 4, 9, 3, 5, 11, 8, 1]⟩),
  (⟨10,0,1504,0,2⟩,⟨1338,[6, 3, 5, 9, 10, 0, 7, 12, 13, 4, 1, 2, 11, 8],[5, 10, 11, 1, 9, 2, 0, 6, 13, 3, 4, 12, 7, 8]⟩),
  (⟨8,0,1504,0,2⟩,⟨1338,[5, 11, 6, 1, 8, 2, 7, 12, 13, 4, 9, 0, 3, 10],[11, 3, 5, 12, 9, 0, 2, 6, 4, 10, 13, 1, 7, 8]⟩),
  (⟨12,1024,1504,1,2⟩,⟨811,[11, 8, 9, 6, 13, 14, 12, 1, 4, 10, 7, 0, 2, 5, 3],[11, 7, 12, 14, 8, 13, 3, 10, 1, 2, 9, 0, 6, 4, 5]⟩),
  (⟨12,256,1504,1,2⟩,⟨811,[3, 10, 1, 5, 13, 14, 12, 9, 4, 8, 7, 2, 0, 6, 11],[12, 2, 11, 0, 8, 3, 13, 10, 9, 7, 1, 14, 6, 4, 5]⟩),
  (⟨12,128,1504,1,2⟩,⟨29,[4, 12, 3, 11, 0, 2, 1, 9, 7, 13, 14, 8, 10, 5, 6],[4, 6, 5, 2, 0, 13, 14, 8, 11, 7, 12, 3, 1, 9, 10]⟩),
  (⟨12,64,1504,1,2⟩,⟨1252,[8, 0, 1, 5, 9, 13, 14, 11, 10, 2, 7, 12, 3, 4, 6],[1, 2, 9, 12, 13, 3, 14, 10, 0, 4, 8, 7, 11, 5, 6]⟩),
  (⟨12,32,1504,1,2⟩,⟨1252,[10, 2, 9, 6, 1, 13, 14, 3, 8, 0, 7, 12, 11, 4, 5],[9, 4, 1, 7, 13, 14, 3, 10, 8, 2, 0, 12, 11, 5, 6]⟩)]
def path7_286 : List (Audit64.Path (Codec64.parse key7_286).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_286 : Quick64.row (Codec64.parse key7_286).rows (cert7_286.map Prod.fst) path7_286 = true := by decide
theorem pass7_286 : test key7_286 keys8 cert7_286 = true := by decide +kernel
theorem row7_286 : ready key7_286 keys8 := bundle _ _ cert7_286 path7_286 audit7_286 pass7_286
def key7_41 : Key := [0, 0, 0, 4, 0, 5, 1, 1, 4, 1, 7, 134, 0, 4, 9, 0, 6, 8, 1, 5, 134, 136, 1, 5, 134, 136, 139, 0, 7, 11, 12, 1, 6]
def cert7_41 : List (Raw64.Move × Ticket) := [
  (⟨5,16,0,0,0⟩,⟨414,[11, 3, 5, 2, 9, 10, 0, 1, 8, 4, 7, 12, 6],[6, 7, 3, 1, 9, 2, 12, 10, 8, 4, 5, 0, 11]⟩),
  (⟨5,0,0,0,1⟩,⟨8,[2, 7, 3, 0, 13, 9, 10, 4, 6, 11, 1, 8, 5, 12],[3, 10, 0, 2, 7, 12, 8, 1, 11, 5, 6, 9, 13, 4]⟩)]
def path7_41 : List (Audit64.Path (Codec64.parse key7_41).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_41 : Quick64.row (Codec64.parse key7_41).rows (cert7_41.map Prod.fst) path7_41 = true := by decide
theorem pass7_41 : test key7_41 keys8 cert7_41 = true := by decide +kernel
theorem row7_41 : ready key7_41 keys8 := bundle _ _ cert7_41 path7_41 audit7_41 pass7_41
def key7_564 : Key := [0, 1, 4, 0, 0, 6, 0, 0, 6, 8, 1, 7, 1, 7, 136, 1, 8, 1, 8, 0, 4, 12, 0, 4, 9, 14, 1, 6, 136, 137]
def cert7_564 : List (Raw64.Move × Ticket) := [
  (⟨8,512,0,0,0⟩,⟨570,[10, 8, 4, 12, 5, 3, 9, 0, 2, 11, 6, 7, 1],[7, 12, 8, 5, 2, 4, 10, 11, 1, 6, 0, 9, 3]⟩),
  (⟨8,4096,0,0,0⟩,⟨1726,[6, 7, 3, 0, 2, 1, 9, 5, 8, 10, 12, 4, 11],[3, 5, 4, 2, 11, 7, 0, 1, 8, 6, 9, 12, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨1231,[13, 3, 2, 5, 0, 4, 9, 10, 12, 8, 6, 7, 11, 1],[4, 13, 2, 1, 5, 3, 10, 11, 9, 6, 7, 12, 8, 0]⟩)]
def path7_564 : List (Audit64.Path (Codec64.parse key7_564).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_564 : Quick64.row (Codec64.parse key7_564).rows (cert7_564.map Prod.fst) path7_564 = true := by decide
theorem pass7_564 : test key7_564 keys8 cert7_564 = true := by decide +kernel
theorem row7_564 : ready key7_564 keys8 := bundle _ _ cert7_564 path7_564 audit7_564 pass7_564
def key7_245 : Key := [0, 0, 4, 0, 0, 5, 0, 4, 6, 1, 4, 0, 5, 7, 1, 8, 1, 7, 137, 1, 10, 135, 137, 138, 1, 6, 137, 138, 139, 1, 0, 6, 9, 15]
def cert7_245 : List (Raw64.Move × Ticket) := [
  (⟨5,2048,0,0,0⟩,⟨1226,[7, 3, 6, 1, 12, 10, 4, 8, 9, 5, 0, 11, 2],[10, 3, 12, 1, 6, 9, 2, 0, 7, 8, 5, 11, 4]⟩),
  (⟨5,0,0,0,1⟩,⟨91,[1, 4, 3, 6, 0, 2, 13, 11, 8, 9, 12, 7, 10, 5],[4, 0, 5, 2, 1, 13, 3, 11, 8, 9, 12, 7, 10, 6]⟩)]
def path7_245 : List (Audit64.Path (Codec64.parse key7_245).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_245 : Quick64.row (Codec64.parse key7_245).rows (cert7_245.map Prod.fst) path7_245 = true := by decide
theorem pass7_245 : test key7_245 keys8 cert7_245 = true := by decide +kernel
theorem row7_245 : ready key7_245 keys8 := bundle _ _ cert7_245 path7_245 audit7_245 pass7_245
def key7_166 : Key := [0, 0, 1, 1, 5, 132, 1, 5, 132, 0, 4, 7, 0, 4, 8, 9, 0, 0, 5, 11, 0, 4, 6, 12, 1, 11, 132, 1, 11, 132, 140]
def cert7_166 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1725,[10, 11, 7, 9, 5, 0, 3, 4, 1, 12, 6, 8, 2],[5, 8, 12, 6, 7, 4, 10, 2, 11, 3, 0, 1, 9]⟩)]
def path7_166 : List (Audit64.Path (Codec64.parse key7_166).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_166 : Quick64.row (Codec64.parse key7_166).rows (cert7_166.map Prod.fst) path7_166 = true := by decide
theorem pass7_166 : test key7_166 keys8 cert7_166 = true := by decide +kernel
theorem row7_166 : ready key7_166 keys8 := bundle _ _ cert7_166 path7_166 audit7_166 pass7_166
def key7_755 : Key := [1, 0, 4, 0, 5, 0, 4, 0, 7, 0, 0, 7, 8, 9, 1, 9, 1, 9, 137, 1, 6, 0, 5, 6, 8]
def cert7_755 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨214,[5, 0, 1, 10, 4, 3, 6, 2, 7, 8, 11, 9],[1, 2, 7, 5, 4, 0, 6, 8, 9, 11, 3, 10]⟩)]
def path7_755 : List (Audit64.Path (Codec64.parse key7_755).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_755 : Quick64.row (Codec64.parse key7_755).rows (cert7_755.map Prod.fst) path7_755 = true := by decide
theorem pass7_755 : test key7_755 keys8 cert7_755 = true := by decide +kernel
theorem row7_755 : ready key7_755 keys8 := bundle _ _ cert7_755 path7_755 audit7_755 pass7_755
def key7_464 : Key := [0, 1, 0, 5, 0, 4, 0, 4, 6, 1, 1, 6, 135, 0, 4, 9, 0, 8, 1, 7, 136, 1, 7, 136, 139, 0, 10, 11, 12, 1, 12]
def cert7_464 : List (Raw64.Move × Ticket) := [
  (⟨6,2,0,0,0⟩,⟨753,[11, 5, 0, 1, 2, 9, 10, 4, 8, 7, 12, 6, 3],[2, 3, 4, 12, 7, 1, 11, 9, 8, 5, 6, 0, 10]⟩),
  (⟨6,0,0,0,1⟩,⟨704,[7, 12, 6, 3, 11, 0, 8, 13, 4, 9, 10, 2, 5, 1],[5, 13, 11, 3, 8, 12, 2, 0, 6, 9, 10, 4, 1, 7]⟩)]
def path7_464 : List (Audit64.Path (Codec64.parse key7_464).rows) := [⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_464 : Quick64.row (Codec64.parse key7_464).rows (cert7_464.map Prod.fst) path7_464 = true := by decide
theorem pass7_464 : test key7_464 keys8 cert7_464 = true := by decide +kernel
theorem row7_464 : ready key7_464 keys8 := bundle _ _ cert7_464 path7_464 audit7_464 pass7_464
def key7_43 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 4, 1, 5, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 6, 134, 135, 138, 1, 7, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_43 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨505,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_43 : List (Audit64.Path (Codec64.parse key7_43).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_43 : Quick64.row (Codec64.parse key7_43).rows (cert7_43.map Prod.fst) path7_43 = true := by decide
theorem pass7_43 : test key7_43 keys8 cert7_43 = true := by decide +kernel
theorem row7_43 : ready key7_43 keys8 := bundle _ _ cert7_43 path7_43 audit7_43 pass7_43
def key7_380 : Key := [0, 0, 4, 1, 4, 0, 5, 1, 1, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 7, 0, 10, 11, 1, 12, 134, 135, 136, 137, 0, 4, 12, 14, 0, 5, 8, 13]
def cert7_380 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1176,[2, 3, 0, 1, 4, 10, 11, 9, 12, 13, 5, 6, 7, 8],[2, 3, 0, 1, 4, 10, 11, 12, 13, 7, 5, 6, 8, 9]⟩)]
def path7_380 : List (Audit64.Path (Codec64.parse key7_380).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_380 : Quick64.row (Codec64.parse key7_380).rows (cert7_380.map Prod.fst) path7_380 = true := by decide
theorem pass7_380 : test key7_380 keys8 cert7_380 = true := by decide +kernel
theorem row7_380 : ready key7_380 keys8 := bundle _ _ cert7_380 path7_380 audit7_380 pass7_380
def key7_839 : Key := [1, 1, 1, 131, 0, 0, 0, 8, 0, 7, 9, 0, 7, 8, 0, 5, 6, 11, 1, 9, 131, 132, 1, 10, 131, 132, 139, 0, 4, 1, 7, 15, 131, 132, 139, 140, 1, 8, 15, 131, 132, 139, 140, 142]
def cert7_839 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 4, 13, 7, 12, 10, 8, 3, 6, 9, 1, 2, 11, 5],[1, 11, 12, 8, 2, 14, 9, 4, 7, 10, 6, 13, 5, 3, 0]⟩)]
def path7_839 : List (Audit64.Path (Codec64.parse key7_839).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_839 : Quick64.row (Codec64.parse key7_839).rows (cert7_839.map Prod.fst) path7_839 = true := by decide
theorem pass7_839 : test key7_839 keys8 cert7_839 = true := by decide +kernel
theorem row7_839 : ready key7_839 keys8 := bundle _ _ cert7_839 path7_839 audit7_839 pass7_839
def key7_816 : Key := [1, 1, 0, 4, 5, 0, 1, 130, 131, 0, 7, 0, 7, 8, 0, 8, 9, 1, 130, 131, 134, 0, 7, 10, 12, 0, 6, 9, 11]
def cert7_816 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1218,[8, 6, 3, 9, 7, 4, 0, 1, 11, 2, 10, 5],[6, 7, 9, 2, 5, 11, 1, 4, 0, 3, 10, 8]⟩)]
def path7_816 : List (Audit64.Path (Codec64.parse key7_816).rows) := []
theorem audit7_816 : Quick64.row (Codec64.parse key7_816).rows (cert7_816.map Prod.fst) path7_816 = true := by decide
theorem pass7_816 : test key7_816 keys8 cert7_816 = true := by decide +kernel
theorem row7_816 : ready key7_816 keys8 := bundle _ _ cert7_816 path7_816 audit7_816 pass7_816
end Joined64
