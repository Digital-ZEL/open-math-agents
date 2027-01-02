import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_155 : Key := [0, 0, 1, 1, 1, 4, 133, 0, 0, 9, 1, 5, 133, 134, 1, 5, 133, 134, 137, 1, 5, 133, 134, 137, 138, 1, 9, 0, 7, 10, 0, 4, 10, 15, 0, 4, 6, 9]
def cert7_155 : List (Raw64.Move × Ticket) := [
  (⟨2,264,0,0,0⟩,⟨48,[1, 2, 5, 6, 12, 10, 4, 7, 9, 11, 3, 8, 0, 13],[12, 0, 1, 10, 6, 2, 3, 7, 11, 8, 5, 9, 4, 13]⟩),
  (⟨2,520,0,0,0⟩,⟨48,[1, 2, 5, 6, 12, 10, 4, 7, 8, 11, 3, 9, 0, 13],[12, 0, 1, 10, 6, 2, 3, 7, 8, 11, 5, 9, 4, 13]⟩),
  (⟨2,136,0,0,0⟩,⟨48,[1, 2, 5, 6, 12, 10, 4, 8, 9, 11, 3, 7, 0, 13],[12, 0, 1, 10, 6, 2, 3, 11, 7, 8, 5, 9, 4, 13]⟩),
  (⟨7,1024,28,0,1⟩,⟨1085,[0, 4, 8, 9, 14, 10, 5, 12, 1, 7, 3, 6, 13, 2, 11],[0, 8, 13, 10, 1, 6, 11, 9, 2, 3, 5, 14, 7, 12, 4]⟩),
  (⟨4,1024,12,0,1⟩,⟨279,[1, 12, 2, 6, 3, 13, 5, 14, 10, 4, 0, 7, 8, 9, 11],[10, 0, 2, 4, 9, 6, 3, 11, 12, 13, 8, 14, 1, 5, 7]⟩),
  (⟨2,256,0,0,1⟩,⟨752,[0, 14, 1, 3, 11, 10, 4, 6, 12, 2, 5, 7, 9, 13, 8],[0, 2, 9, 3, 6, 10, 7, 11, 14, 12, 5, 4, 8, 13, 1]⟩),
  (⟨2,512,0,0,1⟩,⟨752,[0, 14, 1, 3, 11, 10, 4, 6, 12, 2, 5, 7, 8, 13, 9],[0, 2, 9, 3, 6, 10, 7, 11, 12, 14, 5, 4, 8, 13, 1]⟩),
  (⟨2,8,0,0,1⟩,⟨998,[13, 7, 8, 9, 14, 0, 4, 5, 12, 3, 11, 1, 10, 6, 2],[5, 11, 14, 9, 6, 7, 13, 1, 2, 3, 12, 10, 8, 0, 4]⟩),
  (⟨2,128,0,0,1⟩,⟨752,[0, 14, 1, 3, 11, 10, 4, 6, 12, 2, 5, 8, 9, 13, 7],[0, 2, 9, 3, 6, 10, 7, 14, 11, 12, 5, 4, 8, 13, 1]⟩),
  (⟨9,1024,412,0,1⟩,⟨1781,[7, 8, 2, 12, 3, 11, 14, 10, 9, 6, 13, 1, 0, 5, 4],[12, 11, 2, 4, 14, 13, 9, 0, 1, 8, 7, 5, 3, 10, 6]⟩),
  (⟨8,1024,156,0,1⟩,⟨1063,[11, 3, 14, 10, 2, 1, 9, 0, 4, 8, 7, 13, 12, 5, 6],[7, 5, 4, 1, 8, 13, 14, 10, 9, 6, 3, 0, 12, 11, 2]⟩)]
