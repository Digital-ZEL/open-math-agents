import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_259 : Key := [0, 0, 4, 0, 0, 6, 1, 1, 1, 0, 4, 5, 0, 6, 7, 11, 0, 8, 9, 10, 1, 6, 1, 7, 140, 1, 5, 140, 141, 1, 4, 140, 141, 142]
def cert7_259 : List (Raw64.Move × Ticket) := [
  (⟨6,3072,48,0,0⟩,⟨1015,[8, 10, 11, 4, 5, 6, 7, 0, 1, 12, 13, 2, 3, 9],[7, 8, 11, 12, 3, 4, 5, 6, 0, 13, 1, 2, 9, 10]⟩),
  (⟨6,12288,48,0,0⟩,⟨1014,[7, 12, 13, 4, 5, 6, 8, 2, 3, 10, 11, 0, 1, 9],[11, 12, 7, 8, 3, 4, 5, 0, 6, 13, 9, 10, 1, 2]⟩),
  (⟨5,3072,16,0,0⟩,⟨1365,[4, 9, 0, 1, 10, 11, 7, 2, 3, 8, 5, 12, 13, 6],[2, 3, 7, 8, 0, 10, 13, 6, 9, 1, 4, 5, 11, 12]⟩),
  (⟨5,12288,16,0,0⟩,⟨1366,[4, 9, 2, 3, 12, 13, 8, 0, 1, 7, 5, 10, 11, 6],[7, 8, 2, 3, 0, 10, 13, 9, 6, 1, 11, 12, 4, 5]⟩),
  (⟨5,1088,16,0,0⟩,⟨1248,[11, 9, 5, 10, 0, 1, 4, 3, 6, 8, 12, 13, 2, 7],[4, 5, 12, 7, 6, 2, 8, 13, 9, 1, 3, 0, 10, 11]⟩),
  (⟨5,2112,16,0,0⟩,⟨1248,[10, 9, 5, 11, 0, 1, 4, 2, 6, 8, 12, 13, 3, 7],[4, 5, 7, 12, 6, 2, 8, 13, 9, 1, 0, 3, 10, 11]⟩),
  (⟨5,4160,16,0,0⟩,⟨1247,[13, 9, 5, 12, 2, 3, 4, 0, 6, 7, 10, 11, 1, 8],[7, 12, 4, 5, 6, 2, 8, 9, 13, 1, 10, 11, 3, 0]⟩),
  (⟨5,8256,16,0,0⟩,⟨1247,[12, 9, 5, 13, 2, 3, 4, 1, 6, 7, 10, 11, 0, 8],[12, 7, 4, 5, 6, 2, 8, 9, 13, 1, 10, 11, 0, 3]⟩),
  (⟨4,3072,0,0,0⟩,⟨410,[2, 3, 4, 7, 5, 6, 10, 11, 0, 1, 8, 9, 12, 13],[8, 9, 0, 1, 2, 4, 5, 3, 10, 11, 6, 7, 12, 13]⟩),
  (⟨4,12288,0,0,0⟩,⟨411,[0, 1, 4, 8, 5, 6, 12, 13, 2, 3, 7, 9, 10, 11],[0, 1, 8, 9, 2, 4, 5, 10, 3, 11, 12, 13, 6, 7]⟩),
  (⟨4,1056,0,0,0⟩,⟨1596,[10, 5, 11, 12, 13, 0, 1, 7, 2, 8, 4, 3, 6, 9],[5, 6, 8, 11, 10, 1, 12, 7, 9, 13, 0, 2, 3, 4]⟩),
  (⟨4,2080,0,0,0⟩,⟨1596,[11, 5, 10, 12, 13, 0, 1, 7, 3, 8, 4, 2, 6, 9],[5, 6, 11, 8, 10, 1, 12, 7, 9, 13, 2, 0, 3, 4]⟩),
  (⟨4,4128,0,0,0⟩,⟨1595,[12, 5, 13, 10, 11, 2, 3, 8, 1, 7, 4, 0, 6, 9],[11, 8, 5, 6, 10, 1, 12, 9, 7, 13, 3, 4, 0, 2]⟩),
  (⟨4,8224,0,0,0⟩,⟨1595,[13, 5, 12, 10, 11, 2, 3, 8, 0, 7, 4, 1, 6, 9],[8, 11, 5, 6, 10, 1, 12, 9, 7, 13, 3, 4, 2, 0]⟩),
  (⟨4,1088,0,0,0⟩,⟨1596,[10, 6, 11, 12, 13, 0, 1, 7, 2, 8, 4, 3, 5, 9],[5, 6, 8, 11, 10, 12, 1, 7, 9, 13, 0, 2, 3, 4]⟩),
  (⟨4,2112,0,0,0⟩,⟨1596,[11, 6, 10, 12, 13, 0, 1, 7, 3, 8, 4, 2, 5, 9],[5, 6, 11, 8, 10, 12, 1, 7, 9, 13, 2, 0, 3, 4]⟩),
  (⟨4,4160,0,0,0⟩,⟨1595,[12, 6, 13, 10, 11, 2, 3, 8, 1, 7, 4, 0, 5, 9],[11, 8, 5, 6, 10, 12, 1, 9, 7, 13, 3, 4, 0, 2]⟩),
  (⟨4,8256,0,0,0⟩,⟨1595,[13, 6, 12, 10, 11, 2, 3, 8, 0, 7, 4, 1, 5, 9],[8, 11, 5, 6, 10, 12, 1, 9, 7, 13, 3, 4, 2, 0]⟩),
  (⟨6,1024,48,0,1⟩,⟨1668,[12, 13, 9, 0, 1, 8, 2, 3, 10, 11, 6, 14, 7, 4, 5],[3, 4, 6, 7, 13, 14, 10, 12, 5, 2, 8, 9, 0, 1, 11]⟩),
  (⟨6,2048,48,0,1⟩,⟨1668,[12, 13, 9, 0, 1, 8, 3, 2, 11, 10, 6, 14, 7, 4, 5],[3, 4, 7, 6, 13, 14, 10, 12, 5, 2, 9, 8, 0, 1, 11]⟩),
  (⟨6,4096,48,0,1⟩,⟨1660,[10, 11, 9, 2, 3, 7, 1, 0, 12, 13, 6, 14, 8, 4, 5],[7, 6, 3, 4, 13, 14, 10, 5, 12, 2, 0, 1, 8, 9, 11]⟩),
  (⟨6,8192,48,0,1⟩,⟨1660,[10, 11, 9, 2, 3, 7, 0, 1, 13, 12, 6, 14, 8, 4, 5],[6, 7, 3, 4, 13, 14, 10, 5, 12, 2, 0, 1, 9, 8, 11]⟩),
  (⟨5,1024,16,0,1⟩,⟨42,[8, 9, 0, 1, 7, 4, 6, 5, 2, 10, 14, 3, 11, 12, 13],[2, 3, 8, 11, 5, 7, 6, 4, 0, 1, 9, 12, 13, 14, 10]⟩),
  (⟨5,2048,16,0,1⟩,⟨42,[8, 9, 0, 1, 7, 4, 6, 5, 3, 11, 14, 2, 10, 12, 13],[2, 3, 11, 8, 5, 7, 6, 4, 0, 1, 12, 9, 13, 14, 10]⟩),
  (⟨5,4096,16,0,1⟩,⟨41,[7, 9, 2, 3, 8, 4, 6, 5, 1, 12, 14, 0, 13, 10, 11],[11, 8, 2, 3, 5, 7, 6, 0, 4, 1, 13, 14, 9, 12, 10]⟩),
  (⟨5,8192,16,0,1⟩,⟨41,[7, 9, 2, 3, 8, 4, 6, 5, 0, 13, 14, 1, 12, 10, 11],[8, 11, 2, 3, 5, 7, 6, 0, 4, 1, 13, 14, 12, 9, 10]⟩),
  (⟨5,64,16,0,1⟩,⟨1871,[10, 11, 12, 13, 6, 14, 7, 8, 0, 1, 2, 3, 9, 5, 4],[8, 9, 10, 11, 14, 13, 4, 6, 7, 12, 0, 1, 2, 3, 5]⟩),
  (⟨4,1024,0,0,1⟩,⟨1590,[5, 6, 12, 13, 2, 7, 14, 4, 8, 11, 3, 0, 1, 9, 10],[11, 12, 4, 10, 7, 0, 1, 5, 8, 13, 14, 9, 2, 3, 6]⟩),
  (⟨4,2048,0,0,1⟩,⟨1590,[5, 6, 12, 13, 3, 7, 14, 4, 8, 10, 2, 0, 1, 9, 11],[11, 12, 10, 4, 7, 0, 1, 5, 8, 13, 9, 14, 2, 3, 6]⟩),
  (⟨4,4096,0,0,1⟩,⟨1589,[5, 6, 10, 11, 1, 8, 14, 4, 7, 13, 0, 2, 3, 9, 12],[10, 4, 11, 12, 7, 0, 1, 8, 5, 13, 2, 3, 14, 9, 6]⟩),
  (⟨4,8192,0,0,1⟩,⟨1589,[5, 6, 10, 11, 0, 8, 14, 4, 7, 12, 1, 2, 3, 9, 13],[4, 10, 11, 12, 7, 0, 1, 8, 5, 13, 2, 3, 9, 14, 6]⟩),
  (⟨4,32,0,0,1⟩,⟨439,[0, 1, 2, 3, 4, 9, 6, 14, 7, 8, 5, 10, 11, 12, 13],[0, 1, 2, 3, 4, 10, 6, 8, 9, 5, 11, 12, 13, 14, 7]⟩),
  (⟨4,64,0,0,1⟩,⟨439,[0, 1, 2, 3, 4, 9, 5, 14, 7, 8, 6, 10, 11, 12, 13],[0, 1, 2, 3, 4, 6, 10, 8, 9, 5, 11, 12, 13, 14, 7]⟩),
  (⟨14,12352,15472,1,0⟩,⟨1621,[10, 11, 7, 9, 14, 12, 13, 4, 5, 6, 8, 2, 3, 0, 1],[13, 14, 11, 12, 7, 8, 9, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3136,15472,1,0⟩,⟨1622,[12, 13, 8, 9, 14, 10, 11, 4, 5, 6, 7, 0, 1, 2, 3],[11, 12, 13, 14, 7, 8, 9, 10, 2, 3, 5, 6, 0, 1, 4]⟩),
  (⟨14,12320,15472,1,0⟩,⟨1621,[10, 11, 7, 9, 14, 12, 13, 4, 6, 5, 8, 2, 3, 0, 1],[13, 14, 11, 12, 7, 9, 8, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3104,15472,1,0⟩,⟨1622,[12, 13, 8, 9, 14, 10, 11, 4, 6, 5, 7, 0, 1, 2, 3],[11, 12, 13, 14, 7, 9, 8, 10, 2, 3, 5, 6, 0, 1, 4]⟩),
  (⟨14,12304,15472,1,0⟩,⟨1621,[10, 11, 7, 9, 14, 12, 13, 5, 6, 4, 8, 2, 3, 0, 1],[13, 14, 11, 12, 9, 7, 8, 2, 10, 3, 0, 1, 5, 6, 4]⟩),
  (⟨14,3088,15472,1,0⟩,⟨1622,[12, 13, 8, 9, 14, 10, 11, 5, 6, 4, 7, 0, 1, 2, 3],[11, 12, 13, 14, 9, 7, 8, 10, 2, 3, 5, 6, 0, 1, 4]⟩)]
def path7_259 : List (Audit64.Path (Codec64.parse key7_259).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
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
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_259 : Quick64.row (Codec64.parse key7_259).rows (cert7_259.map Prod.fst) path7_259 = true := by decide
theorem pass7_259 : test key7_259 keys8 cert7_259 = true := by decide +kernel
theorem row7_259 : ready key7_259 keys8 := bundle _ _ cert7_259 path7_259 audit7_259 pass7_259
def key7_582 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 9, 11, 0, 6, 10, 12, 0, 7, 11, 0, 8, 10, 14]
def cert7_582 : List (Raw64.Move × Ticket) := [
  (⟨4,32,14,0,1⟩,⟨1093,[3, 8, 0, 11, 12, 9, 4, 2, 6, 5, 1, 7, 10],[2, 10, 7, 0, 6, 9, 8, 11, 1, 5, 12, 3, 4]⟩),
  (⟨2,8,2,0,1⟩,⟨1261,[12, 0, 4, 8, 10, 6, 3, 9, 7, 1, 2, 5, 11],[1, 9, 10, 6, 2, 11, 5, 8, 3, 7, 4, 12, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[3, 12, 13, 5, 8, 7, 9, 4, 2, 6, 0, 11, 10, 1],[10, 13, 8, 0, 7, 3, 9, 5, 4, 6, 12, 11, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[2, 12, 13, 4, 11, 6, 10, 5, 3, 7, 0, 8, 9, 1],[10, 13, 0, 8, 3, 7, 5, 9, 11, 12, 6, 4, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[5, 12, 13, 3, 10, 7, 11, 2, 4, 6, 0, 9, 8, 1],[10, 13, 7, 3, 8, 0, 9, 5, 12, 11, 4, 6, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[4, 12, 13, 2, 9, 6, 8, 3, 5, 7, 0, 10, 11, 1],[10, 13, 3, 7, 0, 8, 5, 9, 6, 4, 11, 12, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1824,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[3, 5, 2, 11, 13, 0, 6, 7, 1, 10, 4, 9, 8, 12],[5, 8, 2, 0, 10, 1, 6, 7, 12, 11, 9, 3, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[2, 4, 3, 8, 13, 0, 7, 6, 1, 9, 5, 10, 11, 12],[5, 8, 0, 2, 1, 10, 7, 6, 3, 9, 11, 12, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[5, 3, 4, 9, 13, 0, 6, 7, 1, 8, 2, 11, 10, 12],[5, 8, 10, 1, 2, 0, 6, 7, 9, 3, 12, 11, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[4, 2, 5, 10, 13, 0, 7, 6, 1, 11, 3, 8, 9, 12],[5, 8, 1, 10, 0, 2, 7, 6, 11, 12, 3, 9, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[4, 3, 1, 7, 0, 12, 5, 6, 10, 9, 2, 13, 14, 8, 11],[4, 2, 10, 1, 0, 6, 7, 3, 13, 9, 8, 14, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[5, 2, 1, 6, 0, 12, 4, 7, 9, 10, 3, 13, 14, 11, 8],[4, 2, 1, 10, 6, 0, 3, 7, 14, 8, 9, 13, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[2, 5, 1, 7, 0, 12, 3, 6, 8, 11, 4, 13, 14, 10, 9],[4, 2, 0, 6, 10, 1, 7, 3, 8, 14, 13, 9, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[3, 4, 1, 6, 0, 12, 2, 7, 11, 8, 5, 13, 14, 9, 10],[4, 2, 6, 0, 1, 10, 3, 7, 9, 13, 14, 8, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1397,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_582 : List (Audit64.Path (Codec64.parse key7_582).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_582 : Quick64.row (Codec64.parse key7_582).rows (cert7_582.map Prod.fst) path7_582 = true := by decide
theorem pass7_582 : test key7_582 keys8 cert7_582 = true := by decide +kernel
theorem row7_582 : ready key7_582 keys8 := bundle _ _ cert7_582 path7_582 audit7_582 pass7_582
def key7_849 : Key := [1, 1, 1, 131, 0, 5, 6, 0, 0, 8, 0, 4, 8, 9, 0, 8, 0, 9, 1, 11, 131, 132, 1, 12, 131, 132, 139, 0, 7, 11, 12]
def cert7_849 : List (Raw64.Move × Ticket) := [
  (⟨2,0,1543,0,2⟩,⟨1295,[0, 11, 12, 13, 3, 9, 10, 6, 2, 7, 8, 1, 4, 5],[0, 11, 8, 4, 12, 13, 7, 9, 10, 5, 6, 1, 2, 3]⟩),
  (⟨1,0,1543,0,2⟩,⟨1295,[0, 11, 12, 13, 3, 9, 10, 6, 1, 7, 8, 2, 4, 5],[0, 8, 11, 4, 12, 13, 7, 9, 10, 5, 6, 1, 2, 3]⟩),
  (⟨0,0,1543,0,2⟩,⟨853,[11, 12, 13, 3, 7, 8, 4, 5, 1, 2, 6, 0, 9, 10],[11, 8, 9, 3, 6, 7, 10, 4, 5, 12, 13, 0, 1, 2]⟩),
  (⟨12,1028,1543,1,1⟩,⟨325,[12, 5, 0, 9, 13, 4, 3, 8, 11, 10, 7, 6, 1, 2],[2, 12, 13, 6, 5, 1, 11, 10, 7, 3, 9, 8, 0, 4]⟩),
  (⟨12,516,1543,1,1⟩,⟨325,[12, 4, 0, 10, 13, 5, 3, 7, 11, 9, 8, 6, 1, 2],[2, 12, 13, 6, 1, 5, 11, 7, 10, 9, 3, 8, 0, 4]⟩),
  (⟨12,1026,1543,1,1⟩,⟨325,[12, 5, 0, 9, 13, 4, 3, 8, 11, 10, 7, 6, 2, 1],[2, 13, 12, 6, 5, 1, 11, 10, 7, 3, 9, 8, 0, 4]⟩),
  (⟨12,514,1543,1,1⟩,⟨325,[12, 4, 0, 10, 13, 5, 3, 7, 11, 9, 8, 6, 2, 1],[2, 13, 12, 6, 1, 5, 11, 7, 10, 9, 3, 8, 0, 4]⟩),
  (⟨10,0,1543,0,2⟩,⟨285,[6, 8, 12, 13, 3, 4, 10, 1, 2, 9, 0, 7, 5, 11],[10, 7, 8, 4, 5, 12, 0, 11, 1, 9, 6, 13, 2, 3]⟩),
  (⟨9,0,1543,0,2⟩,⟨285,[6, 7, 12, 13, 3, 5, 9, 1, 2, 10, 0, 8, 4, 11],[10, 7, 8, 4, 12, 5, 0, 1, 11, 6, 9, 13, 2, 3]⟩),
  (⟨12,1024,1543,1,2⟩,⟨1881,[9, 1, 2, 0, 10, 3, 4, 8, 5, 11, 12, 13, 14, 6, 7],[3, 1, 2, 5, 6, 8, 13, 14, 7, 0, 4, 9, 10, 11, 12]⟩),
  (⟨12,512,1543,1,2⟩,⟨1881,[10, 1, 2, 0, 9, 3, 5, 7, 4, 11, 12, 13, 14, 6, 8],[3, 1, 2, 5, 8, 6, 13, 7, 14, 4, 0, 9, 10, 11, 12]⟩),
  (⟨12,4,1543,1,2⟩,⟨130,[3, 6, 11, 9, 10, 0, 7, 8, 12, 1, 4, 5, 13, 14, 2],[5, 9, 14, 0, 10, 11, 1, 6, 7, 3, 4, 2, 8, 12, 13]⟩),
  (⟨12,2,1543,1,2⟩,⟨130,[3, 6, 11, 9, 10, 0, 7, 8, 12, 2, 4, 5, 13, 14, 1],[5, 14, 9, 0, 10, 11, 1, 6, 7, 3, 4, 2, 8, 12, 13]⟩),
  (⟨12,1,1543,1,2⟩,⟨1499,[13, 14, 11, 7, 8, 0, 6, 1, 2, 3, 12, 9, 10, 4, 5],[5, 7, 8, 9, 13, 14, 6, 3, 4, 11, 12, 2, 10, 0, 1]⟩)]
def path7_849 : List (Audit64.Path (Codec64.parse key7_849).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_849 : Quick64.row (Codec64.parse key7_849).rows (cert7_849.map Prod.fst) path7_849 = true := by decide
theorem pass7_849 : test key7_849 keys8 cert7_849 = true := by decide +kernel
theorem row7_849 : ready key7_849 keys8 := bundle _ _ cert7_849 path7_849 audit7_849 pass7_849
def key7_502 : Key := [0, 1, 1, 1, 132, 1, 1, 0, 4, 6, 7, 0, 9, 0, 4, 0, 5, 8, 11, 0, 5, 12, 0, 11, 12, 14, 1, 4, 132, 133, 135]
def cert7_502 : List (Raw64.Move × Ticket) := [
  (⟨1,16,0,0,0⟩,⟨1131,[4, 0, 10, 5, 2, 3, 8, 6, 9, 12, 11, 7, 1],[1, 12, 4, 5, 0, 3, 7, 11, 6, 8, 2, 10, 9]⟩),
  (⟨1,0,0,0,1⟩,⟨1352,[4, 9, 10, 0, 8, 12, 2, 3, 7, 6, 1, 11, 13, 5],[3, 10, 6, 7, 0, 13, 9, 8, 4, 1, 2, 11, 5, 12]⟩)]
def path7_502 : List (Audit64.Path (Codec64.parse key7_502).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_502 : Quick64.row (Codec64.parse key7_502).rows (cert7_502.map Prod.fst) path7_502 = true := by decide
theorem pass7_502 : test key7_502 keys8 cert7_502 = true := by decide +kernel
theorem row7_502 : ready key7_502 keys8 := bundle _ _ cert7_502 path7_502 audit7_502 pass7_502
def key7_941 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 0, 4, 7, 0, 0, 6, 7, 0, 5, 7, 11, 0, 8, 10, 0, 8, 9, 13, 1, 10, 130, 131, 132, 1, 10, 130, 131, 132, 141]
def cert7_941 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨748,[10, 13, 6, 0, 4, 9, 11, 12, 7, 8, 5, 1, 2, 3],[3, 11, 12, 13, 4, 10, 2, 8, 9, 5, 0, 6, 7, 1]⟩)]
def path7_941 : List (Audit64.Path (Codec64.parse key7_941).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_941 : Quick64.row (Codec64.parse key7_941).rows (cert7_941.map Prod.fst) path7_941 = true := by decide
theorem pass7_941 : test key7_941 keys8 cert7_941 = true := by decide +kernel
theorem row7_941 : ready key7_941 keys8 := bundle _ _ cert7_941 path7_941 audit7_941 pass7_941
def key7_943 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 132, 1, 132, 0, 4, 5, 0, 10, 0, 8, 11, 1, 12, 0, 6, 7, 11, 0, 7, 9, 0, 7, 8, 15]
def cert7_943 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1059,[8, 9, 5, 7, 6, 11, 3, 2, 4, 10, 13, 0, 1, 12],[11, 12, 7, 6, 8, 2, 4, 3, 0, 1, 9, 5, 13, 10]⟩)]
def path7_943 : List (Audit64.Path (Codec64.parse key7_943).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_943 : Quick64.row (Codec64.parse key7_943).rows (cert7_943.map Prod.fst) path7_943 = true := by decide
theorem pass7_943 : test key7_943 keys8 cert7_943 = true := by decide +kernel
theorem row7_943 : ready key7_943 keys8 := bundle _ _ cert7_943 path7_943 audit7_943 pass7_943
def key7_603 : Key := [1, 0, 0, 0, 5, 0, 6, 1, 5, 1, 6, 0, 5, 6, 0, 4, 11, 1, 8, 130, 135, 136, 1, 7, 130, 135, 136, 139, 0, 4, 7, 8, 1, 12]
def cert7_603 : List (Raw64.Move × Ticket) := [
  (⟨0,4096,0,0,0⟩,⟨1641,[9, 10, 1, 2, 12, 3, 4, 8, 0, 11, 5, 6, 7],[8, 2, 3, 5, 6, 10, 11, 12, 7, 0, 1, 9, 4]⟩),
  (⟨0,32,0,0,0⟩,⟨242,[2, 8, 0, 12, 5, 4, 3, 7, 1, 9, 11, 10, 6],[2, 8, 0, 6, 5, 4, 12, 7, 1, 9, 11, 10, 3]⟩),
  (⟨0,64,0,0,0⟩,⟨242,[1, 8, 0, 12, 6, 3, 4, 7, 2, 10, 11, 9, 5],[2, 0, 8, 5, 6, 12, 4, 7, 1, 11, 9, 10, 3]⟩),
  (⟨0,0,0,0,1⟩,⟨789,[7, 12, 1, 2, 13, 9, 10, 8, 0, 5, 6, 11, 3, 4],[8, 2, 3, 12, 13, 9, 10, 0, 7, 5, 6, 11, 1, 4]⟩)]
def path7_603 : List (Audit64.Path (Codec64.parse key7_603).rows) := []
theorem audit7_603 : Quick64.row (Codec64.parse key7_603).rows (cert7_603.map Prod.fst) path7_603 = true := by decide
theorem pass7_603 : test key7_603 keys8 cert7_603 = true := by decide +kernel
theorem row7_603 : ready key7_603 keys8 := bundle _ _ cert7_603 path7_603 audit7_603 pass7_603
def key7_333 : Key := [0, 0, 4, 1, 1, 0, 0, 4, 6, 1, 4, 5, 133, 0, 5, 7, 1, 133, 0, 11, 12, 1, 8, 133, 136, 138, 1, 8, 133, 136, 138, 140, 0, 8, 9, 13]
def cert7_333 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨749,[12, 2, 1, 3, 5, 7, 0, 8, 10, 11, 9, 6, 4],[6, 2, 1, 3, 12, 4, 11, 5, 7, 10, 8, 9, 0]⟩),
  (⟨6,0,0,0,1⟩,⟨271,[0, 12, 13, 6, 4, 2, 3, 7, 8, 5, 9, 1, 10, 11],[0, 11, 5, 6, 4, 9, 3, 7, 8, 10, 12, 13, 1, 2]⟩)]
def path7_333 : List (Audit64.Path (Codec64.parse key7_333).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_333 : Quick64.row (Codec64.parse key7_333).rows (cert7_333.map Prod.fst) path7_333 = true := by decide
theorem pass7_333 : test key7_333 keys8 cert7_333 = true := by decide +kernel
theorem row7_333 : ready key7_333 keys8 := bundle _ _ cert7_333 path7_333 audit7_333 pass7_333
def key7_780 : Key := [1, 1, 0, 0, 1, 130, 0, 7, 1, 6, 130, 134, 1, 6, 130, 134, 136, 0, 8, 0, 4, 6, 9, 0, 4, 5, 12, 0, 7, 9, 12, 1, 7, 134]
def cert7_780 : List (Raw64.Move × Ticket) := [
  (⟨0,4096,0,0,0⟩,⟨743,[5, 4, 0, 10, 12, 1, 8, 2, 3, 9, 6, 7, 11],[2, 5, 7, 8, 1, 0, 10, 11, 6, 9, 3, 12, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨1451,[13, 1, 3, 2, 8, 11, 0, 9, 10, 12, 4, 5, 6, 7],[6, 1, 3, 2, 10, 11, 12, 13, 4, 7, 8, 5, 9, 0]⟩)]
def path7_780 : List (Audit64.Path (Codec64.parse key7_780).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_780 : Quick64.row (Codec64.parse key7_780).rows (cert7_780.map Prod.fst) path7_780 = true := by decide
theorem pass7_780 : test key7_780 keys8 cert7_780 = true := by decide +kernel
theorem row7_780 : ready key7_780 keys8 := bundle _ _ cert7_780 path7_780 audit7_780 pass7_780
def key7_283 : Key := [0, 0, 4, 0, 4, 0, 0, 7, 0, 7, 1, 6, 1, 5, 136, 0, 4, 8, 1, 6, 9, 136, 137, 1, 5, 9, 136, 137, 139, 1, 7, 1, 8, 136, 137, 139, 140, 1, 12, 136, 137, 139, 140, 142]
def cert7_283 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1042,[4, 12, 9, 10, 13, 6, 1, 7, 5, 3, 14, 0, 8, 2, 11],[11, 6, 13, 9, 0, 8, 5, 7, 12, 2, 3, 14, 1, 4, 10]⟩)]
def path7_283 : List (Audit64.Path (Codec64.parse key7_283).rows) := [⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_283 : Quick64.row (Codec64.parse key7_283).rows (cert7_283.map Prod.fst) path7_283 = true := by decide
theorem pass7_283 : test key7_283 keys8 cert7_283 = true := by decide +kernel
theorem row7_283 : ready key7_283 keys8 := bundle _ _ cert7_283 path7_283 audit7_283 pass7_283
def key7_791 : Key := [1, 1, 0, 0, 6, 0, 5, 0, 8, 1, 9, 130, 0, 6, 7, 0, 4, 11, 0, 8, 9, 1, 12, 13, 130, 136, 1, 7, 130, 136, 140, 1, 6, 130, 136, 140, 141]
def cert7_791 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1130,[13, 9, 7, 0, 1, 11, 12, 8, 5, 10, 2, 3, 4, 6],[3, 4, 10, 11, 12, 8, 13, 2, 7, 1, 9, 5, 6, 0]⟩)]
def path7_791 : List (Audit64.Path (Codec64.parse key7_791).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_791 : Quick64.row (Codec64.parse key7_791).rows (cert7_791.map Prod.fst) path7_791 = true := by decide
theorem pass7_791 : test key7_791 keys8 cert7_791 = true := by decide +kernel
theorem row7_791 : ready key7_791 keys8 := bundle _ _ cert7_791 path7_791 audit7_791 pass7_791
def key7_385 : Key := [0, 0, 4, 1, 4, 1, 5, 132, 1, 132, 133, 1, 132, 133, 134, 0, 6, 7, 0, 0, 10, 11, 0, 4, 5, 12, 0, 8, 9, 11, 1, 11, 132, 133, 134, 135]
def cert7_385 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨414,[8, 7, 1, 2, 4, 5, 0, 10, 6, 3, 9, 12, 11],[6, 2, 3, 9, 4, 5, 8, 1, 0, 10, 7, 12, 11]⟩)]
def path7_385 : List (Audit64.Path (Codec64.parse key7_385).rows) := []
theorem audit7_385 : Quick64.row (Codec64.parse key7_385).rows (cert7_385.map Prod.fst) path7_385 = true := by decide
theorem pass7_385 : test key7_385 keys8 cert7_385 = true := by decide +kernel
theorem row7_385 : ready key7_385 keys8 := bundle _ _ cert7_385 path7_385 audit7_385 pass7_385
end Joined64
