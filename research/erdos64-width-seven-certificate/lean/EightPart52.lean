import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_890 : Key := [1, 1, 130, 0, 0, 1, 7, 1, 6, 0, 7, 0, 6, 10, 0, 4, 5, 1, 0, 12, 13, 0, 6, 7, 14, 1, 11, 130, 131, 1, 10, 130, 131, 142]
def cert7_890 : List (Raw64.Move × Ticket) := [
  (⟨1,48,1,0,0⟩,⟨693,[6, 7, 12, 13, 1, 9, 10, 4, 5, 11, 8, 0, 2, 3],[11, 4, 12, 13, 7, 8, 0, 1, 10, 5, 6, 9, 2, 3]⟩),
  (⟨0,48,0,0,0⟩,⟨1061,[8, 1, 9, 10, 11, 6, 7, 12, 13, 4, 5, 2, 3, 0],[13, 1, 11, 12, 9, 10, 5, 6, 0, 2, 3, 4, 7, 8]⟩),
  (⟨5,8192,19,0,1⟩,⟨782,[7, 4, 6, 10, 11, 12, 8, 5, 9, 13, 0, 1, 2, 3, 14],[10, 11, 12, 13, 1, 7, 2, 0, 6, 8, 3, 4, 5, 9, 14]⟩),
  (⟨4,4096,3,0,1⟩,⟨754,[2, 14, 6, 9, 10, 5, 13, 3, 8, 7, 0, 1, 12, 4, 11],[10, 11, 0, 7, 13, 5, 2, 9, 8, 3, 4, 14, 12, 6, 1]⟩),
  (⟨4,32,3,0,1⟩,⟨1181,[14, 6, 4, 5, 8, 3, 11, 7, 12, 9, 10, 0, 1, 2, 13],[11, 12, 13, 5, 2, 3, 1, 7, 4, 9, 10, 6, 8, 14, 0]⟩),
  (⟨1,16,1,0,1⟩,⟨1514,[5, 13, 11, 4, 10, 9, 0, 1, 14, 6, 7, 8, 2, 12, 3],[6, 7, 12, 14, 3, 0, 9, 10, 11, 5, 4, 2, 13, 1, 8]⟩),
  (⟨1,32,1,0,1⟩,⟨1514,[4, 12, 11, 5, 10, 9, 0, 1, 14, 7, 6, 8, 3, 13, 2],[6, 7, 14, 12, 0, 3, 10, 9, 11, 5, 4, 2, 1, 13, 8]⟩),
  (⟨0,16,0,0,1⟩,⟨803,[7, 5, 6, 12, 10, 13, 9, 4, 8, 14, 3, 2, 0, 1, 11],[12, 13, 11, 10, 7, 1, 2, 0, 8, 6, 4, 14, 3, 5, 9]⟩),
  (⟨0,32,0,0,1⟩,⟨803,[6, 4, 7, 13, 10, 12, 9, 5, 8, 14, 2, 3, 0, 1, 11],[12, 13, 10, 11, 1, 7, 0, 2, 8, 6, 4, 14, 5, 3, 9]⟩),
  (⟨14,560,12851,1,0⟩,⟨1411,[9, 10, 14, 4, 5, 11, 6, 7, 12, 13, 2, 3, 0, 1, 8],[12, 13, 10, 11, 3, 4, 6, 7, 14, 0, 1, 5, 8, 9, 2]⟩),
  (⟨14,546,12851,1,0⟩,⟨174,[14, 10, 11, 6, 5, 7, 2, 4, 13, 8, 0, 1, 3, 12, 9],[10, 11, 6, 12, 7, 4, 3, 5, 9, 14, 1, 2, 13, 8, 0]⟩),
  (⟨14,530,12851,1,0⟩,⟨174,[14, 10, 11, 7, 4, 6, 3, 5, 12, 8, 0, 1, 2, 13, 9],[10, 11, 12, 6, 4, 7, 5, 3, 9, 14, 1, 2, 8, 13, 0]⟩),
  (⟨14,50,12851,1,0⟩,⟨1191,[1, 11, 14, 12, 13, 0, 4, 5, 9, 8, 2, 3, 6, 7, 10],[5, 0, 10, 11, 6, 7, 12, 13, 9, 8, 14, 1, 3, 4, 2]⟩),
  (⟨14,545,12851,1,0⟩,⟨174,[14, 10, 11, 6, 5, 7, 2, 4, 13, 8, 1, 0, 3, 12, 9],[11, 10, 6, 12, 7, 4, 3, 5, 9, 14, 1, 2, 13, 8, 0]⟩),
  (⟨14,529,12851,1,0⟩,⟨174,[14, 10, 11, 7, 4, 6, 3, 5, 12, 8, 1, 0, 2, 13, 9],[11, 10, 12, 6, 4, 7, 5, 3, 9, 14, 1, 2, 8, 13, 0]⟩),
  (⟨14,49,12851,1,0⟩,⟨1191,[0, 11, 14, 12, 13, 1, 4, 5, 9, 8, 2, 3, 6, 7, 10],[0, 5, 10, 11, 6, 7, 12, 13, 9, 8, 14, 1, 3, 4, 2]⟩),
  (⟨9,4096,51,0,1⟩,⟨940,[9, 0, 1, 2, 5, 6, 13, 4, 7, 8, 3, 11, 10, 14, 12],[1, 2, 3, 10, 7, 4, 5, 8, 9, 0, 12, 11, 14, 6, 13]⟩),
  (⟨9,8192,51,0,1⟩,⟨940,[9, 0, 1, 3, 4, 7, 12, 5, 6, 8, 2, 11, 10, 14, 13],[1, 2, 10, 3, 4, 7, 8, 5, 9, 0, 12, 11, 6, 14, 13]⟩)]
