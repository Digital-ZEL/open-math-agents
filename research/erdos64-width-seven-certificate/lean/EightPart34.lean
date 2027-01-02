import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_793 : Key := [1, 1, 0, 0, 6, 1, 7, 1, 7, 134, 0, 6, 0, 10, 0, 11, 0, 4, 5, 0, 6, 12, 13, 1, 10, 134, 135, 1, 12, 134, 135, 141, 1, 11, 134, 135, 141, 142]
def cert7_793 : List (Raw64.Move × Ticket) := [
  (⟨1,2064,1,0,0⟩,⟨1793,[12, 13, 0, 9, 3, 4, 2, 11, 10, 5, 6, 7, 1, 8],[2, 12, 6, 4, 5, 9, 10, 11, 13, 3, 8, 7, 0, 1]⟩),
  (⟨1,2080,1,0,0⟩,⟨1793,[12, 13, 0, 9, 3, 5, 2, 11, 10, 4, 6, 7, 1, 8],[2, 12, 6, 4, 9, 5, 10, 11, 13, 3, 8, 7, 0, 1]⟩),
  (⟨0,2064,0,0,0⟩,⟨601,[8, 10, 4, 3, 0, 7, 9, 11, 12, 6, 13, 2, 5, 1],[4, 13, 11, 3, 2, 12, 9, 5, 0, 6, 1, 7, 8, 10]⟩),
  (⟨0,18,0,0,0⟩,⟨1219,[12, 9, 0, 10, 3, 2, 8, 13, 4, 1, 6, 5, 11, 7],[2, 9, 5, 4, 8, 11, 10, 13, 6, 1, 3, 12, 0, 7]⟩),
  (⟨0,2080,0,0,0⟩,⟨601,[8, 10, 5, 3, 0, 7, 9, 11, 12, 6, 13, 2, 4, 1],[4, 13, 11, 3, 12, 2, 9, 5, 0, 6, 1, 7, 8, 10]⟩),
  (⟨0,34,0,0,0⟩,⟨1219,[12, 9, 0, 10, 3, 2, 8, 13, 5, 1, 6, 4, 11, 7],[2, 9, 5, 4, 11, 8, 10, 13, 6, 1, 3, 12, 0, 7]⟩),
  (⟨1,2048,1,0,1⟩,⟨894,[6, 14, 13, 0, 8, 7, 12, 2, 1, 9, 3, 4, 5, 11, 10],[3, 8, 7, 10, 11, 12, 0, 5, 4, 9, 14, 13, 6, 2, 1]⟩),
  (⟨1,8192,1,0,1⟩,⟨253,[6, 1, 0, 3, 2, 13, 4, 5, 12, 14, 9, 7, 8, 11, 10],[2, 1, 4, 3, 6, 7, 0, 11, 12, 10, 14, 13, 8, 5, 9]⟩),
  (⟨1,16,1,0,1⟩,⟨1333,[11, 1, 12, 2, 0, 10, 8, 9, 6, 5, 13, 3, 4, 7, 14],[4, 1, 3, 11, 12, 9, 8, 13, 6, 7, 5, 0, 2, 10, 14]⟩),
  (⟨1,32,1,0,1⟩,⟨1333,[11, 1, 12, 2, 0, 10, 8, 9, 6, 4, 13, 3, 5, 7, 14],[4, 1, 3, 11, 9, 12, 8, 13, 6, 7, 5, 0, 2, 10, 14]⟩),
  (⟨0,2048,0,0,1⟩,⟨1524,[1, 14, 6, 11, 2, 9, 12, 3, 10, 8, 13, 4, 5, 0, 7],[13, 0, 4, 7, 11, 12, 2, 14, 9, 5, 8, 3, 6, 10, 1]⟩),
  (⟨0,8192,0,0,1⟩,⟨668,[6, 2, 13, 4, 5, 8, 1, 12, 14, 7, 11, 0, 9, 3, 10],[11, 6, 1, 13, 3, 4, 0, 9, 5, 12, 14, 10, 7, 2, 8]⟩),
  (⟨0,2,0,0,1⟩,⟨1748,[4, 5, 1, 9, 2, 14, 8, 3, 12, 6, 13, 7, 11, 0, 10],[13, 2, 4, 7, 0, 1, 9, 11, 6, 3, 14, 12, 8, 10, 5]⟩),
  (⟨0,16,0,0,1⟩,⟨1588,[14, 11, 1, 5, 10, 12, 4, 13, 8, 9, 7, 0, 6, 3, 2],[11, 2, 14, 13, 6, 3, 12, 10, 8, 9, 4, 1, 5, 7, 0]⟩),
  (⟨0,32,0,0,1⟩,⟨1588,[14, 11, 1, 4, 10, 12, 5, 13, 8, 9, 7, 0, 6, 3, 2],[11, 2, 14, 13, 3, 6, 12, 10, 8, 9, 4, 1, 5, 7, 0]⟩)]
