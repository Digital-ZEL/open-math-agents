import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_89 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 5, 1, 5, 134, 1, 4, 134, 135, 1, 4, 134, 135, 136, 1, 0, 6, 0, 7, 0, 12, 13, 14, 1, 14, 1, 13]
def cert7_89 : List (Raw64.Move × Ticket) := [
  (⟨7,256,112,0,1⟩,⟨1731,[4, 5, 1, 8, 3, 13, 14, 7, 12, 11, 0, 10, 6, 2, 9],[10, 2, 13, 4, 0, 1, 12, 7, 3, 14, 11, 9, 8, 5, 6]⟩),
  (⟨7,8192,112,0,1⟩,⟨1233,[6, 3, 10, 14, 1, 11, 13, 4, 5, 12, 8, 9, 2, 0, 7],[13, 4, 12, 1, 7, 8, 0, 14, 10, 11, 2, 5, 9, 6, 3]⟩),
  (⟨6,256,48,0,1⟩,⟨407,[9, 11, 1, 3, 0, 6, 13, 10, 2, 14, 12, 4, 5, 7, 8],[4, 2, 8, 3, 11, 12, 5, 13, 14, 0, 7, 1, 10, 6, 9]⟩),
  (⟨6,8192,48,0,1⟩,⟨1098,[12, 3, 1, 10, 0, 2, 6, 11, 13, 14, 8, 7, 4, 5, 9],[4, 2, 5, 1, 12, 13, 6, 11, 10, 14, 3, 7, 0, 8, 9]⟩),
  (⟨5,256,16,0,1⟩,⟨299,[1, 10, 8, 14, 6, 7, 11, 9, 12, 0, 5, 4, 2, 13, 3],[9, 0, 12, 14, 11, 10, 4, 5, 2, 7, 1, 6, 8, 13, 3]⟩),
  (⟨5,4096,16,0,1⟩,⟨997,[9, 4, 6, 7, 1, 5, 0, 12, 11, 14, 3, 8, 10, 2, 13],[6, 4, 13, 10, 1, 5, 2, 3, 11, 0, 12, 8, 7, 14, 9]⟩),
  (⟨4,256,0,0,1⟩,⟨1178,[8, 2, 4, 12, 3, 5, 0, 11, 10, 13, 9, 1, 14, 6, 7],[6, 11, 1, 4, 2, 5, 13, 14, 0, 10, 8, 7, 3, 9, 12]⟩),
  (⟨4,4096,0,0,1⟩,⟨1520,[8, 14, 9, 12, 6, 7, 2, 4, 5, 1, 0, 11, 13, 3, 10],[10, 9, 6, 13, 7, 8, 4, 5, 0, 2, 14, 11, 3, 12, 1]⟩),
  (⟨12,8192,496,0,1⟩,⟨586,[12, 10, 8, 2, 9, 4, 5, 1, 0, 11, 14, 3, 13, 6, 7],[8, 7, 3, 11, 5, 6, 13, 14, 2, 4, 1, 9, 0, 12, 10]⟩)]