def path7_155 : List (Audit64.Path (Codec64.parse key7_155).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨13,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨13,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_155 : Quick64.row (Codec64.parse key7_155).rows (cert7_155.map Prod.fst) path7_155 = true := by decide
theorem pass7_155 : test key7_155 keys8 cert7_155 = true := by decide +kernel
theorem row7_155 : ready key7_155 keys8 := bundle _ _ cert7_155 path7_155 audit7_155 pass7_155
def key7_503 : Key := [0, 1, 1, 1, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 0, 5, 1, 132, 133, 134, 135, 0, 10, 11, 0, 6, 7, 0, 10, 0, 4, 14, 1, 14, 0, 12, 13, 15]
def cert7_503 : List (Raw64.Move × Ticket) := [
  (⟨1,20,0,0,0⟩,⟨1041,[8, 7, 1, 3, 5, 2, 10, 4, 6, 0, 11, 13, 9, 12],[9, 2, 5, 3, 7, 4, 8, 1, 0, 12, 6, 10, 13, 11]⟩),
  (⟨1,24,0,0,0⟩,⟨1041,[8, 7, 1, 2, 5, 3, 10, 4, 6, 0, 11, 13, 9, 12],[9, 2, 3, 5, 7, 4, 8, 1, 0, 12, 6, 10, 13, 11]⟩),
  (⟨1,36,0,0,0⟩,⟨1041,[8, 7, 1, 3, 4, 2, 10, 5, 6, 0, 11, 13, 9, 12],[9, 2, 5, 3, 4, 7, 8, 1, 0, 12, 6, 10, 13, 11]⟩),
  (⟨1,40,0,0,0⟩,⟨1041,[8, 7, 1, 2, 4, 3, 10, 5, 6, 0, 11, 13, 9, 12],[9, 2, 3, 5, 4, 7, 8, 1, 0, 12, 6, 10, 13, 11]⟩),
  (⟨7,4096,62,0,1⟩,⟨586,[7, 8, 1, 11, 10, 4, 5, 0, 9, 6, 14, 13, 12, 2, 3],[7, 2, 13, 14, 5, 6, 9, 0, 1, 8, 4, 3, 12, 11, 10]⟩),
  (⟨3,4096,6,0,1⟩,⟨1446,[12, 10, 4, 5, 2, 0, 14, 11, 13, 1, 6, 7, 9, 8, 3],[5, 9, 4, 14, 2, 3, 10, 11, 13, 12, 1, 7, 0, 8, 6]⟩),
  (⟨2,4096,2,0,1⟩,⟨767,[9, 1, 10, 12, 3, 8, 6, 2, 0, 13, 7, 4, 5, 14, 11],[8, 1, 7, 4, 11, 12, 6, 10, 5, 0, 2, 14, 3, 9, 13]⟩),
  (⟨1,4,0,0,1⟩,⟨1624,[7, 3, 13, 0, 10, 2, 14, 1, 4, 5, 6, 8, 11, 9, 12],[3, 7, 5, 1, 8, 9, 10, 0, 11, 13, 4, 12, 14, 2, 6]⟩),
  (⟨1,8,0,0,1⟩,⟨1624,[7, 2, 13, 0, 10, 3, 14, 1, 4, 5, 6, 8, 11, 9, 12],[3, 7, 1, 5, 8, 9, 10, 0, 11, 13, 4, 12, 14, 2, 6]⟩),
  (⟨1,16,0,0,1⟩,⟨1603,[12, 2, 3, 1, 9, 5, 14, 13, 4, 7, 6, 11, 10, 8, 0],[14, 3, 1, 2, 8, 5, 10, 9, 13, 4, 12, 11, 0, 7, 6]⟩),
  (⟨1,32,0,0,1⟩,⟨1603,[12, 2, 3, 1, 9, 4, 14, 13, 5, 7, 6, 11, 10, 8, 0],[14, 3, 1, 2, 5, 8, 10, 9, 13, 4, 12, 11, 0, 7, 6]⟩)]
def path7_503 : List (Audit64.Path (Codec64.parse key7_503).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_503 : Quick64.row (Codec64.parse key7_503).rows (cert7_503.map Prod.fst) path7_503 = true := by decide
theorem pass7_503 : test key7_503 keys8 cert7_503 = true := by decide +kernel
theorem row7_503 : ready key7_503 keys8 := bundle _ _ cert7_503 path7_503 audit7_503 pass7_503
def key7_151 : Key := [0, 0, 1, 1, 1, 1, 0, 6, 7, 0, 5, 0, 5, 10, 11, 0, 4, 8, 11, 0, 4, 5, 9, 1, 4, 132, 133, 134]
def cert7_151 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨825,[1, 11, 0, 10, 9, 8, 7, 5, 4, 12, 2, 3, 6],[2, 0, 10, 11, 8, 7, 12, 6, 5, 4, 3, 1, 9]⟩),
  (⟨2,8,0,0,1⟩,⟨1429,[11, 0, 10, 3, 4, 12, 2, 8, 7, 9, 1, 6, 5],[1, 10, 6, 3, 4, 12, 11, 8, 7, 9, 2, 0, 5]⟩),
  (⟨5,0,2108,0,2⟩,⟨248,[1, 6, 11, 9, 10, 7, 2, 3, 8, 0, 5, 4, 12, 13],[9, 0, 6, 7, 11, 10, 1, 5, 8, 3, 4, 2, 12, 13]⟩),
  (⟨4,0,2108,0,2⟩,⟨248,[7, 6, 11, 10, 9, 1, 2, 3, 8, 0, 4, 5, 12, 13],[9, 5, 6, 7, 10, 11, 1, 0, 8, 4, 3, 2, 12, 13]⟩),
  (⟨3,0,2108,0,2⟩,⟨432,[1, 7, 0, 9, 10, 2, 6, 4, 5, 8, 3, 11, 12, 13],[2, 0, 5, 10, 7, 8, 6, 1, 9, 3, 4, 11, 12, 13]⟩),
  (⟨2,0,2108,0,2⟩,⟨432,[1, 7, 0, 9, 10, 3, 6, 4, 5, 8, 2, 11, 12, 13],[2, 0, 10, 5, 7, 8, 6, 1, 9, 3, 4, 11, 12, 13]⟩),
  (⟨11,0,2108,0,2⟩,⟨315,[11, 8, 4, 5, 1, 7, 12, 13, 9, 10, 0, 2, 3, 6],[10, 4, 11, 12, 2, 3, 13, 5, 1, 8, 9, 0, 6, 7]⟩),
  (⟨12,2048,2108,1,2⟩,⟨1692,[2, 3, 1, 7, 11, 12, 4, 5, 8, 6, 13, 14, 0, 9, 10],[12, 2, 0, 1, 6, 7, 9, 3, 8, 13, 14, 4, 5, 10, 11]⟩),
  (⟨12,32,2108,1,2⟩,⟨1020,[9, 4, 1, 12, 5, 0, 7, 6, 10, 13, 14, 11, 2, 3, 8],[5, 2, 12, 13, 1, 4, 7, 6, 14, 0, 8, 11, 3, 9, 10]⟩),
  (⟨12,16,2108,1,2⟩,⟨1020,[10, 5, 7, 12, 4, 0, 1, 6, 9, 13, 14, 11, 2, 3, 8],[5, 6, 12, 13, 4, 1, 7, 2, 14, 8, 0, 11, 3, 9, 10]⟩),
  (⟨12,8,2108,1,2⟩,⟨1773,[4, 5, 2, 8, 1, 7, 6, 11, 3, 0, 13, 14, 9, 10, 12],[9, 4, 2, 8, 0, 1, 6, 5, 3, 12, 13, 7, 14, 10, 11]⟩),
  (⟨12,4,2108,1,2⟩,⟨1773,[4, 5, 3, 8, 1, 7, 6, 11, 2, 0, 13, 14, 9, 10, 12],[9, 4, 8, 2, 0, 1, 6, 5, 3, 12, 13, 7, 14, 10, 11]⟩)]
