import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_105 : Key := [0, 0, 0, 5, 1, 1, 133, 0, 5, 0, 6, 7, 8, 1, 4, 1, 4, 1, 6, 133, 134, 1, 133, 134, 139, 0, 4, 9, 0, 5, 9, 14, 1, 15]
def cert7_105 : List (Raw64.Move × Ticket) := [
  (⟨7,256,24,0,1⟩,⟨1105,[10, 6, 0, 11, 12, 8, 7, 14, 9, 2, 1, 13, 5, 3, 4],[2, 10, 9, 13, 14, 12, 1, 6, 5, 8, 0, 3, 4, 11, 7]⟩),
  (⟨7,1024,24,0,1⟩,⟨800,[12, 13, 1, 9, 3, 4, 7, 0, 11, 2, 10, 6, 5, 8, 14],[7, 2, 9, 4, 5, 12, 11, 6, 13, 3, 10, 8, 0, 1, 14]⟩),
  (⟨10,8192,920,0,1⟩,⟨1069,[0, 7, 8, 2, 3, 4, 1, 12, 5, 13, 14, 9, 10, 11, 6],[0, 6, 3, 4, 5, 8, 14, 1, 2, 11, 12, 13, 7, 9, 10]⟩),
  (⟨9,8192,408,0,1⟩,⟨1563,[14, 13, 10, 6, 0, 2, 3, 4, 1, 12, 9, 11, 7, 8, 5],[4, 8, 5, 6, 7, 14, 3, 12, 13, 10, 2, 11, 9, 1, 0]⟩),
  (⟨8,1024,152,0,1⟩,⟨946,[1, 3, 4, 12, 2, 13, 9, 6, 0, 14, 5, 8, 10, 7, 11],[8, 0, 4, 1, 2, 10, 7, 13, 11, 6, 12, 14, 3, 5, 9]⟩)]
