import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_885 : Key := [1, 1, 130, 0, 0, 0, 7, 1, 1, 0, 6, 7, 0, 6, 8, 0, 7, 9, 10, 1, 11, 1, 6, 0, 4, 5, 8, 1, 12, 130, 131]
def cert7_885 : List (Raw64.Move × Ticket) := [
  (⟨1,1056,1,0,0⟩,⟨1599,[10, 11, 0, 2, 12, 8, 7, 5, 13, 6, 4, 9, 3, 1],[2, 13, 3, 12, 10, 7, 9, 6, 5, 11, 0, 1, 4, 8]⟩),
  (⟨1,1088,1,0,0⟩,⟨1599,[10, 11, 0, 2, 12, 8, 7, 6, 13, 5, 4, 9, 3, 1],[2, 13, 3, 12, 10, 9, 7, 6, 5, 11, 0, 1, 4, 8]⟩),
  (⟨0,1056,0,0,0⟩,⟨284,[9, 4, 10, 7, 11, 12, 0, 8, 1, 13, 6, 5, 3, 2],[6, 8, 13, 12, 1, 11, 10, 3, 7, 0, 2, 4, 5, 9]⟩),
  (⟨0,1088,0,0,0⟩,⟨284,[9, 4, 10, 7, 11, 12, 0, 8, 1, 13, 5, 6, 3, 2],[6, 8, 13, 12, 1, 10, 11, 3, 7, 0, 2, 4, 5, 9]⟩),
  (⟨6,2048,35,0,1⟩,⟨1731,[0, 1, 12, 11, 3, 13, 14, 6, 10, 2, 9, 7, 5, 4, 8],[0, 1, 9, 4, 13, 12, 7, 11, 14, 10, 8, 3, 2, 5, 6]⟩),
  (⟨6,8192,35,0,1⟩,⟨1233,[5, 3, 7, 14, 12, 2, 13, 0, 1, 10, 11, 8, 4, 9, 6],[7, 8, 5, 1, 12, 0, 14, 2, 11, 13, 9, 10, 4, 6, 3]⟩),
  (⟨5,2048,3,0,1⟩,⟨407,[8, 2, 12, 3, 9, 5, 13, 7, 4, 14, 10, 0, 1, 6, 11],[11, 12, 1, 3, 8, 5, 13, 7, 0, 4, 10, 14, 2, 6, 9]⟩),
  (⟨5,8192,3,0,1⟩,⟨1098,[10, 3, 12, 7, 9, 4, 5, 2, 13, 14, 11, 6, 0, 1, 8],[12, 13, 7, 1, 5, 6, 11, 3, 14, 4, 0, 10, 2, 8, 9]⟩),
  (⟨5,64,3,0,1⟩,⟨687,[5, 9, 6, 0, 1, 14, 12, 8, 11, 10, 4, 7, 3, 13, 2],[3, 4, 14, 12, 10, 0, 2, 11, 7, 1, 9, 8, 6, 13, 5]⟩),
  (⟨1,1024,1,0,1⟩,⟨288,[9, 8, 0, 14, 2, 3, 13, 4, 5, 6, 11, 1, 7, 12, 10],[2, 11, 4, 5, 7, 8, 9, 12, 1, 0, 14, 10, 13, 6, 3]⟩),
  (⟨1,2048,1,0,1⟩,⟨1885,[10, 0, 5, 6, 3, 2, 1, 12, 11, 13, 14, 8, 4, 7, 9],[1, 6, 5, 4, 12, 2, 3, 13, 11, 14, 0, 8, 7, 9, 10]⟩),
  (⟨1,32,1,0,1⟩,⟨1310,[14, 8, 6, 0, 7, 9, 2, 11, 4, 3, 13, 1, 5, 12, 10],[3, 11, 6, 9, 8, 12, 2, 4, 1, 5, 14, 7, 13, 10, 0]⟩),
  (⟨1,64,1,0,1⟩,⟨1310,[14, 8, 5, 0, 7, 9, 2, 11, 4, 3, 13, 1, 6, 12, 10],[3, 11, 6, 9, 8, 2, 12, 4, 1, 5, 14, 7, 13, 10, 0]⟩),
  (⟨0,1024,0,0,1⟩,⟨556,[12, 4, 3, 0, 9, 10, 7, 2, 11, 8, 1, 13, 5, 6, 14],[3, 10, 7, 2, 1, 12, 13, 6, 9, 4, 5, 8, 0, 11, 14]⟩),
  (⟨0,2048,0,0,1⟩,⟨1574,[10, 5, 6, 0, 1, 13, 2, 3, 4, 11, 8, 12, 7, 9, 14],[3, 4, 6, 7, 8, 1, 2, 12, 10, 13, 0, 9, 11, 5, 14]⟩),
  (⟨0,32,0,0,1⟩,⟨1214,[1, 3, 4, 2, 13, 14, 12, 7, 11, 0, 9, 8, 5, 10, 6],[9, 0, 3, 1, 2, 12, 14, 7, 11, 10, 13, 8, 6, 4, 5]⟩),
  (⟨0,64,0,0,1⟩,⟨1214,[1, 3, 4, 2, 13, 14, 12, 7, 11, 0, 9, 8, 6, 10, 5],[9, 0, 3, 1, 2, 14, 12, 7, 11, 10, 13, 8, 6, 4, 5]⟩),
  (⟨10,8192,99,0,1⟩,⟨1101,[14, 9, 12, 3, 7, 10, 2, 0, 1, 4, 11, 13, 5, 6, 8],[7, 8, 6, 3, 9, 12, 13, 4, 14, 1, 5, 10, 2, 11, 0]⟩)]