def path7_793 : List (Audit64.Path (Codec64.parse key7_793).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_793 : Quick64.row (Codec64.parse key7_793).rows (cert7_793.map Prod.fst) path7_793 = true := by decide
theorem pass7_793 : test key7_793 keys8 cert7_793 = true := by decide +kernel
theorem row7_793 : ready key7_793 keys8 := bundle _ _ cert7_793 path7_793 audit7_793 pass7_793
def key7_292 : Key := [0, 0, 4, 0, 4, 1, 1, 133, 1, 5, 133, 134, 1, 6, 133, 134, 135, 1, 1, 0, 7, 8, 0, 4, 13, 0, 5, 11, 0, 6, 12, 15, 1, 14, 133, 134, 135, 136]
def cert7_292 : List (Raw64.Move × Ticket) := [
  (⟨7,8192,120,0,1⟩,⟨815,[0, 13, 10, 11, 14, 12, 8, 6, 9, 7, 2, 1, 3, 4, 5],[0, 11, 10, 12, 13, 14, 7, 9, 6, 8, 2, 3, 5, 1, 4]⟩),
  (⟨6,128,56,0,1⟩,⟨1169,[7, 0, 11, 2, 10, 9, 6, 8, 14, 5, 3, 4, 1, 13, 12],[1, 12, 3, 10, 11, 9, 6, 0, 7, 5, 4, 2, 14, 13, 8]⟩),
  (⟨5,256,24,0,1⟩,⟨1078,[2, 6, 13, 14, 3, 4, 9, 11, 5, 0, 1, 10, 8, 7, 12],[9, 10, 0, 4, 5, 8, 1, 13, 12, 6, 11, 7, 14, 2, 3]⟩),
  (⟨14,8288,8696,1,0⟩,⟨1404,[13, 10, 14, 5, 6, 0, 11, 12, 7, 8, 1, 2, 3, 4, 9],[5, 10, 11, 12, 13, 3, 4, 8, 9, 14, 1, 6, 7, 0, 2]⟩),
  (⟨14,8272,8696,1,0⟩,⟨174,[14, 10, 0, 11, 6, 12, 2, 5, 7, 9, 3, 4, 1, 8, 13],[2, 12, 6, 10, 11, 7, 4, 8, 13, 9, 1, 3, 5, 14, 0]⟩),
  (⟨14,8240,8696,1,0⟩,⟨174,[14, 10, 0, 12, 5, 11, 1, 6, 8, 9, 3, 4, 2, 7, 13],[2, 6, 12, 10, 11, 4, 7, 13, 8, 9, 1, 5, 3, 14, 0]⟩),
  (⟨14,112,8696,1,0⟩,⟨1184,[4, 0, 14, 7, 8, 3, 5, 6, 13, 9, 1, 2, 11, 12, 10],[1, 10, 11, 5, 0, 6, 7, 3, 4, 9, 14, 12, 13, 8, 2]⟩),
  (⟨14,8264,8696,1,0⟩,⟨174,[14, 10, 0, 11, 6, 12, 2, 5, 7, 9, 4, 3, 1, 8, 13],[2, 12, 6, 11, 10, 7, 4, 8, 13, 9, 1, 3, 5, 14, 0]⟩),
  (⟨14,8232,8696,1,0⟩,⟨174,[14, 10, 0, 12, 5, 11, 1, 6, 8, 9, 4, 3, 2, 7, 13],[2, 6, 12, 11, 10, 4, 7, 13, 8, 9, 1, 5, 3, 14, 0]⟩),
  (⟨14,104,8696,1,0⟩,⟨1184,[3, 0, 14, 7, 8, 4, 5, 6, 13, 9, 1, 2, 11, 12, 10],[1, 10, 11, 0, 5, 6, 7, 3, 4, 9, 14, 12, 13, 8, 2]⟩),
  (⟨8,8192,248,0,1⟩,⟨122,[1, 9, 11, 14, 3, 4, 0, 7, 5, 8, 10, 12, 2, 6, 13],[6, 0, 12, 4, 5, 8, 13, 7, 9, 1, 10, 2, 11, 14, 3]⟩)]
def path7_292 : List (Audit64.Path (Codec64.parse key7_292).rows) := [⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_292 : Quick64.row (Codec64.parse key7_292).rows (cert7_292.map Prod.fst) path7_292 = true := by decide
theorem pass7_292 : test key7_292 keys8 cert7_292 = true := by decide +kernel
theorem row7_292 : ready key7_292 keys8 := bundle _ _ cert7_292 path7_292 audit7_292 pass7_292
def key7_474 : Key := [0, 1, 1, 0, 0, 6, 7, 1, 1, 1, 8, 132, 135, 136, 0, 5, 7, 0, 4, 10, 0, 4, 9, 13, 0, 4, 7, 12]
def cert7_474 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨1511,[5, 6, 8, 1, 12, 11, 0, 7, 4, 3, 9, 10, 2],[6, 3, 12, 9, 8, 0, 1, 7, 2, 10, 11, 5, 4]⟩),
  (⟨1,128,0,0,1⟩,⟨1699,[2, 7, 0, 12, 9, 10, 4, 8, 1, 3, 11, 5, 6],[2, 8, 0, 9, 6, 11, 12, 1, 7, 4, 5, 10, 3]⟩),
  (⟨7,0,230,0,2⟩,⟨863,[4, 12, 13, 7, 2, 5, 6, 11, 9, 10, 1, 8, 3, 0],[13, 10, 4, 12, 0, 5, 6, 3, 11, 8, 9, 7, 1, 2]⟩),
  (⟨6,0,230,0,2⟩,⟨245,[3, 6, 1, 0, 4, 8, 9, 2, 7, 10, 5, 11, 12, 13],[3, 2, 7, 0, 4, 10, 1, 8, 5, 6, 9, 11, 12, 13]⟩),
  (⟨5,0,230,0,2⟩,⟨245,[3, 5, 1, 0, 4, 8, 10, 2, 7, 9, 6, 11, 12, 13],[3, 2, 7, 0, 4, 1, 10, 8, 5, 9, 6, 11, 12, 13]⟩),
  (⟨2,0,230,0,2⟩,⟨863,[4, 12, 13, 2, 7, 5, 6, 11, 9, 10, 1, 8, 3, 0],[13, 10, 3, 12, 0, 5, 6, 4, 11, 8, 9, 7, 1, 2]⟩),
  (⟨1,0,230,0,2⟩,⟨926,[8, 5, 6, 4, 11, 12, 13, 2, 7, 3, 1, 9, 10, 0],[13, 10, 7, 9, 3, 1, 2, 8, 0, 11, 12, 4, 5, 6]⟩),
  (⟨12,96,230,1,1⟩,⟨1067,[12, 5, 6, 3, 9, 10, 4, 0, 2, 7, 11, 8, 1, 13],[7, 12, 8, 3, 6, 1, 2, 9, 11, 4, 5, 10, 0, 13]⟩),
  (⟨12,130,230,1,1⟩,⟨1762,[5, 6, 2, 0, 8, 13, 11, 9, 10, 3, 7, 1, 4, 12],[3, 11, 2, 9, 12, 0, 1, 10, 4, 7, 8, 6, 13, 5]⟩),
  (⟨12,6,230,1,1⟩,⟨1762,[5, 6, 7, 0, 8, 13, 11, 9, 10, 3, 2, 1, 4, 12],[3, 11, 10, 9, 12, 0, 1, 2, 4, 7, 8, 6, 13, 5]⟩),
  (⟨12,128,230,1,2⟩,⟨916,[8, 7, 1, 11, 5, 6, 13, 14, 0, 2, 9, 10, 4, 12, 3],[8, 2, 9, 14, 12, 4, 5, 1, 0, 10, 11, 3, 13, 6, 7]⟩),
  (⟨12,64,230,1,2⟩,⟨2,[10, 11, 4, 12, 5, 1, 0, 6, 9, 2, 7, 13, 14, 3, 8],[6, 5, 9, 13, 2, 4, 7, 10, 14, 8, 0, 1, 3, 11, 12]⟩),
  (⟨12,32,230,1,2⟩,⟨2,[9, 11, 4, 12, 6, 1, 0, 5, 10, 2, 7, 13, 14, 3, 8],[6, 5, 9, 13, 2, 7, 4, 10, 14, 0, 8, 1, 3, 11, 12]⟩),
  (⟨12,4,230,1,2⟩,⟨916,[8, 2, 1, 11, 5, 6, 13, 14, 0, 7, 9, 10, 4, 12, 3],[8, 2, 1, 14, 12, 4, 5, 9, 0, 10, 11, 3, 13, 6, 7]⟩),
  (⟨12,2,230,1,2⟩,⟨796,[11, 1, 3, 4, 13, 14, 5, 6, 0, 8, 9, 10, 12, 2, 7],[8, 1, 13, 2, 3, 6, 7, 14, 9, 10, 11, 0, 12, 4, 5]⟩)]
