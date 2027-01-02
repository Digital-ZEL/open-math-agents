import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_907 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 4, 0, 5, 10, 0, 6, 7, 0, 12, 0, 9, 11, 13, 0, 8, 10, 13, 1, 6, 1, 6]
def cert7_907 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[1, 13, 8, 12, 3, 5, 6, 0, 10, 14, 11, 9, 4, 7, 2],[7, 0, 14, 4, 12, 5, 6, 13, 2, 11, 8, 10, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[1, 12, 8, 13, 3, 5, 6, 0, 10, 14, 11, 9, 4, 7, 2],[7, 0, 14, 4, 12, 5, 6, 13, 2, 11, 8, 10, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 1, 6, 4, 12, 9, 10, 7, 11, 8, 0, 2, 13, 14, 3],[10, 1, 11, 14, 3, 0, 2, 7, 9, 5, 6, 8, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 1, 6, 4, 13, 9, 10, 7, 11, 8, 0, 2, 12, 14, 3],[10, 1, 11, 14, 3, 0, 2, 7, 9, 5, 6, 8, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 6, 10, 2, 4, 14, 7, 8, 11, 5, 12, 13],[3, 2, 6, 1, 7, 12, 4, 9, 10, 0, 5, 11, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 4, 12, 13, 5, 10, 9, 11, 7, 6, 1, 2, 0, 14, 3],[12, 10, 11, 14, 1, 4, 9, 8, 0, 6, 5, 7, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1189,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1189,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 10, 4, 0, 2, 12, 13, 11, 1, 3],[8, 13, 9, 14, 7, 4, 3, 5, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 10, 4, 0, 2, 13, 12, 11, 1, 3],[8, 13, 9, 14, 7, 4, 3, 5, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 11, 5, 1, 2, 12, 13, 10, 0, 3],[13, 8, 9, 14, 4, 7, 5, 3, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 11, 5, 1, 2, 13, 12, 10, 0, 3],[13, 8, 9, 14, 4, 7, 5, 3, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1407,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨166,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_907 : List (Audit64.Path (Codec64.parse key7_907).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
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
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_907 : Quick64.row (Codec64.parse key7_907).rows (cert7_907.map Prod.fst) path7_907 = true := by decide
theorem pass7_907 : test key7_907 keys8 cert7_907 = true := by decide +kernel
theorem row7_907 : ready key7_907 keys8 := bundle _ _ cert7_907 path7_907 audit7_907 pass7_907
def key7_634 : Key := [1, 0, 0, 1, 130, 0, 5, 7, 1, 0, 1, 6, 130, 133, 0, 5, 6, 9, 0, 4, 8, 1, 5, 0, 6, 10, 13, 1, 10, 130, 133, 137, 1, 10, 130, 133, 137, 142]
def cert7_634 : List (Raw64.Move × Ticket) := [
  (⟨0,1056,0,0,0⟩,⟨309,[8, 0, 7, 10, 11, 12, 13, 5, 4, 9, 1, 2, 3, 6],[1, 10, 11, 12, 8, 7, 13, 2, 0, 9, 3, 4, 5, 6]⟩),
  (⟨7,1024,41,0,1⟩,⟨642,[9, 4, 5, 10, 2, 1, 11, 0, 8, 3, 14, 6, 7, 12, 13],[7, 5, 4, 9, 1, 2, 11, 12, 8, 0, 3, 6, 13, 14, 10]⟩),
  (⟨3,32,1,0,1⟩,⟨871,[11, 5, 7, 10, 9, 0, 1, 12, 13, 2, 8, 6, 4, 3, 14],[5, 6, 9, 13, 12, 1, 11, 2, 10, 4, 3, 0, 7, 8, 14]⟩),
  (⟨0,1024,0,0,1⟩,⟨1764,[12, 13, 3, 8, 6, 9, 7, 4, 0, 14, 11, 10, 5, 1, 2],[8, 13, 14, 2, 7, 12, 4, 6, 3, 5, 11, 10, 0, 1, 9]⟩),
  (⟨0,32,0,0,1⟩,⟨1469,[10, 3, 6, 0, 5, 11, 14, 2, 4, 9, 1, 7, 12, 13, 8],[3, 10, 7, 1, 8, 4, 2, 11, 14, 9, 0, 5, 12, 13, 6]⟩),
  (⟨14,8352,13481,1,0⟩,⟨374,[2, 6, 12, 8, 9, 5, 0, 4, 11, 10, 13, 1, 14, 3, 7],[6, 11, 0, 13, 7, 5, 1, 14, 3, 4, 9, 8, 2, 10, 12]⟩),
  (⟨14,4256,13481,1,0⟩,⟨374,[2, 6, 13, 8, 9, 5, 0, 4, 11, 10, 12, 1, 14, 3, 7],[6, 11, 0, 13, 7, 5, 1, 14, 3, 4, 9, 8, 10, 2, 12]⟩),
  (⟨14,8328,13481,1,0⟩,⟨993,[2, 5, 12, 0, 14, 8, 1, 7, 9, 6, 3, 11, 13, 4, 10],[3, 6, 0, 10, 13, 1, 9, 7, 5, 8, 14, 11, 2, 12, 4]⟩),
  (⟨14,4232,13481,1,0⟩,⟨993,[2, 5, 13, 0, 14, 8, 1, 7, 9, 6, 3, 11, 12, 4, 10],[3, 6, 0, 10, 13, 1, 9, 7, 5, 8, 14, 11, 12, 2, 4]⟩),
  (⟨14,8225,13481,1,0⟩,⟨993,[9, 3, 12, 7, 14, 4, 1, 0, 2, 6, 5, 11, 13, 8, 10],[7, 6, 8, 1, 5, 10, 9, 3, 13, 0, 14, 11, 2, 12, 4]⟩),
  (⟨14,4129,13481,1,0⟩,⟨993,[9, 3, 13, 7, 14, 4, 1, 0, 2, 6, 5, 11, 12, 8, 10],[7, 6, 8, 1, 5, 10, 9, 3, 13, 0, 14, 11, 12, 2, 4]⟩),
  (⟨14,8201,13481,1,0⟩,⟨374,[9, 6, 12, 4, 2, 3, 7, 8, 11, 10, 13, 1, 14, 5, 0],[14, 11, 4, 5, 3, 13, 1, 6, 7, 0, 9, 8, 2, 10, 12]⟩),
  (⟨14,4105,13481,1,0⟩,⟨374,[9, 6, 13, 4, 2, 3, 7, 8, 11, 10, 12, 1, 14, 5, 0],[14, 11, 4, 5, 3, 13, 1, 6, 7, 0, 9, 8, 10, 2, 12]⟩),
  (⟨10,4096,169,0,1⟩,⟨1720,[3, 5, 4, 8, 12, 1, 10, 13, 0, 7, 2, 9, 6, 11, 14],[8, 5, 10, 0, 2, 1, 12, 9, 3, 11, 6, 13, 4, 7, 14]⟩),
  (⟨10,8192,169,0,1⟩,⟨1720,[3, 5, 4, 8, 13, 1, 10, 12, 0, 7, 2, 9, 6, 11, 14],[8, 5, 10, 0, 2, 1, 12, 9, 3, 11, 6, 13, 7, 4, 14]⟩)]
def path7_634 : List (Audit64.Path (Codec64.parse key7_634).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_634 : Quick64.row (Codec64.parse key7_634).rows (cert7_634.map Prod.fst) path7_634 = true := by decide
theorem pass7_634 : test key7_634 keys8 cert7_634 = true := by decide +kernel
theorem row7_634 : ready key7_634 keys8 := bundle _ _ cert7_634 path7_634 audit7_634 pass7_634
def key7_758 : Key := [1, 0, 4, 0, 5, 1, 1, 0, 6, 1, 134, 1, 136, 0, 5, 8, 0, 9, 12, 0, 7, 9, 13, 0, 6, 10, 11]
def cert7_758 : List (Raw64.Move × Ticket) := [
  (⟨0,8,0,0,1⟩,⟨251,[8, 10, 6, 2, 9, 0, 12, 3, 11, 1, 4, 5, 7],[5, 9, 3, 7, 10, 11, 2, 12, 0, 4, 1, 8, 6]⟩),
  (⟨7,0,217,0,2⟩,⟨357,[1, 11, 0, 8, 9, 6, 10, 12, 13, 5, 7, 2, 3, 4],[2, 0, 11, 12, 13, 9, 5, 10, 3, 4, 6, 1, 7, 8]⟩),
  (⟨6,0,217,0,2⟩,⟨357,[1, 11, 0, 8, 9, 7, 10, 12, 13, 5, 6, 2, 3, 4],[2, 0, 11, 12, 13, 9, 10, 5, 3, 4, 6, 1, 7, 8]⟩),
  (⟨4,0,217,0,2⟩,⟨1728,[6, 7, 11, 4, 8, 9, 0, 10, 5, 3, 12, 13, 2, 1],[6, 13, 12, 9, 3, 8, 0, 1, 4, 5, 7, 2, 10, 11]⟩),
  (⟨3,0,217,0,2⟩,⟨571,[3, 10, 5, 4, 12, 13, 9, 1, 2, 6, 7, 11, 0, 8],[12, 7, 8, 0, 3, 2, 9, 10, 13, 6, 1, 11, 4, 5]⟩),
  (⟨0,0,217,0,2⟩,⟨1564,[3, 12, 13, 9, 11, 8, 4, 6, 7, 0, 5, 2, 10, 1],[9, 13, 11, 0, 6, 10, 7, 8, 5, 3, 12, 4, 1, 2]⟩),
  (⟨12,129,217,1,1⟩,⟨1882,[0, 4, 7, 3, 6, 11, 1, 12, 5, 9, 8, 2, 10, 13],[0, 6, 11, 3, 1, 8, 4, 2, 10, 9, 12, 5, 7, 13]⟩),
  (⟨12,65,217,1,1⟩,⟨1882,[0, 4, 6, 3, 7, 11, 1, 12, 5, 9, 8, 2, 10, 13],[0, 6, 11, 3, 1, 8, 2, 4, 10, 9, 12, 5, 7, 13]⟩),
  (⟨12,128,217,1,2⟩,⟨705,[12, 0, 8, 11, 1, 2, 13, 14, 7, 9, 4, 3, 5, 6, 10],[1, 4, 5, 11, 10, 12, 13, 8, 2, 9, 14, 3, 0, 6, 7]⟩),
  (⟨12,64,217,1,2⟩,⟨705,[12, 0, 8, 11, 1, 2, 13, 14, 6, 9, 4, 3, 5, 7, 10],[1, 4, 5, 11, 10, 12, 8, 13, 2, 9, 14, 3, 0, 6, 7]⟩),
  (⟨12,16,217,1,2⟩,⟨624,[10, 5, 4, 13, 14, 0, 6, 7, 2, 3, 8, 11, 9, 12, 1],[5, 14, 8, 9, 2, 1, 6, 7, 10, 12, 0, 11, 13, 3, 4]⟩),
  (⟨12,8,217,1,2⟩,⟨516,[9, 8, 5, 3, 0, 6, 7, 1, 11, 4, 10, 12, 2, 13, 14],[4, 7, 12, 3, 9, 2, 5, 6, 1, 0, 10, 8, 11, 13, 14]⟩),
  (⟨12,1,217,1,2⟩,⟨1678,[6, 7, 2, 5, 11, 9, 10, 12, 4, 13, 14, 1, 3, 0, 8],[13, 11, 2, 12, 8, 3, 0, 1, 14, 5, 6, 4, 7, 9, 10]⟩)]
def path7_758 : List (Audit64.Path (Codec64.parse key7_758).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_758 : Quick64.row (Codec64.parse key7_758).rows (cert7_758.map Prod.fst) path7_758 = true := by decide
theorem pass7_758 : test key7_758 keys8 cert7_758 = true := by decide +kernel
theorem row7_758 : ready key7_758 keys8 := bundle _ _ cert7_758 path7_758 audit7_758 pass7_758
def key7_263 : Key := [0, 0, 4, 0, 0, 6, 1, 6, 7, 1, 6, 0, 4, 0, 5, 1, 10, 1, 10, 138, 1, 11, 138, 139, 1, 11, 138, 139, 140, 0, 4, 5, 7]
def cert7_263 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1454,[5, 13, 6, 7, 0, 1, 3, 2, 4, 12, 8, 9, 10, 11],[4, 5, 7, 6, 8, 0, 2, 3, 10, 11, 12, 13, 9, 1]⟩)]
def path7_263 : List (Audit64.Path (Codec64.parse key7_263).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_263 : Quick64.row (Codec64.parse key7_263).rows (cert7_263.map Prod.fst) path7_263 = true := by decide
theorem pass7_263 : test key7_263 keys8 cert7_263 = true := by decide +kernel
theorem row7_263 : ready key7_263 keys8 := bundle _ _ cert7_263 path7_263 audit7_263 pass7_263
def key7_749 : Key := [1, 0, 4, 0, 0, 6, 0, 5, 1, 1, 135, 1, 6, 135, 136, 1, 6, 135, 136, 137, 0, 4, 5, 7, 0, 8, 9, 0, 8, 10, 14, 1, 7, 135, 136, 137, 138]
def cert7_749 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨93,[4, 3, 10, 11, 2, 5, 6, 0, 8, 7, 1, 12, 9],[7, 10, 4, 1, 0, 5, 6, 9, 8, 12, 2, 3, 11]⟩),
  (⟨0,32,0,0,0⟩,⟨1110,[5, 3, 4, 1, 9, 7, 8, 0, 2, 10, 11, 6, 12],[7, 3, 8, 1, 2, 0, 11, 5, 6, 4, 9, 10, 12]⟩),
  (⟨0,64,0,0,0⟩,⟨1110,[6, 3, 4, 1, 9, 7, 8, 0, 2, 11, 10, 5, 12],[7, 3, 8, 1, 2, 11, 0, 5, 6, 4, 10, 9, 12]⟩),
  (⟨0,128,0,0,0⟩,⟨93,[4, 3, 10, 11, 2, 5, 6, 0, 7, 8, 1, 12, 9],[7, 10, 4, 1, 0, 5, 6, 8, 9, 12, 2, 3, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨1362,[13, 0, 4, 10, 11, 2, 9, 1, 3, 5, 6, 12, 7, 8],[1, 7, 5, 8, 2, 9, 10, 12, 13, 6, 3, 4, 11, 0]⟩)]
def path7_749 : List (Audit64.Path (Codec64.parse key7_749).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_749 : Quick64.row (Codec64.parse key7_749).rows (cert7_749.map Prod.fst) path7_749 = true := by decide
theorem pass7_749 : test key7_749 keys8 cert7_749 = true := by decide +kernel
theorem row7_749 : ready key7_749 keys8 := bundle _ _ cert7_749 path7_749 audit7_749 pass7_749
def key7_629 : Key := [1, 0, 0, 1, 6, 0, 5, 0, 8, 1, 5, 133, 1, 9, 136, 1, 9, 136, 137, 0, 6, 8, 1, 136, 0, 4, 13, 14, 0, 5, 6, 14]
def cert7_629 : List (Raw64.Move × Ticket) := [
  (⟨10,256,0,0,0⟩,⟨415,[5, 4, 11, 12, 0, 8, 3, 6, 7, 9, 1, 2, 10],[4, 10, 11, 6, 1, 0, 7, 8, 5, 9, 12, 2, 3]⟩),
  (⟨10,128,0,0,0⟩,⟨415,[5, 4, 11, 12, 0, 7, 3, 6, 8, 9, 1, 2, 10],[4, 10, 11, 6, 1, 0, 7, 5, 8, 9, 12, 2, 3]⟩),
  (⟨10,1,0,0,0⟩,⟨1097,[0, 4, 2, 10, 7, 8, 11, 12, 5, 1, 3, 6, 9],[0, 9, 2, 10, 1, 8, 11, 4, 5, 12, 3, 6, 7]⟩),
  (⟨10,0,0,0,1⟩,⟨484,[9, 4, 12, 0, 7, 8, 13, 1, 10, 11, 3, 2, 6, 5],[3, 7, 11, 10, 1, 13, 12, 4, 5, 0, 8, 9, 2, 6]⟩)]
def path7_629 : List (Audit64.Path (Codec64.parse key7_629).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_629 : Quick64.row (Codec64.parse key7_629).rows (cert7_629.map Prod.fst) path7_629 = true := by decide
theorem pass7_629 : test key7_629 keys8 cert7_629 = true := by decide +kernel
theorem row7_629 : ready key7_629 keys8 := bundle _ _ cert7_629 path7_629 audit7_629 pass7_629
def key7_324 : Key := [0, 0, 4, 1, 0, 1, 4, 1, 5, 134, 0, 6, 0, 6, 10, 1, 7, 0, 5, 7, 10, 0, 4, 7, 11]
def cert7_324 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨967,[2, 4, 5, 8, 9, 10, 6, 7, 11, 0, 1, 3],[9, 10, 0, 11, 1, 2, 6, 7, 3, 4, 5, 8]⟩)]
def path7_324 : List (Audit64.Path (Codec64.parse key7_324).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_324 : Quick64.row (Codec64.parse key7_324).rows (cert7_324.map Prod.fst) path7_324 = true := by decide
theorem pass7_324 : test key7_324 keys8 cert7_324 = true := by decide +kernel
theorem row7_324 : ready key7_324 keys8 := bundle _ _ cert7_324 path7_324 audit7_324 pass7_324
def key7_51 : Key := [0, 0, 0, 4, 1, 0, 5, 1, 5, 1, 133, 0, 6, 8, 1, 4, 133, 136, 1, 4, 133, 136, 1, 11, 0, 7, 8, 10, 0, 5, 6, 10]
def cert7_51 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨302,[6, 4, 5, 3, 8, 9, 13, 12, 2, 7, 1, 10, 0, 11],[12, 10, 8, 3, 1, 2, 0, 9, 4, 5, 11, 13, 7, 6]⟩)]
def path7_51 : List (Audit64.Path (Codec64.parse key7_51).rows) := [⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_51 : Quick64.row (Codec64.parse key7_51).rows (cert7_51.map Prod.fst) path7_51 = true := by decide
theorem pass7_51 : test key7_51 keys8 cert7_51 = true := by decide +kernel
theorem row7_51 : ready key7_51 keys8 := bundle _ _ cert7_51 path7_51 audit7_51 pass7_51
def key7_445 : Key := [0, 1, 0, 4, 0, 4, 1, 6, 1, 0, 9, 0, 7, 10, 0, 4, 5, 7, 0, 5, 10, 11, 1, 6, 131, 134, 135]
def cert7_445 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨957,[7, 5, 10, 6, 2, 11, 4, 8, 3, 0, 1, 9],[9, 10, 4, 8, 6, 1, 3, 0, 7, 11, 2, 5]⟩)]
def path7_445 : List (Audit64.Path (Codec64.parse key7_445).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_445 : Quick64.row (Codec64.parse key7_445).rows (cert7_445.map Prod.fst) path7_445 = true := by decide
theorem pass7_445 : test key7_445 keys8 cert7_445 = true := by decide +kernel
theorem row7_445 : ready key7_445 keys8 := bundle _ _ cert7_445 path7_445 audit7_445 pass7_445
def key7_28 : Key := [0, 0, 0, 1, 4, 0, 5, 0, 6, 1, 9, 1, 9, 136, 1, 8, 136, 137, 1, 8, 136, 137, 138, 0, 4, 1, 5, 14, 136, 137, 138, 139, 1, 6, 14, 136, 137, 138, 139, 141, 0, 4, 5, 6]
def cert7_28 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1738,[6, 7, 3, 1, 14, 2, 0, 12, 10, 13, 11, 5, 4, 8, 9],[6, 3, 5, 2, 12, 11, 0, 1, 13, 14, 8, 10, 7, 9, 4]⟩)]
def path7_28 : List (Audit64.Path (Codec64.parse key7_28).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_28 : Quick64.row (Codec64.parse key7_28).rows (cert7_28.map Prod.fst) path7_28 = true := by decide
theorem pass7_28 : test key7_28 keys8 cert7_28 = true := by decide +kernel
theorem row7_28 : ready key7_28 keys8 := bundle _ _ cert7_28 path7_28 audit7_28 pass7_28
def key7_320 : Key := [0, 0, 4, 0, 5, 1, 1, 133, 1, 133, 134, 1, 133, 134, 0, 4, 7, 8, 0, 5, 9, 10, 1, 4, 133, 134, 135, 136, 0, 6, 10, 0, 6, 9, 14]
def cert7_320 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨414,[1, 0, 10, 5, 3, 4, 11, 7, 8, 6, 2, 12, 9],[1, 0, 10, 4, 5, 3, 9, 7, 8, 12, 2, 6, 11]⟩)]
def path7_320 : List (Audit64.Path (Codec64.parse key7_320).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_320 : Quick64.row (Codec64.parse key7_320).rows (cert7_320.map Prod.fst) path7_320 = true := by decide
theorem pass7_320 : test key7_320 keys8 cert7_320 = true := by decide +kernel
theorem row7_320 : ready key7_320 keys8 := bundle _ _ cert7_320 path7_320 audit7_320 pass7_320
def key7_835 : Key := [1, 1, 1, 131, 0, 0, 0, 7, 0, 8, 9, 0, 7, 8, 0, 5, 6, 11, 1, 9, 131, 132, 1, 10, 131, 132, 139, 0, 4, 1, 7, 15, 131, 132, 139, 140, 1, 8, 15, 131, 132, 139, 140, 142]
def cert7_835 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 4, 13, 7, 12, 9, 8, 3, 5, 10, 1, 2, 11, 6],[1, 11, 12, 8, 2, 9, 14, 4, 7, 6, 10, 13, 5, 3, 0]⟩)]
def path7_835 : List (Audit64.Path (Codec64.parse key7_835).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_835 : Quick64.row (Codec64.parse key7_835).rows (cert7_835.map Prod.fst) path7_835 = true := by decide
theorem pass7_835 : test key7_835 keys8 cert7_835 = true := by decide +kernel
theorem row7_835 : ready key7_835 keys8 := bundle _ _ cert7_835 path7_835 audit7_835 pass7_835
def key7_766 : Key := [1, 0, 4, 1, 5, 130, 1, 5, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 1, 130, 132, 133, 134, 135, 0, 9, 0, 10, 11, 0, 8, 0, 6, 13, 0, 7, 13, 14, 0, 4, 11, 12]
def cert7_766 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨365,[1, 12, 2, 3, 4, 5, 6, 7, 8, 9, 13, 0, 10, 11],[11, 0, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 1, 10]⟩)]
def path7_766 : List (Audit64.Path (Codec64.parse key7_766).rows) := []
theorem audit7_766 : Quick64.row (Codec64.parse key7_766).rows (cert7_766.map Prod.fst) path7_766 = true := by decide
theorem pass7_766 : test key7_766 keys8 cert7_766 = true := by decide +kernel
theorem row7_766 : ready key7_766 keys8 := bundle _ _ cert7_766 path7_766 audit7_766 pass7_766
end Joined64
