import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_84 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 1, 6, 1, 0, 10, 1, 5, 134, 0, 5, 8, 11, 1, 4, 134, 138, 1, 4, 134, 138, 140, 0, 7, 11, 1, 16]
def cert7_84 : List (Raw64.Move × Ticket) := [
  (⟨5,9216,16,0,0⟩,⟨372,[5, 7, 6, 3, 12, 10, 0, 11, 8, 13, 2, 9, 1, 4],[6, 12, 10, 3, 13, 0, 2, 1, 8, 11, 5, 7, 4, 9]⟩),
  (⟨5,10240,16,0,0⟩,⟨372,[5, 7, 6, 3, 12, 11, 0, 10, 8, 13, 2, 9, 1, 4],[6, 12, 10, 3, 13, 0, 2, 1, 8, 11, 7, 5, 4, 9]⟩),
  (⟨5,1088,16,0,0⟩,⟨1253,[4, 7, 12, 11, 6, 0, 3, 2, 1, 5, 13, 10, 8, 9],[5, 8, 7, 6, 0, 9, 4, 1, 12, 13, 11, 3, 2, 10]⟩),
  (⟨5,2112,16,0,0⟩,⟨1253,[4, 7, 12, 10, 6, 0, 3, 2, 1, 5, 13, 11, 8, 9],[5, 8, 7, 6, 0, 9, 4, 1, 12, 13, 3, 11, 2, 10]⟩),
  (⟨5,8256,16,0,0⟩,⟨1099,[8, 3, 5, 0, 9, 7, 13, 12, 1, 6, 10, 11, 2, 4],[3, 8, 12, 1, 13, 2, 9, 5, 0, 4, 10, 11, 7, 6]⟩),
  (⟨6,256,48,0,1⟩,⟨249,[6, 1, 4, 0, 7, 9, 8, 10, 11, 13, 12, 3, 5, 14, 2],[3, 1, 14, 11, 2, 12, 0, 4, 6, 5, 7, 8, 10, 9, 13]⟩),
  (⟨5,1024,16,0,1⟩,⟨1708,[13, 4, 7, 6, 5, 14, 8, 3, 12, 11, 9, 1, 10, 2, 0],[14, 11, 13, 7, 1, 4, 3, 2, 6, 10, 12, 9, 8, 0, 5]⟩),
  (⟨5,2048,16,0,1⟩,⟨1708,[13, 4, 7, 6, 5, 14, 8, 3, 12, 10, 9, 1, 11, 2, 0],[14, 11, 13, 7, 1, 4, 3, 2, 6, 10, 9, 12, 8, 0, 5]⟩),
  (⟨5,8192,16,0,1⟩,⟨1314,[13, 2, 10, 11, 0, 6, 8, 9, 3, 5, 12, 7, 4, 1, 14],[4, 13, 1, 8, 12, 9, 5, 11, 6, 7, 2, 3, 10, 0, 14]⟩),
  (⟨5,64,16,0,1⟩,⟨846,[7, 13, 14, 0, 5, 10, 11, 8, 1, 9, 2, 12, 3, 4, 6],[3, 8, 10, 12, 13, 4, 14, 0, 7, 9, 5, 6, 11, 1, 2]⟩),
  (⟨4,8192,0,0,1⟩,⟨1551,[6, 14, 4, 9, 1, 8, 12, 2, 5, 13, 10, 11, 3, 0, 7],[13, 4, 7, 12, 2, 8, 0, 14, 5, 3, 10, 11, 6, 9, 1]⟩),
  (⟨4,32,0,0,1⟩,⟨861,[3, 14, 8, 12, 10, 11, 9, 4, 2, 7, 6, 13, 1, 0, 5],[13, 12, 8, 0, 7, 14, 10, 9, 2, 6, 4, 5, 3, 11, 1]⟩),
  (⟨14,10496,11632,1,0⟩,⟨993,[12, 6, 10, 5, 14, 7, 9, 13, 2, 0, 8, 3, 11, 1, 4],[9, 13, 8, 11, 14, 3, 1, 5, 10, 6, 2, 12, 0, 7, 4]⟩),
  (⟨14,9472,11632,1,0⟩,⟨993,[12, 6, 11, 5, 14, 7, 9, 13, 2, 0, 8, 3, 10, 1, 4],[9, 13, 8, 11, 14, 3, 1, 5, 10, 6, 12, 2, 0, 7, 4]⟩),
  (⟨14,10304,11632,1,0⟩,⟨374,[12, 0, 10, 7, 2, 6, 5, 1, 3, 4, 11, 9, 14, 8, 13],[1, 7, 4, 8, 9, 6, 5, 3, 13, 11, 2, 10, 0, 14, 12]⟩),
  (⟨14,9280,11632,1,0⟩,⟨374,[12, 0, 11, 7, 2, 6, 5, 1, 3, 4, 10, 9, 14, 8, 13],[1, 7, 4, 8, 9, 6, 5, 3, 13, 11, 10, 2, 0, 14, 12]⟩),
  (⟨14,2336,11632,1,0⟩,⟨374,[2, 0, 10, 1, 12, 8, 13, 7, 3, 4, 11, 9, 14, 6, 5],[1, 3, 0, 8, 9, 14, 13, 7, 5, 11, 2, 10, 4, 6, 12]⟩),
  (⟨14,1312,11632,1,0⟩,⟨374,[2, 0, 11, 1, 12, 8, 13, 7, 3, 4, 10, 9, 14, 6, 5],[1, 3, 0, 8, 9, 14, 13, 7, 5, 11, 10, 2, 4, 6, 12]⟩),
  (⟨14,2144,11632,1,0⟩,⟨993,[2, 8, 10, 13, 14, 1, 9, 5, 12, 0, 6, 3, 11, 7, 4],[9, 5, 0, 11, 14, 7, 10, 13, 1, 6, 2, 12, 8, 3, 4]⟩),
  (⟨14,1120,11632,1,0⟩,⟨993,[2, 8, 11, 13, 14, 1, 9, 5, 12, 0, 6, 3, 10, 7, 4],[9, 5, 0, 11, 14, 7, 10, 13, 1, 6, 12, 2, 8, 3, 4]⟩),
  (⟨11,8192,1392,0,1⟩,⟨1303,[5, 12, 14, 13, 8, 10, 4, 3, 9, 7, 6, 1, 11, 0, 2],[13, 11, 14, 7, 6, 0, 10, 9, 4, 8, 5, 12, 1, 3, 2]⟩),
  (⟨10,8192,368,0,1⟩,⟨322,[10, 3, 8, 4, 9, 12, 1, 11, 6, 13, 2, 14, 0, 5, 7],[12, 6, 10, 1, 3, 13, 8, 14, 2, 4, 0, 7, 5, 9, 11]⟩),
  (⟨8,8192,112,0,1⟩,⟨1096,[14, 9, 0, 8, 6, 10, 11, 5, 13, 12, 7, 1, 2, 3, 4],[2, 11, 12, 13, 14, 7, 4, 10, 3, 1, 5, 6, 9, 8, 0]⟩)]
