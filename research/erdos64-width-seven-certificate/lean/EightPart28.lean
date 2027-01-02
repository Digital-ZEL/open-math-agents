import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_335 : Key := [0, 0, 4, 1, 1, 0, 1, 0, 8, 1, 4, 135, 1, 4, 135, 137, 0, 5, 8, 0, 6, 7, 10, 1, 8, 135, 137, 138, 0, 5, 9, 10, 1, 13, 135, 137, 138, 141]
def cert7_335 : List (Raw64.Move × Ticket) := [
  (⟨3,8192,4,0,1⟩,⟨354,[6, 3, 11, 2, 7, 8, 0, 13, 14, 1, 4, 9, 10, 5, 12],[6, 9, 3, 1, 10, 13, 0, 4, 5, 11, 12, 2, 14, 7, 8]⟩),
  (⟨2,8192,0,0,1⟩,⟨1471,[5, 14, 9, 6, 11, 0, 13, 2, 3, 7, 8, 4, 1, 10, 12],[5, 12, 7, 8, 11, 0, 3, 9, 10, 2, 13, 4, 14, 6, 1]⟩),
  (⟨2,8,0,0,1⟩,⟨1525,[11, 3, 0, 7, 8, 5, 14, 9, 12, 6, 2, 13, 1, 4, 10],[2, 12, 10, 1, 13, 5, 9, 3, 4, 7, 14, 0, 8, 11, 6]⟩),
  (⟨14,8480,10668,1,0⟩,⟨1075,[14, 5, 7, 4, 0, 12, 8, 11, 6, 9, 10, 2, 3, 1, 13],[4, 13, 11, 12, 3, 1, 8, 2, 6, 9, 10, 7, 5, 14, 0]⟩),
  (⟨14,8352,10668,1,0⟩,⟨1075,[14, 5, 8, 4, 0, 12, 7, 11, 6, 9, 10, 2, 3, 1, 13],[4, 13, 11, 12, 3, 1, 8, 6, 2, 9, 10, 7, 5, 14, 0]⟩),
  (⟨14,2088,10668,1,0⟩,⟨1075,[14, 5, 2, 9, 10, 12, 3, 13, 1, 4, 0, 7, 8, 6, 11],[10, 8, 2, 6, 9, 1, 13, 11, 12, 3, 4, 14, 5, 7, 0]⟩),
  (⟨14,2084,10668,1,0⟩,⟨1075,[14, 5, 3, 9, 10, 12, 2, 13, 1, 4, 0, 7, 8, 6, 11],[10, 8, 6, 2, 9, 1, 13, 11, 12, 3, 4, 14, 5, 7, 0]⟩)]
