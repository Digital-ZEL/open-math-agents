import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_714 : Key := [1, 0, 1, 1, 5, 1, 5, 133, 1, 5, 133, 134, 0, 1, 133, 134, 135, 0, 11, 0, 4, 10, 1, 0, 6, 12, 13, 0, 10, 14, 0, 10, 12, 16]
def cert7_714 : List (Raw64.Move × Ticket) := [
  (⟨2,1032,1,0,0⟩,⟨1055,[2, 10, 12, 13, 1, 6, 8, 3, 11, 7, 0, 9, 4, 5],[10, 4, 0, 7, 12, 13, 5, 9, 6, 11, 1, 8, 2, 3]⟩),
  (⟨2,1040,1,0,0⟩,⟨1055,[2, 10, 12, 13, 1, 6, 8, 4, 11, 7, 0, 9, 3, 5],[10, 4, 0, 12, 7, 13, 5, 9, 6, 11, 1, 8, 2, 3]⟩),
  (⟨2,1056,1,0,0⟩,⟨1055,[2, 10, 12, 13, 1, 6, 8, 5, 11, 7, 0, 9, 3, 4],[10, 4, 0, 12, 13, 7, 5, 9, 6, 11, 1, 8, 2, 3]⟩),
  (⟨0,136,0,0,0⟩,⟨1054,[8, 7, 0, 11, 13, 6, 1, 2, 10, 12, 4, 5, 9, 3],[2, 6, 7, 13, 10, 11, 5, 1, 0, 12, 8, 3, 9, 4]⟩),
  (⟨0,144,0,0,0⟩,⟨1054,[8, 7, 0, 11, 13, 6, 1, 2, 10, 12, 3, 5, 9, 4],[2, 6, 7, 10, 13, 11, 5, 1, 0, 12, 8, 3, 9, 4]⟩),
  (⟨0,160,0,0,0⟩,⟨1054,[8, 7, 0, 11, 13, 6, 1, 2, 10, 12, 3, 4, 9, 5],[2, 6, 7, 10, 11, 13, 5, 1, 0, 12, 8, 3, 9, 4]⟩),
  (⟨5,1024,29,0,1⟩,⟨859,[6, 2, 14, 12, 13, 1, 11, 5, 9, 8, 0, 10, 7, 3, 4],[10, 5, 1, 13, 14, 7, 0, 12, 9, 8, 11, 6, 3, 4, 2]⟩),
  (⟨4,1024,13,0,1⟩,⟨1278,[14, 11, 10, 9, 8, 7, 4, 6, 3, 12, 1, 2, 5, 0, 13],[13, 10, 11, 8, 6, 12, 7, 5, 4, 3, 2, 1, 9, 14, 0]⟩),
  (⟨3,1024,5,0,1⟩,⟨269,[6, 8, 10, 12, 9, 2, 7, 4, 5, 0, 11, 13, 14, 3, 1],[9, 14, 5, 13, 7, 8, 0, 6, 1, 4, 2, 10, 3, 11, 12]⟩),
  (⟨2,1024,1,0,1⟩,⟨1635,[0, 10, 11, 6, 13, 7, 14, 2, 3, 4, 5, 8, 1, 9, 12],[0, 12, 7, 8, 9, 10, 3, 5, 11, 13, 1, 2, 14, 4, 6]⟩),
  (⟨2,8,1,0,1⟩,⟨121,[6, 8, 12, 14, 7, 9, 2, 0, 13, 10, 11, 3, 4, 5, 1],[7, 14, 6, 11, 12, 13, 0, 4, 1, 5, 9, 10, 2, 8, 3]⟩),
  (⟨2,16,1,0,1⟩,⟨121,[6, 8, 12, 14, 7, 9, 2, 0, 13, 10, 11, 4, 3, 5, 1],[7, 14, 6, 12, 11, 13, 0, 4, 1, 5, 9, 10, 2, 8, 3]⟩),
  (⟨2,32,1,0,1⟩,⟨121,[6, 8, 12, 14, 7, 9, 2, 0, 13, 10, 11, 5, 3, 4, 1],[7, 14, 6, 12, 13, 11, 0, 4, 1, 5, 9, 10, 2, 8, 3]⟩),
  (⟨0,8,0,0,1⟩,⟨1608,[10, 4, 5, 12, 13, 11, 3, 6, 8, 1, 9, 2, 0, 14, 7],[12, 9, 11, 6, 1, 2, 7, 14, 8, 10, 0, 5, 3, 4, 13]⟩),
  (⟨0,16,0,0,1⟩,⟨1608,[10, 3, 5, 12, 13, 11, 4, 6, 8, 1, 9, 2, 0, 14, 7],[12, 9, 11, 1, 6, 2, 7, 14, 8, 10, 0, 5, 3, 4, 13]⟩),
  (⟨0,32,0,0,1⟩,⟨1608,[10, 3, 4, 12, 13, 11, 5, 6, 8, 1, 9, 2, 0, 14, 7],[12, 9, 11, 1, 2, 6, 7, 14, 8, 10, 0, 5, 3, 4, 13]⟩),
  (⟨0,128,0,0,1⟩,⟨114,[6, 8, 9, 10, 13, 2, 14, 1, 0, 11, 7, 12, 3, 4, 5],[8, 7, 5, 12, 13, 14, 0, 10, 1, 2, 3, 9, 11, 4, 6]⟩)]
