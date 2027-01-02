import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_909 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 5, 0, 4, 10, 0, 6, 7, 0, 12, 0, 8, 11, 13, 0, 9, 10, 13, 1, 6, 1, 6]
def cert7_909 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[1, 13, 8, 12, 3, 5, 7, 0, 11, 14, 10, 9, 4, 6, 2],[7, 0, 14, 4, 12, 5, 13, 6, 2, 11, 10, 8, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[1, 12, 8, 13, 3, 5, 7, 0, 11, 14, 10, 9, 4, 6, 2],[7, 0, 14, 4, 12, 5, 13, 6, 2, 11, 10, 8, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 1, 7, 4, 12, 9, 11, 6, 10, 8, 0, 2, 13, 14, 3],[10, 1, 11, 14, 3, 0, 7, 2, 9, 5, 8, 6, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 1, 7, 4, 13, 9, 11, 6, 10, 8, 0, 2, 12, 14, 3],[10, 1, 11, 14, 3, 0, 7, 2, 9, 5, 8, 6, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 7, 11, 2, 4, 14, 6, 8, 10, 5, 12, 13],[3, 2, 6, 1, 7, 12, 9, 4, 10, 0, 11, 5, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 4, 12, 13, 5, 11, 9, 10, 6, 7, 1, 2, 0, 14, 3],[12, 10, 11, 14, 1, 4, 8, 9, 0, 6, 7, 5, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1187,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1187,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 11, 4, 0, 2, 12, 13, 10, 1, 3],[8, 13, 9, 14, 7, 4, 5, 3, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 7, 5, 6, 11, 4, 0, 2, 13, 12, 10, 1, 3],[8, 13, 9, 14, 7, 4, 5, 3, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 10, 5, 1, 2, 12, 13, 11, 0, 3],[13, 8, 9, 14, 4, 7, 3, 5, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 6, 4, 7, 10, 5, 1, 2, 13, 12, 11, 0, 3],[13, 8, 9, 14, 4, 7, 3, 5, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1409,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨165,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_909 : List (Audit64.Path (Codec64.parse key7_909).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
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
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_909 : Quick64.row (Codec64.parse key7_909).rows (cert7_909.map Prod.fst) path7_909 = true := by decide
theorem pass7_909 : test key7_909 keys8 cert7_909 = true := by decide +kernel
theorem row7_909 : ready key7_909 keys8 := bundle _ _ cert7_909 path7_909 audit7_909 pass7_909
def key7_747 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 1, 0, 6, 7, 0, 1, 132, 133, 134, 0, 5, 10, 0, 4, 5, 13, 1, 11, 0, 8, 11, 12, 0, 5, 9, 11]
def cert7_747 : List (Raw64.Move × Ticket) := [
  (⟨0,2080,0,0,0⟩,⟨910,[6, 11, 2, 3, 0, 4, 8, 5, 12, 9, 13, 10, 7, 1],[4, 13, 2, 3, 5, 7, 0, 12, 6, 9, 11, 1, 8, 10]⟩),
  (⟨5,256,29,0,1⟩,⟨723,[13, 11, 10, 7, 14, 5, 8, 12, 1, 9, 4, 0, 6, 2, 3],[11, 8, 13, 14, 10, 5, 12, 3, 6, 9, 2, 1, 7, 0, 4]⟩),
  (⟨4,32,13,0,1⟩,⟨1136,[5, 12, 10, 8, 6, 14, 11, 1, 0, 2, 3, 7, 9, 4, 13],[8, 7, 9, 10, 13, 0, 4, 11, 3, 12, 2, 6, 1, 14, 5]⟩),
  (⟨3,32,5,0,1⟩,⟨711,[12, 2, 13, 9, 11, 3, 4, 8, 0, 10, 5, 1, 7, 14, 6],[8, 11, 1, 5, 6, 10, 14, 12, 7, 3, 9, 4, 0, 2, 13]⟩),
  (⟨2,32,1,0,1⟩,⟨360,[2, 1, 14, 9, 13, 0, 3, 12, 11, 5, 10, 7, 6, 4, 8],[5, 1, 0, 6, 13, 9, 12, 11, 14, 3, 10, 8, 7, 4, 2]⟩),
  (⟨0,2048,0,0,1⟩,⟨386,[1, 0, 14, 4, 8, 9, 6, 11, 5, 10, 2, 3, 12, 13, 7],[1, 0, 10, 11, 3, 8, 6, 14, 4, 5, 9, 7, 12, 13, 2]⟩),
  (⟨0,32,0,0,1⟩,⟨1357,[5, 13, 10, 0, 11, 2, 3, 12, 9, 6, 14, 1, 4, 8, 7],[3, 11, 5, 6, 12, 0, 9, 14, 13, 8, 2, 4, 7, 1, 10]⟩),
  (⟨14,2336,2365,1,0⟩,⟨49,[6, 14, 7, 13, 0, 4, 1, 11, 8, 2, 3, 9, 10, 5, 12],[4, 6, 9, 10, 5, 13, 0, 2, 8, 11, 12, 7, 14, 3, 1]⟩),
  (⟨14,2096,2365,1,0⟩,⟨49,[6, 14, 7, 13, 0, 8, 1, 11, 4, 2, 3, 9, 10, 5, 12],[4, 6, 9, 10, 8, 13, 0, 2, 5, 11, 12, 7, 14, 3, 1]⟩)]
def path7_747 : List (Audit64.Path (Codec64.parse key7_747).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_747 : Quick64.row (Codec64.parse key7_747).rows (cert7_747.map Prod.fst) path7_747 = true := by decide
theorem pass7_747 : test key7_747 keys8 cert7_747 = true := by decide +kernel
theorem row7_747 : ready key7_747 keys8 := bundle _ _ cert7_747 path7_747 audit7_747 pass7_747
def key7_83 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 1, 1, 135, 0, 5, 10, 0, 4, 9, 11, 0, 6, 7, 8, 1, 4, 1, 5]
def cert7_83 : List (Raw64.Move × Ticket) := [
  (⟨10,2048,112,0,1⟩,⟨1458,[12, 11, 2, 8, 9, 5, 0, 7, 6, 10, 4, 1, 3],[6, 11, 2, 12, 10, 5, 8, 7, 3, 4, 9, 1, 0]⟩),
  (⟨6,0,3184,0,2⟩,⟨1338,[10, 8, 11, 1, 6, 3, 4, 12, 13, 9, 0, 2, 7, 5],[10, 3, 11, 5, 6, 13, 4, 12, 1, 9, 0, 2, 7, 8]⟩),
  (⟨5,0,3184,0,2⟩,⟨1338,[11, 7, 10, 0, 5, 2, 4, 12, 13, 9, 1, 3, 8, 6],[3, 10, 5, 11, 6, 4, 13, 1, 12, 9, 2, 0, 7, 8]⟩),
  (⟨4,0,3184,0,2⟩,⟨1497,[12, 13, 7, 8, 4, 2, 3, 5, 6, 0, 1, 9, 10, 11],[9, 10, 5, 6, 4, 7, 8, 2, 3, 11, 12, 13, 0, 1]⟩),
  (⟨12,2112,3184,1,1⟩,⟨1332,[5, 7, 11, 2, 4, 12, 13, 0, 1, 3, 9, 6, 10, 8],[7, 8, 3, 9, 4, 0, 11, 1, 13, 10, 12, 2, 5, 6]⟩),
  (⟨12,1056,3184,1,1⟩,⟨1332,[6, 8, 10, 3, 4, 12, 13, 1, 0, 2, 9, 5, 11, 7],[8, 7, 9, 3, 4, 11, 0, 13, 1, 10, 2, 12, 5, 6]⟩),
  (⟨12,96,3184,1,1⟩,⟨665,[7, 8, 10, 11, 5, 6, 13, 4, 9, 0, 1, 2, 3, 12],[9, 10, 11, 12, 7, 4, 5, 0, 1, 8, 2, 3, 13, 6]⟩),
  (⟨12,2064,3184,1,1⟩,⟨866,[2, 13, 11, 1, 4, 6, 10, 9, 12, 5, 8, 7, 0, 3],[12, 3, 0, 13, 4, 9, 5, 11, 10, 7, 6, 2, 8, 1]⟩),
  (⟨12,1040,3184,1,1⟩,⟨866,[3, 13, 10, 0, 4, 5, 11, 9, 12, 6, 7, 8, 1, 2],[3, 12, 13, 0, 4, 5, 9, 10, 11, 7, 2, 6, 8, 1]⟩),
  (⟨11,0,3184,0,2⟩,⟨868,[9, 12, 13, 11, 1, 10, 0, 8, 6, 5, 4, 3, 7, 2],[6, 4, 13, 11, 10, 9, 8, 12, 7, 0, 5, 3, 1, 2]⟩),
  (⟨10,0,3184,0,2⟩,⟨868,[9, 12, 13, 10, 0, 11, 1, 7, 5, 6, 4, 2, 8, 3],[4, 6, 11, 13, 10, 8, 9, 7, 12, 0, 3, 5, 1, 2]⟩),
  (⟨12,2048,3184,1,2⟩,⟨1252,[6, 2, 1, 10, 0, 13, 14, 8, 5, 3, 4, 12, 7, 9, 11],[4, 2, 1, 9, 10, 8, 0, 12, 7, 13, 3, 14, 11, 5, 6]⟩),
  (⟨12,1024,3184,1,2⟩,⟨1252,[5, 3, 0, 11, 1, 13, 14, 7, 6, 2, 4, 12, 8, 9, 10],[2, 4, 9, 1, 10, 0, 8, 7, 12, 13, 14, 3, 11, 5, 6]⟩),
  (⟨12,64,3184,1,2⟩,⟨811,[7, 5, 1, 10, 13, 14, 12, 0, 9, 6, 4, 3, 2, 11, 8],[7, 2, 12, 11, 10, 1, 9, 0, 14, 8, 3, 13, 6, 4, 5]⟩),
  (⟨12,32,3184,1,2⟩,⟨811,[8, 6, 0, 11, 13, 14, 12, 1, 9, 5, 4, 2, 3, 10, 7],[2, 7, 11, 12, 10, 9, 1, 14, 0, 8, 13, 3, 6, 4, 5]⟩),
  (⟨12,16,3184,1,2⟩,⟨38,[9, 12, 7, 8, 2, 3, 0, 1, 4, 13, 14, 5, 6, 10, 11],[6, 7, 4, 5, 8, 11, 12, 2, 3, 0, 13, 14, 1, 9, 10]⟩)]
def path7_83 : List (Audit64.Path (Codec64.parse key7_83).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_83 : Quick64.row (Codec64.parse key7_83).rows (cert7_83.map Prod.fst) path7_83 = true := by decide
theorem pass7_83 : test key7_83 keys8 cert7_83 = true := by decide +kernel
theorem row7_83 : ready key7_83 keys8 := bundle _ _ cert7_83 path7_83 audit7_83 pass7_83
def key7_17 : Key := [0, 0, 0, 1, 1, 5, 133, 1, 5, 133, 134, 1, 6, 0, 7, 0, 4, 5, 0, 4, 11, 0, 6, 11, 12, 1, 4, 1, 6, 13]
def cert7_17 : List (Raw64.Move × Ticket) := [
  (⟨12,64,0,0,0⟩,⟨175,[2, 1, 8, 7, 4, 5, 0, 10, 9, 12, 6, 11, 3],[6, 1, 0, 12, 4, 5, 10, 3, 2, 8, 7, 11, 9]⟩),
  (⟨12,32,0,0,0⟩,⟨956,[10, 4, 3, 2, 5, 11, 0, 1, 9, 8, 12, 6, 7],[6, 7, 3, 2, 1, 4, 11, 12, 9, 8, 0, 5, 10]⟩),
  (⟨12,16,0,0,0⟩,⟨956,[10, 5, 3, 2, 4, 11, 0, 1, 9, 8, 12, 6, 7],[6, 7, 3, 2, 4, 1, 11, 12, 9, 8, 0, 5, 10]⟩),
  (⟨12,0,0,0,1⟩,⟨301,[0, 10, 13, 4, 5, 8, 2, 1, 3, 9, 6, 11, 7, 12],[0, 7, 6, 8, 3, 4, 10, 12, 5, 9, 1, 11, 13, 2]⟩)]
def path7_17 : List (Audit64.Path (Codec64.parse key7_17).rows) := [⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_17 : Quick64.row (Codec64.parse key7_17).rows (cert7_17.map Prod.fst) path7_17 = true := by decide
theorem pass7_17 : test key7_17 keys8 cert7_17 = true := by decide +kernel
theorem row7_17 : ready key7_17 keys8 := bundle _ _ cert7_17 path7_17 audit7_17 pass7_17
def key7_544 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 0, 5, 6, 0, 8, 1, 131, 132, 0, 4, 7, 0, 8, 10, 0, 9, 10, 12, 0, 4, 11, 13, 1, 4, 131, 132, 133]
def cert7_544 : List (Raw64.Move × Ticket) := [
  (⟨4,4096,0,0,0⟩,⟨149,[4, 10, 6, 5, 1, 2, 9, 7, 11, 12, 0, 3, 8],[10, 4, 5, 11, 0, 3, 2, 7, 12, 6, 1, 8, 9]⟩),
  (⟨4,8,0,0,0⟩,⟨267,[5, 6, 3, 10, 1, 2, 9, 12, 0, 4, 7, 11, 8],[8, 4, 5, 2, 9, 0, 1, 10, 12, 6, 3, 11, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨628,[11, 9, 13, 1, 2, 10, 12, 7, 6, 0, 8, 3, 4, 5],[9, 3, 4, 11, 12, 13, 8, 7, 10, 1, 5, 0, 6, 2]⟩)]
def path7_544 : List (Audit64.Path (Codec64.parse key7_544).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_544 : Quick64.row (Codec64.parse key7_544).rows (cert7_544.map Prod.fst) path7_544 = true := by decide
theorem pass7_544 : test key7_544 keys8 cert7_544 = true := by decide +kernel
theorem row7_544 : ready key7_544 keys8 := bundle _ _ cert7_544 path7_544 audit7_544 pass7_544
def key7_240 : Key := [0, 0, 4, 0, 0, 4, 6, 0, 0, 5, 6, 8, 1, 1, 8, 1, 8, 137, 1, 4, 1, 7, 137, 138, 1, 6, 140, 0, 5, 10, 15]
def cert7_240 : List (Raw64.Move × Ticket) := [
  (⟨11,64,0,0,0⟩,⟨252,[2, 4, 9, 12, 11, 7, 8, 6, 5, 1, 0, 10, 3],[10, 9, 0, 12, 1, 8, 7, 5, 6, 2, 11, 4, 3]⟩),
  (⟨11,0,0,0,1⟩,⟨43,[4, 3, 11, 12, 0, 13, 6, 9, 10, 1, 5, 2, 7, 8],[4, 9, 11, 1, 0, 10, 6, 12, 13, 7, 8, 2, 3, 5]⟩)]
def path7_240 : List (Audit64.Path (Codec64.parse key7_240).rows) := [⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_240 : Quick64.row (Codec64.parse key7_240).rows (cert7_240.map Prod.fst) path7_240 = true := by decide
theorem pass7_240 : test key7_240 keys8 cert7_240 = true := by decide +kernel
theorem row7_240 : ready key7_240 keys8 := bundle _ _ cert7_240 path7_240 audit7_240 pass7_240
def key7_133 : Key := [0, 0, 1, 0, 5, 6, 1, 1, 1, 132, 134, 1, 132, 134, 136, 0, 4, 10, 11, 0, 4, 6, 0, 5, 7, 8, 1, 13, 0, 4, 5, 9]
def cert7_133 : List (Raw64.Move × Ticket) := [
  (⟨2,32,0,0,0⟩,⟨198,[2, 12, 1, 0, 10, 4, 9, 3, 8, 11, 6, 7, 5],[3, 2, 0, 7, 5, 12, 10, 11, 8, 6, 4, 9, 1]⟩),
  (⟨2,0,0,0,1⟩,⟨1317,[13, 12, 5, 8, 1, 9, 4, 10, 11, 3, 2, 0, 6, 7],[11, 4, 10, 9, 6, 2, 12, 13, 3, 5, 7, 8, 1, 0]⟩)]
def path7_133 : List (Audit64.Path (Codec64.parse key7_133).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_133 : Quick64.row (Codec64.parse key7_133).rows (cert7_133.map Prod.fst) path7_133 = true := by decide
theorem pass7_133 : test key7_133 keys8 cert7_133 = true := by decide +kernel
theorem row7_133 : ready key7_133 keys8 := bundle _ _ cert7_133 path7_133 audit7_133 pass7_133
def key7_741 : Key := [1, 0, 1, 130, 1, 130, 0, 7, 1, 0, 5, 6, 8, 0, 0, 5, 7, 9, 1, 130, 0, 5, 11, 13, 0, 4, 8, 11, 1, 11, 130, 132, 133, 139]
def cert7_741 : List (Raw64.Move × Ticket) := [
  (⟨3,512,0,0,0⟩,⟨120,[8, 11, 3, 12, 5, 10, 4, 6, 9, 0, 7, 2, 1],[9, 12, 11, 2, 6, 4, 7, 10, 0, 8, 5, 1, 3]⟩),
  (⟨3,0,0,0,1⟩,⟨845,[8, 2, 13, 11, 6, 12, 7, 9, 5, 0, 4, 1, 10, 3],[9, 11, 1, 13, 10, 8, 4, 6, 0, 7, 12, 3, 5, 2]⟩)]
def path7_741 : List (Audit64.Path (Codec64.parse key7_741).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_741 : Quick64.row (Codec64.parse key7_741).rows (cert7_741.map Prod.fst) path7_741 = true := by decide
theorem pass7_741 : test key7_741 keys8 cert7_741 = true := by decide +kernel
theorem row7_741 : ready key7_741 keys8 := bundle _ _ cert7_741 path7_741 audit7_741 pass7_741
def key7_455 : Key := [0, 1, 0, 4, 5, 0, 0, 4, 1, 8, 1, 131, 135, 1, 131, 135, 136, 1, 7, 131, 135, 136, 137, 0, 10, 11, 1, 4, 0, 7, 8, 9, 0, 6, 7, 13]
def cert7_455 : List (Raw64.Move × Ticket) := [
  (⟨5,2,0,0,0⟩,⟨1654,[6, 7, 4, 3, 1, 9, 2, 5, 11, 0, 10, 12, 8],[9, 4, 6, 3, 2, 7, 0, 1, 12, 5, 10, 8, 11]⟩),
  (⟨5,0,0,0,1⟩,⟨1638,[6, 7, 12, 4, 11, 1, 13, 5, 0, 2, 3, 9, 8, 10],[8, 5, 9, 10, 3, 7, 0, 1, 12, 11, 13, 4, 2, 6]⟩)]
def path7_455 : List (Audit64.Path (Codec64.parse key7_455).rows) := [⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_455 : Quick64.row (Codec64.parse key7_455).rows (cert7_455.map Prod.fst) path7_455 = true := by decide
theorem pass7_455 : test key7_455 keys8 cert7_455 = true := by decide +kernel
theorem row7_455 : ready key7_455 keys8 := bundle _ _ cert7_455 path7_455 audit7_455 pass7_455
def key7_30 : Key := [0, 0, 0, 1, 4, 0, 6, 0, 5, 1, 8, 1, 8, 136, 1, 9, 136, 137, 1, 9, 136, 137, 138, 0, 4, 1, 6, 14, 136, 137, 138, 139, 1, 5, 14, 136, 137, 138, 139, 141, 0, 4, 5, 6]
def cert7_30 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1738,[8, 9, 3, 2, 14, 1, 0, 12, 10, 13, 11, 5, 4, 6, 7],[6, 5, 3, 2, 12, 11, 13, 14, 0, 1, 8, 10, 7, 9, 4]⟩)]
def path7_30 : List (Audit64.Path (Codec64.parse key7_30).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_30 : Quick64.row (Codec64.parse key7_30).rows (cert7_30.map Prod.fst) path7_30 = true := by decide
theorem pass7_30 : test key7_30 keys8 cert7_30 = true := by decide +kernel
theorem row7_30 : ready key7_30 keys8 := bundle _ _ cert7_30 path7_30 audit7_30 pass7_30
def key7_336 : Key := [0, 0, 4, 1, 1, 0, 4, 5, 0, 5, 6, 7, 1, 8, 132, 0, 0, 6, 11, 1, 11, 132, 133, 136, 1, 11, 132, 133, 136, 139, 0, 4, 7, 12]
def cert7_336 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨324,[0, 8, 9, 10, 12, 2, 7, 1, 6, 5, 11, 3, 4],[0, 7, 5, 11, 12, 9, 8, 6, 1, 2, 3, 10, 4]⟩)]
def path7_336 : List (Audit64.Path (Codec64.parse key7_336).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_336 : Quick64.row (Codec64.parse key7_336).rows (cert7_336.map Prod.fst) path7_336 = true := by decide
theorem pass7_336 : test key7_336 keys8 cert7_336 = true := by decide +kernel
theorem row7_336 : ready key7_336 keys8 := bundle _ _ cert7_336 path7_336 audit7_336 pass7_336
def key7_837 : Key := [1, 1, 1, 131, 0, 0, 0, 7, 0, 8, 9, 0, 7, 8, 0, 5, 6, 11, 1, 10, 131, 132, 1, 9, 131, 132, 139, 0, 4, 1, 7, 15, 131, 132, 139, 140, 1, 8, 15, 131, 132, 139, 140, 142]
def cert7_837 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 4, 13, 7, 12, 10, 8, 3, 5, 9, 1, 2, 11, 6],[1, 11, 12, 8, 2, 9, 14, 4, 7, 10, 6, 13, 5, 3, 0]⟩)]
def path7_837 : List (Audit64.Path (Codec64.parse key7_837).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_837 : Quick64.row (Codec64.parse key7_837).rows (cert7_837.map Prod.fst) path7_837 = true := by decide
theorem pass7_837 : test key7_837 keys8 cert7_837 = true := by decide +kernel
theorem row7_837 : ready key7_837 keys8 := bundle _ _ cert7_837 path7_837 audit7_837 pass7_837
def key7_768 : Key := [1, 0, 4, 1, 5, 130, 1, 5, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 1, 130, 132, 133, 134, 135, 0, 10, 0, 9, 11, 0, 8, 0, 6, 13, 0, 7, 13, 14, 0, 4, 11, 12]
def cert7_768 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨367,[1, 12, 2, 3, 4, 5, 6, 7, 8, 9, 13, 0, 10, 11],[11, 0, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 1, 10]⟩)]
def path7_768 : List (Audit64.Path (Codec64.parse key7_768).rows) := []
theorem audit7_768 : Quick64.row (Codec64.parse key7_768).rows (cert7_768.map Prod.fst) path7_768 = true := by decide
theorem pass7_768 : test key7_768 keys8 cert7_768 = true := by decide +kernel
theorem row7_768 : ready key7_768 keys8 := bundle _ _ cert7_768 path7_768 audit7_768 pass7_768
end Joined64
