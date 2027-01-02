import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_905 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 4, 0, 5, 10, 0, 6, 7, 0, 12, 0, 8, 11, 13, 0, 9, 10, 13, 1, 6, 1, 6]
def cert7_905 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[0, 13, 8, 12, 3, 5, 7, 1, 11, 14, 10, 9, 4, 6, 2],[0, 7, 14, 4, 12, 5, 13, 6, 2, 11, 10, 8, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[0, 12, 8, 13, 3, 5, 7, 1, 11, 14, 10, 9, 4, 6, 2],[0, 7, 14, 4, 12, 5, 13, 6, 2, 11, 10, 8, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 0, 7, 4, 12, 9, 11, 6, 10, 8, 1, 2, 13, 14, 3],[1, 10, 11, 14, 3, 0, 7, 2, 9, 5, 8, 6, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 0, 7, 4, 13, 9, 11, 6, 10, 8, 1, 2, 12, 14, 3],[1, 10, 11, 14, 3, 0, 7, 2, 9, 5, 8, 6, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 6, 10, 2, 5, 14, 7, 8, 11, 4, 12, 13],[3, 2, 6, 1, 12, 7, 4, 9, 10, 0, 5, 11, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 5, 12, 13, 4, 10, 9, 11, 7, 6, 1, 2, 0, 14, 3],[12, 10, 11, 14, 4, 1, 9, 8, 0, 6, 5, 7, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1185,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1185,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 11, 4, 1, 2, 12, 13, 10, 0, 3],[13, 8, 9, 14, 7, 4, 5, 3, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 11, 4, 1, 2, 13, 12, 10, 0, 3],[13, 8, 9, 14, 7, 4, 5, 3, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 10, 5, 0, 2, 12, 13, 11, 1, 3],[8, 13, 9, 14, 4, 7, 3, 5, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 10, 5, 0, 2, 13, 12, 11, 1, 3],[8, 13, 9, 14, 4, 7, 3, 5, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1405,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨164,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_905 : List (Audit64.Path (Codec64.parse key7_905).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_905 : Quick64.row (Codec64.parse key7_905).rows (cert7_905.map Prod.fst) path7_905 = true := by decide
theorem pass7_905 : test key7_905 keys8 cert7_905 = true := by decide +kernel
theorem row7_905 : ready key7_905 keys8 := bundle _ _ cert7_905 path7_905 audit7_905 pass7_905
def key7_925 : Key := [1, 1, 130, 0, 4, 5, 1, 1, 0, 1, 130, 131, 0, 0, 8, 11, 0, 7, 11, 12, 1, 9, 130, 131, 136, 1, 9, 130, 131, 136, 140, 0, 6, 11, 0, 9, 10, 16]
def cert7_925 : List (Raw64.Move × Ticket) := [
  (⟨1,24,1,0,0⟩,⟨40,[12, 1, 8, 9, 13, 5, 3, 4, 10, 11, 6, 7, 0, 2],[12, 1, 13, 6, 7, 5, 10, 11, 2, 3, 8, 9, 0, 4]⟩),
  (⟨0,24,0,0,0⟩,⟨1293,[6, 12, 3, 4, 13, 5, 8, 9, 2, 1, 0, 7, 10, 11],[10, 9, 8, 2, 3, 5, 0, 11, 6, 7, 12, 13, 1, 4]⟩),
  (⟨4,64,11,0,1⟩,⟨1266,[14, 7, 6, 2, 8, 10, 11, 13, 12, 0, 1, 9, 3, 4, 5],[9, 10, 3, 12, 13, 14, 2, 1, 4, 11, 5, 6, 8, 7, 0]⟩),
  (⟨3,64,3,0,1⟩,⟨822,[12, 6, 3, 7, 13, 2, 8, 9, 10, 11, 5, 0, 1, 14, 4],[11, 12, 5, 2, 14, 10, 1, 3, 6, 7, 8, 9, 0, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨326,[1, 9, 10, 11, 3, 14, 8, 5, 0, 12, 7, 13, 2, 4, 6],[8, 0, 12, 4, 13, 7, 14, 10, 6, 1, 2, 3, 9, 11, 5]⟩),
  (⟨1,16,1,0,1⟩,⟨326,[1, 8, 10, 11, 4, 14, 9, 5, 0, 12, 7, 13, 2, 3, 6],[8, 0, 12, 13, 4, 7, 14, 10, 1, 6, 2, 3, 9, 11, 5]⟩),
  (⟨0,8,0,0,1⟩,⟨1292,[4, 9, 6, 14, 8, 13, 1, 2, 12, 10, 11, 7, 0, 5, 3],[12, 6, 7, 14, 0, 13, 2, 11, 4, 1, 9, 10, 8, 5, 3]⟩),
  (⟨0,16,0,0,1⟩,⟨1292,[3, 8, 6, 14, 9, 13, 1, 2, 12, 10, 11, 7, 0, 5, 4],[12, 6, 7, 0, 14, 13, 2, 11, 1, 4, 9, 10, 8, 5, 3]⟩),
  (⟨14,2114,3163,1,0⟩,⟨638,[8, 9, 1, 6, 5, 7, 14, 10, 12, 3, 4, 2, 0, 11, 13],[12, 2, 11, 9, 10, 4, 3, 5, 0, 1, 7, 13, 8, 14, 6]⟩),
  (⟨14,1090,3163,1,0⟩,⟨638,[8, 9, 1, 6, 5, 7, 14, 11, 12, 3, 4, 2, 0, 10, 13],[12, 2, 11, 9, 10, 4, 3, 5, 0, 1, 13, 7, 8, 14, 6]⟩),
  (⟨14,2113,3163,1,0⟩,⟨638,[8, 9, 0, 6, 5, 7, 14, 10, 12, 3, 4, 2, 1, 11, 13],[2, 12, 11, 9, 10, 4, 3, 5, 0, 1, 7, 13, 8, 14, 6]⟩),
  (⟨14,1089,3163,1,0⟩,⟨638,[8, 9, 0, 6, 5, 7, 14, 11, 12, 3, 4, 2, 1, 10, 13],[2, 12, 11, 9, 10, 4, 3, 5, 0, 1, 13, 7, 8, 14, 6]⟩)]
def path7_925 : List (Audit64.Path (Codec64.parse key7_925).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_925 : Quick64.row (Codec64.parse key7_925).rows (cert7_925.map Prod.fst) path7_925 = true := by decide
theorem pass7_925 : test key7_925 keys8 cert7_925 = true := by decide +kernel
theorem row7_925 : ready key7_925 keys8 := bundle _ _ cert7_925 path7_925 audit7_925 pass7_925
def key7_483 : Key := [0, 1, 1, 0, 4, 0, 4, 7, 1, 4, 1, 135, 1, 135, 136, 0, 10, 11, 0, 5, 7, 0, 6, 8, 0, 12, 13, 14]
def cert7_483 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨262,[8, 3, 2, 11, 4, 0, 10, 1, 12, 6, 7, 9, 5],[5, 7, 2, 1, 4, 12, 9, 10, 0, 11, 6, 3, 8]⟩),
  (⟨7,0,230,0,2⟩,⟨1295,[5, 11, 12, 13, 8, 1, 2, 0, 7, 9, 10, 6, 3, 4],[7, 5, 6, 12, 13, 0, 11, 8, 4, 9, 10, 1, 2, 3]⟩),
  (⟨6,0,230,0,2⟩,⟨1295,[5, 11, 12, 13, 8, 1, 2, 0, 6, 9, 10, 7, 3, 4],[7, 5, 6, 12, 13, 0, 8, 11, 4, 9, 10, 1, 2, 3]⟩),
  (⟨5,0,230,0,2⟩,⟨853,[11, 12, 13, 8, 9, 10, 3, 4, 6, 7, 0, 5, 1, 2],[10, 12, 13, 6, 7, 11, 8, 9, 3, 4, 5, 0, 1, 2]⟩),
  (⟨2,0,230,0,2⟩,⟨285,[0, 10, 12, 13, 8, 3, 2, 6, 7, 1, 5, 9, 4, 11],[0, 9, 6, 5, 12, 10, 7, 8, 4, 11, 1, 13, 2, 3]⟩),
  (⟨1,0,230,0,2⟩,⟨285,[0, 9, 12, 13, 8, 4, 1, 6, 7, 2, 5, 10, 3, 11],[0, 6, 9, 12, 5, 10, 7, 8, 4, 1, 11, 13, 2, 3]⟩),
  (⟨12,132,230,1,1⟩,⟨325,[12, 4, 5, 1, 13, 3, 8, 10, 11, 2, 9, 0, 6, 7],[11, 3, 9, 5, 1, 2, 12, 13, 6, 10, 7, 8, 0, 4]⟩),
  (⟨12,68,230,1,1⟩,⟨325,[12, 4, 5, 1, 13, 3, 8, 10, 11, 2, 9, 0, 7, 6],[11, 3, 9, 5, 1, 2, 13, 12, 6, 10, 7, 8, 0, 4]⟩),
  (⟨12,130,230,1,1⟩,⟨325,[12, 3, 5, 2, 13, 4, 8, 9, 11, 1, 10, 0, 6, 7],[11, 9, 3, 1, 5, 2, 12, 13, 6, 7, 10, 8, 0, 4]⟩),
  (⟨12,66,230,1,1⟩,⟨325,[12, 3, 5, 2, 13, 4, 8, 9, 11, 1, 10, 0, 7, 6],[11, 9, 3, 1, 5, 2, 13, 12, 6, 7, 10, 8, 0, 4]⟩),
  (⟨12,128,230,1,2⟩,⟨130,[8, 0, 11, 1, 2, 5, 9, 10, 12, 6, 3, 4, 13, 14, 7],[1, 3, 4, 10, 11, 5, 9, 14, 0, 6, 7, 2, 8, 12, 13]⟩),
  (⟨12,64,230,1,2⟩,⟨130,[8, 0, 11, 1, 2, 5, 9, 10, 12, 7, 3, 4, 13, 14, 6],[1, 3, 4, 10, 11, 5, 14, 9, 0, 6, 7, 2, 8, 12, 13]⟩),
  (⟨12,32,230,1,2⟩,⟨1499,[13, 14, 11, 9, 10, 5, 0, 6, 7, 8, 12, 1, 2, 3, 4],[6, 11, 12, 13, 14, 5, 7, 8, 9, 3, 4, 2, 10, 0, 1]⟩),
  (⟨12,4,230,1,2⟩,⟨1881,[1, 6, 7, 5, 2, 8, 3, 10, 4, 11, 12, 13, 14, 0, 9],[13, 0, 4, 6, 8, 3, 1, 2, 5, 14, 7, 9, 10, 11, 12]⟩),
  (⟨12,2,230,1,2⟩,⟨1881,[2, 6, 7, 5, 1, 8, 4, 9, 3, 11, 12, 13, 14, 0, 10],[13, 4, 0, 8, 6, 3, 1, 2, 5, 7, 14, 9, 10, 11, 12]⟩)]
def path7_483 : List (Audit64.Path (Codec64.parse key7_483).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_483 : Quick64.row (Codec64.parse key7_483).rows (cert7_483.map Prod.fst) path7_483 = true := by decide
theorem pass7_483 : test key7_483 keys8 cert7_483 = true := by decide +kernel
theorem row7_483 : ready key7_483 keys8 := bundle _ _ cert7_483 path7_483 audit7_483 pass7_483
def key7_458 : Key := [0, 1, 0, 4, 5, 1, 0, 0, 8, 1, 0, 4, 6, 8, 0, 5, 10, 1, 8, 1, 9, 133, 139, 1, 9, 133, 139, 140, 0, 4, 7, 12]
def cert7_458 : List (Raw64.Move × Ticket) := [
  (⟨1,64,0,0,0⟩,⟨1064,[5, 10, 11, 1, 12, 7, 4, 3, 2, 8, 6, 0, 9],[11, 3, 8, 7, 6, 0, 10, 5, 9, 12, 1, 2, 4]⟩),
  (⟨1,0,0,0,1⟩,⟨1483,[9, 6, 0, 7, 1, 2, 8, 13, 10, 11, 12, 4, 5, 3],[2, 4, 5, 13, 11, 12, 1, 3, 6, 0, 8, 9, 10, 7]⟩)]
def path7_458 : List (Audit64.Path (Codec64.parse key7_458).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_458 : Quick64.row (Codec64.parse key7_458).rows (cert7_458.map Prod.fst) path7_458 = true := by decide
theorem pass7_458 : test key7_458 keys8 cert7_458 = true := by decide +kernel
theorem row7_458 : ready key7_458 keys8 := bundle _ _ cert7_458 path7_458 audit7_458 pass7_458
def key7_852 : Key := [1, 1, 1, 131, 1, 131, 0, 0, 1, 9, 131, 132, 133, 1, 131, 132, 133, 136, 0, 6, 7, 0, 4, 9, 0, 5, 8, 12, 0, 4, 8, 13, 0, 8, 9, 11]
def cert7_852 : List (Raw64.Move × Ticket) := [
  (⟨0,128,0,0,0⟩,⟨59,[4, 5, 8, 1, 9, 2, 3, 7, 12, 6, 10, 11, 0],[12, 3, 5, 6, 0, 1, 9, 7, 2, 4, 10, 11, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨1103,[7, 4, 0, 11, 10, 5, 1, 13, 12, 2, 3, 9, 8, 6],[2, 6, 9, 10, 1, 5, 13, 0, 12, 11, 4, 3, 8, 7]⟩)]
def path7_852 : List (Audit64.Path (Codec64.parse key7_852).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_852 : Quick64.row (Codec64.parse key7_852).rows (cert7_852.map Prod.fst) path7_852 = true := by decide
theorem pass7_852 : test key7_852 keys8 cert7_852 = true := by decide +kernel
theorem row7_852 : ready key7_852 keys8 := bundle _ _ cert7_852 path7_852 audit7_852 pass7_852
def key7_774 : Key := [1, 1, 0, 0, 0, 6, 7, 0, 6, 1, 131, 1, 9, 136, 0, 5, 6, 9, 0, 8, 10, 0, 4, 11, 13, 1, 7, 136, 1, 7, 136, 141]
def cert7_774 : List (Raw64.Move × Ticket) := [
  (⟨7,2048,0,0,0⟩,⟨798,[8, 6, 5, 0, 4, 9, 1, 2, 11, 7, 12, 3, 10],[3, 6, 7, 11, 4, 2, 1, 9, 0, 5, 12, 8, 10]⟩),
  (⟨7,4096,0,0,0⟩,⟨798,[8, 6, 5, 0, 4, 9, 1, 2, 12, 7, 11, 3, 10],[3, 6, 7, 11, 4, 2, 1, 9, 0, 5, 12, 10, 8]⟩),
  (⟨7,0,0,0,1⟩,⟨970,[9, 11, 12, 1, 7, 6, 10, 13, 5, 2, 0, 3, 4, 8],[10, 3, 9, 11, 12, 8, 5, 4, 13, 0, 6, 1, 2, 7]⟩)]
def path7_774 : List (Audit64.Path (Codec64.parse key7_774).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_774 : Quick64.row (Codec64.parse key7_774).rows (cert7_774.map Prod.fst) path7_774 = true := by decide
theorem pass7_774 : test key7_774 keys8 cert7_774 = true := by decide +kernel
theorem row7_774 : ready key7_774 keys8 := bundle _ _ cert7_774 path7_774 audit7_774 pass7_774
def key7_529 : Key := [0, 1, 1, 131, 1, 0, 7, 1, 131, 132, 0, 0, 4, 5, 0, 4, 6, 11, 0, 9, 10, 0, 4, 8, 13, 1, 8, 10, 131, 132, 1, 10, 131, 132]
def cert7_529 : List (Raw64.Move × Ticket) := [
  (⟨11,4096,0,0,0⟩,⟨758,[4, 5, 6, 3, 7, 8, 9, 0, 10, 11, 12, 1, 2],[7, 11, 12, 3, 0, 1, 2, 4, 5, 6, 8, 9, 10]⟩),
  (⟨11,8,0,0,0⟩,⟨343,[0, 6, 1, 2, 5, 12, 4, 10, 7, 8, 3, 9, 11],[0, 2, 3, 10, 6, 4, 1, 8, 9, 11, 7, 12, 5]⟩),
  (⟨11,0,0,0,1⟩,⟨932,[0, 1, 2, 9, 3, 11, 4, 13, 6, 7, 8, 10, 5, 12],[0, 1, 2, 4, 6, 12, 8, 9, 10, 3, 11, 5, 13, 7]⟩)]
def path7_529 : List (Audit64.Path (Codec64.parse key7_529).rows) := [⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_529 : Quick64.row (Codec64.parse key7_529).rows (cert7_529.map Prod.fst) path7_529 = true := by decide
theorem pass7_529 : test key7_529 keys8 cert7_529 = true := by decide +kernel
theorem row7_529 : ready key7_529 keys8 := bundle _ _ cert7_529 path7_529 audit7_529 pass7_529
def key7_217 : Key := [0, 0, 1, 4, 5, 1, 0, 4, 7, 0, 4, 0, 5, 9, 1, 132, 133, 1, 9, 0, 5, 10, 0, 8, 11, 13]
def cert7_217 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨538,[1, 6, 9, 3, 2, 5, 4, 7, 0, 10, 8, 11],[8, 0, 4, 3, 6, 5, 1, 7, 10, 2, 9, 11]⟩)]
def path7_217 : List (Audit64.Path (Codec64.parse key7_217).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_217 : Quick64.row (Codec64.parse key7_217).rows (cert7_217.map Prod.fst) path7_217 = true := by decide
theorem pass7_217 : test key7_217 keys8 cert7_217 = true := by decide +kernel
theorem row7_217 : ready key7_217 keys8 := bundle _ _ cert7_217 path7_217 audit7_217 pass7_217
def key7_643 : Key := [1, 0, 0, 4, 1, 130, 1, 130, 133, 1, 133, 134, 0, 4, 5, 0, 5, 0, 9, 11, 0, 6, 11, 12, 1, 5, 6, 0, 7, 8, 10]
def cert7_643 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨198,[2, 1, 7, 6, 8, 5, 0, 9, 11, 12, 3, 4, 10],[6, 1, 0, 10, 11, 5, 3, 2, 4, 7, 12, 8, 9]⟩)]
def path7_643 : List (Audit64.Path (Codec64.parse key7_643).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_643 : Quick64.row (Codec64.parse key7_643).rows (cert7_643.map Prod.fst) path7_643 = true := by decide
theorem pass7_643 : test key7_643 keys8 cert7_643 = true := by decide +kernel
theorem row7_643 : ready key7_643 keys8 := bundle _ _ cert7_643 path7_643 audit7_643 pass7_643
def key7_216 : Key := [0, 0, 1, 4, 5, 0, 0, 7, 1, 5, 132, 0, 4, 9, 1, 5, 1, 132, 135, 1, 132, 135, 138, 0, 4, 12, 13, 1, 8, 132, 135, 138, 139, 1, 7, 132, 135, 138, 139, 141, 0, 7, 8, 10]
def cert7_216 : List (Raw64.Move × Ticket) := [
  (⟨2,128,0,0,0⟩,⟨1415,[7, 2, 1, 8, 9, 13, 5, 6, 0, 10, 3, 4, 11, 12],[8, 2, 1, 10, 11, 6, 7, 0, 3, 4, 9, 12, 13, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨836,[6, 7, 1, 14, 11, 12, 8, 9, 5, 3, 4, 13, 0, 2, 10],[12, 2, 13, 9, 10, 8, 0, 1, 6, 7, 14, 4, 5, 11, 3]⟩)]
def path7_216 : List (Audit64.Path (Codec64.parse key7_216).rows) := []
theorem audit7_216 : Quick64.row (Codec64.parse key7_216).rows (cert7_216.map Prod.fst) path7_216 = true := by decide
theorem pass7_216 : test key7_216 keys8 cert7_216 = true := by decide +kernel
theorem row7_216 : ready key7_216 keys8 := bundle _ _ cert7_216 path7_216 audit7_216 pass7_216
def key7_673 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 11, 0, 5, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 14, 0, 12, 15, 16]
def cert7_673 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 7, 10, 6, 5, 3, 11, 4, 8, 13, 12, 2, 0, 1],[12, 13, 11, 5, 7, 4, 3, 1, 8, 0, 2, 6, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 10, 2, 11, 13, 7, 1, 9, 3, 14, 0, 12, 4, 6, 5],[10, 6, 2, 8, 12, 14, 13, 5, 0, 7, 1, 3, 11, 4, 9]⟩)]
def path7_673 : List (Audit64.Path (Codec64.parse key7_673).rows) := []
theorem audit7_673 : Quick64.row (Codec64.parse key7_673).rows (cert7_673.map Prod.fst) path7_673 = true := by decide
theorem pass7_673 : test key7_673 keys8 cert7_673 = true := by decide +kernel
theorem row7_673 : ready key7_673 keys8 := bundle _ _ cert7_673 path7_673 audit7_673 pass7_673
def key7_93 : Key := [0, 0, 0, 5, 0, 5, 6, 0, 0, 8, 0, 8, 9, 1, 6, 1, 5, 137, 1, 7, 137, 138, 1, 4, 8, 137, 138, 139, 1, 4, 9, 137, 138, 139, 140, 1, 4, 10, 137, 138, 139, 140, 141]
def cert7_93 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨675,[10, 0, 13, 5, 6, 7, 8, 9, 11, 12, 4, 1, 2, 3],[1, 11, 12, 13, 10, 3, 4, 5, 6, 7, 0, 8, 9, 2]⟩)]
def path7_93 : List (Audit64.Path (Codec64.parse key7_93).rows) := []
theorem audit7_93 : Quick64.row (Codec64.parse key7_93).rows (cert7_93.map Prod.fst) path7_93 = true := by decide
theorem pass7_93 : test key7_93 keys8 cert7_93 = true := by decide +kernel
theorem row7_93 : ready key7_93 keys8 := bundle _ _ cert7_93 path7_93 audit7_93 pass7_93
def key7_677 : Key := [1, 0, 0, 5, 0, 5, 6, 0, 4, 1, 7, 130, 1, 6, 130, 135, 1, 8, 130, 135, 136, 1, 8, 130, 135, 136, 137, 0, 12, 1, 13, 130, 135, 136, 137, 138, 0, 4, 13, 0, 5, 11, 15]
def cert7_677 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1868,[5, 6, 10, 7, 12, 8, 0, 13, 9, 11, 4, 2, 3, 1],[6, 13, 11, 12, 10, 0, 1, 3, 5, 8, 2, 9, 4, 7]⟩)]
def path7_677 : List (Audit64.Path (Codec64.parse key7_677).rows) := []
theorem audit7_677 : Quick64.row (Codec64.parse key7_677).rows (cert7_677.map Prod.fst) path7_677 = true := by decide
theorem pass7_677 : test key7_677 keys8 cert7_677 = true := by decide +kernel
theorem row7_677 : ready key7_677 keys8 := bundle _ _ cert7_677 path7_677 audit7_677 pass7_677
end Joined64