def path7_890 : List (Audit64.Path (Codec64.parse key7_890).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_890 : Quick64.row (Codec64.parse key7_890).rows (cert7_890.map Prod.fst) path7_890 = true := by decide
theorem pass7_890 : test key7_890 keys8 cert7_890 = true := by decide +kernel
theorem row7_890 : ready key7_890 keys8 := bundle _ _ cert7_890 path7_890 audit7_890 pass7_890
def key7_25 : Key := [0, 0, 0, 1, 1, 133, 1, 133, 134, 1, 6, 1, 6, 0, 6, 1, 5, 133, 134, 135, 1, 4, 133, 134, 135, 139, 0, 4, 5, 7, 0, 5, 8, 12, 0, 4, 9, 12]
def cert7_25 : List (Raw64.Move × Ticket) := [
  (⟨6,128,56,0,1⟩,⟨700,[6, 3, 0, 1, 8, 9, 10, 2, 14, 11, 4, 5, 12, 13, 7],[2, 3, 7, 1, 10, 11, 0, 14, 4, 5, 6, 9, 12, 13, 8]⟩),
  (⟨5,64,24,0,1⟩,⟨958,[13, 10, 9, 0, 14, 5, 1, 6, 11, 7, 4, 12, 8, 3, 2],[3, 6, 14, 13, 10, 5, 7, 9, 12, 2, 1, 8, 11, 0, 4]⟩),
  (⟨5,128,24,0,1⟩,⟨958,[13, 10, 9, 0, 14, 5, 1, 7, 11, 6, 4, 12, 8, 3, 2],[3, 6, 14, 13, 10, 5, 9, 7, 12, 2, 1, 8, 11, 0, 4]⟩),
  (⟨4,64,8,0,1⟩,⟨305,[0, 1, 7, 10, 9, 13, 6, 8, 3, 5, 14, 11, 2, 12, 4],[0, 1, 12, 8, 14, 9, 6, 2, 7, 4, 3, 11, 13, 5, 10]⟩),
  (⟨4,128,8,0,1⟩,⟨305,[0, 1, 6, 10, 9, 13, 7, 8, 3, 5, 14, 11, 2, 12, 4],[0, 1, 12, 8, 14, 9, 2, 6, 7, 4, 3, 11, 13, 5, 10]⟩),
  (⟨3,64,0,0,1⟩,⟨177,[0, 1, 12, 13, 2, 3, 6, 4, 5, 9, 10, 8, 11, 7, 14],[0, 1, 4, 5, 7, 8, 6, 13, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨3,128,0,0,1⟩,⟨177,[0, 1, 12, 13, 2, 3, 7, 4, 5, 9, 10, 8, 11, 6, 14],[0, 1, 4, 5, 7, 8, 13, 6, 11, 9, 10, 12, 2, 3, 14]⟩),
  (⟨14,1184,1784,1,0⟩,⟨374,[13, 2, 6, 0, 12, 10, 4, 1, 8, 3, 7, 11, 14, 9, 5],[3, 7, 1, 9, 6, 14, 2, 10, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,672,1784,1,0⟩,⟨993,[13, 10, 6, 4, 14, 0, 11, 5, 12, 2, 9, 8, 7, 1, 3],[5, 13, 9, 14, 3, 7, 2, 12, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1120,1784,1,0⟩,⟨374,[13, 2, 7, 0, 12, 10, 4, 1, 8, 3, 6, 11, 14, 9, 5],[3, 7, 1, 9, 6, 14, 10, 2, 8, 13, 5, 11, 4, 0, 12]⟩),
  (⟨14,608,1784,1,0⟩,⟨993,[13, 10, 7, 4, 14, 0, 11, 5, 12, 2, 9, 8, 6, 1, 3],[5, 13, 9, 14, 3, 7, 12, 2, 11, 10, 1, 6, 8, 0, 4]⟩),
  (⟨14,1168,1784,1,0⟩,⟨993,[12, 9, 6, 5, 14, 1, 11, 4, 13, 2, 10, 8, 7, 0, 3],[13, 5, 9, 14, 7, 3, 2, 12, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,656,1784,1,0⟩,⟨374,[12, 2, 6, 1, 13, 9, 5, 0, 8, 3, 7, 11, 14, 10, 4],[7, 3, 1, 9, 14, 6, 2, 10, 8, 5, 13, 11, 0, 4, 12]⟩),
  (⟨14,1104,1784,1,0⟩,⟨993,[12, 9, 7, 5, 14, 1, 11, 4, 13, 2, 10, 8, 6, 0, 3],[13, 5, 9, 14, 7, 3, 12, 2, 11, 1, 10, 6, 0, 8, 4]⟩),
  (⟨14,592,1784,1,0⟩,⟨374,[12, 2, 7, 1, 13, 9, 5, 0, 8, 3, 6, 11, 14, 10, 4],[7, 3, 1, 9, 14, 6, 10, 2, 8, 5, 13, 11, 0, 4, 12]⟩)]
def path7_25 : List (Audit64.Path (Codec64.parse key7_25).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_25 : Quick64.row (Codec64.parse key7_25).rows (cert7_25.map Prod.fst) path7_25 = true := by decide
theorem pass7_25 : test key7_25 keys8 cert7_25 = true := by decide +kernel
theorem row7_25 : ready key7_25 keys8 := bundle _ _ cert7_25 path7_25 audit7_25 pass7_25
def key7_567 : Key := [0, 1, 4, 0, 0, 6, 0, 0, 8, 0, 4, 7, 9, 0, 4, 6, 8, 1, 7, 1, 6, 138, 1, 9, 1, 8]
def cert7_567 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,258,0,1⟩,⟨87,[6, 9, 5, 0, 11, 8, 10, 3, 7, 12, 2, 4, 1],[3, 12, 10, 7, 11, 2, 0, 8, 5, 1, 6, 4, 9]⟩),
  (⟨8,2048,2,0,1⟩,⟨1261,[12, 0, 10, 2, 4, 6, 11, 3, 7, 1, 8, 9, 5],[1, 9, 3, 7, 4, 12, 5, 8, 10, 11, 2, 6, 0]⟩),
  (⟨1,0,3842,0,2⟩,⟨1809,[8, 9, 10, 11, 6, 7, 12, 13, 0, 2, 3, 4, 5, 1],[8, 13, 9, 10, 11, 12, 4, 5, 0, 1, 2, 3, 6, 7]⟩),
  (⟨12,2050,3842,1,1⟩,⟨1777,[9, 11, 10, 3, 13, 0, 6, 7, 1, 2, 8, 5, 4, 12],[5, 8, 9, 3, 12, 11, 6, 7, 10, 0, 2, 1, 13, 4]⟩),
  (⟨12,1026,3842,1,1⟩,⟨1777,[8, 10, 11, 2, 13, 0, 7, 6, 1, 3, 9, 4, 5, 12],[5, 8, 3, 9, 11, 12, 7, 6, 0, 10, 1, 2, 13, 4]⟩),
  (⟨12,514,3842,1,1⟩,⟨1777,[11, 9, 8, 5, 13, 0, 6, 7, 1, 4, 10, 3, 2, 12],[5, 8, 12, 11, 9, 3, 6, 7, 2, 1, 10, 0, 13, 4]⟩),
  (⟨12,258,3842,1,1⟩,⟨1777,[10, 8, 9, 4, 13, 0, 7, 6, 1, 5, 11, 2, 3, 12],[5, 8, 11, 12, 3, 9, 7, 6, 1, 2, 0, 10, 13, 4]⟩),
  (⟨11,0,3842,0,2⟩,⟨1576,[9, 12, 13, 11, 4, 7, 5, 8, 10, 6, 0, 3, 2, 1],[10, 13, 12, 11, 4, 6, 9, 5, 7, 0, 8, 3, 1, 2]⟩),
  (⟨10,0,3842,0,2⟩,⟨1576,[8, 12, 13, 10, 5, 6, 4, 9, 11, 7, 0, 2, 3, 1],[10, 13, 11, 12, 6, 4, 5, 9, 0, 7, 3, 8, 1, 2]⟩),
  (⟨9,0,3842,0,2⟩,⟨1576,[11, 12, 13, 9, 2, 7, 3, 10, 8, 6, 0, 5, 4, 1],[10, 13, 4, 6, 12, 11, 9, 5, 8, 3, 7, 0, 1, 2]⟩),
  (⟨8,0,3842,0,2⟩,⟨1576,[10, 12, 13, 8, 3, 6, 2, 11, 9, 7, 0, 4, 5, 1],[10, 13, 6, 4, 11, 12, 5, 9, 3, 8, 0, 7, 1, 2]⟩),
  (⟨12,2048,3842,1,2⟩,⟨1767,[8, 9, 1, 7, 0, 12, 11, 6, 2, 5, 10, 13, 14, 4, 3],[4, 2, 8, 14, 13, 9, 7, 3, 0, 1, 10, 6, 5, 11, 12]⟩),
  (⟨12,1024,3842,1,2⟩,⟨1767,[9, 8, 1, 6, 0, 12, 10, 7, 3, 4, 11, 13, 14, 5, 2],[4, 2, 14, 8, 9, 13, 3, 7, 1, 0, 6, 10, 5, 11, 12]⟩),
  (⟨12,512,3842,1,2⟩,⟨1767,[10, 11, 1, 7, 0, 12, 9, 6, 4, 3, 8, 13, 14, 2, 5],[4, 2, 13, 9, 8, 14, 7, 3, 10, 6, 0, 1, 5, 11, 12]⟩),
  (⟨12,256,3842,1,2⟩,⟨1767,[11, 10, 1, 6, 0, 12, 8, 7, 5, 2, 9, 13, 14, 3, 4],[4, 2, 9, 13, 14, 8, 3, 7, 6, 10, 1, 0, 5, 11, 12]⟩),
  (⟨12,2,3842,1,2⟩,⟨1395,[1, 12, 0, 2, 3, 4, 5, 13, 14, 8, 9, 10, 11, 6, 7],[2, 0, 3, 4, 5, 6, 13, 14, 9, 10, 11, 12, 1, 7, 8]⟩)]
def path7_567 : List (Audit64.Path (Codec64.parse key7_567).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_567 : Quick64.row (Codec64.parse key7_567).rows (cert7_567.map Prod.fst) path7_567 = true := by decide
theorem pass7_567 : test key7_567 keys8 cert7_567 = true := by decide +kernel
theorem row7_567 : ready key7_567 keys8 := bundle _ _ cert7_567 path7_567 audit7_567 pass7_567
def key7_203 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 1, 132, 133, 134, 0, 4, 0, 5, 10, 0, 4, 5, 6, 1, 5, 133, 134, 135, 0, 7, 8, 0, 9, 11, 14, 1, 4, 10]
def cert7_203 : List (Raw64.Move × Ticket) := [
  (⟨12,512,0,0,0⟩,⟨778,[10, 9, 11, 6, 8, 2, 7, 0, 12, 1, 5, 3, 4],[7, 9, 5, 11, 12, 10, 3, 6, 4, 1, 0, 2, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨1048,[1, 9, 8, 7, 11, 0, 3, 4, 5, 6, 10, 12, 2, 13],[5, 0, 12, 6, 7, 8, 9, 3, 2, 1, 10, 4, 11, 13]⟩)]
def path7_203 : List (Audit64.Path (Codec64.parse key7_203).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_203 : Quick64.row (Codec64.parse key7_203).rows (cert7_203.map Prod.fst) path7_203 = true := by decide
theorem pass7_203 : test key7_203 keys8 cert7_203 = true := by decide +kernel
theorem row7_203 : ready key7_203 keys8 := bundle _ _ cert7_203 path7_203 audit7_203 pass7_203
def key7_729 : Key := [1, 0, 1, 5, 1, 130, 132, 1, 130, 132, 133, 0, 5, 0, 5, 7, 8, 0, 4, 0, 0, 11, 12, 0, 9, 11, 13, 1, 12, 1, 9, 12]
def cert7_729 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨304,[1, 9, 0, 2, 11, 10, 5, 6, 3, 4, 12, 7, 8],[2, 0, 3, 8, 9, 6, 7, 11, 12, 1, 5, 4, 10]⟩),
  (⟨12,1,0,0,0⟩,⟨1712,[3, 4, 1, 0, 6, 5, 11, 9, 8, 12, 10, 7, 2],[3, 2, 12, 0, 1, 5, 4, 11, 8, 7, 10, 6, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨1370,[11, 8, 1, 3, 4, 9, 12, 7, 2, 0, 6, 13, 5, 10],[9, 2, 8, 3, 4, 12, 10, 7, 1, 5, 13, 0, 6, 11]⟩)]
def path7_729 : List (Audit64.Path (Codec64.parse key7_729).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_729 : Quick64.row (Codec64.parse key7_729).rows (cert7_729.map Prod.fst) path7_729 = true := by decide
theorem pass7_729 : test key7_729 keys8 cert7_729 = true := by decide +kernel
theorem row7_729 : ready key7_729 keys8 := bundle _ _ cert7_729 path7_729 audit7_729 pass7_729
def key7_595 : Key := [1, 0, 0, 0, 1, 130, 1, 6, 1, 6, 7, 130, 0, 4, 5, 6, 1, 130, 134, 0, 7, 1, 13, 130, 0, 5, 7, 8, 0, 5, 12, 13]
def cert7_595 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨244,[3, 12, 1, 8, 0, 5, 7, 2, 11, 6, 9, 10, 4],[4, 2, 7, 0, 12, 5, 9, 6, 3, 10, 11, 8, 1]⟩),
  (⟨6,0,0,0,1⟩,⟨1281,[8, 1, 13, 11, 0, 3, 7, 4, 10, 5, 12, 9, 6, 2],[4, 1, 13, 5, 7, 9, 12, 6, 0, 11, 8, 3, 10, 2]⟩)]
def path7_595 : List (Audit64.Path (Codec64.parse key7_595).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_595 : Quick64.row (Codec64.parse key7_595).rows (cert7_595.map Prod.fst) path7_595 = true := by decide
theorem pass7_595 : test key7_595 keys8 cert7_595 = true := by decide +kernel
theorem row7_595 : ready key7_595 keys8 := bundle _ _ cert7_595 path7_595 audit7_595 pass7_595
def key7_276 : Key := [0, 0, 4, 0, 1, 6, 0, 5, 1, 1, 135, 0, 5, 8, 0, 4, 9, 10, 1, 4, 133, 135, 136, 1, 6, 8, 0, 6, 7, 11]
def cert7_276 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨200,[2, 1, 0, 7, 9, 12, 5, 6, 4, 3, 10, 11, 8],[2, 1, 0, 9, 8, 6, 7, 3, 12, 4, 10, 11, 5]⟩)]
def path7_276 : List (Audit64.Path (Codec64.parse key7_276).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_276 : Quick64.row (Codec64.parse key7_276).rows (cert7_276.map Prod.fst) path7_276 = true := by decide
theorem pass7_276 : test key7_276 keys8 cert7_276 = true := by decide +kernel
theorem row7_276 : ready key7_276 keys8 := bundle _ _ cert7_276 path7_276 audit7_276 pass7_276
def key7_40 : Key := [0, 0, 0, 4, 0, 4, 5, 1, 5, 1, 4, 134, 0, 6, 1, 10, 134, 135, 1, 6, 135, 137, 0, 7, 0, 8, 10, 13, 1, 5, 1, 13, 134, 135, 137, 138]
def cert7_40 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨681,[1, 4, 11, 13, 0, 6, 12, 8, 3, 10, 9, 5, 7, 2],[4, 0, 13, 8, 1, 11, 5, 12, 7, 10, 9, 2, 6, 3]⟩)]
def path7_40 : List (Audit64.Path (Codec64.parse key7_40).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_40 : Quick64.row (Codec64.parse key7_40).rows (cert7_40.map Prod.fst) path7_40 = true := by decide
theorem pass7_40 : test key7_40 keys8 cert7_40 = true := by decide +kernel
theorem row7_40 : ready key7_40 keys8 := bundle _ _ cert7_40 path7_40 audit7_40 pass7_40
def key7_439 : Key := [0, 1, 0, 4, 0, 1, 4, 7, 0, 0, 9, 1, 9, 131, 134, 1, 10, 131, 134, 137, 1, 6, 131, 134, 137, 138, 1, 7, 0, 4, 9, 10, 0, 5, 6, 7]
def cert7_439 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨1226,[9, 5, 6, 11, 3, 1, 2, 7, 8, 4, 0, 10, 12],[10, 5, 6, 4, 9, 1, 2, 7, 8, 0, 11, 3, 12]⟩),
  (⟨4,0,0,0,1⟩,⟨91,[11, 2, 5, 6, 0, 12, 13, 10, 7, 8, 3, 9, 1, 4],[4, 12, 1, 10, 13, 2, 3, 8, 9, 11, 7, 0, 5, 6]⟩)]
def path7_439 : List (Audit64.Path (Codec64.parse key7_439).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_439 : Quick64.row (Codec64.parse key7_439).rows (cert7_439.map Prod.fst) path7_439 = true := by decide
theorem pass7_439 : test key7_439 keys8 cert7_439 = true := by decide +kernel
theorem row7_439 : ready key7_439 keys8 := bundle _ _ cert7_439 path7_439 audit7_439 pass7_439
def key7_2 : Key := [0, 0, 0, 0, 5, 0, 5, 1, 8, 1, 4, 1, 4, 136, 1, 6, 8, 136, 137, 0, 5, 6, 0, 4, 6, 7, 1, 13, 136, 137, 138, 1, 7, 136, 137, 138, 141]
def cert7_2 : List (Raw64.Move × Ticket) := [
  (⟨8,32,0,0,0⟩,⟨1017,[9, 11, 0, 3, 8, 10, 2, 1, 4, 5, 12, 6, 7],[2, 7, 6, 3, 8, 9, 11, 12, 4, 0, 5, 1, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨403,[10, 0, 8, 9, 4, 12, 6, 7, 1, 5, 3, 13, 11, 2],[1, 8, 13, 10, 4, 9, 6, 7, 2, 3, 0, 12, 5, 11]⟩)]
def path7_2 : List (Audit64.Path (Codec64.parse key7_2).rows) := []
theorem audit7_2 : Quick64.row (Codec64.parse key7_2).rows (cert7_2.map Prod.fst) path7_2 = true := by decide
theorem pass7_2 : test key7_2 keys8 cert7_2 = true := by decide +kernel
theorem row7_2 : ready key7_2 keys8 := bundle _ _ cert7_2 path7_2 audit7_2 pass7_2
def key7_307 : Key := [0, 0, 4, 0, 4, 5, 1, 4, 1, 0, 0, 9, 0, 9, 10, 0, 8, 1, 5, 12, 133, 1, 6, 12, 133, 139, 1, 10, 133, 139, 140, 1, 9, 133, 139, 140, 141, 1, 11, 133, 139, 140, 141, 142]
def cert7_307 : List (Raw64.Move × Ticket) := [
  (⟨9,16,0,0,0⟩,⟨737,[1, 3, 5, 6, 7, 0, 2, 10, 11, 12, 13, 4, 8, 9],[5, 0, 6, 1, 11, 2, 3, 4, 12, 13, 7, 8, 9, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨1870,[10, 11, 12, 13, 4, 0, 1, 8, 3, 5, 6, 7, 9, 14, 2],[5, 6, 14, 8, 4, 9, 10, 11, 7, 12, 0, 1, 2, 3, 13]⟩)]
def path7_307 : List (Audit64.Path (Codec64.parse key7_307).rows) := []
theorem audit7_307 : Quick64.row (Codec64.parse key7_307).rows (cert7_307.map Prod.fst) path7_307 = true := by decide
theorem pass7_307 : test key7_307 keys8 cert7_307 = true := by decide +kernel
theorem row7_307 : ready key7_307 keys8 := bundle _ _ cert7_307 path7_307 audit7_307 pass7_307
def key7_827 : Key := [1, 1, 1, 1, 130, 131, 1, 130, 131, 133, 0, 7, 1, 9, 130, 131, 133, 134, 0, 5, 0, 4, 11, 0, 11, 12, 0, 13, 0, 6, 10, 14, 0, 8, 9, 14]
def cert7_827 : List (Raw64.Move × Ticket) := [
  (⟨6,4,0,0,0⟩,⟨1756,[3, 0, 1, 7, 8, 10, 6, 9, 12, 4, 5, 2, 11],[1, 2, 11, 0, 9, 10, 6, 3, 4, 7, 5, 12, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨582,[7, 8, 13, 10, 9, 12, 0, 1, 2, 3, 11, 4, 6, 5],[6, 7, 8, 9, 11, 13, 12, 0, 1, 4, 3, 10, 5, 2]⟩)]
def path7_827 : List (Audit64.Path (Codec64.parse key7_827).rows) := []
theorem audit7_827 : Quick64.row (Codec64.parse key7_827).rows (cert7_827.map Prod.fst) path7_827 = true := by decide
theorem pass7_827 : test key7_827 keys8 cert7_827 = true := by decide +kernel
theorem row7_827 : ready key7_827 keys8 := bundle _ _ cert7_827 path7_827 audit7_827 pass7_827
def key7_465 : Key := [0, 1, 0, 5, 0, 4, 5, 0, 1, 8, 131, 0, 6, 0, 7, 8, 0, 6, 8, 10, 1, 10, 11, 131, 135, 1, 4, 131, 135, 139, 1, 4, 131, 135, 139, 140]
def cert7_465 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨749,[3, 12, 8, 5, 1, 4, 2, 9, 10, 11, 7, 6, 0],[12, 4, 6, 0, 5, 3, 11, 10, 2, 7, 8, 9, 1]⟩)]
def path7_465 : List (Audit64.Path (Codec64.parse key7_465).rows) := []
theorem audit7_465 : Quick64.row (Codec64.parse key7_465).rows (cert7_465.map Prod.fst) path7_465 = true := by decide
theorem pass7_465 : test key7_465 keys8 cert7_465 = true := by decide +kernel
theorem row7_465 : ready key7_465 keys8 := bundle _ _ cert7_465 path7_465 audit7_465 pass7_465
end Joined64