def path7_335 : List (Audit64.Path (Codec64.parse key7_335).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_335 : Quick64.row (Codec64.parse key7_335).rows (cert7_335.map Prod.fst) path7_335 = true := by decide
theorem pass7_335 : test key7_335 keys8 cert7_335 = true := by decide +kernel
theorem row7_335 : ready key7_335 keys8 := bundle _ _ cert7_335 path7_335 audit7_335 pass7_335
def key7_77 : Key := [0, 0, 0, 5, 0, 4, 1, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 4, 1, 4, 1, 7, 134, 135, 136, 137, 0, 6, 8, 9, 0, 5, 10, 11, 0, 5, 6, 7]
def cert7_77 : List (Raw64.Move × Ticket) := [
  (⟨8,512,240,0,1⟩,⟨349,[13, 0, 4, 5, 6, 7, 8, 1, 2, 9, 10, 14, 11, 12, 3],[1, 7, 8, 14, 2, 3, 4, 5, 6, 9, 10, 12, 13, 0, 11]⟩)]
def path7_77 : List (Audit64.Path (Codec64.parse key7_77).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_77 : Quick64.row (Codec64.parse key7_77).rows (cert7_77.map Prod.fst) path7_77 = true := by decide
theorem pass7_77 : test key7_77 keys8 cert7_77 = true := by decide +kernel
theorem row7_77 : ready key7_77 keys8 := bundle _ _ cert7_77 path7_77 audit7_77 pass7_77
def key7_58 : Key := [0, 0, 0, 4, 1, 5, 1, 1, 134, 0, 5, 9, 1, 0, 4, 6, 0, 5, 6, 11, 0, 8, 10, 12, 1, 4, 135]
def cert7_58 : List (Raw64.Move × Ticket) := [
  (⟨4,128,8,0,1⟩,⟨475,[10, 8, 1, 7, 4, 6, 12, 9, 5, 11, 0, 3, 2],[10, 2, 12, 11, 4, 8, 5, 3, 1, 7, 0, 9, 6]⟩),
  (⟨7,0,2232,0,2⟩,⟨868,[0, 12, 13, 7, 9, 4, 10, 6, 3, 5, 11, 8, 1, 2],[0, 12, 13, 8, 5, 9, 7, 3, 11, 4, 6, 10, 1, 2]⟩),
  (⟨5,0,2232,0,2⟩,⟨1338,[7, 1, 4, 10, 5, 2, 11, 12, 13, 0, 9, 8, 6, 3],[9, 1, 5, 13, 2, 4, 12, 0, 11, 10, 3, 6, 7, 8]⟩),
  (⟨4,0,2232,0,2⟩,⟨868,[0, 12, 13, 4, 10, 7, 9, 1, 5, 3, 11, 2, 6, 8],[0, 7, 11, 9, 3, 8, 12, 5, 13, 6, 4, 10, 1, 2]⟩),
  (⟨3,0,2232,0,2⟩,⟨1338,[4, 6, 7, 9, 3, 8, 11, 12, 13, 0, 10, 2, 1, 5],[9, 12, 11, 4, 0, 13, 1, 2, 5, 3, 10, 6, 7, 8]⟩),
  (⟨12,2176,2232,1,1⟩,⟨866,[2, 13, 7, 9, 11, 3, 4, 0, 12, 5, 6, 1, 10, 8],[7, 11, 0, 5, 6, 9, 10, 2, 13, 3, 12, 4, 8, 1]⟩),
  (⟨12,2064,2232,1,1⟩,⟨866,[8, 13, 4, 10, 11, 5, 7, 0, 12, 3, 1, 6, 9, 2],[7, 10, 13, 9, 2, 5, 11, 6, 0, 12, 3, 4, 8, 1]⟩),
  (⟨12,48,2232,1,1⟩,⟨1332,[3, 6, 4, 8, 11, 12, 13, 9, 10, 2, 0, 5, 7, 1],[10, 13, 9, 0, 2, 11, 1, 12, 3, 7, 8, 4, 5, 6]⟩),
  (⟨12,136,2232,1,1⟩,⟨1332,[5, 1, 7, 2, 11, 12, 13, 10, 9, 8, 0, 3, 4, 6],[10, 1, 3, 11, 12, 0, 13, 2, 9, 8, 7, 4, 5, 6]⟩),
  (⟨12,40,2232,1,1⟩,⟨656,[1, 6, 4, 7, 3, 5, 13, 11, 0, 9, 10, 2, 8, 12],[8, 0, 11, 4, 2, 5, 1, 3, 12, 9, 10, 7, 13, 6]⟩),
  (⟨11,0,2232,0,2⟩,⟨1488,[12, 13, 1, 6, 11, 2, 8, 3, 5, 9, 10, 0, 4, 7],[11, 2, 5, 7, 12, 8, 3, 13, 6, 9, 10, 4, 0, 1]⟩),
  (⟨12,2048,2232,1,2⟩,⟨29,[0, 12, 1, 6, 2, 8, 9, 10, 11, 13, 14, 3, 5, 4, 7],[0, 2, 4, 11, 13, 12, 3, 14, 5, 6, 7, 8, 1, 9, 10]⟩),
  (⟨12,128,2232,1,2⟩,⟨1252,[3, 2, 9, 4, 10, 13, 14, 6, 5, 8, 11, 12, 1, 0, 7],[13, 12, 1, 0, 3, 8, 7, 14, 9, 2, 4, 10, 11, 5, 6]⟩),
  (⟨12,32,2232,1,2⟩,⟨811,[6, 3, 10, 7, 13, 14, 12, 9, 0, 5, 11, 2, 8, 4, 1],[8, 14, 11, 1, 13, 9, 0, 3, 12, 7, 2, 10, 6, 4, 5]⟩),
  (⟨12,16,2232,1,2⟩,⟨1252,[5, 8, 10, 7, 9, 13, 14, 1, 3, 2, 11, 12, 6, 0, 4],[13, 7, 9, 8, 14, 0, 12, 3, 1, 4, 2, 10, 11, 5, 6]⟩),
  (⟨12,8,2232,1,2⟩,⟨811,[1, 5, 9, 4, 13, 14, 12, 10, 0, 3, 11, 8, 2, 7, 6],[8, 0, 12, 9, 3, 1, 14, 13, 11, 2, 7, 10, 6, 4, 5]⟩)]
def path7_58 : List (Audit64.Path (Codec64.parse key7_58).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_58 : Quick64.row (Codec64.parse key7_58).rows (cert7_58.map Prod.fst) path7_58 = true := by decide
theorem pass7_58 : test key7_58 keys8 cert7_58 = true := by decide +kernel
theorem row7_58 : ready key7_58 keys8 := bundle _ _ cert7_58 path7_58 audit7_58 pass7_58
def key7_349 : Key := [0, 0, 4, 1, 1, 1, 1, 0, 0, 4, 5, 10, 0, 6, 10, 1, 4, 0, 5, 6, 7, 1, 10, 139, 0, 8, 9, 12]
def cert7_349 : List (Raw64.Move × Ticket) := [
  (⟨2,512,0,0,0⟩,⟨1594,[11, 3, 9, 0, 2, 12, 8, 4, 5, 6, 10, 7, 1],[3, 12, 4, 1, 7, 8, 9, 11, 6, 2, 10, 0, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨530,[8, 12, 6, 11, 13, 9, 2, 10, 3, 1, 0, 4, 5, 7],[10, 9, 6, 8, 11, 12, 2, 13, 0, 5, 7, 3, 1, 4]⟩)]
def path7_349 : List (Audit64.Path (Codec64.parse key7_349).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_349 : Quick64.row (Codec64.parse key7_349).rows (cert7_349.map Prod.fst) path7_349 = true := by decide
theorem pass7_349 : test key7_349 keys8 cert7_349 = true := by decide +kernel
theorem row7_349 : ready key7_349 keys8 := bundle _ _ cert7_349 path7_349 audit7_349 pass7_349
def key7_785 : Key := [1, 1, 0, 0, 4, 6, 0, 6, 0, 5, 0, 7, 9, 1, 1, 8, 1, 10, 0, 9, 1, 8, 14, 0, 6, 11, 14]
def cert7_785 : List (Raw64.Move × Ticket) := [
  (⟨11,1,0,0,0⟩,⟨1025,[11, 0, 6, 10, 1, 5, 4, 9, 3, 8, 2, 12, 7],[1, 4, 10, 8, 6, 5, 2, 12, 9, 7, 3, 0, 11]⟩),
  (⟨11,0,0,0,1⟩,⟨398,[4, 11, 12, 6, 2, 10, 3, 5, 9, 0, 1, 8, 13, 7],[9, 10, 4, 6, 0, 7, 3, 13, 11, 8, 5, 1, 2, 12]⟩)]
def path7_785 : List (Audit64.Path (Codec64.parse key7_785).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_785 : Quick64.row (Codec64.parse key7_785).rows (cert7_785.map Prod.fst) path7_785 = true := by decide
theorem pass7_785 : test key7_785 keys8 cert7_785 = true := by decide +kernel
theorem row7_785 : ready key7_785 keys8 := bundle _ _ cert7_785 path7_785 audit7_785 pass7_785
def key7_703 : Key := [1, 0, 1, 0, 5, 0, 0, 8, 0, 8, 9, 1, 5, 0, 4, 6, 7, 0, 5, 6, 8, 1, 7, 132, 137, 1, 9, 140, 1, 10, 140, 141]
def cert7_703 : List (Raw64.Move × Ticket) := [
  (⟨2,1,0,0,0⟩,⟨1212,[10, 5, 6, 1, 11, 12, 2, 9, 4, 3, 8, 0, 7],[11, 3, 6, 9, 8, 1, 2, 12, 10, 7, 0, 4, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨1341,[10, 2, 7, 0, 13, 5, 6, 3, 9, 11, 12, 1, 4, 8],[3, 11, 1, 7, 12, 5, 6, 2, 13, 8, 0, 9, 10, 4]⟩)]
def path7_703 : List (Audit64.Path (Codec64.parse key7_703).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_703 : Quick64.row (Codec64.parse key7_703).rows (cert7_703.map Prod.fst) path7_703 = true := by decide
theorem pass7_703 : test key7_703 keys8 cert7_703 = true := by decide +kernel
theorem row7_703 : ready key7_703 keys8 := bundle _ _ cert7_703 path7_703 audit7_703 pass7_703
def key7_394 : Key := [0, 0, 4, 1, 5, 1, 4, 132, 0, 0, 8, 1, 132, 133, 1, 132, 133, 136, 0, 8, 1, 8, 9, 132, 133, 0, 10, 11, 12, 0, 4, 5, 12, 1, 9]
def cert7_394 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨1204,[6, 5, 9, 8, 10, 7, 4, 12, 2, 3, 11, 0, 1],[11, 12, 8, 9, 6, 1, 0, 5, 3, 2, 4, 10, 7]⟩),
  (⟨9,64,0,0,0⟩,⟨1204,[7, 5, 9, 8, 10, 6, 4, 12, 2, 3, 11, 0, 1],[11, 12, 8, 9, 6, 1, 5, 0, 3, 2, 4, 10, 7]⟩),
  (⟨9,0,0,0,1⟩,⟨468,[0, 1, 5, 9, 12, 13, 4, 8, 6, 7, 2, 3, 11, 10],[0, 1, 10, 11, 6, 2, 8, 9, 7, 3, 13, 12, 4, 5]⟩)]
def path7_394 : List (Audit64.Path (Codec64.parse key7_394).rows) := [⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_394 : Quick64.row (Codec64.parse key7_394).rows (cert7_394.map Prod.fst) path7_394 = true := by decide
theorem pass7_394 : test key7_394 keys8 cert7_394 = true := by decide +kernel
theorem row7_394 : ready key7_394 keys8 := bundle _ _ cert7_394 path7_394 audit7_394 pass7_394
def key7_126 : Key := [0, 0, 1, 0, 5, 0, 6, 1, 5, 1, 5, 135, 0, 7, 8, 1, 4, 135, 136, 1, 135, 136, 138, 1, 4, 138, 0, 7, 11, 13, 0, 4, 8, 13]
def cert7_126 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1565,[8, 2, 13, 1, 0, 10, 3, 4, 9, 5, 6, 12, 7, 11],[4, 3, 1, 6, 7, 9, 10, 12, 0, 8, 5, 13, 11, 2]⟩)]
def path7_126 : List (Audit64.Path (Codec64.parse key7_126).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_126 : Quick64.row (Codec64.parse key7_126).rows (cert7_126.map Prod.fst) path7_126 = true := by decide
theorem pass7_126 : test key7_126 keys8 cert7_126 = true := by decide +kernel
theorem row7_126 : ready key7_126 keys8 := bundle _ _ cert7_126 path7_126 audit7_126 pass7_126
def key7_532 : Key := [0, 1, 1, 131, 1, 1, 4, 131, 132, 0, 4, 5, 0, 4, 7, 1, 131, 132, 134, 0, 10, 0, 9, 12, 0, 6, 8, 1, 13, 131, 137, 0, 11, 12, 14]
def cert7_532 : List (Raw64.Move × Ticket) := [
  (⟨4,2048,0,0,0⟩,⟨771,[4, 2, 12, 1, 10, 5, 7, 6, 11, 9, 0, 3, 8],[10, 3, 1, 11, 0, 5, 7, 6, 12, 9, 4, 8, 2]⟩),
  (⟨4,0,0,0,1⟩,⟨1425,[11, 9, 5, 2, 10, 1, 12, 6, 0, 8, 13, 7, 3, 4],[8, 5, 3, 12, 13, 2, 7, 11, 9, 1, 4, 0, 6, 10]⟩)]
def path7_532 : List (Audit64.Path (Codec64.parse key7_532).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_532 : Quick64.row (Codec64.parse key7_532).rows (cert7_532.map Prod.fst) path7_532 = true := by decide
theorem pass7_532 : test key7_532 keys8 cert7_532 = true := by decide +kernel
theorem row7_532 : ready key7_532 keys8 := bundle _ _ cert7_532 path7_532 audit7_532 pass7_532
def key7_124 : Key := [0, 0, 1, 0, 4, 6, 1, 132, 1, 132, 134, 1, 132, 134, 135, 0, 5, 6, 0, 4, 11, 0, 4, 5, 8, 0, 7, 9, 10, 1, 5, 132, 134, 135, 136, 1, 12]
def cert7_124 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨816,[7, 12, 8, 3, 13, 4, 1, 5, 6, 9, 10, 0, 11, 2],[11, 6, 13, 3, 5, 7, 8, 0, 2, 9, 10, 12, 1, 4]⟩)]
def path7_124 : List (Audit64.Path (Codec64.parse key7_124).rows) := [⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_124 : Quick64.row (Codec64.parse key7_124).rows (cert7_124.map Prod.fst) path7_124 = true := by decide
theorem pass7_124 : test key7_124 keys8 cert7_124 = true := by decide +kernel
theorem row7_124 : ready key7_124 keys8 := bundle _ _ cert7_124 path7_124 audit7_124 pass7_124
def key7_548 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 0, 4, 5, 1, 4, 10, 0, 4, 9, 0, 6, 9, 0, 7, 9, 13, 0, 5, 8, 12]
def cert7_548 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨566,[11, 8, 0, 6, 5, 2, 3, 1, 4, 9, 10, 7, 12],[2, 7, 5, 6, 8, 4, 3, 11, 1, 9, 10, 0, 12]⟩)]
def path7_548 : List (Audit64.Path (Codec64.parse key7_548).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_548 : Quick64.row (Codec64.parse key7_548).rows (cert7_548.map Prod.fst) path7_548 = true := by decide
theorem pass7_548 : test key7_548 keys8 cert7_548 = true := by decide +kernel
theorem row7_548 : ready key7_548 keys8 := bundle _ _ cert7_548 path7_548 audit7_548 pass7_548
def key7_877 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 7, 12, 0, 5, 13, 14, 0, 6, 12, 0, 8, 13, 16]
def cert7_877 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨331,[7, 9, 2, 3, 6, 5, 10, 12, 11, 13, 8, 14, 1, 4, 0],[14, 12, 2, 3, 13, 5, 4, 0, 10, 1, 6, 8, 7, 9, 11]⟩)]
def path7_877 : List (Audit64.Path (Codec64.parse key7_877).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_877 : Quick64.row (Codec64.parse key7_877).rows (cert7_877.map Prod.fst) path7_877 = true := by decide
theorem pass7_877 : test key7_877 keys8 cert7_877 = true := by decide +kernel
theorem row7_877 : ready key7_877 keys8 := bundle _ _ cert7_877 path7_877 audit7_877 pass7_877
end Joined64