def path7_105 : List (Audit64.Path (Codec64.parse key7_105).rows) := [⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_105 : Quick64.row (Codec64.parse key7_105).rows (cert7_105.map Prod.fst) path7_105 = true := by decide
theorem pass7_105 : test key7_105 keys8 cert7_105 = true := by decide +kernel
theorem row7_105 : ready key7_105 keys8 := bundle _ _ cert7_105 path7_105 audit7_105 pass7_105
def key7_19 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 4, 133, 134, 135, 1, 5, 133, 134, 135, 139, 0, 4, 5, 7, 0, 4, 8, 12, 0, 5, 9, 12]
def cert7_19 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨694,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[13, 10, 9, 1, 14, 5, 0, 6, 11, 7, 4, 12, 8, 3, 2],[6, 3, 14, 13, 10, 5, 7, 9, 12, 2, 1, 8, 11, 0, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[13, 10, 9, 1, 14, 5, 0, 7, 11, 6, 4, 12, 8, 3, 2],[6, 3, 14, 13, 10, 5, 9, 7, 12, 2, 1, 8, 11, 0, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[1, 0, 7, 10, 9, 13, 6, 8, 3, 5, 14, 11, 2, 12, 4],[1, 0, 12, 8, 14, 9, 6, 2, 7, 4, 3, 11, 13, 5, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[1, 0, 6, 10, 9, 13, 7, 8, 3, 5, 14, 11, 2, 12, 4],[1, 0, 12, 8, 14, 9, 2, 6, 7, 4, 3, 11, 13, 5, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨95,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨95,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨374,[13, 2, 6, 1, 12, 10, 4, 0, 8, 3, 7, 11, 14, 9, 5],[7, 3, 1, 9, 6, 14, 2, 10, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,672,1784,1,0⟩,⟨993,[13, 10, 6, 4, 14, 1, 11, 5, 12, 2, 9, 8, 7, 0, 3],[13, 5, 9, 14, 3, 7, 2, 12, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1120,1784,1,0⟩,⟨374,[13, 2, 7, 1, 12, 10, 4, 0, 8, 3, 6, 11, 14, 9, 5],[7, 3, 1, 9, 6, 14, 10, 2, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,608,1784,1,0⟩,⟨993,[13, 10, 7, 4, 14, 1, 11, 5, 12, 2, 9, 8, 6, 0, 3],[13, 5, 9, 14, 3, 7, 12, 2, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1168,1784,1,0⟩,⟨993,[12, 9, 6, 5, 14, 0, 11, 4, 13, 2, 10, 8, 7, 1, 3],[5, 13, 9, 14, 7, 3, 2, 12, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,656,1784,1,0⟩,⟨374,[12, 2, 6, 0, 13, 9, 5, 1, 8, 3, 7, 11, 14, 10, 4],[3, 7, 1, 9, 14, 6, 2, 10, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1104,1784,1,0⟩,⟨993,[12, 9, 7, 5, 14, 0, 11, 4, 13, 2, 10, 8, 6, 1, 3],[5, 13, 9, 14, 7, 3, 12, 2, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,592,1784,1,0⟩,⟨374,[12, 2, 7, 0, 13, 9, 5, 1, 8, 3, 6, 11, 14, 10, 4],[3, 7, 1, 9, 14, 6, 10, 2, 8, 5, 13, 11, 0, 4, 12]⟩)]
def path7_19 : List (Audit64.Path (Codec64.parse key7_19).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_19 : Quick64.row (Codec64.parse key7_19).rows (cert7_19.map Prod.fst) path7_19 = true := by decide
theorem pass7_19 : test key7_19 keys8 cert7_19 = true := by decide +kernel
theorem row7_19 : ready key7_19 keys8 := bundle _ _ cert7_19 path7_19 audit7_19 pass7_19
def key7_712 : Key := [1, 0, 1, 1, 1, 133, 0, 0, 7, 8, 9, 1, 0, 4, 5, 0, 6, 9, 12, 0, 5, 9, 0, 5, 11, 14]
def cert7_712 : List (Raw64.Move × Ticket) := [
  (⟨2,128,1,0,1⟩,⟨1674,[3, 4, 10, 11, 9, 8, 7, 5, 1, 2, 6, 12, 0],[12, 8, 9, 0, 1, 7, 10, 6, 5, 4, 2, 3, 11]⟩),
  (⟨7,0,157,0,2⟩,⟨571,[7, 11, 10, 0, 12, 13, 1, 9, 5, 3, 4, 6, 2, 8],[3, 6, 12, 9, 10, 8, 11, 0, 13, 7, 2, 1, 4, 5]⟩),
  (⟨4,0,157,0,2⟩,⟨357,[9, 6, 2, 8, 1, 3, 11, 12, 13, 10, 4, 5, 7, 0],[13, 4, 2, 5, 10, 11, 1, 12, 3, 0, 9, 6, 7, 8]⟩),
  (⟨3,0,157,0,2⟩,⟨357,[9, 6, 2, 8, 1, 4, 11, 12, 13, 10, 3, 5, 7, 0],[13, 4, 2, 10, 5, 11, 1, 12, 3, 0, 9, 6, 7, 8]⟩),
  (⟨2,0,157,0,2⟩,⟨1564,[7, 12, 13, 1, 6, 8, 0, 3, 4, 2, 10, 5, 11, 9],[6, 3, 9, 7, 8, 11, 4, 0, 5, 13, 10, 12, 1, 2]⟩),
  (⟨0,0,157,0,2⟩,⟨1728,[3, 4, 6, 0, 8, 1, 2, 11, 10, 7, 12, 13, 5, 9],[3, 5, 6, 0, 1, 12, 2, 9, 4, 13, 8, 7, 10, 11]⟩),
  (⟨12,20,157,1,1⟩,⟨1882,[2, 0, 4, 7, 3, 6, 9, 12, 10, 1, 8, 5, 11, 13],[1, 9, 0, 4, 2, 11, 5, 3, 10, 6, 8, 12, 7, 13]⟩),
  (⟨12,12,157,1,1⟩,⟨1882,[2, 0, 3, 7, 4, 6, 9, 12, 10, 1, 8, 5, 11, 13],[1, 9, 0, 2, 4, 11, 5, 3, 10, 6, 8, 12, 7, 13]⟩),
  (⟨12,128,157,1,2⟩,⟨516,[1, 8, 10, 7, 2, 3, 4, 9, 6, 0, 11, 12, 5, 13, 14],[9, 0, 4, 5, 6, 12, 8, 3, 1, 7, 2, 10, 11, 13, 14]⟩),
  (⟨12,16,157,1,2⟩,⟨705,[12, 2, 8, 6, 9, 5, 13, 14, 4, 1, 0, 7, 10, 3, 11],[10, 9, 1, 13, 8, 5, 3, 11, 2, 4, 12, 14, 0, 6, 7]⟩),
  (⟨12,8,157,1,2⟩,⟨705,[12, 2, 8, 6, 9, 5, 13, 14, 3, 1, 0, 7, 10, 4, 11],[10, 9, 1, 8, 13, 5, 3, 11, 2, 4, 12, 14, 0, 6, 7]⟩),
  (⟨12,4,157,1,2⟩,⟨1678,[3, 4, 5, 10, 6, 1, 11, 12, 0, 13, 14, 9, 7, 2, 8],[8, 5, 13, 0, 1, 2, 4, 12, 14, 11, 3, 6, 7, 9, 10]⟩),
  (⟨12,1,157,1,2⟩,⟨624,[11, 10, 0, 13, 14, 2, 3, 4, 5, 7, 8, 6, 1, 12, 9],[2, 12, 5, 6, 7, 8, 11, 9, 10, 14, 1, 0, 13, 3, 4]⟩)]
def path7_712 : List (Audit64.Path (Codec64.parse key7_712).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_712 : Quick64.row (Codec64.parse key7_712).rows (cert7_712.map Prod.fst) path7_712 = true := by decide
theorem pass7_712 : test key7_712 keys8 cert7_712 = true := by decide +kernel
theorem row7_712 : ready key7_712 keys8 := bundle _ _ cert7_712 path7_712 audit7_712 pass7_712
def key7_211 : Key := [0, 0, 1, 4, 1, 4, 0, 4, 5, 0, 8, 0, 5, 0, 1, 9, 1, 5, 10, 0, 9, 10, 11, 1, 11, 138, 1, 11, 138, 141]
def cert7_211 : List (Raw64.Move × Ticket) := [
  (⟨9,256,0,0,0⟩,⟨878,[7, 8, 2, 3, 11, 12, 4, 1, 0, 9, 5, 10, 6],[8, 7, 2, 3, 6, 10, 12, 0, 1, 9, 11, 4, 5]⟩),
  (⟨9,0,0,0,1⟩,⟨1743,[11, 12, 13, 7, 4, 9, 5, 2, 3, 6, 1, 10, 8, 0],[13, 10, 7, 8, 4, 6, 9, 3, 12, 5, 11, 0, 1, 2]⟩)]
def path7_211 : List (Audit64.Path (Codec64.parse key7_211).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_211 : Quick64.row (Codec64.parse key7_211).rows (cert7_211.map Prod.fst) path7_211 = true := by decide
theorem pass7_211 : test key7_211 keys8 cert7_211 = true := by decide +kernel
theorem row7_211 : ready key7_211 keys8 := bundle _ _ cert7_211 path7_211 audit7_211 pass7_211
def key7_732 : Key := [1, 0, 1, 5, 130, 1, 0, 0, 8, 0, 5, 1, 10, 0, 8, 10, 1, 9, 0, 7, 12, 13, 1, 8, 0, 4, 5, 9]
def cert7_732 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨1541,[7, 2, 6, 0, 1, 9, 10, 5, 3, 12, 11, 4, 8],[3, 4, 1, 8, 11, 7, 2, 0, 12, 5, 6, 10, 9]⟩),
  (⟨9,0,0,0,1⟩,⟨67,[10, 12, 6, 3, 8, 11, 0, 2, 13, 9, 5, 1, 7, 4],[6, 11, 7, 3, 13, 10, 2, 12, 4, 9, 0, 5, 1, 8]⟩)]
def path7_732 : List (Audit64.Path (Codec64.parse key7_732).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_732 : Quick64.row (Codec64.parse key7_732).rows (cert7_732.map Prod.fst) path7_732 = true := by decide
theorem pass7_732 : test key7_732 keys8 cert7_732 = true := by decide +kernel
theorem row7_732 : ready key7_732 keys8 := bundle _ _ cert7_732 path7_732 audit7_732 pass7_732
def key7_615 : Key := [1, 0, 0, 0, 6, 0, 5, 7, 0, 1, 8, 1, 9, 1, 9, 0, 5, 6, 9, 1, 5, 130, 1, 6, 0, 4, 7, 14]
def cert7_615 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨869,[2, 6, 0, 12, 9, 11, 4, 5, 1, 3, 10, 13, 7, 8],[2, 8, 0, 9, 6, 7, 1, 12, 13, 4, 10, 5, 3, 11]⟩)]
def path7_615 : List (Audit64.Path (Codec64.parse key7_615).rows) := [⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_615 : Quick64.row (Codec64.parse key7_615).rows (cert7_615.map Prod.fst) path7_615 = true := by decide
theorem pass7_615 : test key7_615 keys8 cert7_615 = true := by decide +kernel
theorem row7_615 : ready key7_615 keys8 := bundle _ _ cert7_615 path7_615 audit7_615 pass7_615
def key7_300 : Key := [0, 0, 4, 0, 4, 5, 1, 0, 0, 7, 1, 0, 9, 10, 1, 4, 8, 133, 1, 5, 8, 133, 0, 6, 8, 11, 1, 9, 133]
def cert7_300 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨806,[8, 11, 4, 9, 3, 2, 6, 10, 12, 1, 5, 0, 7],[11, 9, 5, 4, 2, 10, 6, 12, 0, 3, 7, 1, 8]⟩)]
def path7_300 : List (Audit64.Path (Codec64.parse key7_300).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_300 : Quick64.row (Codec64.parse key7_300).rows (cert7_300.map Prod.fst) path7_300 = true := by decide
theorem pass7_300 : test key7_300 keys8 cert7_300 = true := by decide +kernel
theorem row7_300 : ready key7_300 keys8 := bundle _ _ cert7_300 path7_300 audit7_300 pass7_300
def key7_47 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 5, 1, 4, 134, 0, 1, 10, 134, 1, 10, 134, 0, 5, 7, 9, 0, 4, 6, 10]
def cert7_47 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1218,[4, 9, 3, 1, 0, 5, 7, 8, 11, 6, 10, 2],[4, 3, 11, 2, 0, 5, 9, 6, 7, 1, 10, 8]⟩)]
def path7_47 : List (Audit64.Path (Codec64.parse key7_47).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_47 : Quick64.row (Codec64.parse key7_47).rows (cert7_47.map Prod.fst) path7_47 = true := by decide
theorem pass7_47 : test key7_47 keys8 cert7_47 = true := by decide +kernel
theorem row7_47 : ready key7_47 keys8 := bundle _ _ cert7_47 path7_47 audit7_47 pass7_47
def key7_440 : Key := [0, 1, 0, 4, 0, 1, 4, 7, 0, 0, 9, 1, 10, 131, 134, 1, 9, 131, 134, 137, 1, 6, 131, 134, 137, 138, 1, 7, 0, 4, 9, 10, 0, 5, 6, 7]
def cert7_440 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨1227,[9, 5, 6, 11, 3, 1, 2, 7, 8, 4, 0, 10, 12],[10, 5, 6, 4, 9, 1, 2, 7, 8, 0, 11, 3, 12]⟩),
  (⟨4,0,0,0,1⟩,⟨92,[11, 2, 5, 6, 0, 12, 13, 10, 7, 8, 3, 9, 1, 4],[4, 12, 1, 10, 13, 2, 3, 8, 9, 11, 7, 0, 5, 6]⟩)]
def path7_440 : List (Audit64.Path (Codec64.parse key7_440).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_440 : Quick64.row (Codec64.parse key7_440).rows (cert7_440.map Prod.fst) path7_440 = true := by decide
theorem pass7_440 : test key7_440 keys8 cert7_440 = true := by decide +kernel
theorem row7_440 : ready key7_440 keys8 := bundle _ _ cert7_440 path7_440 audit7_440 pass7_440
def key7_11 : Key := [0, 0, 0, 1, 0, 6, 1, 4, 1, 135, 1, 5, 135, 136, 0, 4, 7, 0, 5, 10, 12, 0, 5, 6, 9, 1, 8, 135, 136, 137, 1, 8, 135, 136, 137, 141, 1, 4, 6, 135, 136, 137, 141, 142]
def cert7_11 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1450,[3, 14, 2, 0, 9, 10, 13, 5, 1, 7, 11, 12, 4, 8, 6],[3, 8, 2, 0, 12, 7, 14, 9, 13, 4, 5, 10, 11, 6, 1]⟩)]
def path7_11 : List (Audit64.Path (Codec64.parse key7_11).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_11 : Quick64.row (Codec64.parse key7_11).rows (cert7_11.map Prod.fst) path7_11 = true := by decide
theorem pass7_11 : test key7_11 keys8 cert7_11 = true := by decide +kernel
theorem row7_11 : ready key7_11 keys8 := bundle _ _ cert7_11 path7_11 audit7_11 pass7_11
def key7_308 : Key := [0, 0, 4, 0, 4, 5, 1, 4, 1, 0, 0, 9, 0, 9, 10, 0, 8, 1, 6, 12, 133, 1, 5, 12, 133, 139, 1, 9, 133, 139, 140, 1, 10, 133, 139, 140, 141, 1, 11, 133, 139, 140, 141, 142]
def cert7_308 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨736,[2, 3, 5, 6, 7, 0, 1, 10, 11, 12, 13, 4, 8, 9],[5, 6, 0, 1, 11, 2, 3, 4, 12, 13, 7, 8, 9, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨1869,[10, 11, 12, 13, 4, 0, 2, 8, 3, 5, 6, 7, 9, 14, 1],[5, 14, 6, 8, 4, 9, 10, 11, 7, 12, 0, 1, 2, 3, 13]⟩)]
def path7_308 : List (Audit64.Path (Codec64.parse key7_308).rows) := []
theorem audit7_308 : Quick64.row (Codec64.parse key7_308).rows (cert7_308.map Prod.fst) path7_308 = true := by decide
theorem pass7_308 : test key7_308 keys8 cert7_308 = true := by decide +kernel
theorem row7_308 : ready key7_308 keys8 := bundle _ _ cert7_308 path7_308 audit7_308 pass7_308
def key7_830 : Key := [1, 1, 1, 130, 0, 5, 0, 4, 1, 130, 132, 1, 130, 132, 135, 0, 7, 0, 8, 11, 0, 11, 12, 0, 8, 9, 10, 0, 6, 13, 1, 7, 15, 130, 132, 135, 136]
def cert7_830 : List (Raw64.Move × Ticket) := [
  (⟨12,2,0,0,0⟩,⟨1356,[1, 3, 10, 12, 11, 4, 7, 8, 0, 5, 6, 9, 2],[8, 0, 12, 1, 5, 9, 10, 6, 7, 11, 2, 4, 3]⟩),
  (⟨12,0,0,0,1⟩,⟨1284,[13, 3, 2, 11, 4, 1, 9, 5, 6, 12, 0, 8, 7, 10],[10, 5, 2, 1, 4, 7, 8, 12, 11, 6, 13, 3, 9, 0]⟩)]
def path7_830 : List (Audit64.Path (Codec64.parse key7_830).rows) := []
theorem audit7_830 : Quick64.row (Codec64.parse key7_830).rows (cert7_830.map Prod.fst) path7_830 = true := by decide
theorem pass7_830 : test key7_830 keys8 cert7_830 = true := by decide +kernel
theorem row7_830 : ready key7_830 keys8 := bundle _ _ cert7_830 path7_830 audit7_830 pass7_830
def key7_562 : Key := [0, 1, 4, 0, 0, 5, 0, 6, 7, 0, 0, 9, 1, 8, 131, 1, 6, 131, 137, 1, 6, 131, 137, 138, 0, 7, 9, 10, 1, 4, 9, 131, 137, 138, 139, 1, 4, 10, 131, 137, 138, 139, 141]
def cert7_562 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1877,[8, 9, 7, 11, 12, 10, 3, 0, 13, 2, 4, 5, 6, 1],[7, 13, 9, 6, 10, 11, 12, 2, 0, 1, 5, 3, 4, 8]⟩)]
def path7_562 : List (Audit64.Path (Codec64.parse key7_562).rows) := []
theorem audit7_562 : Quick64.row (Codec64.parse key7_562).rows (cert7_562.map Prod.fst) path7_562 = true := by decide
theorem pass7_562 : test key7_562 keys8 cert7_562 = true := by decide +kernel
theorem row7_562 : ready key7_562 keys8 := bundle _ _ cert7_562 path7_562 audit7_562 pass7_562
end Joined64
