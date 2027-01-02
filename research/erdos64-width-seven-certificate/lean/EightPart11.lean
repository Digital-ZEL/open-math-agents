import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_9 : Key := [0, 0, 0, 1, 0, 4, 6, 7, 1, 0, 4, 9, 0, 6, 10, 1, 4, 1, 6, 1, 133, 139, 0, 5, 11, 14, 1, 5, 140, 1, 5, 140, 142]
def cert7_9 : List (Raw64.Move × Ticket) := [
  (⟨5,4608,8,0,0⟩,⟨1116,[10, 4, 5, 6, 3, 2, 13, 8, 7, 9, 11, 12, 0, 1],[12, 13, 5, 4, 1, 2, 3, 8, 7, 9, 0, 10, 11, 6]⟩),
  (⟨5,8704,8,0,0⟩,⟨1116,[10, 4, 5, 6, 3, 2, 12, 8, 7, 9, 11, 13, 0, 1],[12, 13, 5, 4, 1, 2, 3, 8, 7, 9, 0, 10, 6, 11]⟩),
  (⟨8,1536,40,0,0⟩,⟨1671,[9, 5, 4, 0, 11, 6, 3, 1, 12, 13, 8, 7, 10, 2],[3, 7, 13, 6, 2, 1, 5, 11, 10, 0, 12, 4, 8, 9]⟩),
  (⟨5,512,8,0,1⟩,⟨702,[1, 9, 4, 6, 11, 2, 0, 12, 13, 5, 7, 14, 3, 8, 10],[6, 0, 5, 12, 2, 9, 3, 10, 13, 1, 14, 4, 7, 8, 11]⟩),
  (⟨5,4096,8,0,1⟩,⟨397,[1, 4, 3, 9, 10, 2, 8, 13, 7, 0, 5, 14, 12, 11, 6],[9, 0, 5, 2, 1, 10, 14, 8, 6, 3, 4, 13, 12, 7, 11]⟩),
  (⟨5,8192,8,0,1⟩,⟨397,[1, 4, 3, 9, 10, 2, 8, 12, 7, 0, 5, 14, 13, 11, 6],[9, 0, 5, 2, 1, 10, 14, 8, 6, 3, 4, 13, 7, 12, 11]⟩),
  (⟨3,32,0,0,1⟩,⟨883,[7, 5, 9, 12, 13, 2, 14, 4, 10, 6, 1, 11, 3, 8, 0],[14, 10, 5, 12, 7, 1, 9, 0, 13, 2, 8, 11, 3, 4, 6]⟩),
  (⟨14,9728,14120,1,0⟩,⟨174,[14, 11, 7, 0, 9, 4, 2, 5, 8, 1, 12, 13, 6, 3, 10],[3, 9, 6, 13, 5, 7, 12, 2, 8, 4, 14, 1, 10, 11, 0]⟩),
  (⟨14,5632,14120,1,0⟩,⟨174,[14, 11, 7, 0, 9, 4, 2, 5, 8, 1, 13, 12, 6, 3, 10],[3, 9, 6, 13, 5, 7, 12, 2, 8, 4, 14, 1, 11, 10, 0]⟩),
  (⟨14,9248,14120,1,0⟩,⟨174,[14, 11, 7, 4, 5, 0, 6, 9, 3, 1, 12, 13, 2, 8, 10],[5, 9, 12, 8, 3, 4, 6, 2, 13, 7, 14, 1, 10, 11, 0]⟩),
  (⟨14,5152,14120,1,0⟩,⟨174,[14, 11, 7, 4, 5, 0, 6, 9, 3, 1, 13, 12, 2, 8, 10],[5, 9, 12, 8, 3, 4, 6, 2, 13, 7, 14, 1, 11, 10, 0]⟩),
  (⟨14,8736,14120,1,0⟩,⟨1191,[13, 7, 14, 3, 8, 12, 5, 9, 10, 1, 2, 6, 0, 4, 11],[12, 9, 10, 3, 13, 6, 11, 1, 4, 7, 8, 14, 5, 0, 2]⟩),
  (⟨14,4640,14120,1,0⟩,⟨1191,[12, 7, 14, 3, 8, 13, 5, 9, 10, 1, 2, 6, 0, 4, 11],[12, 9, 10, 3, 13, 6, 11, 1, 4, 7, 8, 14, 0, 5, 2]⟩),
  (⟨14,1568,14120,1,0⟩,⟨1411,[10, 11, 14, 5, 9, 7, 0, 4, 3, 8, 2, 6, 12, 13, 1],[6, 14, 10, 8, 7, 3, 11, 5, 9, 4, 0, 1, 12, 13, 2]⟩),
  (⟨9,4096,296,0,1⟩,⟨1665,[3, 8, 2, 4, 7, 1, 12, 6, 0, 10, 11, 5, 13, 14, 9],[8, 5, 2, 0, 3, 11, 7, 4, 1, 14, 9, 10, 6, 12, 13]⟩),
  (⟨9,8192,296,0,1⟩,⟨1665,[3, 8, 2, 4, 7, 1, 13, 6, 0, 10, 11, 5, 12, 14, 9],[8, 5, 2, 0, 3, 11, 7, 4, 1, 14, 9, 10, 12, 6, 13]⟩),
  (⟨8,512,40,0,1⟩,⟨965,[8, 3, 10, 11, 6, 0, 9, 4, 12, 13, 2, 14, 1, 5, 7],[5, 12, 10, 1, 7, 13, 4, 14, 0, 6, 2, 3, 8, 9, 11]⟩),
  (⟨8,1024,40,0,1⟩,⟨1152,[10, 7, 4, 5, 3, 2, 12, 13, 1, 9, 14, 11, 0, 8, 6],[12, 8, 5, 4, 2, 3, 14, 1, 13, 9, 0, 11, 6, 7, 10]⟩)]