def path7_84 : List (Audit64.Path (Codec64.parse key7_84).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_84 : Quick64.row (Codec64.parse key7_84).rows (cert7_84.map Prod.fst) path7_84 = true := by decide
theorem pass7_84 : test key7_84 keys8 cert7_84 = true := by decide +kernel
theorem row7_84 : ready key7_84 keys8 := bundle _ _ cert7_84 path7_84 audit7_84 pass7_84
def key7_372 : Key := [0, 0, 4, 1, 1, 132, 1, 132, 133, 0, 4, 5, 1, 1, 0, 9, 10, 11, 0, 6, 0, 7, 13, 0, 8, 13, 14, 1, 4, 132, 133, 134, 1, 5, 132, 133, 134, 142]
def cert7_372 : List (Raw64.Move × Ticket) := [
  (⟨7,12288,92,0,0⟩,⟨1873,[2, 3, 4, 12, 13, 5, 0, 1, 6, 7, 9, 10, 11, 8],[6, 7, 0, 1, 2, 5, 8, 9, 13, 10, 11, 12, 3, 4]⟩),
  (⟨6,12288,28,0,0⟩,⟨209,[6, 9, 10, 11, 2, 3, 4, 7, 8, 5, 12, 13, 0, 1],[12, 13, 4, 5, 6, 9, 0, 7, 8, 1, 2, 3, 10, 11]⟩),
  (⟨6,4224,28,0,0⟩,⟨763,[0, 13, 8, 12, 2, 3, 4, 9, 10, 11, 6, 5, 1, 7],[0, 12, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 3, 1]⟩),
  (⟨6,8320,28,0,0⟩,⟨763,[1, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 5, 0, 7],[12, 0, 4, 5, 6, 11, 10, 13, 2, 7, 8, 9, 1, 3]⟩),
  (⟨7,4096,92,0,1⟩,⟨1031,[7, 14, 9, 10, 11, 2, 3, 4, 0, 5, 8, 6, 1, 12, 13],[8, 12, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 13, 14, 1]⟩),
  (⟨7,8192,92,0,1⟩,⟨1031,[7, 14, 9, 10, 11, 2, 3, 4, 1, 5, 8, 6, 0, 13, 12],[12, 8, 5, 6, 7, 9, 11, 0, 10, 2, 3, 4, 14, 13, 1]⟩),
  (⟨6,4096,28,0,1⟩,⟨291,[6, 5, 7, 13, 1, 14, 8, 0, 2, 3, 4, 9, 10, 11, 12],[7, 4, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 14, 3, 5]⟩),
  (⟨6,8192,28,0,1⟩,⟨291,[6, 5, 7, 12, 0, 14, 8, 1, 2, 3, 4, 9, 10, 11, 13],[4, 7, 8, 9, 10, 1, 0, 2, 6, 11, 12, 13, 3, 14, 5]⟩),
  (⟨6,128,28,0,1⟩,⟨1257,[7, 0, 1, 2, 3, 4, 12, 13, 5, 6, 14, 8, 9, 10, 11],[1, 2, 3, 4, 5, 8, 9, 0, 11, 12, 13, 14, 6, 7, 10]⟩),
  (⟨4,64,12,0,1⟩,⟨1238,[7, 9, 10, 6, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 3, 0, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨4,128,12,0,1⟩,⟨1238,[6, 9, 10, 7, 2, 3, 4, 11, 12, 13, 5, 14, 0, 1, 8],[12, 13, 4, 5, 6, 10, 0, 3, 14, 1, 2, 7, 8, 9, 11]⟩),
  (⟨3,64,4,0,1⟩,⟨1644,[4, 2, 3, 8, 14, 0, 1, 12, 13, 10, 6, 7, 11, 9, 5],[5, 6, 1, 2, 0, 14, 10, 11, 3, 13, 9, 12, 7, 8, 4]⟩),
  (⟨3,128,4,0,1⟩,⟨1644,[4, 2, 3, 8, 14, 0, 1, 12, 13, 10, 7, 6, 11, 9, 5],[5, 6, 1, 2, 0, 14, 11, 10, 3, 13, 9, 12, 7, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨437,[0, 1, 10, 11, 2, 8, 6, 3, 4, 12, 13, 5, 9, 7, 14],[0, 1, 4, 7, 8, 11, 6, 13, 5, 12, 2, 3, 9, 10, 14]⟩),
  (⟨2,128,0,0,1⟩,⟨437,[0, 1, 10, 11, 2, 8, 7, 3, 4, 12, 13, 5, 9, 6, 14],[0, 1, 4, 7, 8, 11, 13, 6, 5, 12, 2, 3, 9, 10, 14]⟩),
  (⟨14,12416,12508,1,0⟩,⟨450,[0, 1, 9, 10, 11, 7, 2, 3, 4, 14, 5, 8, 6, 12, 13],[0, 1, 6, 7, 8, 10, 12, 5, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12352,12508,1,0⟩,⟨450,[0, 1, 9, 10, 11, 6, 2, 3, 4, 14, 5, 8, 7, 12, 13],[0, 1, 6, 7, 8, 10, 5, 12, 11, 2, 3, 4, 13, 14, 9]⟩),
  (⟨14,12304,12508,1,0⟩,⟨918,[14, 2, 3, 11, 8, 0, 1, 5, 6, 7, 4, 9, 10, 12, 13],[5, 6, 1, 2, 10, 7, 8, 9, 4, 11, 12, 3, 13, 14, 0]⟩),
  (⟨14,8336,12508,1,0⟩,⟨1170,[4, 0, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 13, 12, 1],[1, 14, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4240,12508,1,0⟩,⟨1170,[4, 1, 11, 5, 8, 14, 2, 3, 6, 9, 10, 7, 12, 13, 0],[14, 1, 6, 7, 0, 3, 8, 11, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,8272,12508,1,0⟩,⟨1170,[4, 0, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 13, 12, 1],[1, 14, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 13, 12, 5]⟩),
  (⟨14,4176,12508,1,0⟩,⟨1170,[4, 1, 11, 5, 8, 14, 2, 3, 7, 9, 10, 6, 12, 13, 0],[14, 1, 6, 7, 0, 3, 11, 8, 4, 9, 10, 2, 12, 13, 5]⟩),
  (⟨14,12296,12508,1,0⟩,⟨918,[14, 2, 4, 10, 8, 0, 1, 5, 6, 7, 3, 9, 11, 12, 13],[5, 6, 1, 10, 2, 7, 8, 9, 4, 11, 3, 12, 13, 14, 0]⟩),
  (⟨14,8328,12508,1,0⟩,⟨1170,[3, 0, 10, 5, 8, 14, 2, 4, 6, 9, 11, 7, 13, 12, 1],[1, 14, 6, 0, 7, 3, 8, 11, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4232,12508,1,0⟩,⟨1170,[3, 1, 10, 5, 8, 14, 2, 4, 6, 9, 11, 7, 12, 13, 0],[14, 1, 6, 0, 7, 3, 8, 11, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8264,12508,1,0⟩,⟨1170,[3, 0, 10, 5, 8, 14, 2, 4, 7, 9, 11, 6, 13, 12, 1],[1, 14, 6, 0, 7, 3, 11, 8, 4, 9, 2, 10, 13, 12, 5]⟩),
  (⟨14,4168,12508,1,0⟩,⟨1170,[3, 1, 10, 5, 8, 14, 2, 4, 7, 9, 11, 6, 12, 13, 0],[14, 1, 6, 0, 7, 3, 11, 8, 4, 9, 2, 10, 12, 13, 5]⟩),
  (⟨14,8216,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 9, 1, 13, 12, 2, 5, 10, 11, 0],[14, 7, 10, 1, 2, 11, 3, 4, 5, 6, 12, 13, 9, 8, 0]⟩),
  (⟨14,4120,12508,1,0⟩,⟨1073,[14, 3, 4, 6, 7, 8, 9, 0, 12, 13, 2, 5, 10, 11, 1],[7, 14, 10, 1, 2, 11, 3, 4, 5, 6, 12, 13, 8, 9, 0]⟩),
  (⟨14,152,12508,1,0⟩,⟨1768,[3, 4, 2, 0, 1, 14, 6, 8, 9, 5, 10, 11, 7, 12, 13],[3, 4, 2, 0, 1, 9, 6, 12, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,88,12508,1,0⟩,⟨1768,[3, 4, 2, 0, 1, 14, 7, 8, 9, 5, 10, 11, 6, 12, 13],[3, 4, 2, 0, 1, 9, 12, 6, 7, 8, 10, 11, 13, 14, 5]⟩),
  (⟨14,12292,12508,1,0⟩,⟨918,[14, 3, 4, 9, 8, 0, 1, 5, 6, 7, 2, 10, 11, 12, 13],[5, 6, 10, 1, 2, 7, 8, 9, 4, 3, 11, 12, 13, 14, 0]⟩),
  (⟨14,8324,12508,1,0⟩,⟨1170,[2, 0, 9, 5, 8, 14, 3, 4, 6, 10, 11, 7, 13, 12, 1],[1, 14, 0, 6, 7, 3, 8, 11, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4228,12508,1,0⟩,⟨1170,[2, 1, 9, 5, 8, 14, 3, 4, 6, 10, 11, 7, 12, 13, 0],[14, 1, 0, 6, 7, 3, 8, 11, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8260,12508,1,0⟩,⟨1170,[2, 0, 9, 5, 8, 14, 3, 4, 7, 10, 11, 6, 13, 12, 1],[1, 14, 0, 6, 7, 3, 11, 8, 4, 2, 9, 10, 13, 12, 5]⟩),
  (⟨14,4164,12508,1,0⟩,⟨1170,[2, 1, 9, 5, 8, 14, 3, 4, 7, 10, 11, 6, 12, 13, 0],[14, 1, 0, 6, 7, 3, 11, 8, 4, 2, 9, 10, 12, 13, 5]⟩),
  (⟨14,8212,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 10, 1, 13, 12, 3, 5, 9, 11, 0],[14, 7, 1, 10, 2, 11, 3, 4, 5, 12, 6, 13, 9, 8, 0]⟩),
  (⟨14,4116,12508,1,0⟩,⟨1073,[14, 2, 4, 6, 7, 8, 10, 0, 12, 13, 3, 5, 9, 11, 1],[7, 14, 1, 10, 2, 11, 3, 4, 5, 12, 6, 13, 8, 9, 0]⟩),
  (⟨14,148,12508,1,0⟩,⟨1768,[2, 4, 3, 0, 1, 14, 6, 8, 10, 5, 9, 11, 7, 12, 13],[3, 4, 0, 2, 1, 9, 6, 12, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,84,12508,1,0⟩,⟨1768,[2, 4, 3, 0, 1, 14, 7, 8, 10, 5, 9, 11, 6, 12, 13],[3, 4, 0, 2, 1, 9, 12, 6, 7, 10, 8, 11, 13, 14, 5]⟩),
  (⟨14,8204,12508,1,0⟩,⟨1073,[14, 2, 3, 6, 7, 8, 11, 1, 13, 12, 4, 5, 9, 10, 0],[14, 7, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 9, 8, 0]⟩),
  (⟨14,4108,12508,1,0⟩,⟨1073,[14, 2, 3, 6, 7, 8, 11, 0, 12, 13, 4, 5, 9, 10, 1],[7, 14, 1, 2, 10, 11, 3, 4, 5, 12, 13, 6, 8, 9, 0]⟩),
  (⟨14,140,12508,1,0⟩,⟨1768,[2, 3, 4, 0, 1, 14, 6, 8, 11, 5, 9, 10, 7, 12, 13],[3, 4, 0, 1, 2, 9, 6, 12, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,76,12508,1,0⟩,⟨1768,[2, 3, 4, 0, 1, 14, 7, 8, 11, 5, 9, 10, 6, 12, 13],[3, 4, 0, 1, 2, 9, 12, 6, 7, 10, 11, 8, 13, 14, 5]⟩),
  (⟨14,28,12508,1,0⟩,⟨444,[0, 1, 9, 10, 11, 5, 8, 6, 7, 14, 2, 3, 4, 12, 13],[0, 1, 10, 11, 12, 5, 7, 8, 6, 2, 3, 4, 13, 14, 9]⟩)]
def path7_372 : List (Audit64.Path (Codec64.parse key7_372).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_372 : Quick64.row (Codec64.parse key7_372).rows (cert7_372.map Prod.fst) path7_372 = true := by decide
theorem pass7_372 : test key7_372 keys8 cert7_372 = true := by decide +kernel
theorem row7_372 : ready key7_372 keys8 := bundle _ _ cert7_372 path7_372 audit7_372 pass7_372
def key7_696 : Key := [1, 0, 1, 0, 0, 5, 0, 6, 7, 8, 1, 7, 0, 5, 0, 7, 11, 1, 11, 130, 136, 0, 4, 8, 12, 1, 5]
def cert7_696 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,5,0,1⟩,⟨87,[4, 6, 1, 10, 9, 2, 11, 5, 8, 12, 3, 7, 0],[12, 2, 5, 10, 0, 7, 1, 11, 8, 4, 3, 6, 9]⟩),
  (⟨2,512,1,0,1⟩,⟨799,[8, 11, 3, 12, 10, 7, 0, 9, 5, 6, 2, 4, 1],[6, 12, 10, 2, 11, 8, 9, 5, 0, 7, 4, 1, 3]⟩),
  (⟨6,0,2629,0,2⟩,⟨1576,[9, 12, 13, 6, 3, 8, 5, 11, 2, 4, 10, 1, 7, 0],[13, 11, 8, 4, 9, 6, 3, 12, 5, 0, 10, 7, 1, 2]⟩),
  (⟨2,0,2629,0,2⟩,⟨1576,[11, 12, 13, 2, 5, 4, 3, 9, 6, 8, 10, 7, 1, 0],[13, 12, 3, 6, 5, 4, 8, 11, 9, 7, 10, 0, 1, 2]⟩),
  (⟨0,0,2629,0,2⟩,⟨1817,[2, 6, 9, 11, 4, 8, 12, 13, 10, 1, 3, 5, 7, 0],[13, 9, 0, 10, 4, 11, 1, 12, 5, 2, 8, 3, 6, 7]⟩),
  (⟨12,2049,2629,1,1⟩,⟨1777,[2, 11, 9, 3, 13, 10, 8, 4, 0, 5, 6, 7, 1, 12],[8, 12, 0, 3, 7, 9, 10, 11, 6, 2, 5, 1, 13, 4]⟩),
  (⟨12,513,2629,1,1⟩,⟨1777,[6, 9, 11, 5, 13, 10, 4, 8, 0, 3, 2, 1, 7, 12],[8, 11, 10, 9, 6, 3, 0, 12, 7, 1, 5, 2, 13, 4]⟩),
  (⟨12,65,2629,1,1⟩,⟨1777,[9, 6, 2, 1, 13, 10, 4, 8, 0, 7, 11, 5, 3, 12],[8, 3, 2, 12, 6, 11, 1, 9, 7, 0, 5, 10, 13, 4]⟩),
  (⟨12,5,2629,1,1⟩,⟨1777,[11, 2, 6, 7, 13, 10, 8, 4, 0, 1, 9, 3, 5, 12],[8, 9, 1, 11, 7, 12, 2, 3, 6, 10, 5, 0, 13, 4]⟩),
  (⟨11,0,2629,0,2⟩,⟨1576,[2, 12, 13, 11, 1, 4, 7, 6, 9, 8, 10, 3, 5, 0],[13, 4, 0, 11, 5, 12, 7, 6, 9, 8, 10, 3, 1, 2]⟩),
  (⟨9,0,2629,0,2⟩,⟨1576,[6, 12, 13, 9, 7, 8, 1, 2, 11, 4, 10, 5, 3, 0],[13, 6, 7, 12, 9, 11, 0, 4, 5, 3, 10, 8, 1, 2]⟩),
  (⟨12,2048,2629,1,2⟩,⟨1767,[6, 2, 0, 4, 10, 12, 11, 8, 5, 7, 9, 13, 14, 1, 3],[2, 13, 1, 14, 3, 8, 0, 9, 7, 10, 4, 6, 5, 11, 12]⟩),
  (⟨12,512,2629,1,2⟩,⟨1767,[2, 6, 0, 8, 10, 12, 9, 4, 3, 1, 11, 13, 14, 7, 5],[2, 9, 0, 8, 7, 14, 1, 13, 3, 6, 4, 10, 5, 11, 12]⟩),
  (⟨12,64,2629,1,2⟩,⟨1767,[11, 9, 0, 8, 10, 12, 6, 4, 7, 5, 2, 13, 14, 3, 1],[2, 14, 10, 13, 7, 9, 6, 8, 3, 1, 4, 0, 5, 11, 12]⟩),
  (⟨12,4,2629,1,2⟩,⟨1767,[9, 11, 0, 4, 10, 12, 2, 8, 1, 3, 6, 13, 14, 5, 7],[2, 8, 6, 9, 3, 13, 10, 14, 7, 0, 4, 1, 5, 11, 12]⟩),
  (⟨12,1,2629,1,2⟩,⟨1384,[0, 12, 10, 1, 3, 5, 7, 13, 14, 2, 6, 9, 11, 4, 8],[0, 3, 9, 4, 13, 5, 10, 6, 14, 11, 2, 12, 1, 7, 8]⟩)]
def path7_696 : List (Audit64.Path (Codec64.parse key7_696).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_696 : Quick64.row (Codec64.parse key7_696).rows (cert7_696.map Prod.fst) path7_696 = true := by decide
theorem pass7_696 : test key7_696 keys8 cert7_696 = true := by decide +kernel
theorem row7_696 : ready key7_696 keys8 := bundle _ _ cert7_696 path7_696 audit7_696 pass7_696
def key7_139 : Key := [0, 0, 1, 0, 6, 0, 5, 0, 4, 8, 0, 4, 5, 1, 8, 1, 9, 137, 1, 7, 1, 5, 137, 138, 1, 4, 137, 138, 140, 0, 7, 10, 13]
def cert7_139 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨558,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_139 : List (Audit64.Path (Codec64.parse key7_139).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_139 : Quick64.row (Codec64.parse key7_139).rows (cert7_139.map Prod.fst) path7_139 = true := by decide
theorem pass7_139 : test key7_139 keys8 cert7_139 = true := by decide +kernel
theorem row7_139 : ready key7_139 keys8 := bundle _ _ cert7_139 path7_139 audit7_139 pass7_139
def key7_698 : Key := [1, 0, 1, 0, 1, 130, 0, 4, 7, 1, 130, 134, 1, 130, 134, 136, 0, 7, 10, 11, 1, 5, 0, 5, 8, 0, 7, 9, 14, 0, 5, 6, 13]
def cert7_698 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1753,[6, 7, 2, 13, 4, 8, 9, 12, 10, 11, 1, 3, 0, 5],[12, 10, 2, 11, 4, 13, 0, 1, 5, 6, 8, 9, 7, 3]⟩)]
def path7_698 : List (Audit64.Path (Codec64.parse key7_698).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_698 : Quick64.row (Codec64.parse key7_698).rows (cert7_698.map Prod.fst) path7_698 = true := by decide
theorem pass7_698 : test key7_698 keys8 cert7_698 = true := by decide +kernel
theorem row7_698 : ready key7_698 keys8 := bundle _ _ cert7_698 path7_698 audit7_698 pass7_698
def key7_527 : Key := [0, 1, 1, 131, 0, 6, 0, 7, 1, 4, 1, 7, 1, 0, 8, 11, 1, 0, 6, 12, 0, 4, 5, 14, 0, 4, 8, 13]
def cert7_527 : List (Raw64.Move × Ticket) := [
  (⟨2,512,0,0,0⟩,⟨1025,[2, 9, 0, 10, 1, 11, 3, 5, 12, 6, 4, 8, 7],[2, 4, 0, 6, 10, 7, 9, 12, 11, 1, 3, 5, 8]⟩),
  (⟨2,0,0,0,1⟩,⟨402,[2, 3, 8, 0, 4, 10, 11, 12, 5, 1, 9, 6, 13, 7],[3, 9, 0, 1, 4, 8, 11, 13, 2, 10, 5, 6, 7, 12]⟩)]
def path7_527 : List (Audit64.Path (Codec64.parse key7_527).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_527 : Quick64.row (Codec64.parse key7_527).rows (cert7_527.map Prod.fst) path7_527 = true := by decide
theorem pass7_527 : test key7_527 keys8 cert7_527 = true := by decide +kernel
theorem row7_527 : ready key7_527 keys8 := bundle _ _ cert7_527 path7_527 audit7_527 pass7_527
def key7_251 : Key := [0, 0, 4, 0, 0, 6, 0, 1, 4, 5, 0, 4, 6, 8, 0, 5, 7, 8, 1, 7, 1, 6, 138, 1, 8, 138, 139]
def cert7_251 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨732,[5, 10, 2, 3, 4, 8, 9, 11, 0, 1, 6, 7],[8, 9, 2, 3, 4, 0, 10, 11, 5, 6, 1, 7]⟩)]
def path7_251 : List (Audit64.Path (Codec64.parse key7_251).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_251 : Quick64.row (Codec64.parse key7_251).rows (cert7_251.map Prod.fst) path7_251 = true := by decide
theorem pass7_251 : test key7_251 keys8 cert7_251 = true := by decide +kernel
theorem row7_251 : ready key7_251 keys8 := bundle _ _ cert7_251 path7_251 audit7_251 pass7_251
def key7_916 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 4, 5, 6, 0, 6, 7, 0, 9, 0, 7, 0, 6, 11, 1, 11, 1, 10, 130, 131, 1, 130, 131, 0, 10, 12, 15]
def cert7_916 : List (Raw64.Move × Ticket) := [
  (⟨3,512,0,0,0⟩,⟨243,[4, 6, 12, 10, 11, 9, 5, 8, 0, 1, 2, 3, 7],[8, 9, 10, 11, 0, 6, 1, 12, 7, 5, 3, 4, 2]⟩),
  (⟨3,0,0,0,1⟩,⟨106,[5, 8, 3, 7, 4, 0, 1, 6, 12, 10, 11, 9, 13, 2],[5, 6, 13, 2, 4, 0, 7, 3, 1, 11, 9, 10, 8, 12]⟩)]
def path7_916 : List (Audit64.Path (Codec64.parse key7_916).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_916 : Quick64.row (Codec64.parse key7_916).rows (cert7_916.map Prod.fst) path7_916 = true := by decide
theorem pass7_916 : test key7_916 keys8 cert7_916 = true := by decide +kernel
theorem row7_916 : ready key7_916 keys8 := bundle _ _ cert7_916 path7_916 audit7_916 pass7_916
def key7_605 : Key := [1, 0, 0, 0, 5, 6, 0, 1, 5, 0, 7, 1, 8, 1, 10, 130, 0, 4, 8, 10, 0, 5, 8, 12, 1, 6, 130, 137, 138, 1, 6, 130, 137, 138, 141]
def cert7_605 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨363,[2, 6, 11, 12, 7, 10, 0, 3, 13, 9, 5, 1, 4, 8],[6, 11, 0, 7, 12, 10, 1, 4, 13, 9, 5, 2, 3, 8]⟩)]
def path7_605 : List (Audit64.Path (Codec64.parse key7_605).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_605 : Quick64.row (Codec64.parse key7_605).rows (cert7_605.map Prod.fst) path7_605 = true := by decide
theorem pass7_605 : test key7_605 keys8 cert7_605 = true := by decide +kernel
theorem row7_605 : ready key7_605 keys8 := bundle _ _ cert7_605 path7_605 audit7_605 pass7_605
def key7_191 : Key := [0, 0, 1, 1, 132, 1, 0, 5, 7, 0, 4, 6, 1, 132, 133, 0, 9, 10, 11, 1, 5, 132, 133, 137, 1, 4, 132, 133, 137, 139, 0, 8, 11, 0, 4, 5, 15]
def cert7_191 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1834,[2, 3, 9, 10, 7, 11, 8, 12, 0, 1, 5, 6, 4],[8, 9, 0, 1, 12, 10, 11, 4, 6, 2, 3, 5, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨1465,[4, 13, 8, 12, 0, 1, 5, 6, 7, 11, 2, 3, 9, 10],[4, 5, 10, 11, 0, 6, 7, 8, 2, 12, 13, 9, 3, 1]⟩)]
def path7_191 : List (Audit64.Path (Codec64.parse key7_191).rows) := []
theorem audit7_191 : Quick64.row (Codec64.parse key7_191).rows (cert7_191.map Prod.fst) path7_191 = true := by decide
theorem pass7_191 : test key7_191 keys8 cert7_191 = true := by decide +kernel
theorem row7_191 : ready key7_191 keys8 := bundle _ _ cert7_191 path7_191 audit7_191 pass7_191
def key7_648 : Key := [1, 0, 0, 5, 0, 0, 4, 7, 1, 7, 130, 1, 8, 130, 135, 0, 7, 1, 5, 130, 135, 136, 1, 6, 130, 135, 136, 138, 1, 11, 0, 10, 11, 0, 5, 6, 15]
def cert7_648 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨644,[3, 4, 8, 9, 11, 0, 5, 10, 13, 12, 1, 2, 6, 7],[5, 10, 11, 0, 1, 6, 12, 13, 2, 3, 7, 4, 9, 8]⟩)]
def path7_648 : List (Audit64.Path (Codec64.parse key7_648).rows) := [⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_648 : Quick64.row (Codec64.parse key7_648).rows (cert7_648.map Prod.fst) path7_648 = true := by decide
theorem pass7_648 : test key7_648 keys8 cert7_648 = true := by decide +kernel
theorem row7_648 : ready key7_648 keys8 := bundle _ _ cert7_648 path7_648 audit7_648 pass7_648
def key7_917 : Key := [1, 1, 130, 0, 1, 130, 131, 0, 5, 6, 0, 4, 0, 6, 8, 0, 7, 1, 11, 0, 6, 9, 11, 0, 7, 9, 10]
def cert7_917 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1249,[0, 2, 6, 1, 9, 10, 5, 8, 11, 4, 3, 7],[0, 3, 1, 10, 9, 6, 2, 11, 7, 4, 5, 8]⟩)]
def path7_917 : List (Audit64.Path (Codec64.parse key7_917).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_917 : Quick64.row (Codec64.parse key7_917).rows (cert7_917.map Prod.fst) path7_917 = true := by decide
theorem pass7_917 : test key7_917 keys8 cert7_917 = true := by decide +kernel
theorem row7_917 : ready key7_917 keys8 := bundle _ _ cert7_917 path7_917 audit7_917 pass7_917
end Joined64