def path7_474 : List (Audit64.Path (Codec64.parse key7_474).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_474 : Quick64.row (Codec64.parse key7_474).rows (cert7_474.map Prod.fst) path7_474 = true := by decide
theorem pass7_474 : test key7_474 keys8 cert7_474 = true := by decide +kernel
theorem row7_474 : ready key7_474 keys8 := bundle _ _ cert7_474 path7_474 audit7_474 pass7_474
def key7_135 : Key := [0, 0, 1, 0, 6, 0, 4, 0, 5, 8, 0, 4, 5, 1, 8, 1, 9, 137, 1, 7, 1, 5, 137, 138, 1, 4, 137, 138, 140, 0, 7, 10, 13]
def cert7_135 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨506,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_135 : List (Audit64.Path (Codec64.parse key7_135).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_135 : Quick64.row (Codec64.parse key7_135).rows (cert7_135.map Prod.fst) path7_135 = true := by decide
theorem pass7_135 : test key7_135 keys8 cert7_135 = true := by decide +kernel
theorem row7_135 : ready key7_135 keys8 := bundle _ _ cert7_135 path7_135 audit7_135 pass7_135
def key7_656 : Key := [1, 0, 0, 5, 0, 4, 1, 1, 0, 9, 0, 5, 6, 7, 1, 5, 134, 1, 6, 134, 138, 0, 8, 10, 1, 7, 0, 10, 14, 15]
def cert7_656 : List (Raw64.Move × Ticket) := [
  (⟨11,512,0,0,0⟩,⟨1313,[5, 3, 9, 8, 11, 2, 4, 1, 7, 6, 10, 12, 0],[12, 7, 5, 1, 6, 0, 9, 8, 3, 2, 10, 4, 11]⟩),
  (⟨11,256,0,0,0⟩,⟨1313,[5, 3, 8, 9, 11, 1, 4, 2, 7, 6, 10, 12, 0],[12, 5, 7, 1, 6, 0, 9, 8, 2, 3, 10, 4, 11]⟩),
  (⟨11,1,0,0,0⟩,⟨1102,[5, 7, 12, 3, 0, 11, 8, 9, 10, 6, 1, 2, 4],[4, 10, 11, 3, 12, 0, 9, 1, 6, 7, 8, 5, 2]⟩),
  (⟨11,0,0,0,1⟩,⟨1533,[13, 5, 11, 7, 12, 6, 0, 8, 9, 1, 2, 4, 10, 3],[6, 9, 10, 13, 11, 1, 5, 3, 7, 8, 12, 2, 4, 0]⟩)]
def path7_656 : List (Audit64.Path (Codec64.parse key7_656).rows) := [⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_656 : Quick64.row (Codec64.parse key7_656).rows (cert7_656.map Prod.fst) path7_656 = true := by decide
theorem pass7_656 : test key7_656 keys8 cert7_656 = true := by decide +kernel
theorem row7_656 : ready key7_656 keys8 := bundle _ _ cert7_656 path7_656 audit7_656 pass7_656
def key7_452 : Key := [0, 1, 0, 4, 1, 6, 1, 1, 134, 0, 8, 9, 0, 5, 1, 11, 0, 10, 1, 13, 134, 135, 138, 0, 4, 6, 13, 0, 4, 11, 12]
def cert7_452 : List (Raw64.Move × Ticket) := [
  (⟨8,8,0,0,0⟩,⟨200,[8, 11, 9, 0, 10, 1, 4, 5, 2, 7, 3, 12, 6],[3, 5, 8, 10, 6, 7, 12, 9, 0, 2, 4, 1, 11]⟩),
  (⟨8,0,0,0,1⟩,⟨413,[7, 8, 11, 6, 10, 4, 5, 2, 1, 13, 9, 0, 12, 3],[11, 8, 7, 13, 5, 6, 3, 0, 1, 10, 4, 2, 12, 9]⟩)]
def path7_452 : List (Audit64.Path (Codec64.parse key7_452).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_452 : Quick64.row (Codec64.parse key7_452).rows (cert7_452.map Prod.fst) path7_452 = true := by decide
theorem pass7_452 : test key7_452 keys8 cert7_452 = true := by decide +kernel
theorem row7_452 : ready key7_452 keys8 := bundle _ _ cert7_452 path7_452 audit7_452 pass7_452
def key7_244 : Key := [0, 0, 4, 0, 0, 4, 6, 1, 1, 134, 1, 134, 135, 1, 6, 135, 136, 0, 5, 11, 1, 6, 0, 9, 10, 12, 1, 5, 135, 136, 0, 4, 7, 8]
def cert7_244 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨1614,[9, 4, 5, 6, 11, 1, 2, 8, 3, 7, 0, 10, 12],[10, 5, 6, 8, 1, 2, 3, 9, 7, 0, 11, 4, 12]⟩),
  (⟨7,0,0,0,1⟩,⟨715,[0, 13, 10, 3, 1, 11, 4, 7, 2, 9, 8, 5, 6, 12],[0, 4, 8, 3, 6, 11, 12, 7, 10, 9, 2, 5, 13, 1]⟩)]
def path7_244 : List (Audit64.Path (Codec64.parse key7_244).rows) := [⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_244 : Quick64.row (Codec64.parse key7_244).rows (cert7_244.map Prod.fst) path7_244 = true := by decide
theorem pass7_244 : test key7_244 keys8 cert7_244 = true := by decide +kernel
theorem row7_244 : ready key7_244 keys8 := bundle _ _ cert7_244 path7_244 audit7_244 pass7_244
def key7_892 : Key := [1, 1, 130, 0, 0, 4, 6, 1, 131, 0, 0, 5, 7, 9, 0, 6, 8, 1, 11, 131, 1, 131, 0, 4, 9, 12, 0, 6, 9, 13]
def cert7_892 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨143,[6, 7, 3, 4, 8, 10, 12, 9, 0, 11, 1, 5, 2],[8, 10, 12, 2, 3, 11, 0, 1, 4, 7, 5, 9, 6]⟩)]
def path7_892 : List (Audit64.Path (Codec64.parse key7_892).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_892 : Quick64.row (Codec64.parse key7_892).rows (cert7_892.map Prod.fst) path7_892 = true := by decide
theorem pass7_892 : test key7_892 keys8 cert7_892 = true := by decide +kernel
theorem row7_892 : ready key7_892 keys8 := bundle _ _ cert7_892 path7_892 audit7_892 pass7_892
def key7_584 : Key := [0, 1, 4, 1, 4, 131, 0, 0, 1, 7, 0, 8, 0, 7, 10, 1, 131, 132, 1, 10, 131, 132, 138, 0, 4, 8, 0, 11, 12, 14, 1, 7, 8, 131, 132, 138]
def cert7_584 : List (Raw64.Move × Ticket) := [
  (⟨12,32,0,0,0⟩,⟨1017,[6, 9, 0, 11, 12, 10, 4, 7, 3, 5, 8, 1, 2],[2, 11, 12, 8, 6, 9, 0, 7, 10, 1, 5, 3, 4]⟩),
  (⟨12,0,0,0,1⟩,⟨403,[10, 0, 12, 6, 3, 8, 1, 2, 7, 5, 11, 13, 9, 4],[1, 6, 7, 4, 13, 9, 3, 8, 5, 12, 0, 10, 2, 11]⟩)]
def path7_584 : List (Audit64.Path (Codec64.parse key7_584).rows) := [⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_584 : Quick64.row (Codec64.parse key7_584).rows (cert7_584.map Prod.fst) path7_584 = true := by decide
theorem pass7_584 : test key7_584 keys8 cert7_584 = true := by decide +kernel
theorem row7_584 : ready key7_584 keys8 := bundle _ _ cert7_584 path7_584 audit7_584 pass7_584
def key7_145 : Key := [0, 0, 1, 1, 0, 0, 6, 8, 0, 6, 7, 9, 1, 5, 132, 1, 5, 132, 137, 1, 4, 132, 137, 138, 1, 4, 132, 137, 138, 139, 0, 5, 8, 0, 4, 8, 15]
def cert7_145 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1460,[3, 13, 0, 1, 11, 12, 5, 2, 6, 4, 7, 8, 9, 10],[2, 3, 7, 0, 9, 6, 8, 10, 11, 12, 13, 4, 5, 1]⟩)]
def path7_145 : List (Audit64.Path (Codec64.parse key7_145).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_145 : Quick64.row (Codec64.parse key7_145).rows (cert7_145.map Prod.fst) path7_145 = true := by decide
theorem pass7_145 : test key7_145 keys8 cert7_145 = true := by decide +kernel
theorem row7_145 : ready key7_145 keys8 := bundle _ _ cert7_145 path7_145 audit7_145 pass7_145
def key7_608 : Key := [1, 0, 0, 0, 5, 6, 0, 5, 1, 6, 130, 0, 9, 0, 4, 7, 1, 10, 130, 135, 1, 5, 130, 135, 138, 0, 8, 10, 11, 1, 6, 8, 130, 139]
def cert7_608 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1272,[11, 7, 8, 2, 0, 10, 6, 4, 9, 1, 12, 5, 3],[4, 9, 3, 12, 7, 11, 6, 1, 2, 8, 5, 0, 10]⟩)]
def path7_608 : List (Audit64.Path (Codec64.parse key7_608).rows) := [⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_608 : Quick64.row (Codec64.parse key7_608).rows (cert7_608.map Prod.fst) path7_608 = true := by decide
theorem pass7_608 : test key7_608 keys8 cert7_608 = true := by decide +kernel
theorem row7_608 : ready key7_608 keys8 := bundle _ _ cert7_608 path7_608 audit7_608 pass7_608
def key7_896 : Key := [1, 1, 130, 0, 0, 6, 0, 4, 0, 5, 8, 0, 6, 7, 1, 0, 4, 5, 1, 8, 130, 131, 1, 9, 130, 131, 139, 1, 6, 130, 131, 139, 140, 1, 7, 130, 131, 139, 140, 141, 0, 10, 11, 12]
def cert7_896 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨727,[6, 9, 8, 4, 7, 10, 1, 0, 2, 3, 5, 11, 12, 13, 14],[7, 6, 8, 9, 3, 10, 0, 4, 2, 1, 5, 11, 12, 13, 14]⟩)]
def path7_896 : List (Audit64.Path (Codec64.parse key7_896).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_896 : Quick64.row (Codec64.parse key7_896).rows (cert7_896.map Prod.fst) path7_896 = true := by decide
theorem pass7_896 : test key7_896 keys8 cert7_896 = true := by decide +kernel
theorem row7_896 : ready key7_896 keys8 := bundle _ _ cert7_896 path7_896 audit7_896 pass7_896
end Joined64