def path7_9 : List (Audit64.Path (Codec64.parse key7_9).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_9 : Quick64.row (Codec64.parse key7_9).rows (cert7_9.map Prod.fst) path7_9 = true := by decide
theorem pass7_9 : test key7_9 keys8 cert7_9 = true := by decide +kernel
theorem row7_9 : ready key7_9 keys8 := bundle _ _ cert7_9 path7_9 audit7_9 pass7_9
def key7_578 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 6, 11, 0, 7, 10, 0, 8, 10, 12, 0, 9, 11, 13]
def cert7_578 : List (Raw64.Move × Ticket) := [
  (⟨4,32,14,0,1⟩,⟨1093,[2, 11, 0, 10, 12, 9, 4, 3, 6, 5, 1, 7, 8],[2, 10, 0, 7, 6, 9, 8, 11, 12, 5, 3, 1, 4]⟩),
  (⟨2,8,2,0,1⟩,⟨1261,[12, 0, 5, 10, 9, 7, 3, 8, 6, 1, 2, 4, 11],[1, 9, 10, 6, 11, 2, 8, 5, 7, 4, 3, 12, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[2, 12, 13, 5, 11, 7, 9, 4, 3, 6, 0, 10, 8, 1],[10, 13, 0, 8, 7, 3, 9, 5, 12, 6, 11, 4, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[3, 12, 13, 4, 10, 6, 8, 5, 2, 7, 0, 11, 9, 1],[10, 13, 8, 0, 3, 7, 5, 9, 6, 12, 4, 11, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[4, 12, 13, 3, 9, 6, 11, 2, 5, 7, 0, 8, 10, 1],[10, 13, 7, 3, 0, 8, 5, 9, 11, 4, 12, 6, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[5, 12, 13, 2, 8, 7, 10, 3, 4, 6, 0, 9, 11, 1],[10, 13, 3, 7, 8, 0, 9, 5, 4, 11, 6, 12, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1801,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[2, 5, 3, 10, 13, 0, 6, 7, 1, 8, 4, 9, 11, 12],[5, 8, 0, 2, 10, 1, 6, 7, 9, 11, 3, 12, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[3, 4, 2, 11, 13, 0, 7, 6, 1, 9, 5, 8, 10, 12],[5, 8, 2, 0, 1, 10, 7, 6, 11, 9, 12, 3, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[4, 3, 5, 8, 13, 0, 7, 6, 1, 10, 2, 11, 9, 12],[5, 8, 10, 1, 0, 2, 7, 6, 3, 12, 9, 11, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[5, 2, 4, 9, 13, 0, 6, 7, 1, 11, 3, 10, 8, 12],[5, 8, 1, 10, 2, 0, 6, 7, 12, 3, 11, 9, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[4, 2, 1, 7, 0, 12, 5, 6, 8, 9, 3, 13, 14, 11, 10],[4, 2, 1, 10, 0, 6, 7, 3, 8, 9, 14, 13, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[5, 3, 1, 6, 0, 12, 4, 7, 9, 8, 2, 13, 14, 10, 11],[4, 2, 10, 1, 6, 0, 3, 7, 9, 8, 13, 14, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[2, 4, 1, 6, 0, 12, 3, 7, 10, 11, 5, 13, 14, 9, 8],[4, 2, 0, 6, 1, 10, 3, 7, 14, 13, 8, 9, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[3, 5, 1, 7, 0, 12, 2, 6, 11, 10, 4, 13, 14, 8, 9],[4, 2, 6, 0, 10, 1, 7, 3, 13, 14, 9, 8, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1376,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_578 : List (Audit64.Path (Codec64.parse key7_578).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_578 : Quick64.row (Codec64.parse key7_578).rows (cert7_578.map Prod.fst) path7_578 = true := by decide
theorem pass7_578 : test key7_578 keys8 cert7_578 = true := by decide +kernel
theorem row7_578 : ready key7_578 keys8 := bundle _ _ cert7_578 path7_578 audit7_578 pass7_578
def key7_186 : Key := [0, 0, 1, 1, 132, 0, 5, 1, 8, 1, 8, 0, 4, 0, 4, 11, 0, 5, 7, 11, 0, 5, 6, 12, 1, 4, 132, 133]
def cert7_186 : List (Raw64.Move × Ticket) := [
  (⟨5,64,12,0,1⟩,⟨1477,[6, 12, 0, 5, 11, 7, 8, 1, 2, 3, 4, 9, 10],[2, 7, 8, 9, 10, 3, 0, 5, 6, 11, 12, 4, 1]⟩),
  (⟨6,0,2156,0,2⟩,⟨1297,[11, 1, 12, 13, 4, 2, 3, 0, 6, 9, 10, 5, 7, 8],[7, 1, 5, 6, 4, 11, 8, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨5,0,2156,0,2⟩,⟨1297,[11, 1, 12, 13, 4, 2, 3, 0, 5, 9, 10, 6, 7, 8],[7, 1, 5, 6, 4, 8, 11, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨3,0,2156,0,2⟩,⟨285,[0, 9, 12, 13, 4, 8, 3, 5, 6, 2, 11, 10, 7, 1],[0, 13, 9, 6, 4, 7, 8, 12, 5, 1, 11, 10, 2, 3]⟩),
  (⟨2,0,2156,0,2⟩,⟨285,[0, 10, 12, 13, 4, 7, 2, 5, 6, 3, 11, 9, 8, 1],[0, 13, 6, 9, 4, 7, 8, 5, 12, 11, 1, 10, 2, 3]⟩),
  (⟨12,72,2156,1,1⟩,⟨325,[12, 7, 11, 2, 13, 8, 4, 9, 1, 3, 10, 0, 5, 6],[11, 8, 3, 9, 6, 12, 13, 1, 5, 7, 10, 2, 0, 4]⟩),
  (⟨12,40,2156,1,1⟩,⟨325,[12, 7, 11, 2, 13, 8, 4, 9, 1, 3, 10, 0, 6, 5],[11, 8, 3, 9, 6, 13, 12, 1, 5, 7, 10, 2, 0, 4]⟩),
  (⟨12,68,2156,1,1⟩,⟨325,[12, 8, 11, 3, 13, 7, 4, 10, 1, 2, 9, 0, 5, 6],[11, 8, 9, 3, 6, 12, 13, 5, 1, 10, 7, 2, 0, 4]⟩),
  (⟨12,36,2156,1,1⟩,⟨325,[12, 8, 11, 3, 13, 7, 4, 10, 1, 2, 9, 0, 6, 5],[11, 8, 9, 3, 6, 13, 12, 5, 1, 10, 7, 2, 0, 4]⟩),
  (⟨11,0,2156,0,2⟩,⟨854,[1, 12, 13, 4, 9, 10, 7, 8, 5, 6, 0, 11, 2, 3],[10, 0, 12, 13, 3, 8, 9, 6, 7, 4, 5, 11, 1, 2]⟩),
  (⟨12,2048,2156,1,2⟩,⟨1501,[13, 14, 1, 9, 10, 11, 0, 5, 6, 4, 12, 2, 3, 7, 8],[6, 2, 11, 12, 9, 7, 8, 13, 14, 3, 4, 5, 10, 0, 1]⟩),
  (⟨12,64,2156,1,2⟩,⟨132,[4, 0, 1, 2, 3, 11, 9, 10, 12, 5, 7, 8, 13, 14, 6],[1, 2, 3, 4, 0, 9, 14, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,32,2156,1,2⟩,⟨132,[4, 0, 1, 2, 3, 11, 9, 10, 12, 6, 7, 8, 13, 14, 5],[1, 2, 3, 4, 0, 14, 9, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,8,2156,1,2⟩,⟨1881,[2, 5, 6, 11, 3, 4, 8, 9, 7, 1, 12, 13, 14, 0, 10],[13, 9, 0, 4, 5, 1, 2, 8, 6, 7, 14, 3, 10, 11, 12]⟩),
  (⟨12,4,2156,1,2⟩,⟨1881,[3, 5, 6, 11, 2, 4, 7, 10, 8, 1, 12, 13, 14, 0, 9],[13, 9, 4, 0, 5, 1, 2, 6, 8, 14, 7, 3, 10, 11, 12]⟩)]
def path7_186 : List (Audit64.Path (Codec64.parse key7_186).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_186 : Quick64.row (Codec64.parse key7_186).rows (cert7_186.map Prod.fst) path7_186 = true := by decide
theorem pass7_186 : test key7_186 keys8 cert7_186 = true := by decide +kernel
theorem row7_186 : ready key7_186 keys8 := bundle _ _ cert7_186 path7_186 audit7_186 pass7_186
def key7_466 : Key := [0, 1, 0, 5, 1, 0, 0, 4, 0, 6, 7, 9, 0, 5, 6, 1, 8, 133, 1, 8, 133, 138, 1, 4, 133, 138, 139, 1, 4, 133, 138, 139, 140, 0, 8, 9, 11]
def cert7_466 : List (Raw64.Move × Ticket) := [
  (⟨1,1024,0,0,0⟩,⟨247,[5, 7, 11, 4, 6, 0, 10, 8, 9, 1, 12, 3, 2],[5, 9, 12, 11, 3, 0, 4, 1, 7, 8, 6, 2, 10]⟩),
  (⟨1,2048,0,0,0⟩,⟨247,[5, 7, 10, 4, 6, 0, 11, 8, 9, 1, 12, 3, 2],[5, 9, 12, 11, 3, 0, 4, 1, 7, 8, 2, 6, 10]⟩),
  (⟨1,0,0,0,1⟩,⟨1177,[3, 4, 6, 5, 12, 7, 0, 8, 9, 2, 1, 13, 10, 11],[6, 10, 9, 0, 1, 3, 2, 5, 7, 8, 12, 13, 4, 11]⟩)]
def path7_466 : List (Audit64.Path (Codec64.parse key7_466).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_466 : Quick64.row (Codec64.parse key7_466).rows (cert7_466.map Prod.fst) path7_466 = true := by decide
theorem pass7_466 : test key7_466 keys8 cert7_466 = true := by decide +kernel
theorem row7_466 : ready key7_466 keys8 := bundle _ _ cert7_466 path7_466 audit7_466 pass7_466
def key7_857 : Key := [1, 1, 1, 131, 1, 131, 132, 0, 7, 0, 6, 8, 0, 4, 1, 0, 4, 10, 11, 0, 8, 9, 0, 5, 13, 1, 0, 10, 14, 15]
def cert7_857 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨1656,[2, 3, 6, 9, 1, 10, 0, 8, 4, 5, 12, 7, 11],[6, 4, 0, 1, 8, 9, 2, 11, 7, 3, 5, 12, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨220,[6, 4, 5, 11, 10, 2, 3, 1, 0, 8, 9, 12, 7, 13],[8, 7, 5, 6, 1, 2, 0, 12, 9, 10, 4, 3, 11, 13]⟩)]
def path7_857 : List (Audit64.Path (Codec64.parse key7_857).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_857 : Quick64.row (Codec64.parse key7_857).rows (cert7_857.map Prod.fst) path7_857 = true := by decide
theorem pass7_857 : test key7_857 keys8 cert7_857 = true := by decide +kernel
theorem row7_857 : ready key7_857 keys8 := bundle _ _ cert7_857 path7_857 audit7_857 pass7_857
def key7_795 : Key := [1, 1, 0, 1, 0, 6, 0, 4, 1, 0, 7, 9, 0, 4, 5, 8, 0, 9, 11, 0, 6, 8, 10, 1, 6, 130, 133, 136, 1, 13, 136, 141]
def cert7_795 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨1060,[7, 3, 6, 9, 11, 12, 5, 0, 2, 8, 10, 4, 1],[7, 12, 8, 1, 11, 6, 2, 0, 9, 3, 10, 4, 5]⟩),
  (⟨0,64,0,0,0⟩,⟨886,[2, 12, 1, 6, 4, 3, 7, 9, 10, 0, 8, 5, 11],[9, 2, 0, 5, 4, 11, 3, 6, 10, 7, 8, 12, 1]⟩),
  (⟨0,0,0,0,1⟩,⟨116,[0, 2, 8, 3, 7, 1, 5, 13, 12, 4, 9, 11, 6, 10],[0, 5, 1, 3, 9, 6, 12, 4, 2, 10, 13, 11, 8, 7]⟩)]
def path7_795 : List (Audit64.Path (Codec64.parse key7_795).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_795 : Quick64.row (Codec64.parse key7_795).rows (cert7_795.map Prod.fst) path7_795 = true := by decide
theorem pass7_795 : test key7_795 keys8 cert7_795 = true := by decide +kernel
theorem row7_795 : ready key7_795 keys8 := bundle _ _ cert7_795 path7_795 audit7_795 pass7_795
def key7_538 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 5, 0, 0, 6, 7, 8, 1, 0, 9, 11, 1, 4, 12, 132, 133, 0, 9, 0, 4, 9, 14, 1, 14, 131, 132, 133]
def cert7_538 : List (Raw64.Move × Ticket) := [
  (⟨9,4096,0,0,0⟩,⟨414,[0, 4, 10, 8, 2, 3, 5, 6, 9, 12, 11, 7, 1],[0, 12, 4, 5, 1, 6, 7, 11, 3, 8, 2, 10, 9]⟩),
  (⟨9,128,0,0,0⟩,⟨1373,[12, 10, 6, 1, 5, 0, 11, 7, 2, 3, 8, 9, 4],[5, 3, 8, 9, 12, 4, 2, 7, 10, 11, 1, 6, 0]⟩),
  (⟨9,0,0,0,1⟩,⟨1268,[7, 5, 13, 4, 12, 9, 0, 6, 8, 1, 2, 3, 11, 10],[6, 9, 10, 11, 3, 1, 7, 0, 8, 5, 13, 12, 4, 2]⟩)]
def path7_538 : List (Audit64.Path (Codec64.parse key7_538).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_538 : Quick64.row (Codec64.parse key7_538).rows (cert7_538.map Prod.fst) path7_538 = true := by decide
theorem pass7_538 : test key7_538 keys8 cert7_538 = true := by decide +kernel
theorem row7_538 : ready key7_538 keys8 := bundle _ _ cert7_538 path7_538 audit7_538 pass7_538
def key7_221 : Key := [0, 0, 1, 5, 0, 4, 0, 7, 1, 7, 0, 4, 0, 5, 6, 0, 4, 5, 10, 1, 8, 132, 135, 1, 8, 132, 135, 139, 1, 10, 11]
def cert7_221 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨200,[7, 0, 3, 8, 5, 12, 9, 10, 6, 2, 11, 1, 4],[1, 11, 9, 2, 12, 4, 8, 0, 3, 6, 7, 10, 5]⟩)]
def path7_221 : List (Audit64.Path (Codec64.parse key7_221).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_221 : Quick64.row (Codec64.parse key7_221).rows (cert7_221.map Prod.fst) path7_221 = true := by decide
theorem pass7_221 : test key7_221 keys8 cert7_221 = true := by decide +kernel
theorem row7_221 : ready key7_221 keys8 := bundle _ _ cert7_221 path7_221 audit7_221 pass7_221
def key7_650 : Key := [1, 0, 0, 5, 0, 1, 7, 1, 0, 4, 9, 1, 5, 130, 134, 0, 6, 7, 10, 1, 6, 130, 134, 137, 1, 130, 134, 137, 139, 0, 4, 5, 0, 7, 14, 15]
def cert7_650 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,0⟩,⟨721,[0, 9, 3, 11, 4, 5, 1, 10, 8, 2, 6, 7, 12],[0, 6, 9, 2, 4, 5, 10, 11, 8, 1, 7, 3, 12]⟩),
  (⟨0,32,0,0,0⟩,⟨1835,[4, 7, 9, 10, 0, 6, 8, 11, 1, 2, 3, 12, 5],[4, 8, 9, 10, 0, 12, 5, 1, 6, 2, 3, 7, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨1461,[5, 13, 8, 11, 1, 2, 3, 12, 0, 6, 4, 7, 9, 10],[8, 4, 5, 6, 10, 0, 9, 11, 2, 12, 13, 3, 7, 1]⟩)]
def path7_650 : List (Audit64.Path (Codec64.parse key7_650).rows) := []
theorem audit7_650 : Quick64.row (Codec64.parse key7_650).rows (cert7_650.map Prod.fst) path7_650 = true := by decide
theorem pass7_650 : test key7_650 keys8 cert7_650 = true := by decide +kernel
theorem row7_650 : ready key7_650 keys8 := bundle _ _ cert7_650 path7_650 audit7_650 pass7_650
def key7_220 : Key := [0, 0, 1, 5, 0, 4, 0, 6, 1, 7, 132, 1, 7, 132, 135, 0, 4, 8, 1, 5, 132, 135, 136, 0, 8, 12, 1, 5, 0, 4, 11, 1, 13, 132, 135, 136, 138, 1, 15, 132, 135, 136, 138, 142]
def cert7_220 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,0⟩,⟨392,[9, 3, 5, 6, 2, 8, 13, 4, 12, 11, 10, 7, 1, 0],[13, 12, 4, 1, 7, 2, 3, 11, 5, 0, 10, 9, 8, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨740,[0, 12, 4, 2, 10, 14, 7, 5, 6, 1, 8, 13, 3, 9, 11],[0, 9, 3, 12, 2, 7, 8, 6, 10, 13, 4, 14, 1, 11, 5]⟩)]
def path7_220 : List (Audit64.Path (Codec64.parse key7_220).rows) := []
theorem audit7_220 : Quick64.row (Codec64.parse key7_220).rows (cert7_220.map Prod.fst) path7_220 = true := by decide
theorem pass7_220 : test key7_220 keys8 cert7_220 = true := by decide +kernel
theorem row7_220 : ready key7_220 keys8 := bundle _ _ cert7_220 path7_220 audit7_220 pass7_220
def key7_675 : Key := [1, 0, 0, 5, 0, 5, 0, 5, 7, 0, 6, 1, 130, 0, 8, 10, 0, 4, 9, 11, 1, 6, 136, 1, 7, 9, 130, 136]
def cert7_675 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨481,[8, 7, 1, 11, 9, 2, 4, 10, 0, 6, 3, 5],[8, 2, 5, 10, 6, 11, 9, 1, 0, 4, 7, 3]⟩)]
def path7_675 : List (Audit64.Path (Codec64.parse key7_675).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_675 : Quick64.row (Codec64.parse key7_675).rows (cert7_675.map Prod.fst) path7_675 = true := by decide
theorem pass7_675 : test key7_675 keys8 cert7_675 = true := by decide +kernel
theorem row7_675 : ready key7_675 keys8 := bundle _ _ cert7_675 path7_675 audit7_675 pass7_675
def key7_117 : Key := [0, 0, 1, 0, 4, 0, 4, 6, 7, 1, 5, 132, 0, 5, 6, 1, 132, 1, 132, 137, 0, 4, 5, 10, 0, 7, 11, 12]
def cert7_117 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨214,[10, 2, 6, 9, 0, 4, 3, 1, 7, 8, 11, 5],[4, 7, 1, 6, 5, 11, 2, 8, 9, 3, 0, 10]⟩)]
def path7_117 : List (Audit64.Path (Codec64.parse key7_117).rows) := []
theorem audit7_117 : Quick64.row (Codec64.parse key7_117).rows (cert7_117.map Prod.fst) path7_117 = true := by decide
theorem pass7_117 : test key7_117 keys8 cert7_117 = true := by decide +kernel
theorem row7_117 : ready key7_117 keys8 := bundle _ _ cert7_117 path7_117 audit7_117 pass7_117
end Joined64