def path7_151 : List (Audit64.Path (Codec64.parse key7_151).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_151 : Quick64.row (Codec64.parse key7_151).rows (cert7_151.map Prod.fst) path7_151 = true := by decide
theorem pass7_151 : test key7_151 keys8 cert7_151 = true := by decide +kernel
theorem row7_151 : ready key7_151 keys8 := bundle _ _ cert7_151 path7_151 audit7_151 pass7_151
def key7_691 : Key := [1, 0, 0, 5, 1, 130, 1, 5, 0, 7, 0, 4, 5, 9, 1, 0, 6, 0, 9, 12, 0, 11, 12, 13, 1, 6, 130, 133, 134]
def cert7_691 : List (Raw64.Move × Ticket) := [
  (⟨7,0,2201,0,2⟩,⟨1494,[12, 13, 1, 6, 7, 8, 9, 0, 4, 2, 5, 10, 3, 11],[7, 2, 9, 12, 8, 10, 3, 4, 5, 6, 11, 13, 0, 1]⟩),
  (⟨4,0,2201,0,2⟩,⟨1338,[3, 6, 11, 2, 4, 9, 7, 12, 13, 10, 5, 8, 1, 0],[13, 12, 3, 0, 4, 10, 1, 6, 11, 5, 9, 2, 7, 8]⟩),
  (⟨3,0,2201,0,2⟩,⟨868,[10, 12, 13, 3, 5, 11, 2, 1, 0, 4, 7, 8, 6, 9],[8, 7, 6, 3, 9, 4, 12, 10, 11, 13, 0, 5, 1, 2]⟩),
  (⟨0,0,2201,0,2⟩,⟨1338,[11, 1, 3, 5, 0, 8, 7, 12, 13, 10, 2, 9, 6, 4],[4, 1, 10, 2, 13, 3, 12, 6, 5, 11, 9, 0, 7, 8]⟩),
  (⟨12,2176,2201,1,1⟩,⟨866,[8, 13, 11, 2, 7, 4, 3, 10, 12, 0, 6, 1, 5, 9],[9, 11, 3, 6, 5, 12, 10, 4, 0, 13, 7, 2, 8, 1]⟩),
  (⟨12,2064,2201,1,1⟩,⟨1332,[0, 1, 11, 8, 7, 12, 13, 5, 2, 9, 10, 4, 3, 6],[0, 1, 8, 12, 11, 7, 13, 4, 3, 9, 10, 2, 5, 6]⟩),
  (⟨12,136,2201,1,1⟩,⟨866,[9, 13, 3, 5, 7, 0, 11, 10, 12, 4, 1, 6, 2, 8],[5, 10, 12, 2, 9, 3, 11, 4, 13, 0, 7, 6, 8, 1]⟩),
  (⟨12,17,2201,1,1⟩,⟨663,[1, 6, 3, 11, 0, 4, 13, 7, 10, 2, 5, 8, 9, 12],[4, 0, 9, 2, 5, 10, 1, 7, 11, 12, 8, 3, 13, 6]⟩),
  (⟨12,9,2201,1,1⟩,⟨1332,[4, 6, 3, 9, 7, 12, 13, 2, 5, 8, 10, 0, 11, 1],[11, 13, 7, 2, 0, 8, 1, 4, 9, 3, 10, 12, 5, 6]⟩),
  (⟨11,0,2201,0,2⟩,⟨868,[10, 12, 13, 11, 2, 3, 5, 6, 4, 0, 7, 9, 1, 8],[9, 12, 4, 5, 8, 6, 7, 10, 13, 11, 0, 3, 1, 2]⟩),
  (⟨12,2048,2201,1,2⟩,⟨1252,[4, 8, 2, 3, 5, 13, 14, 6, 0, 9, 7, 12, 1, 10, 11],[8, 12, 2, 3, 0, 4, 7, 10, 1, 9, 13, 14, 11, 5, 6]⟩),
  (⟨12,128,2201,1,2⟩,⟨31,[10, 12, 1, 6, 8, 9, 2, 5, 7, 13, 14, 0, 4, 3, 11],[11, 2, 6, 13, 12, 7, 3, 8, 4, 5, 0, 14, 1, 9, 10]⟩),
  (⟨12,16,2201,1,2⟩,⟨811,[1, 0, 2, 3, 13, 14, 12, 5, 10, 4, 7, 9, 8, 11, 6],[1, 0, 2, 3, 9, 7, 14, 10, 12, 11, 8, 13, 6, 4, 5]⟩),
  (⟨12,8,2201,1,2⟩,⟨1252,[0, 9, 5, 11, 2, 13, 14, 1, 4, 8, 7, 12, 6, 10, 3],[0, 7, 4, 14, 8, 2, 12, 10, 9, 1, 13, 3, 11, 5, 6]⟩),
  (⟨12,1,2201,1,2⟩,⟨811,[6, 4, 5, 11, 13, 14, 12, 2, 10, 0, 7, 8, 9, 3, 1],[9, 14, 7, 13, 1, 2, 0, 10, 11, 12, 8, 3, 6, 4, 5]⟩)]
def path7_691 : List (Audit64.Path (Codec64.parse key7_691).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_691 : Quick64.row (Codec64.parse key7_691).rows (cert7_691.map Prod.fst) path7_691 = true := by decide
theorem pass7_691 : test key7_691 keys8 cert7_691 = true := by decide +kernel
theorem row7_691 : ready key7_691 keys8 := bundle _ _ cert7_691 path7_691 audit7_691 pass7_691
def key7_382 : Key := [0, 0, 4, 1, 4, 1, 5, 0, 4, 5, 0, 8, 1, 132, 133, 1, 132, 133, 136, 0, 6, 7, 0, 10, 11, 1, 9, 0, 9, 12, 13]
def cert7_382 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1662,[6, 7, 2, 9, 5, 12, 1, 3, 11, 0, 4, 8, 10],[9, 6, 2, 7, 10, 4, 0, 1, 11, 3, 12, 8, 5]⟩)]
def path7_382 : List (Audit64.Path (Codec64.parse key7_382).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_382 : Quick64.row (Codec64.parse key7_382).rows (cert7_382.map Prod.fst) path7_382 = true := by decide
theorem pass7_382 : test key7_382 keys8 cert7_382 = true := by decide +kernel
theorem row7_382 : ready key7_382 keys8 := bundle _ _ cert7_382 path7_382 audit7_382 pass7_382
def key7_819 : Key := [1, 1, 1, 0, 0, 0, 6, 0, 5, 8, 9, 0, 7, 9, 1, 8, 131, 132, 0, 7, 8, 11, 0, 4, 5, 7]
def cert7_819 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1211,[11, 7, 9, 10, 2, 8, 0, 4, 5, 3, 1, 6],[6, 10, 4, 9, 7, 8, 11, 1, 5, 2, 3, 0]⟩)]
def path7_819 : List (Audit64.Path (Codec64.parse key7_819).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_819 : Quick64.row (Codec64.parse key7_819).rows (cert7_819.map Prod.fst) path7_819 = true := by decide
theorem pass7_819 : test key7_819 keys8 cert7_819 = true := by decide +kernel
theorem row7_819 : ready key7_819 keys8 := bundle _ _ cert7_819 path7_819 audit7_819 pass7_819
def key7_490 : Key := [0, 1, 1, 0, 4, 1, 132, 0, 7, 0, 6, 7, 8, 0, 5, 8, 9, 1, 9, 132, 134, 0, 4, 0, 4, 13, 1, 14, 132, 134, 138, 1, 13, 132, 134, 138, 141]
def cert7_490 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨72,[5, 6, 0, 2, 8, 4, 7, 1, 11, 12, 9, 10, 3],[2, 7, 3, 12, 5, 0, 1, 6, 4, 10, 11, 8, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨1676,[11, 12, 4, 7, 3, 2, 8, 1, 13, 5, 6, 0, 9, 10],[11, 7, 5, 4, 2, 9, 10, 3, 6, 12, 13, 0, 1, 8]⟩)]
def path7_490 : List (Audit64.Path (Codec64.parse key7_490).rows) := []
theorem audit7_490 : Quick64.row (Codec64.parse key7_490).rows (cert7_490.map Prod.fst) path7_490 = true := by decide
theorem pass7_490 : test key7_490 keys8 cert7_490 = true := by decide +kernel
theorem row7_490 : ready key7_490 keys8 := bundle _ _ cert7_490 path7_490 audit7_490 pass7_490
def key7_866 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 7, 13, 0, 6, 12, 0, 8, 13, 15, 0, 5, 12, 14]
def cert7_866 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨330,[7, 8, 3, 4, 6, 5, 10, 12, 11, 13, 9, 14, 1, 2, 0],[14, 12, 13, 2, 3, 5, 4, 0, 1, 10, 6, 8, 7, 9, 11]⟩)]
def path7_866 : List (Audit64.Path (Codec64.parse key7_866).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_866 : Quick64.row (Codec64.parse key7_866).rows (cert7_866.map Prod.fst) path7_866 = true := by decide
theorem pass7_866 : test key7_866 keys8 cert7_866 = true := by decide +kernel
theorem row7_866 : ready key7_866 keys8 := bundle _ _ cert7_866 path7_866 audit7_866 pass7_866
end Joined64