def path7_885 : List (Audit64.Path (Codec64.parse key7_885).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_885 : Quick64.row (Codec64.parse key7_885).rows (cert7_885.map Prod.fst) path7_885 = true := by decide
theorem pass7_885 : test key7_885 keys8 cert7_885 = true := by decide +kernel
theorem row7_885 : ready key7_885 keys8 := bundle _ _ cert7_885 path7_885 audit7_885 pass7_885
def key7_480 : Key := [0, 1, 1, 0, 4, 0, 4, 0, 7, 0, 8, 9, 1, 7, 1, 8, 0, 5, 6, 1, 4, 0, 9, 10, 13]
def cert7_480 : List (Raw64.Move × Ticket) := [
  (⟨7,256,6,0,1⟩,⟨825,[6, 10, 0, 4, 3, 11, 5, 8, 7, 12, 1, 2, 9],[2, 10, 11, 4, 3, 6, 0, 8, 7, 12, 1, 5, 9]⟩),
  (⟨1,4,0,0,1⟩,⟨1486,[7, 8, 9, 11, 3, 4, 1, 12, 2, 10, 0, 5, 6],[10, 6, 8, 4, 5, 11, 12, 0, 1, 2, 9, 3, 7]⟩),
  (⟨7,0,1414,0,2⟩,⟨248,[5, 9, 10, 4, 3, 6, 1, 2, 11, 0, 7, 8, 12, 13],[9, 6, 7, 4, 3, 0, 5, 10, 11, 1, 2, 8, 12, 13]⟩),
  (⟨2,0,1414,0,2⟩,⟨426,[5, 6, 0, 3, 4, 1, 9, 7, 8, 11, 2, 10, 12, 13],[2, 5, 10, 3, 4, 0, 1, 7, 8, 6, 11, 9, 12, 13]⟩),
  (⟨1,0,1414,0,2⟩,⟨426,[5, 6, 0, 3, 4, 2, 9, 7, 8, 11, 1, 10, 12, 13],[2, 10, 5, 3, 4, 0, 1, 7, 8, 6, 11, 9, 12, 13]⟩),
  (⟨10,0,1414,0,2⟩,⟨314,[10, 11, 7, 8, 5, 6, 12, 13, 3, 4, 0, 1, 2, 9],[10, 11, 12, 8, 9, 4, 5, 2, 3, 13, 0, 1, 6, 7]⟩),
  (⟨8,0,1414,0,2⟩,⟨248,[6, 9, 10, 3, 4, 5, 1, 2, 11, 0, 8, 7, 12, 13],[9, 6, 7, 3, 4, 5, 0, 11, 10, 1, 2, 8, 12, 13]⟩),
  (⟨12,1024,1414,1,2⟩,⟨1690,[1, 2, 5, 6, 10, 12, 7, 8, 11, 9, 13, 14, 0, 3, 4],[12, 0, 1, 13, 14, 2, 3, 6, 7, 9, 4, 8, 5, 10, 11]⟩),
  (⟨12,256,1414,1,2⟩,⟨1020,[3, 7, 6, 12, 8, 0, 5, 9, 4, 13, 14, 10, 1, 2, 11],[5, 12, 13, 0, 8, 6, 2, 1, 4, 7, 11, 14, 3, 9, 10]⟩),
  (⟨12,128,1414,1,2⟩,⟨1020,[4, 8, 5, 12, 7, 0, 6, 9, 3, 13, 14, 10, 1, 2, 11],[5, 12, 13, 8, 0, 2, 6, 4, 1, 7, 11, 14, 3, 9, 10]⟩),
  (⟨12,4,1414,1,2⟩,⟨1772,[7, 8, 1, 11, 5, 6, 9, 10, 2, 0, 13, 14, 3, 4, 12],[9, 2, 8, 12, 13, 4, 5, 0, 1, 6, 7, 3, 14, 10, 11]⟩),
  (⟨12,2,1414,1,2⟩,⟨1772,[7, 8, 2, 11, 5, 6, 9, 10, 1, 0, 13, 14, 3, 4, 12],[9, 8, 2, 12, 13, 4, 5, 0, 1, 6, 7, 3, 14, 10, 11]⟩)]
def path7_480 : List (Audit64.Path (Codec64.parse key7_480).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_480 : Quick64.row (Codec64.parse key7_480).rows (cert7_480.map Prod.fst) path7_480 = true := by decide
theorem pass7_480 : test key7_480 keys8 cert7_480 = true := by decide +kernel
theorem row7_480 : ready key7_480 keys8 := bundle _ _ cert7_480 path7_480 audit7_480 pass7_480
def key7_67 : Key := [0, 0, 0, 4, 5, 1, 4, 1, 5, 133, 0, 4, 0, 5, 9, 0, 1, 11, 1, 11, 0, 9, 10, 11, 1, 6, 133, 134]
def cert7_67 : List (Raw64.Move × Ticket) := [
  (⟨8,512,24,0,1⟩,⟨517,[7, 8, 10, 9, 3, 4, 11, 5, 6, 0, 1, 12, 2],[9, 10, 12, 4, 5, 7, 8, 0, 1, 3, 2, 6, 11]⟩),
  (⟨4,0,2840,0,2⟩,⟨248,[6, 7, 11, 0, 1, 5, 8, 9, 10, 2, 4, 3, 12, 13],[3, 4, 9, 11, 10, 5, 0, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨3,0,2840,0,2⟩,⟨248,[5, 7, 11, 1, 0, 6, 8, 9, 10, 2, 3, 4, 12, 13],[4, 3, 9, 10, 11, 0, 5, 1, 6, 7, 8, 2, 12, 13]⟩),
  (⟨11,0,2840,0,2⟩,⟨314,[11, 10, 3, 4, 5, 6, 12, 13, 0, 1, 2, 8, 9, 7],[8, 9, 10, 2, 3, 4, 5, 13, 11, 12, 1, 0, 6, 7]⟩),
  (⟨9,0,2840,0,2⟩,⟨426,[5, 6, 2, 0, 1, 8, 7, 3, 4, 10, 9, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 5, 10, 9, 11, 12, 13]⟩),
  (⟨8,0,2840,0,2⟩,⟨426,[5, 6, 2, 0, 1, 9, 7, 3, 4, 10, 8, 11, 12, 13],[3, 4, 2, 7, 8, 0, 1, 6, 10, 5, 9, 11, 12, 13]⟩),
  (⟨12,2048,2840,1,2⟩,⟨1690,[8, 9, 5, 6, 11, 12, 3, 4, 10, 7, 13, 14, 2, 0, 1],[13, 14, 12, 6, 7, 2, 3, 9, 0, 1, 8, 4, 5, 10, 11]⟩),
  (⟨12,512,2840,1,2⟩,⟨1772,[3, 4, 8, 10, 5, 6, 7, 11, 9, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 2, 8, 3, 7, 14, 10, 11]⟩),
  (⟨12,256,2840,1,2⟩,⟨1772,[3, 4, 9, 10, 5, 6, 7, 11, 8, 2, 13, 14, 0, 1, 12],[12, 13, 9, 0, 1, 4, 5, 6, 8, 2, 3, 7, 14, 10, 11]⟩),
  (⟨12,16,2840,1,2⟩,⟨1020,[0, 3, 6, 12, 4, 2, 5, 7, 1, 13, 14, 11, 8, 9, 10],[0, 8, 5, 1, 4, 6, 2, 7, 12, 13, 14, 11, 3, 9, 10]⟩),
  (⟨12,8,2840,1,2⟩,⟨1020,[1, 4, 5, 12, 3, 2, 6, 7, 0, 13, 14, 11, 8, 9, 10],[8, 0, 5, 4, 1, 2, 6, 7, 12, 13, 14, 11, 3, 9, 10]⟩)]
def path7_67 : List (Audit64.Path (Codec64.parse key7_67).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_67 : Quick64.row (Codec64.parse key7_67).rows (cert7_67.map Prod.fst) path7_67 = true := by decide
theorem pass7_67 : test key7_67 keys8 cert7_67 = true := by decide +kernel
theorem row7_67 : ready key7_67 keys8 := bundle _ _ cert7_67 path7_67 audit7_67 pass7_67
def key7_362 : Key := [0, 0, 4, 1, 1, 132, 1, 0, 8, 0, 9, 0, 4, 5, 9, 0, 5, 6, 10, 0, 4, 7, 10]
def cert7_362 : List (Raw64.Move × Ticket) := [
  (⟨4,0,28,0,2⟩,⟨1544,[10, 11, 4, 7, 0, 1, 6, 5, 2, 3, 8, 9],[4, 5, 8, 9, 2, 7, 6, 3, 10, 11, 0, 1]⟩),
  (⟨3,0,28,0,2⟩,⟨1545,[10, 11, 3, 0, 1, 7, 6, 9, 2, 4, 5, 8],[3, 4, 8, 2, 9, 10, 6, 5, 11, 7, 0, 1]⟩),
  (⟨2,0,28,0,2⟩,⟨1545,[10, 11, 2, 1, 0, 7, 6, 8, 3, 4, 5, 9],[4, 3, 2, 8, 9, 10, 6, 5, 7, 11, 0, 1]⟩),
  (⟨10,16,28,1,2⟩,⟨1045,[5, 4, 6, 0, 1, 7, 8, 9, 2, 3, 11, 12, 10],[3, 4, 8, 9, 1, 0, 2, 5, 6, 7, 12, 10, 11]⟩),
  (⟨10,8,28,1,2⟩,⟨1046,[9, 3, 6, 1, 7, 0, 5, 8, 2, 4, 11, 12, 10],[5, 3, 8, 1, 9, 6, 2, 4, 7, 0, 12, 10, 11]⟩),
  (⟨10,4,28,1,2⟩,⟨1046,[8, 2, 6, 0, 7, 1, 5, 9, 3, 4, 11, 12, 10],[3, 5, 1, 8, 9, 6, 2, 4, 0, 7, 12, 10, 11]⟩),
  (⟨10,0,28,1,3⟩,⟨548,[0, 1, 7, 2, 3, 4, 5, 8, 9, 11, 12, 13, 6, 10],[0, 1, 3, 4, 5, 6, 12, 2, 7, 8, 13, 9, 10, 11]⟩)]
def path7_362 : List (Audit64.Path (Codec64.parse key7_362).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_362 : Quick64.row (Codec64.parse key7_362).rows (cert7_362.map Prod.fst) path7_362 = true := by decide
theorem pass7_362 : test key7_362 keys8 cert7_362 = true := by decide +kernel
theorem row7_362 : ready key7_362 keys8 := bundle _ _ cert7_362 path7_362 audit7_362 pass7_362
def key7_10 : Key := [0, 0, 0, 1, 0, 5, 6, 7, 0, 4, 5, 1, 5, 0, 4, 6, 1, 1, 11, 0, 4, 12, 1, 9, 1, 6, 14, 138]
def cert7_10 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨1025,[12, 11, 1, 2, 3, 4, 10, 6, 5, 8, 0, 7, 9],[10, 2, 3, 4, 5, 8, 7, 11, 9, 12, 6, 1, 0]⟩),
  (⟨12,0,0,0,1⟩,⟨399,[10, 12, 7, 1, 0, 2, 4, 5, 6, 3, 11, 8, 13, 9],[4, 3, 5, 9, 6, 7, 8, 2, 11, 13, 0, 10, 1, 12]⟩)]
def path7_10 : List (Audit64.Path (Codec64.parse key7_10).rows) := [⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_10 : Quick64.row (Codec64.parse key7_10).rows (cert7_10.map Prod.fst) path7_10 = true := by decide
theorem pass7_10 : test key7_10 keys8 cert7_10 = true := by decide +kernel
theorem row7_10 : ready key7_10 keys8 := bundle _ _ cert7_10 path7_10 audit7_10 pass7_10
def key7_35 : Key := [0, 0, 0, 1, 4, 5, 1, 1, 134, 0, 5, 9, 0, 4, 8, 10, 0, 5, 6, 0, 4, 6, 12, 1, 6]
def cert7_35 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨969,[2, 4, 5, 11, 0, 1, 8, 9, 10, 6, 7, 3],[4, 5, 0, 11, 1, 2, 9, 10, 6, 7, 8, 3]⟩)]
def path7_35 : List (Audit64.Path (Codec64.parse key7_35).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_35 : Quick64.row (Codec64.parse key7_35).rows (cert7_35.map Prod.fst) path7_35 = true := by decide
theorem pass7_35 : test key7_35 keys8 cert7_35 = true := by decide +kernel
theorem row7_35 : ready key7_35 keys8 := bundle _ _ cert7_35 path7_35 audit7_35 pass7_35
def key7_576 : Key := [0, 1, 4, 1, 0, 6, 1, 132, 1, 0, 8, 9, 0, 4, 9, 0, 7, 8, 11, 0, 4, 10, 0, 7, 13, 1, 14]
def cert7_576 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨606,[3, 10, 1, 12, 8, 9, 0, 4, 5, 2, 11, 6, 7],[6, 2, 9, 0, 7, 8, 11, 12, 4, 5, 1, 10, 3]⟩)]
def path7_576 : List (Audit64.Path (Codec64.parse key7_576).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_576 : Quick64.row (Codec64.parse key7_576).rows (cert7_576.map Prod.fst) path7_576 = true := by decide
theorem pass7_576 : test key7_576 keys8 cert7_576 = true := by decide +kernel
theorem row7_576 : ready key7_576 keys8 := bundle _ _ cert7_576 path7_576 audit7_576 pass7_576
def key7_280 : Key := [0, 0, 4, 0, 4, 0, 0, 0, 5, 8, 0, 6, 8, 9, 1, 4, 1, 7, 1, 7, 1, 7, 8, 137, 1, 6, 137, 140, 1, 5, 137, 140, 141]
def cert7_280 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨84,[1, 2, 10, 9, 11, 12, 0, 7, 8, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 8, 3, 2, 4, 5]⟩),
  (⟨10,256,0,0,0⟩,⟨84,[1, 2, 10, 8, 11, 12, 0, 7, 9, 5, 6, 4, 3],[6, 0, 1, 12, 11, 9, 10, 7, 3, 8, 2, 4, 5]⟩),
  (⟨10,0,0,0,1⟩,⟨1582,[8, 9, 7, 0, 11, 12, 13, 10, 1, 2, 3, 5, 6, 4],[3, 8, 9, 10, 13, 11, 12, 2, 0, 1, 7, 4, 5, 6]⟩)]
