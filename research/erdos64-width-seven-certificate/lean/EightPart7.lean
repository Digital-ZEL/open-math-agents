import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_260 : Key := [0, 0, 4, 0, 0, 6, 1, 1, 1, 0, 4, 5, 0, 6, 7, 11, 0, 8, 9, 10, 1, 7, 1, 6, 140, 1, 5, 140, 141, 1, 4, 140, 141, 142]
def cert7_260 : List (Raw64.Move × Ticket) := [
  (⟨6,3072,48,0,0⟩,⟨1016,[8, 10, 11, 4, 5, 6, 7, 0, 1, 12, 13, 2, 3, 9],[7, 8, 11, 12, 3, 4, 5, 6, 0, 13, 1, 2, 9, 10]⟩),
  (⟨6,12288,48,0,0⟩,⟨1016,[7, 12, 13, 4, 5, 6, 8, 2, 3, 10, 11, 0, 1, 9],[11, 12, 7, 8, 3, 4, 5, 0, 6, 13, 9, 10, 1, 2]⟩),
  (⟨5,3072,16,0,0⟩,⟨1367,[4, 9, 0, 1, 10, 11, 7, 2, 3, 8, 5, 12, 13, 6],[2, 3, 7, 8, 0, 10, 13, 6, 9, 1, 4, 5, 11, 12]⟩),
  (⟨5,12288,16,0,0⟩,⟨1367,[4, 9, 2, 3, 12, 13, 8, 0, 1, 7, 5, 10, 11, 6],[7, 8, 2, 3, 0, 10, 13, 9, 6, 1, 11, 12, 4, 5]⟩),
  (⟨5,1088,16,0,0⟩,⟨1248,[11, 9, 5, 10, 0, 1, 4, 2, 6, 8, 12, 13, 3, 7],[4, 5, 7, 12, 6, 2, 8, 13, 9, 1, 3, 0, 10, 11]⟩),
  (⟨5,2112,16,0,0⟩,⟨1248,[10, 9, 5, 11, 0, 1, 4, 3, 6, 8, 12, 13, 2, 7],[4, 5, 12, 7, 6, 2, 8, 13, 9, 1, 0, 3, 10, 11]⟩),
  (⟨5,4160,16,0,0⟩,⟨1248,[13, 9, 5, 12, 2, 3, 4, 0, 6, 7, 10, 11, 1, 8],[7, 12, 4, 5, 6, 2, 8, 9, 13, 1, 10, 11, 3, 0]⟩),
  (⟨5,8256,16,0,0⟩,⟨1248,[12, 9, 5, 13, 2, 3, 4, 1, 6, 7, 10, 11, 0, 8],[12, 7, 4, 5, 6, 2, 8, 9, 13, 1, 10, 11, 0, 3]⟩),
  (⟨4,3072,0,0,0⟩,⟨412,[2, 3, 4, 7, 5, 6, 10, 11, 0, 1, 8, 9, 12, 13],[8, 9, 0, 1, 2, 4, 5, 3, 10, 11, 6, 7, 12, 13]⟩),
  (⟨4,12288,0,0,0⟩,⟨412,[0, 1, 4, 8, 5, 6, 12, 13, 2, 3, 7, 9, 10, 11],[0, 1, 8, 9, 2, 4, 5, 10, 3, 11, 12, 13, 6, 7]⟩),
  (⟨4,1056,0,0,0⟩,⟨1596,[10, 5, 11, 12, 13, 0, 1, 7, 3, 8, 4, 2, 6, 9],[5, 6, 11, 8, 10, 1, 12, 7, 9, 13, 0, 2, 3, 4]⟩),
  (⟨4,2080,0,0,0⟩,⟨1596,[11, 5, 10, 12, 13, 0, 1, 7, 2, 8, 4, 3, 6, 9],[5, 6, 8, 11, 10, 1, 12, 7, 9, 13, 2, 0, 3, 4]⟩),
  (⟨4,4128,0,0,0⟩,⟨1596,[12, 5, 13, 10, 11, 2, 3, 8, 1, 7, 4, 0, 6, 9],[11, 8, 5, 6, 10, 1, 12, 9, 7, 13, 3, 4, 0, 2]⟩),
  (⟨4,8224,0,0,0⟩,⟨1596,[13, 5, 12, 10, 11, 2, 3, 8, 0, 7, 4, 1, 6, 9],[8, 11, 5, 6, 10, 1, 12, 9, 7, 13, 3, 4, 2, 0]⟩),
  (⟨4,1088,0,0,0⟩,⟨1596,[10, 6, 11, 12, 13, 0, 1, 7, 3, 8, 4, 2, 5, 9],[5, 6, 11, 8, 10, 12, 1, 7, 9, 13, 0, 2, 3, 4]⟩),
  (⟨4,2112,0,0,0⟩,⟨1596,[11, 6, 10, 12, 13, 0, 1, 7, 2, 8, 4, 3, 5, 9],[5, 6, 8, 11, 10, 12, 1, 7, 9, 13, 2, 0, 3, 4]⟩),
  (⟨4,4160,0,0,0⟩,⟨1596,[12, 6, 13, 10, 11, 2, 3, 8, 1, 7, 4, 0, 5, 9],[11, 8, 5, 6, 10, 12, 1, 9, 7, 13, 3, 4, 0, 2]⟩),
  (⟨4,8256,0,0,0⟩,⟨1596,[13, 6, 12, 10, 11, 2, 3, 8, 0, 7, 4, 1, 5, 9],[8, 11, 5, 6, 10, 12, 1, 9, 7, 13, 3, 4, 2, 0]⟩),
  (⟨6,1024,48,0,1⟩,⟨1668,[12, 13, 9, 0, 1, 8, 3, 2, 10, 11, 6, 14, 7, 4, 5],[3, 4, 7, 6, 13, 14, 10, 12, 5, 2, 8, 9, 0, 1, 11]⟩),
  (⟨6,2048,48,0,1⟩,⟨1668,[12, 13, 9, 0, 1, 8, 2, 3, 11, 10, 6, 14, 7, 4, 5],[3, 4, 6, 7, 13, 14, 10, 12, 5, 2, 9, 8, 0, 1, 11]⟩),
  (⟨6,4096,48,0,1⟩,⟨1668,[10, 11, 9, 2, 3, 7, 1, 0, 12, 13, 6, 14, 8, 4, 5],[7, 6, 3, 4, 13, 14, 10, 5, 12, 2, 0, 1, 8, 9, 11]⟩),
  (⟨6,8192,48,0,1⟩,⟨1668,[10, 11, 9, 2, 3, 7, 0, 1, 13, 12, 6, 14, 8, 4, 5],[6, 7, 3, 4, 13, 14, 10, 5, 12, 2, 0, 1, 9, 8, 11]⟩),
  (⟨5,1024,16,0,1⟩,⟨42,[8, 9, 0, 1, 7, 4, 6, 5, 3, 10, 14, 2, 11, 12, 13],[2, 3, 11, 8, 5, 7, 6, 4, 0, 1, 9, 12, 13, 14, 10]⟩),
  (⟨5,2048,16,0,1⟩,⟨42,[8, 9, 0, 1, 7, 4, 6, 5, 2, 11, 14, 3, 10, 12, 13],[2, 3, 8, 11, 5, 7, 6, 4, 0, 1, 12, 9, 13, 14, 10]⟩),
  (⟨5,4096,16,0,1⟩,⟨42,[7, 9, 2, 3, 8, 4, 6, 5, 1, 12, 14, 0, 13, 10, 11],[11, 8, 2, 3, 5, 7, 6, 0, 4, 1, 13, 14, 9, 12, 10]⟩),
  (⟨5,8192,16,0,1⟩,⟨42,[7, 9, 2, 3, 8, 4, 6, 5, 0, 13, 14, 1, 12, 10, 11],[8, 11, 2, 3, 5, 7, 6, 0, 4, 1, 13, 14, 12, 9, 10]⟩),
  (⟨5,64,16,0,1⟩,⟨1872,[10, 11, 12, 13, 6, 14, 7, 8, 0, 1, 2, 3, 9, 5, 4],[8, 9, 10, 11, 14, 13, 4, 6, 7, 12, 0, 1, 2, 3, 5]⟩),
  (⟨4,1024,0,0,1⟩,⟨1590,[5, 6, 12, 13, 3, 7, 14, 4, 8, 11, 2, 0, 1, 9, 10],[11, 12, 10, 4, 7, 0, 1, 5, 8, 13, 14, 9, 2, 3, 6]⟩),
  (⟨4,2048,0,0,1⟩,⟨1590,[5, 6, 12, 13, 2, 7, 14, 4, 8, 10, 3, 0, 1, 9, 11],[11, 12, 4, 10, 7, 0, 1, 5, 8, 13, 9, 14, 2, 3, 6]⟩),
  (⟨4,4096,0,0,1⟩,⟨1590,[5, 6, 10, 11, 1, 8, 14, 4, 7, 13, 0, 2, 3, 9, 12],[10, 4, 11, 12, 7, 0, 1, 8, 5, 13, 2, 3, 14, 9, 6]⟩),
  (⟨4,8192,0,0,1⟩,⟨1590,[5, 6, 10, 11, 0, 8, 14, 4, 7, 12, 1, 2, 3, 9, 13],[4, 10, 11, 12, 7, 0, 1, 8, 5, 13, 2, 3, 9, 14, 6]⟩),
  (⟨4,32,0,0,1⟩,⟨440,[0, 1, 2, 3, 4, 9, 6, 14, 7, 8, 5, 10, 11, 12, 13],[0, 1, 2, 3, 4, 10, 6, 8, 9, 5, 11, 12, 13, 14, 7]⟩),
  (⟨4,64,0,0,1⟩,⟨440,[0, 1, 2, 3, 4, 9, 5, 14, 7, 8, 6, 10, 11, 12, 13],[0, 1, 2, 3, 4, 6, 10, 8, 9, 5, 11, 12, 13, 14, 7]⟩),
  (⟨14,12352,15472,1,0⟩,⟨1623,[10, 11, 7, 9, 14, 12, 13, 4, 5, 6, 8, 2, 3, 0, 1],[13, 14, 11, 12, 7, 8, 9, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3136,15472,1,0⟩,⟨1623,[12, 13, 8, 9, 14, 10, 11, 4, 5, 6, 7, 0, 1, 2, 3],[11, 12, 13, 14, 7, 8, 9, 10, 2, 3, 5, 6, 0, 1, 4]⟩),
  (⟨14,12320,15472,1,0⟩,⟨1623,[10, 11, 7, 9, 14, 12, 13, 4, 6, 5, 8, 2, 3, 0, 1],[13, 14, 11, 12, 7, 9, 8, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3104,15472,1,0⟩,⟨1623,[12, 13, 8, 9, 14, 10, 11, 4, 6, 5, 7, 0, 1, 2, 3],[11, 12, 13, 14, 7, 9, 8, 10, 2, 3, 5, 6, 0, 1, 4]⟩),
  (⟨14,12304,15472,1,0⟩,⟨1623,[10, 11, 7, 9, 14, 12, 13, 5, 6, 4, 8, 2, 3, 0, 1],[13, 14, 11, 12, 9, 7, 8, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3088,15472,1,0⟩,⟨1623,[12, 13, 8, 9, 14, 10, 11, 5, 6, 4, 7, 0, 1, 2, 3],[11, 12, 13, 14, 9, 7, 8, 10, 2, 3, 5, 6, 0, 1, 4]⟩)]
def path7_260 : List (Audit64.Path (Codec64.parse key7_260).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_260 : Quick64.row (Codec64.parse key7_260).rows (cert7_260.map Prod.fst) path7_260 = true := by decide
theorem pass7_260 : test key7_260 keys8 cert7_260 = true := by decide +kernel
theorem row7_260 : ready key7_260 keys8 := bundle _ _ cert7_260 path7_260 audit7_260 pass7_260
def key7_616 : Key := [1, 0, 0, 0, 6, 0, 5, 7, 1, 5, 1, 6, 0, 6, 0, 5, 11, 0, 4, 7, 8, 1, 11, 1, 12]
def cert7_616 : List (Raw64.Move × Ticket) := [
  (⟨5,64,1,0,1⟩,⟨25,[5, 2, 9, 3, 11, 7, 1, 4, 8, 12, 6, 10, 0],[12, 6, 1, 3, 7, 0, 10, 5, 8, 2, 11, 4, 9]⟩),
  (⟨6,0,3169,0,2⟩,⟨868,[9, 12, 13, 6, 2, 5, 1, 8, 10, 11, 0, 4, 7, 3],[10, 6, 4, 13, 11, 5, 3, 12, 7, 0, 8, 9, 1, 2]⟩),
  (⟨5,0,3169,0,2⟩,⟨868,[9, 12, 13, 5, 1, 6, 2, 7, 11, 10, 0, 3, 8, 4],[10, 4, 6, 11, 13, 3, 5, 7, 12, 0, 9, 8, 1, 2]⟩),
  (⟨0,0,3169,0,2⟩,⟨1491,[12, 13, 7, 8, 0, 3, 4, 10, 11, 1, 2, 9, 5, 6],[4, 9, 10, 5, 6, 12, 13, 2, 3, 11, 7, 8, 0, 1]⟩),
  (⟨12,3072,3169,1,1⟩,⟨657,[7, 8, 5, 6, 10, 11, 13, 0, 9, 1, 2, 3, 4, 12],[7, 9, 10, 11, 12, 2, 3, 0, 1, 8, 4, 5, 13, 6]⟩),
  (⟨12,1088,3169,1,1⟩,⟨1332,[11, 7, 6, 3, 0, 12, 13, 1, 2, 4, 9, 10, 5, 8],[4, 7, 8, 3, 9, 12, 2, 1, 13, 10, 11, 0, 5, 6]⟩),
  (⟨12,2080,3169,1,1⟩,⟨1332,[10, 8, 5, 4, 0, 12, 13, 2, 1, 3, 9, 11, 6, 7],[4, 8, 7, 9, 3, 2, 12, 13, 1, 10, 0, 11, 5, 6]⟩),
  (⟨12,65,3169,1,1⟩,⟨866,[3, 13, 6, 2, 0, 10, 5, 9, 12, 11, 8, 7, 1, 4],[4, 12, 3, 0, 13, 6, 2, 11, 10, 7, 5, 9, 8, 1]⟩),
  (⟨12,33,3169,1,1⟩,⟨866,[4, 13, 5, 1, 0, 11, 6, 9, 12, 10, 7, 8, 2, 3],[4, 3, 12, 13, 0, 2, 6, 10, 11, 7, 9, 5, 8, 1]⟩),
  (⟨11,0,3169,0,2⟩,⟨1338,[6, 7, 5, 1, 11, 3, 0, 12, 13, 9, 2, 4, 8, 10],[6, 3, 10, 5, 11, 2, 0, 1, 12, 9, 13, 4, 7, 8]⟩),
  (⟨10,0,3169,0,2⟩,⟨1338,[5, 8, 6, 2, 10, 4, 0, 12, 13, 9, 1, 3, 7, 11],[6, 10, 3, 11, 5, 0, 2, 12, 1, 9, 4, 13, 7, 8]⟩),
  (⟨12,2048,3169,1,2⟩,⟨811,[8, 10, 1, 6, 13, 14, 12, 2, 9, 11, 0, 3, 4, 5, 7],[10, 2, 7, 11, 12, 13, 3, 14, 0, 8, 1, 9, 6, 4, 5]⟩),
  (⟨12,1024,3169,1,2⟩,⟨811,[7, 11, 2, 5, 13, 14, 12, 1, 9, 10, 0, 4, 3, 6, 8],[10, 7, 2, 12, 11, 3, 13, 0, 14, 8, 9, 1, 6, 4, 5]⟩),
  (⟨12,64,3169,1,2⟩,⟨1252,[10, 3, 2, 5, 1, 13, 14, 8, 11, 4, 0, 12, 7, 9, 6],[10, 4, 2, 1, 9, 3, 14, 12, 7, 13, 0, 8, 11, 5, 6]⟩),
  (⟨12,32,3169,1,2⟩,⟨1252,[11, 4, 1, 6, 2, 13, 14, 7, 10, 3, 0, 12, 8, 9, 5],[10, 2, 4, 9, 1, 14, 3, 7, 12, 13, 8, 0, 11, 5, 6]⟩),
  (⟨12,1,3169,1,2⟩,⟨36,[9, 12, 7, 8, 3, 4, 1, 2, 0, 13, 14, 10, 11, 5, 6],[8, 6, 7, 4, 5, 13, 14, 2, 3, 0, 11, 12, 1, 9, 10]⟩)]
def path7_616 : List (Audit64.Path (Codec64.parse key7_616).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_616 : Quick64.row (Codec64.parse key7_616).rows (cert7_616.map Prod.fst) path7_616 = true := by decide
theorem pass7_616 : test key7_616 keys8 cert7_616 = true := by decide +kernel
theorem row7_616 : ready key7_616 keys8 := bundle _ _ cert7_616 path7_616 audit7_616 pass7_616
def key7_926 : Key := [1, 1, 130, 0, 4, 5, 1, 130, 131, 0, 7, 1, 0, 0, 8, 9, 0, 10, 11, 1, 12, 0, 6, 10, 0, 8, 10, 14]
def cert7_926 : List (Raw64.Move × Ticket) := [
  (⟨3,512,3,0,1⟩,⟨825,[6, 5, 7, 8, 4, 10, 11, 9, 3, 12, 0, 1, 2],[10, 11, 12, 8, 4, 1, 0, 2, 3, 7, 5, 6, 9]⟩),
  (⟨5,0,555,0,2⟩,⟨315,[5, 10, 3, 9, 6, 11, 12, 13, 4, 8, 7, 0, 1, 2],[11, 12, 13, 2, 8, 0, 4, 10, 9, 3, 1, 5, 6, 7]⟩),
  (⟨3,0,555,0,2⟩,⟨248,[11, 2, 5, 8, 4, 6, 0, 1, 10, 7, 3, 9, 12, 13],[6, 7, 1, 10, 4, 2, 5, 9, 3, 11, 8, 0, 12, 13]⟩),
  (⟨1,0,555,0,2⟩,⟨432,[6, 11, 7, 4, 8, 0, 2, 3, 9, 10, 1, 5, 12, 13],[5, 10, 6, 7, 3, 11, 0, 2, 4, 8, 9, 1, 12, 13]⟩),
  (⟨0,0,555,0,2⟩,⟨432,[6, 11, 7, 4, 8, 1, 2, 3, 9, 10, 0, 5, 12, 13],[10, 5, 6, 7, 3, 11, 0, 2, 4, 8, 9, 1, 12, 13]⟩),
  (⟨9,0,555,0,2⟩,⟨248,[6, 2, 5, 4, 8, 11, 0, 1, 10, 7, 9, 3, 12, 13],[6, 7, 1, 11, 3, 2, 0, 9, 4, 10, 8, 5, 12, 13]⟩),
  (⟨12,512,555,1,2⟩,⟨1020,[4, 3, 6, 12, 9, 7, 11, 2, 8, 13, 14, 5, 0, 1, 10],[12, 13, 7, 1, 0, 11, 2, 5, 8, 4, 14, 6, 3, 9, 10]⟩),
  (⟨12,32,555,1,2⟩,⟨1692,[0, 1, 6, 11, 5, 12, 3, 9, 10, 2, 13, 14, 7, 4, 8],[0, 1, 9, 6, 13, 4, 2, 12, 14, 7, 8, 3, 5, 10, 11]⟩),
  (⟨12,8,555,1,2⟩,⟨1020,[8, 9, 11, 12, 3, 7, 6, 2, 4, 13, 14, 5, 0, 1, 10],[12, 13, 7, 4, 8, 11, 6, 5, 0, 1, 14, 2, 3, 9, 10]⟩),
  (⟨12,2,555,1,2⟩,⟨1773,[3, 9, 0, 10, 6, 11, 2, 5, 1, 7, 13, 14, 4, 8, 12],[2, 8, 6, 0, 12, 7, 4, 9, 13, 1, 3, 5, 14, 10, 11]⟩),
  (⟨12,1,555,1,2⟩,⟨1773,[3, 9, 1, 10, 6, 11, 2, 5, 0, 7, 13, 14, 4, 8, 12],[8, 2, 6, 0, 12, 7, 4, 9, 13, 1, 3, 5, 14, 10, 11]⟩)]
def path7_926 : List (Audit64.Path (Codec64.parse key7_926).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_926 : Quick64.row (Codec64.parse key7_926).rows (cert7_926.map Prod.fst) path7_926 = true := by decide
theorem pass7_926 : test key7_926 keys8 cert7_926 = true := by decide +kernel
theorem row7_926 : ready key7_926 keys8 := bundle _ _ cert7_926 path7_926 audit7_926 pass7_926
def key7_511 : Key := [0, 1, 1, 4, 131, 0, 4, 0, 4, 5, 1, 132, 0, 7, 9, 0, 7, 0, 8, 0, 10, 12, 1, 12, 13, 1, 11, 132, 135, 1, 11, 132, 135, 141]
def cert7_511 : List (Raw64.Move × Ticket) := [
  (⟨10,4,0,0,0⟩,⟨1346,[5, 8, 11, 12, 7, 10, 6, 3, 9, 2, 1, 4, 0],[12, 10, 9, 7, 11, 0, 6, 4, 1, 8, 5, 2, 3]⟩),
  (⟨10,0,0,0,1⟩,⟨459,[7, 3, 10, 8, 2, 13, 1, 5, 0, 6, 11, 12, 4, 9],[8, 6, 4, 1, 12, 7, 9, 0, 3, 13, 2, 10, 11, 5]⟩)]
def path7_511 : List (Audit64.Path (Codec64.parse key7_511).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_511 : Quick64.row (Codec64.parse key7_511).rows (cert7_511.map Prod.fst) path7_511 = true := by decide
theorem pass7_511 : test key7_511 keys8 cert7_511 = true := by decide +kernel
theorem row7_511 : ready key7_511 keys8 := bundle _ _ cert7_511 path7_511 audit7_511 pass7_511
def key7_0 : Key := [0, 0, 0, 0, 1, 5, 1, 4, 0, 4, 5, 1, 4, 10, 134, 0, 6, 7, 1, 7, 134, 1, 7, 134, 139, 1, 6, 134, 139, 140, 0, 5, 6, 12]
def cert7_0 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1752,[9, 10, 5, 13, 4, 3, 0, 7, 1, 12, 6, 8, 11, 2],[6, 8, 13, 5, 4, 2, 10, 7, 11, 0, 1, 12, 9, 3]⟩)]
def path7_0 : List (Audit64.Path (Codec64.parse key7_0).rows) := [⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_0 : Quick64.row (Codec64.parse key7_0).rows (cert7_0.map Prod.fst) path7_0 = true := by decide
theorem pass7_0 : test key7_0 keys8 cert7_0 = true := by decide +kernel
theorem row7_0 : ready key7_0 keys8 := bundle _ _ cert7_0 path7_0 audit7_0 pass7_0
def key7_853 : Key := [1, 1, 1, 131, 1, 131, 0, 6, 1, 131, 1, 131, 0, 5, 8, 0, 7, 8, 0, 7, 0, 9, 11, 13, 0, 4, 13, 0, 10, 12, 15]
def cert7_853 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1516,[2, 6, 3, 0, 11, 9, 1, 13, 5, 7, 12, 4, 10, 8],[3, 6, 0, 2, 11, 8, 1, 9, 13, 5, 12, 4, 10, 7]⟩)]
def path7_853 : List (Audit64.Path (Codec64.parse key7_853).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_853 : Quick64.row (Codec64.parse key7_853).rows (cert7_853.map Prod.fst) path7_853 = true := by decide
theorem pass7_853 : test key7_853 keys8 cert7_853 = true := by decide +kernel
theorem row7_853 : ready key7_853 keys8 := bundle _ _ cert7_853 path7_853 audit7_853 pass7_853
def key7_560 : Key := [0, 1, 4, 0, 0, 1, 131, 0, 8, 1, 6, 0, 4, 7, 1, 6, 7, 131, 0, 7, 9, 0, 4, 6, 9, 1, 11, 131, 1, 13, 131, 138]
def cert7_560 : List (Raw64.Move × Ticket) := [
  (⟨8,64,0,0,0⟩,⟨686,[2, 8, 6, 10, 11, 1, 0, 12, 5, 4, 3, 7, 9],[6, 5, 0, 10, 9, 8, 2, 11, 1, 12, 3, 4, 7]⟩),
  (⟨8,16,0,0,0⟩,⟨672,[5, 9, 4, 0, 8, 10, 1, 7, 3, 12, 11, 6, 2],[3, 6, 12, 8, 2, 0, 11, 7, 4, 1, 5, 10, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨720,[2, 4, 7, 8, 6, 5, 3, 13, 1, 12, 0, 9, 10, 11],[10, 8, 0, 6, 1, 5, 4, 2, 3, 11, 12, 13, 9, 7]⟩)]
def path7_560 : List (Audit64.Path (Codec64.parse key7_560).rows) := [⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_560 : Quick64.row (Codec64.parse key7_560).rows (cert7_560.map Prod.fst) path7_560 = true := by decide
theorem pass7_560 : test key7_560 keys8 cert7_560 = true := by decide +kernel
theorem row7_560 : ready key7_560 keys8 := bundle _ _ cert7_560 path7_560 audit7_560 pass7_560
def key7_258 : Key := [0, 0, 4, 0, 0, 6, 0, 6, 7, 1, 1, 5, 1, 4, 0, 6, 10, 11, 0, 4, 5, 9, 1, 8, 135, 136, 137, 1, 7, 135, 136, 137, 140]
def cert7_258 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1271,[12, 9, 7, 6, 5, 10, 11, 0, 1, 3, 4, 8, 2],[7, 8, 12, 9, 10, 4, 3, 2, 11, 1, 5, 6, 0]⟩)]
def path7_258 : List (Audit64.Path (Codec64.parse key7_258).rows) := [⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_258 : Quick64.row (Codec64.parse key7_258).rows (cert7_258.map Prod.fst) path7_258 = true := by decide
theorem pass7_258 : test key7_258 keys8 cert7_258 = true := by decide +kernel
theorem row7_258 : ready key7_258 keys8 := bundle _ _ cert7_258 path7_258 audit7_258 pass7_258
def key7_724 : Key := [1, 0, 1, 5, 1, 1, 132, 133, 1, 132, 133, 134, 0, 0, 5, 7, 10, 0, 8, 10, 0, 5, 0, 4, 7, 13, 0, 9, 12, 13, 1, 10, 132, 133, 134, 135]
def cert7_724 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨690,[3, 10, 0, 13, 6, 11, 2, 4, 7, 9, 1, 5, 12, 8],[2, 10, 6, 0, 7, 11, 4, 8, 13, 9, 1, 5, 12, 3]⟩)]
def path7_724 : List (Audit64.Path (Codec64.parse key7_724).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_724 : Quick64.row (Codec64.parse key7_724).rows (cert7_724.map Prod.fst) path7_724 = true := by decide
theorem pass7_724 : test key7_724 keys8 cert7_724 = true := by decide +kernel
theorem row7_724 : ready key7_724 keys8 := bundle _ _ cert7_724 path7_724 audit7_724 pass7_724
def key7_235 : Key := [0, 0, 4, 0, 0, 0, 6, 0, 6, 8, 1, 9, 1, 8, 136, 1, 5, 7, 136, 137, 1, 4, 7, 136, 137, 138, 0, 4, 5, 6, 1, 7]
def cert7_235 : List (Raw64.Move × Ticket) := [
  (⟨8,2048,0,0,0⟩,⟨196,[2, 8, 3, 1, 4, 5, 0, 9, 11, 10, 6, 7],[6, 3, 0, 2, 4, 5, 10, 11, 1, 7, 9, 8]⟩),
  (⟨8,0,0,0,1⟩,⟨1195,[11, 8, 3, 1, 9, 4, 5, 12, 10, 2, 0, 6, 7],[10, 3, 9, 2, 5, 6, 11, 12, 1, 4, 8, 0, 7]⟩)]
def path7_235 : List (Audit64.Path (Codec64.parse key7_235).rows) := []
theorem audit7_235 : Quick64.row (Codec64.parse key7_235).rows (cert7_235.map Prod.fst) path7_235 = true := by decide
theorem pass7_235 : test key7_235 keys8 cert7_235 = true := by decide +kernel
theorem row7_235 : ready key7_235 keys8 := bundle _ _ cert7_235 path7_235 audit7_235 pass7_235
def key7_743 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 5, 8, 0, 5, 6, 0, 5, 7, 10, 1, 0, 4, 0, 12, 1, 13, 14, 130, 132, 133, 134, 1, 14, 130, 132, 133, 134, 141, 0, 9, 13, 16]
def cert7_743 : List (Raw64.Move × Ticket) := [
  (⟨11,256,0,0,0⟩,⟨603,[6, 7, 12, 10, 2, 3, 0, 9, 5, 11, 13, 1, 4, 8],[6, 11, 4, 5, 12, 8, 0, 1, 13, 7, 3, 9, 2, 10]⟩),
  (⟨11,0,0,0,1⟩,⟨635,[11, 10, 2, 3, 13, 1, 0, 8, 4, 12, 9, 5, 14, 6, 7],[6, 5, 2, 3, 8, 11, 13, 14, 7, 10, 1, 0, 9, 4, 12]⟩)]
def path7_743 : List (Audit64.Path (Codec64.parse key7_743).rows) := []
theorem audit7_743 : Quick64.row (Codec64.parse key7_743).rows (cert7_743.map Prod.fst) path7_743 = true := by decide
theorem pass7_743 : test key7_743 keys8 cert7_743 = true := by decide +kernel
theorem row7_743 : ready key7_743 keys8 := bundle _ _ cert7_743 path7_743 audit7_743 pass7_743
def key7_175 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 5, 6, 0, 4, 7, 10, 1, 5, 132, 133, 135, 1, 4, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_175 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨524,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_175 : List (Audit64.Path (Codec64.parse key7_175).rows) := []
theorem audit7_175 : Quick64.row (Codec64.parse key7_175).rows (cert7_175.map Prod.fst) path7_175 = true := by decide
theorem pass7_175 : test key7_175 keys8 cert7_175 = true := by decide +kernel
theorem row7_175 : ready key7_175 keys8 := bundle _ _ cert7_175 path7_175 audit7_175 pass7_175
end Joined64