def path7_89 : List (Audit64.Path (Codec64.parse key7_89).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_89 : Quick64.row (Codec64.parse key7_89).rows (cert7_89.map Prod.fst) path7_89 = true := by decide
theorem pass7_89 : test key7_89 keys8 cert7_89 = true := by decide +kernel
theorem row7_89 : ready key7_89 keys8 := bundle _ _ cert7_89 path7_89 audit7_89 pass7_89
def key7_606 : Key := [1, 0, 0, 0, 5, 6, 0, 4, 5, 0, 5, 8, 1, 130, 1, 130, 136, 1, 6, 0, 9, 10, 11, 1, 136, 137, 1, 136, 137, 140, 0, 6, 14, 15, 1, 7]
def cert7_606 : List (Raw64.Move × Ticket) := [
  (⟨0,8448,0,0,0⟩,⟨910,[9, 8, 6, 7, 0, 10, 11, 13, 12, 5, 3, 4, 2, 1],[4, 13, 12, 10, 11, 9, 2, 3, 1, 0, 5, 6, 8, 7]⟩),
  (⟨7,8192,65,0,1⟩,⟨711,[12, 6, 3, 5, 8, 7, 10, 11, 0, 4, 13, 1, 2, 14, 9],[8, 11, 12, 2, 9, 3, 1, 5, 4, 14, 6, 7, 0, 10, 13]⟩),
  (⟨6,8192,1,0,1⟩,⟨360,[6, 1, 14, 5, 3, 0, 7, 12, 8, 13, 4, 2, 9, 10, 11],[5, 1, 11, 4, 10, 3, 0, 6, 8, 12, 13, 14, 7, 9, 2]⟩),
  (⟨0,256,0,0,1⟩,⟨386,[1, 0, 14, 10, 11, 5, 9, 8, 13, 4, 6, 7, 12, 3, 2],[1, 0, 14, 13, 9, 5, 10, 11, 7, 6, 3, 4, 12, 8, 2]⟩),
  (⟨0,8192,0,0,1⟩,⟨1357,[13, 3, 4, 0, 8, 6, 7, 12, 5, 9, 14, 1, 10, 11, 2],[3, 11, 14, 1, 2, 8, 5, 6, 4, 9, 12, 13, 7, 0, 10]⟩),
  (⟨14,10496,11713,1,0⟩,⟨49,[9, 14, 2, 3, 0, 10, 1, 8, 11, 6, 7, 5, 4, 13, 12],[4, 6, 2, 3, 12, 11, 9, 10, 7, 0, 5, 8, 14, 13, 1]⟩),
  (⟨14,9472,11713,1,0⟩,⟨49,[9, 14, 2, 3, 0, 11, 1, 8, 10, 6, 7, 5, 4, 13, 12],[4, 6, 2, 3, 12, 11, 9, 10, 7, 0, 8, 5, 14, 13, 1]⟩),
  (⟨11,8192,1473,0,1⟩,⟨382,[9, 12, 10, 2, 13, 14, 0, 1, 4, 6, 7, 8, 5, 3, 11],[6, 7, 3, 13, 8, 12, 9, 10, 11, 0, 2, 14, 1, 4, 5]⟩),
  (⟨10,8192,449,0,1⟩,⟨1316,[14, 3, 8, 6, 7, 9, 5, 1, 13, 10, 2, 11, 12, 4, 0],[14, 7, 10, 1, 13, 6, 3, 4, 2, 5, 9, 11, 12, 8, 0]⟩)]
def path7_606 : List (Audit64.Path (Codec64.parse key7_606).rows) := [⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_606 : Quick64.row (Codec64.parse key7_606).rows (cert7_606.map Prod.fst) path7_606 = true := by decide
theorem pass7_606 : test key7_606 keys8 cert7_606 = true := by decide +kernel
theorem row7_606 : ready key7_606 keys8 := bundle _ _ cert7_606 path7_606 audit7_606 pass7_606
def key7_558 : Key := [0, 1, 4, 0, 0, 1, 0, 6, 7, 8, 1, 131, 0, 6, 1, 7, 1, 11, 131, 0, 4, 6, 11, 0, 4, 7, 10]
def cert7_558 : List (Raw64.Move × Ticket) := [
  (⟨1,16,0,0,1⟩,⟨238,[3, 10, 7, 8, 12, 9, 11, 6, 1, 4, 0, 5, 2],[10, 8, 12, 0, 9, 11, 7, 2, 3, 5, 1, 6, 4]⟩),
  (⟨6,0,850,0,2⟩,⟨1338,[4, 3, 1, 0, 6, 2, 9, 12, 13, 7, 5, 10, 11, 8],[3, 2, 5, 1, 0, 10, 4, 9, 13, 6, 11, 12, 7, 8]⟩),
  (⟨4,0,850,0,2⟩,⟨868,[7, 12, 13, 4, 5, 1, 0, 11, 8, 6, 9, 10, 3, 2],[6, 5, 13, 12, 3, 4, 9, 0, 8, 10, 11, 7, 1, 2]⟩),
  (⟨1,0,850,0,2⟩,⟨868,[7, 12, 13, 1, 0, 4, 5, 3, 6, 8, 9, 2, 11, 10],[4, 3, 11, 7, 5, 6, 8, 0, 9, 10, 13, 12, 1, 2]⟩),
  (⟨12,320,850,1,1⟩,⟨665,[3, 11, 1, 4, 6, 8, 13, 9, 7, 0, 5, 2, 10, 12],[9, 2, 11, 0, 3, 10, 4, 8, 5, 7, 12, 1, 13, 6]⟩),
  (⟨12,528,850,1,1⟩,⟨866,[2, 13, 4, 5, 9, 8, 1, 7, 12, 6, 11, 3, 0, 10],[12, 6, 0, 11, 2, 3, 9, 7, 5, 4, 13, 10, 8, 1]⟩),
  (⟨12,272,850,1,1⟩,⟨1332,[6, 3, 4, 2, 9, 12, 13, 0, 5, 10, 7, 8, 1, 11],[7, 12, 3, 1, 2, 8, 0, 10, 11, 4, 9, 13, 5, 6]⟩),
  (⟨12,514,850,1,1⟩,⟨866,[10, 13, 1, 0, 9, 6, 4, 7, 12, 8, 3, 11, 5, 2],[3, 2, 13, 10, 6, 12, 5, 7, 9, 4, 0, 11, 8, 1]⟩),
  (⟨12,66,850,1,1⟩,⟨1332,[8, 11, 1, 10, 9, 12, 13, 5, 0, 2, 7, 6, 4, 3],[8, 2, 9, 13, 12, 7, 11, 10, 0, 4, 3, 1, 5, 6]⟩),
  (⟨9,0,850,0,2⟩,⟨1497,[12, 13, 3, 11, 9, 2, 10, 6, 8, 0, 5, 7, 1, 4],[9, 12, 5, 2, 13, 10, 7, 11, 8, 4, 6, 3, 0, 1]⟩),
  (⟨8,0,850,0,2⟩,⟨1338,[1, 11, 4, 5, 8, 10, 9, 12, 13, 7, 0, 2, 3, 6],[10, 0, 11, 12, 2, 3, 13, 9, 4, 6, 5, 1, 7, 8]⟩),
  (⟨12,512,850,1,2⟩,⟨38,[7, 12, 3, 11, 2, 10, 0, 5, 9, 13, 14, 6, 8, 1, 4],[6, 13, 4, 2, 14, 7, 11, 0, 12, 8, 5, 3, 1, 9, 10]⟩),
  (⟨12,256,850,1,2⟩,⟨811,[3, 6, 5, 1, 13, 14, 12, 0, 7, 8, 9, 10, 2, 4, 11],[7, 3, 12, 0, 13, 2, 1, 8, 9, 10, 11, 14, 6, 4, 5]⟩),
  (⟨12,64,850,1,2⟩,⟨811,[11, 8, 0, 4, 13, 14, 12, 5, 7, 6, 9, 2, 10, 1, 3],[2, 13, 11, 14, 3, 7, 9, 8, 1, 10, 12, 0, 6, 4, 5]⟩),
  (⟨12,16,850,1,2⟩,⟨1252,[8, 2, 5, 1, 0, 13, 14, 11, 6, 10, 9, 12, 3, 7, 4],[4, 3, 1, 12, 14, 2, 8, 13, 0, 10, 9, 7, 11, 5, 6]⟩),
  (⟨12,2,850,1,2⟩,⟨1252,[6, 10, 0, 4, 5, 13, 14, 3, 8, 2, 9, 12, 11, 7, 1],[2, 14, 9, 7, 3, 4, 0, 13, 8, 10, 1, 12, 11, 5, 6]⟩)]
def path7_558 : List (Audit64.Path (Codec64.parse key7_558).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_558 : Quick64.row (Codec64.parse key7_558).rows (cert7_558.map Prod.fst) path7_558 = true := by decide
theorem pass7_558 : test key7_558 keys8 cert7_558 = true := by decide +kernel
theorem row7_558 : ready key7_558 keys8 := bundle _ _ cert7_558 path7_558 audit7_558 pass7_558
def key7_42 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 0, 4, 5, 8, 0, 5, 0, 4, 1, 6, 7, 1, 11, 1, 11, 139, 1, 10, 139, 140, 1, 10, 139, 140, 141]
def cert7_42 : List (Raw64.Move × Ticket) := [
  (⟨8,16,0,0,0⟩,⟨346,[0, 1, 9, 10, 11, 12, 8, 6, 7, 4, 2, 3, 5],[0, 1, 10, 11, 9, 12, 7, 8, 6, 2, 3, 4, 5]⟩),
  (⟨8,0,0,0,1⟩,⟨378,[5, 8, 13, 2, 3, 6, 7, 0, 1, 4, 9, 10, 11, 12],[7, 8, 3, 4, 9, 0, 5, 6, 1, 10, 11, 12, 13, 2]⟩)]
def path7_42 : List (Audit64.Path (Codec64.parse key7_42).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_42 : Quick64.row (Codec64.parse key7_42).rows (cert7_42.map Prod.fst) path7_42 = true := by decide
theorem pass7_42 : test key7_42 keys8 cert7_42 = true := by decide +kernel
theorem row7_42 : ready key7_42 keys8 := bundle _ _ cert7_42 path7_42 audit7_42 pass7_42
def key7_572 : Key := [0, 1, 4, 0, 4, 0, 1, 7, 0, 6, 0, 6, 7, 1, 10, 1, 9, 134, 1, 9, 134, 138, 0, 7, 1, 14, 134, 138, 139, 0, 4, 5, 14]
def cert7_572 : List (Raw64.Move × Ticket) := [
  (⟨1,16,0,0,0⟩,⟨1134,[7, 10, 2, 8, 9, 1, 4, 0, 6, 11, 5, 12, 3],[7, 5, 2, 12, 6, 10, 8, 0, 3, 4, 1, 9, 11]⟩),
  (⟨1,128,0,0,0⟩,⟨817,[6, 4, 3, 11, 5, 10, 12, 1, 8, 9, 0, 7, 2],[10, 7, 12, 2, 1, 4, 0, 11, 8, 9, 5, 3, 6]⟩),
  (⟨1,0,0,0,1⟩,⟨575,[2, 0, 1, 13, 4, 6, 3, 5, 11, 12, 7, 8, 9, 10],[1, 2, 0, 6, 4, 7, 5, 10, 11, 12, 13, 8, 9, 3]⟩)]
def path7_572 : List (Audit64.Path (Codec64.parse key7_572).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_572 : Quick64.row (Codec64.parse key7_572).rows (cert7_572.map Prod.fst) path7_572 = true := by decide
theorem pass7_572 : test key7_572 keys8 cert7_572 = true := by decide +kernel
theorem row7_572 : ready key7_572 keys8 := bundle _ _ cert7_572 path7_572 audit7_572 pass7_572
def key7_250 : Key := [0, 0, 4, 0, 0, 5, 6, 1, 4, 1, 0, 5, 1, 10, 0, 4, 6, 9, 1, 10, 0, 6, 8, 11, 1, 7]
def cert7_250 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1294,[9, 1, 7, 5, 6, 8, 4, 2, 3, 0, 10, 11, 12],[9, 1, 7, 8, 6, 3, 4, 2, 5, 0, 10, 11, 12]⟩)]
def path7_250 : List (Audit64.Path (Codec64.parse key7_250).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_250 : Quick64.row (Codec64.parse key7_250).rows (cert7_250.map Prod.fst) path7_250 = true := by decide
theorem pass7_250 : test key7_250 keys8 cert7_250 = true := by decide +kernel
theorem row7_250 : ready key7_250 keys8 := bundle _ _ cert7_250 path7_250 audit7_250 pass7_250
def key7_167 : Key := [0, 0, 1, 1, 5, 132, 1, 5, 132, 133, 1, 132, 0, 4, 5, 1, 0, 6, 0, 9, 11, 1, 4, 132, 133, 134, 135, 0, 4, 12, 13, 0, 9, 10, 12]
def cert7_167 : List (Raw64.Move × Ticket) := [
  (⟨5,128,0,0,0⟩,⟨1017,[8, 2, 1, 0, 5, 6, 12, 11, 9, 7, 10, 3, 4],[3, 2, 1, 11, 12, 4, 5, 9, 0, 8, 10, 7, 6]⟩),
  (⟨5,0,0,0,1⟩,⟨403,[6, 1, 5, 8, 9, 10, 3, 4, 11, 7, 0, 13, 2, 12],[10, 1, 12, 6, 7, 2, 0, 9, 3, 4, 5, 8, 13, 11]⟩)]
def path7_167 : List (Audit64.Path (Codec64.parse key7_167).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_167 : Quick64.row (Codec64.parse key7_167).rows (cert7_167.map Prod.fst) path7_167 = true := by decide
theorem pass7_167 : test key7_167 keys8 cert7_167 = true := by decide +kernel
theorem row7_167 : ready key7_167 keys8 := bundle _ _ cert7_167 path7_167 audit7_167 pass7_167
def key7_765 : Key := [1, 0, 4, 1, 5, 130, 0, 1, 130, 132, 0, 0, 4, 7, 9, 0, 9, 1, 11, 1, 11, 1, 7, 0, 5, 9, 0, 7, 8, 15]
def cert7_765 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨99,[1, 12, 0, 3, 6, 10, 13, 8, 9, 2, 4, 11, 5, 7],[2, 0, 9, 3, 10, 12, 4, 13, 7, 8, 5, 11, 1, 6]⟩)]
def path7_765 : List (Audit64.Path (Codec64.parse key7_765).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_765 : Quick64.row (Codec64.parse key7_765).rows (cert7_765.map Prod.fst) path7_765 = true := by decide
theorem pass7_765 : test key7_765 keys8 cert7_765 = true := by decide +kernel
theorem row7_765 : ready key7_765 keys8 := bundle _ _ cert7_765 path7_765 audit7_765 pass7_765
def key7_477 : Key := [0, 1, 1, 0, 1, 4, 0, 7, 1, 4, 7, 131, 132, 134, 1, 1, 7, 0, 9, 0, 5, 13, 0, 6, 13, 14, 0, 4, 9, 11]
def cert7_477 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨60,[0, 9, 3, 1, 2, 6, 7, 12, 4, 10, 11, 8, 5],[0, 3, 4, 2, 8, 12, 5, 6, 11, 1, 9, 10, 7]⟩),
  (⟨6,0,0,0,1⟩,⟨1507,[1, 2, 0, 6, 4, 13, 3, 12, 5, 10, 11, 7, 8, 9],[2, 0, 1, 6, 4, 8, 3, 11, 12, 13, 9, 10, 7, 5]⟩)]
def path7_477 : List (Audit64.Path (Codec64.parse key7_477).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_477 : Quick64.row (Codec64.parse key7_477).rows (cert7_477.map Prod.fst) path7_477 = true := by decide
theorem pass7_477 : test key7_477 keys8 cert7_477 = true := by decide +kernel
theorem row7_477 : ready key7_477 keys8 := bundle _ _ cert7_477 path7_477 audit7_477 pass7_477
def key7_44 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 4, 1, 5, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 7, 134, 135, 138, 1, 6, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_44 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨507,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_44 : List (Audit64.Path (Codec64.parse key7_44).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_44 : Quick64.row (Codec64.parse key7_44).rows (cert7_44.map Prod.fst) path7_44 = true := by decide
theorem pass7_44 : test key7_44 keys8 cert7_44 = true := by decide +kernel
theorem row7_44 : ready key7_44 keys8 := bundle _ _ cert7_44 path7_44 audit7_44 pass7_44
def key7_401 : Key := [0, 1, 0, 0, 4, 0, 6, 1, 4, 1, 7, 135, 1, 7, 135, 136, 0, 4, 6, 8, 0, 5, 6, 9, 0, 8, 1, 14, 135, 136, 137, 1, 14, 135, 136, 137, 141]
def cert7_401 : List (Raw64.Move × Ticket) := [
  (⟨5,2,0,0,0⟩,⟨125,[10, 0, 4, 6, 7, 3, 2, 5, 1, 8, 11, 12, 9],[1, 8, 6, 5, 2, 7, 3, 4, 9, 12, 0, 10, 11]⟩),
  (⟨5,0,0,0,1⟩,⟨652,[4, 2, 11, 12, 1, 8, 3, 10, 13, 9, 6, 7, 5, 0],[13, 4, 1, 6, 0, 12, 10, 11, 5, 9, 7, 2, 3, 8]⟩)]
def path7_401 : List (Audit64.Path (Codec64.parse key7_401).rows) := []
theorem audit7_401 : Quick64.row (Codec64.parse key7_401).rows (cert7_401.map Prod.fst) path7_401 = true := by decide
theorem pass7_401 : test key7_401 keys8 cert7_401 = true := by decide +kernel
theorem row7_401 : ready key7_401 keys8 := bundle _ _ cert7_401 path7_401 audit7_401 pass7_401
def key7_840 : Key := [1, 1, 1, 131, 0, 0, 0, 8, 0, 7, 9, 0, 7, 8, 0, 5, 6, 11, 1, 9, 131, 132, 1, 10, 131, 132, 139, 0, 4, 1, 8, 15, 131, 132, 139, 140, 1, 7, 15, 131, 132, 139, 140, 142]
def cert7_840 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 3, 13, 7, 12, 9, 8, 4, 5, 10, 1, 2, 11, 6],[1, 11, 12, 2, 8, 9, 14, 4, 7, 6, 10, 13, 5, 3, 0]⟩)]
def path7_840 : List (Audit64.Path (Codec64.parse key7_840).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_840 : Quick64.row (Codec64.parse key7_840).rows (cert7_840.map Prod.fst) path7_840 = true := by decide
theorem pass7_840 : test key7_840 keys8 cert7_840 = true := by decide +kernel
theorem row7_840 : ready key7_840 keys8 := bundle _ _ cert7_840 path7_840 audit7_840 pass7_840
def key7_895 : Key := [1, 1, 130, 0, 0, 6, 0, 0, 8, 1, 7, 130, 131, 1, 7, 130, 131, 136, 0, 4, 6, 8, 0, 5, 6, 9, 0, 8, 9, 11]
def cert7_895 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1677,[0, 1, 7, 3, 8, 9, 6, 4, 5, 11, 10, 2],[0, 1, 11, 3, 7, 8, 6, 2, 4, 5, 10, 9]⟩)]
def path7_895 : List (Audit64.Path (Codec64.parse key7_895).rows) := []
theorem audit7_895 : Quick64.row (Codec64.parse key7_895).rows (cert7_895.map Prod.fst) path7_895 = true := by decide
theorem pass7_895 : test key7_895 keys8 cert7_895 = true := by decide +kernel
theorem row7_895 : ready key7_895 keys8 := bundle _ _ cert7_895 path7_895 audit7_895 pass7_895
end Joined64