def path7_714 : List (Audit64.Path (Codec64.parse key7_714).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_714 : Quick64.row (Codec64.parse key7_714).rows (cert7_714.map Prod.fst) path7_714 = true := by decide
theorem pass7_714 : test key7_714 keys8 cert7_714 = true := by decide +kernel
theorem row7_714 : ready key7_714 keys8 := bundle _ _ cert7_714 path7_714 audit7_714 pass7_714
def key7_882 : Key := [1, 1, 130, 0, 0, 0, 1, 7, 130, 131, 0, 6, 7, 0, 7, 10, 0, 4, 5, 11, 1, 6, 130, 131, 135, 1, 130, 131, 135, 139, 0, 6, 8, 14, 1, 8, 1, 8]
def cert7_882 : List (Raw64.Move × Ticket) := [
  (⟨14,9728,13859,1,0⟩,⟨49,[8, 14, 11, 2, 5, 12, 6, 10, 13, 0, 1, 7, 3, 9, 4],[9, 10, 3, 12, 14, 4, 6, 11, 0, 13, 7, 2, 5, 8, 1]⟩),
  (⟨14,5632,13859,1,0⟩,⟨49,[8, 14, 11, 2, 5, 13, 6, 10, 12, 0, 1, 7, 3, 9, 4],[9, 10, 3, 12, 14, 4, 6, 11, 0, 13, 7, 2, 8, 5, 1]⟩),
  (⟨12,8192,1571,0,1⟩,⟨1631,[9, 13, 8, 6, 7, 10, 0, 1, 3, 4, 5, 14, 12, 2, 11],[6, 7, 13, 8, 9, 10, 3, 4, 2, 0, 5, 14, 12, 1, 11]⟩),
  (⟨9,4096,35,0,1⟩,⟨26,[11, 8, 6, 7, 10, 5, 14, 4, 13, 0, 1, 12, 3, 9, 2],[9, 10, 14, 12, 7, 5, 2, 3, 1, 13, 4, 0, 11, 8, 6]⟩),
  (⟨9,8192,35,0,1⟩,⟨26,[11, 8, 6, 7, 10, 5, 14, 4, 12, 0, 1, 13, 3, 9, 2],[9, 10, 14, 12, 7, 5, 2, 3, 1, 13, 4, 0, 8, 11, 6]⟩)]
def path7_882 : List (Audit64.Path (Codec64.parse key7_882).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_882 : Quick64.row (Codec64.parse key7_882).rows (cert7_882.map Prod.fst) path7_882 = true := by decide
theorem pass7_882 : test key7_882 keys8 cert7_882 = true := by decide +kernel
theorem row7_882 : ready key7_882 keys8 := bundle _ _ cert7_882 path7_882 audit7_882 pass7_882
def key7_184 : Key := [0, 0, 1, 1, 132, 0, 5, 1, 8, 1, 8, 0, 4, 0, 4, 11, 0, 5, 6, 11, 0, 5, 7, 12, 1, 4, 132, 133]
def cert7_184 : List (Raw64.Move × Ticket) := [
  (⟨5,64,12,0,1⟩,⟨1476,[6, 12, 0, 5, 11, 7, 8, 1, 2, 3, 4, 9, 10],[2, 7, 8, 9, 10, 3, 0, 5, 6, 11, 12, 4, 1]⟩),
  (⟨6,0,2156,0,2⟩,⟨1295,[11, 1, 12, 13, 4, 2, 3, 0, 6, 9, 10, 5, 7, 8],[7, 1, 5, 6, 4, 11, 8, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨5,0,2156,0,2⟩,⟨1295,[11, 1, 12, 13, 4, 2, 3, 0, 5, 9, 10, 6, 7, 8],[7, 1, 5, 6, 4, 8, 11, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨3,0,2156,0,2⟩,⟨285,[0, 10, 12, 13, 4, 7, 3, 5, 6, 2, 11, 9, 8, 1],[0, 13, 9, 6, 4, 7, 8, 5, 12, 11, 1, 10, 2, 3]⟩),
  (⟨2,0,2156,0,2⟩,⟨285,[0, 9, 12, 13, 4, 8, 2, 5, 6, 3, 11, 10, 7, 1],[0, 13, 6, 9, 4, 7, 8, 12, 5, 1, 11, 10, 2, 3]⟩),
  (⟨12,72,2156,1,1⟩,⟨325,[12, 8, 11, 2, 13, 7, 4, 10, 1, 3, 9, 0, 5, 6],[11, 8, 3, 9, 6, 12, 13, 5, 1, 10, 7, 2, 0, 4]⟩),
  (⟨12,40,2156,1,1⟩,⟨325,[12, 8, 11, 2, 13, 7, 4, 10, 1, 3, 9, 0, 6, 5],[11, 8, 3, 9, 6, 13, 12, 5, 1, 10, 7, 2, 0, 4]⟩),
  (⟨12,68,2156,1,1⟩,⟨325,[12, 7, 11, 3, 13, 8, 4, 9, 1, 2, 10, 0, 5, 6],[11, 8, 9, 3, 6, 12, 13, 1, 5, 7, 10, 2, 0, 4]⟩),
  (⟨12,36,2156,1,1⟩,⟨325,[12, 7, 11, 3, 13, 8, 4, 9, 1, 2, 10, 0, 6, 5],[11, 8, 9, 3, 6, 13, 12, 1, 5, 7, 10, 2, 0, 4]⟩),
  (⟨11,0,2156,0,2⟩,⟨853,[1, 12, 13, 4, 9, 10, 7, 8, 5, 6, 0, 11, 2, 3],[10, 0, 12, 13, 3, 8, 9, 6, 7, 4, 5, 11, 1, 2]⟩),
  (⟨12,2048,2156,1,2⟩,⟨1499,[13, 14, 1, 9, 10, 11, 0, 5, 6, 4, 12, 2, 3, 7, 8],[6, 2, 11, 12, 9, 7, 8, 13, 14, 3, 4, 5, 10, 0, 1]⟩),
  (⟨12,64,2156,1,2⟩,⟨130,[4, 0, 1, 2, 3, 11, 9, 10, 12, 5, 7, 8, 13, 14, 6],[1, 2, 3, 4, 0, 9, 14, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,32,2156,1,2⟩,⟨130,[4, 0, 1, 2, 3, 11, 9, 10, 12, 6, 7, 8, 13, 14, 5],[1, 2, 3, 4, 0, 14, 9, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,8,2156,1,2⟩,⟨1881,[2, 5, 6, 11, 3, 4, 7, 10, 8, 1, 12, 13, 14, 0, 9],[13, 9, 0, 4, 5, 1, 2, 6, 8, 14, 7, 3, 10, 11, 12]⟩),
  (⟨12,4,2156,1,2⟩,⟨1881,[3, 5, 6, 11, 2, 4, 8, 9, 7, 1, 12, 13, 14, 0, 10],[13, 9, 4, 0, 5, 1, 2, 8, 6, 7, 14, 3, 10, 11, 12]⟩)]
def path7_184 : List (Audit64.Path (Codec64.parse key7_184).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_184 : Quick64.row (Codec64.parse key7_184).rows (cert7_184.map Prod.fst) path7_184 = true := by decide
theorem pass7_184 : test key7_184 keys8 cert7_184 = true := by decide +kernel
theorem row7_184 : ready key7_184 keys8 := bundle _ _ cert7_184 path7_184 audit7_184 pass7_184
def key7_82 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 0, 4, 5, 8, 0, 5, 0, 4, 1, 6, 7, 1, 11, 1, 11, 139, 1, 10, 139, 140, 1, 10, 139, 140, 141]
def cert7_82 : List (Raw64.Move × Ticket) := [
  (⟨8,16,0,0,0⟩,⟨347,[0, 1, 9, 10, 11, 12, 8, 6, 7, 4, 2, 3, 5],[0, 1, 10, 11, 9, 12, 7, 8, 6, 2, 3, 4, 5]⟩),
  (⟨8,0,0,0,1⟩,⟨379,[5, 8, 13, 2, 3, 6, 7, 0, 1, 4, 9, 10, 11, 12],[7, 8, 3, 4, 9, 0, 5, 6, 1, 10, 11, 12, 13, 2]⟩)]
def path7_82 : List (Audit64.Path (Codec64.parse key7_82).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_82 : Quick64.row (Codec64.parse key7_82).rows (cert7_82.map Prod.fst) path7_82 = true := by decide
theorem pass7_82 : test key7_82 keys8 cert7_82 = true := by decide +kernel
theorem row7_82 : ready key7_82 keys8 := bundle _ _ cert7_82 path7_82 audit7_82 pass7_82
def key7_631 : Key := [1, 0, 0, 1, 6, 1, 0, 4, 5, 0, 6, 0, 9, 10, 1, 11, 0, 4, 6, 0, 5, 8, 10, 1, 5, 133, 134, 1, 13]
def cert7_631 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,0⟩,⟨1192,[8, 6, 7, 9, 12, 4, 10, 3, 11, 5, 2, 0, 1],[11, 12, 10, 7, 5, 9, 1, 2, 0, 3, 6, 8, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨717,[1, 12, 2, 5, 6, 4, 7, 11, 13, 3, 10, 0, 9, 8],[11, 0, 2, 9, 5, 3, 4, 6, 13, 12, 10, 7, 1, 8]⟩)]
def path7_631 : List (Audit64.Path (Codec64.parse key7_631).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_631 : Quick64.row (Codec64.parse key7_631).rows (cert7_631.map Prod.fst) path7_631 = true := by decide
theorem pass7_631 : test key7_631 keys8 cert7_631 = true := by decide +kernel
theorem row7_631 : ready key7_631 keys8 := bundle _ _ cert7_631 path7_631 audit7_631 pass7_631
def key7_416 : Key := [0, 1, 0, 0, 6, 1, 6, 131, 1, 1, 131, 134, 1, 131, 134, 0, 7, 0, 4, 5, 6, 0, 4, 9, 12, 1, 4, 7, 134, 0, 10, 11, 12]
def cert7_416 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1018,[9, 1, 12, 3, 0, 2, 11, 10, 4, 8, 5, 6, 7, 13],[4, 1, 5, 3, 8, 10, 11, 12, 9, 0, 7, 6, 2, 13]⟩)]
def path7_416 : List (Audit64.Path (Codec64.parse key7_416).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_416 : Quick64.row (Codec64.parse key7_416).rows (cert7_416.map Prod.fst) path7_416 = true := by decide
theorem pass7_416 : test key7_416 keys8 cert7_416 = true := by decide +kernel
theorem row7_416 : ready key7_416 keys8 := bundle _ _ cert7_416 path7_416 audit7_416 pass7_416
def key7_206 : Key := [0, 0, 1, 4, 0, 5, 0, 1, 4, 7, 0, 7, 8, 0, 4, 5, 8, 1, 1, 5, 138, 0, 8, 10, 12]
def cert7_206 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1251,[9, 4, 6, 8, 3, 7, 1, 2, 11, 10, 0, 5],[10, 6, 7, 4, 1, 11, 2, 5, 3, 0, 9, 8]⟩)]
def path7_206 : List (Audit64.Path (Codec64.parse key7_206).rows) := [⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_206 : Quick64.row (Codec64.parse key7_206).rows (cert7_206.map Prod.fst) path7_206 = true := by decide
theorem pass7_206 : test key7_206 keys8 cert7_206 = true := by decide +kernel
theorem row7_206 : ready key7_206 keys8 := bundle _ _ cert7_206 path7_206 audit7_206 pass7_206
def key7_812 : Key := [1, 1, 0, 4, 1, 0, 1, 1, 130, 133, 135, 0, 7, 8, 9, 0, 5, 6, 8, 0, 8, 10, 0, 6, 9, 0, 7, 13, 14]
def cert7_812 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨296,[9, 2, 5, 12, 1, 6, 11, 8, 3, 7, 10, 4, 0],[12, 4, 1, 8, 11, 2, 5, 9, 7, 0, 10, 6, 3]⟩)]
def path7_812 : List (Audit64.Path (Codec64.parse key7_812).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_812 : Quick64.row (Codec64.parse key7_812).rows (cert7_812.map Prod.fst) path7_812 = true := by decide
theorem pass7_812 : test key7_812 keys8 cert7_812 = true := by decide +kernel
theorem row7_812 : ready key7_812 keys8 := bundle _ _ cert7_812 path7_812 audit7_812 pass7_812
def key7_519 : Key := [0, 1, 1, 131, 0, 4, 0, 0, 4, 7, 1, 9, 131, 132, 0, 8, 1, 131, 132, 0, 5, 6, 8, 0, 7, 8, 12, 1, 11, 1, 4, 11, 131, 132, 136]
def cert7_519 : List (Raw64.Move × Ticket) := [
  (⟨12,256,0,0,0⟩,⟨324,[3, 4, 1, 2, 11, 7, 9, 0, 6, 12, 10, 8, 5],[7, 2, 3, 0, 1, 12, 8, 5, 11, 6, 10, 4, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨715,[3, 11, 9, 0, 10, 8, 6, 7, 12, 13, 4, 1, 2, 5],[3, 11, 12, 0, 10, 13, 6, 7, 5, 2, 4, 1, 8, 9]⟩)]
def path7_519 : List (Audit64.Path (Codec64.parse key7_519).rows) := [⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_519 : Quick64.row (Codec64.parse key7_519).rows (cert7_519.map Prod.fst) path7_519 = true := by decide
theorem pass7_519 : test key7_519 keys8 cert7_519 = true := by decide +kernel
theorem row7_519 : ready key7_519 keys8 := bundle _ _ cert7_519 path7_519 audit7_519 pass7_519
def key7_113 : Key := [0, 0, 1, 0, 1, 4, 7, 1, 4, 134, 0, 5, 7, 0, 5, 0, 4, 5, 11, 0, 6, 7, 11, 1, 10, 134, 135]
def cert7_113 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨441,[4, 3, 7, 1, 0, 10, 9, 6, 5, 11, 2, 8],[4, 3, 10, 1, 0, 8, 7, 2, 11, 6, 5, 9]⟩)]
def path7_113 : List (Audit64.Path (Codec64.parse key7_113).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_113 : Quick64.row (Codec64.parse key7_113).rows (cert7_113.map Prod.fst) path7_113 = true := by decide
theorem pass7_113 : test key7_113 keys8 cert7_113 = true := by decide +kernel
theorem row7_113 : ready key7_113 keys8 := bundle _ _ cert7_113 path7_113 audit7_113 pass7_113
def key7_540 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 5, 6, 0, 0, 1, 4, 10, 131, 132, 133, 0, 9, 10, 0, 4, 9, 0, 7, 9, 12, 1, 10, 13, 131, 132, 133]
def cert7_540 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1604,[12, 1, 2, 0, 4, 3, 5, 8, 10, 6, 11, 7, 9],[3, 1, 2, 5, 4, 6, 9, 11, 7, 12, 8, 10, 0]⟩)]
def path7_540 : List (Audit64.Path (Codec64.parse key7_540).rows) := [⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_540 : Quick64.row (Codec64.parse key7_540).rows (cert7_540.map Prod.fst) path7_540 = true := by decide
theorem pass7_540 : test key7_540 keys8 cert7_540 = true := by decide +kernel
theorem row7_540 : ready key7_540 keys8 := bundle _ _ cert7_540 path7_540 audit7_540 pass7_540
def key7_874 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 6, 12, 0, 5, 13, 0, 7, 12, 15, 0, 8, 13, 14]
def cert7_874 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨329,[7, 9, 2, 3, 6, 5, 10, 12, 11, 13, 8, 14, 1, 4, 0],[14, 12, 2, 3, 13, 5, 4, 0, 10, 1, 6, 8, 7, 9, 11]⟩)]
def path7_874 : List (Audit64.Path (Codec64.parse key7_874).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_874 : Quick64.row (Codec64.parse key7_874).rows (cert7_874.map Prod.fst) path7_874 = true := by decide
theorem pass7_874 : test key7_874 keys8 cert7_874 = true := by decide +kernel
theorem row7_874 : ready key7_874 keys8 := bundle _ _ cert7_874 path7_874 audit7_874 pass7_874
end Joined64