def path7_280 : List (Audit64.Path (Codec64.parse key7_280).rows) := []
theorem audit7_280 : Quick64.row (Codec64.parse key7_280).rows (cert7_280.map Prod.fst) path7_280 = true := by decide
theorem pass7_280 : test key7_280 keys8 cert7_280 = true := by decide +kernel
theorem row7_280 : ready key7_280 keys8 := bundle _ _ cert7_280 path7_280 audit7_280 pass7_280
def key7_734 : Key := [1, 0, 1, 5, 130, 1, 5, 130, 132, 0, 5, 0, 8, 0, 9, 0, 10, 1, 9, 0, 4, 10, 1, 13, 130, 132, 133, 1, 11, 0, 8, 11, 14]
def cert7_734 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1220,[13, 4, 12, 1, 5, 8, 6, 9, 11, 2, 3, 0, 7, 10],[11, 3, 9, 10, 1, 4, 6, 12, 5, 7, 13, 8, 2, 0]⟩)]
def path7_734 : List (Audit64.Path (Codec64.parse key7_734).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_734 : Quick64.row (Codec64.parse key7_734).rows (cert7_734.map Prod.fst) path7_734 = true := by decide
theorem pass7_734 : test key7_734 keys8 cert7_734 = true := by decide +kernel
theorem row7_734 : ready key7_734 keys8 := bundle _ _ cert7_734 path7_734 audit7_734 pass7_734
def key7_238 : Key := [0, 0, 4, 0, 0, 0, 7, 1, 5, 0, 5, 6, 0, 7, 8, 10, 1, 6, 135, 1, 6, 135, 138, 1, 4, 8, 135, 138, 139, 1, 4, 7, 135, 138, 139]
def cert7_238 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨123,[7, 2, 4, 12, 8, 9, 3, 5, 11, 6, 10, 1, 0],[12, 11, 1, 6, 2, 7, 9, 0, 4, 5, 10, 8, 3]⟩)]
def path7_238 : List (Audit64.Path (Codec64.parse key7_238).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_238 : Quick64.row (Codec64.parse key7_238).rows (cert7_238.map Prod.fst) path7_238 = true := by decide
theorem pass7_238 : test key7_238 keys8 cert7_238 = true := by decide +kernel
theorem row7_238 : ready key7_238 keys8 := bundle _ _ cert7_238 path7_238 audit7_238 pass7_238
def key7_754 : Key := [1, 0, 4, 0, 5, 0, 0, 5, 7, 0, 8, 0, 9, 0, 9, 10, 1, 6, 11, 1, 6, 10, 138, 1, 7, 138, 139, 1, 7, 138, 139, 140]
def cert7_754 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨945,[5, 10, 11, 4, 7, 9, 0, 6, 3, 8, 2, 1, 12],[6, 11, 10, 8, 3, 0, 7, 4, 9, 5, 1, 2, 12]⟩)]
def path7_754 : List (Audit64.Path (Codec64.parse key7_754).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_754 : Quick64.row (Codec64.parse key7_754).rows (cert7_754.map Prod.fst) path7_754 = true := by decide
theorem pass7_754 : test key7_754 keys8 cert7_754 = true := by decide +kernel
theorem row7_754 : ready key7_754 keys8 := bundle _ _ cert7_754 path7_754 audit7_754 pass7_754
def key7_229 : Key := [0, 0, 1, 5, 1, 132, 1, 5, 132, 133, 1, 132, 133, 134, 1, 132, 133, 134, 135, 0, 4, 0, 4, 11, 0, 5, 7, 11, 0, 6, 7, 12, 0, 4, 9, 10]
def cert7_229 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1234,[4, 7, 0, 12, 1, 10, 8, 11, 5, 6, 9, 3, 2],[2, 4, 12, 11, 0, 8, 9, 1, 6, 10, 5, 7, 3]⟩)]
def path7_229 : List (Audit64.Path (Codec64.parse key7_229).rows) := []
theorem audit7_229 : Quick64.row (Codec64.parse key7_229).rows (cert7_229.map Prod.fst) path7_229 = true := by decide
theorem pass7_229 : test key7_229 keys8 cert7_229 = true := by decide +kernel
theorem row7_229 : ready key7_229 keys8 := bundle _ _ cert7_229 path7_229 audit7_229 pass7_229
end Joined64
