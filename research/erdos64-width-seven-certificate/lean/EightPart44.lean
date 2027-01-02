import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_322 : Key := [0, 0, 4, 0, 5, 1, 5, 1, 4, 1, 134, 0, 4, 1, 134, 135, 0, 11, 1, 6, 1, 10, 134, 137, 0, 6, 12, 0, 9, 10, 12, 1, 15, 134, 137]
def cert7_322 : List (Raw64.Move × Ticket) := [
  (⟨3,160,0,0,0⟩,⟨1555,[10, 5, 12, 9, 13, 3, 7, 4, 1, 6, 11, 2, 8, 0],[13, 8, 11, 5, 7, 1, 9, 6, 12, 3, 0, 10, 2, 4]⟩),
  (⟨5,512,24,0,1⟩,⟨832,[6, 14, 5, 4, 1, 0, 9, 12, 3, 11, 13, 10, 2, 8, 7],[5, 4, 12, 8, 3, 2, 0, 14, 13, 6, 11, 9, 7, 10, 1]⟩),
  (⟨3,32,0,0,1⟩,⟨1724,[5, 7, 12, 10, 0, 2, 1, 3, 4, 6, 9, 11, 13, 14, 8],[4, 6, 5, 7, 8, 0, 9, 1, 14, 10, 3, 11, 2, 12, 13]⟩),
  (⟨3,128,0,0,1⟩,⟨1299,[13, 1, 9, 14, 2, 8, 5, 3, 12, 0, 4, 7, 11, 6, 10],[9, 1, 4, 7, 10, 6, 13, 11, 5, 2, 14, 12, 8, 0, 3]⟩),
  (⟨14,8832,9912,1,0⟩,⟨1847,[3, 5, 7, 9, 14, 13, 4, 10, 0, 6, 2, 8, 1, 12, 11],[8, 12, 10, 0, 6, 1, 9, 2, 11, 3, 7, 14, 13, 5, 4]⟩),
  (⟨14,8352,9912,1,0⟩,⟨1861,[9, 10, 5, 13, 14, 7, 3, 4, 0, 1, 11, 12, 2, 6, 8],[8, 9, 12, 6, 7, 2, 13, 5, 14, 0, 1, 10, 11, 3, 4]⟩),
  (⟨14,1184,9912,1,0⟩,⟨1847,[4, 13, 7, 10, 14, 5, 3, 9, 1, 2, 6, 8, 0, 11, 12],[12, 8, 9, 6, 0, 5, 10, 2, 11, 7, 3, 13, 14, 1, 4]⟩),
  (⟨14,1072,9912,1,0⟩,⟨1842,[3, 7, 4, 5, 14, 10, 9, 13, 2, 11, 0, 12, 1, 8, 6],[10, 12, 8, 0, 2, 3, 14, 1, 13, 6, 5, 9, 11, 7, 4]⟩),
  (⟨14,8712,9912,1,0⟩,⟨1853,[4, 7, 3, 13, 14, 9, 5, 10, 6, 12, 1, 11, 0, 8, 2],[12, 10, 14, 2, 0, 6, 8, 1, 13, 5, 7, 11, 9, 3, 4]⟩),
  (⟨14,1048,9912,1,0⟩,⟨1846,[5, 9, 3, 10, 14, 4, 7, 13, 8, 11, 1, 6, 2, 12, 0],[14, 10, 12, 2, 5, 0, 11, 6, 8, 1, 3, 9, 13, 7, 4]⟩),
  (⟨14,536,9912,1,0⟩,⟨1855,[10, 13, 4, 9, 14, 3, 5, 7, 8, 12, 0, 2, 6, 11, 1],[10, 14, 11, 5, 2, 6, 12, 7, 8, 3, 0, 13, 9, 1, 4]⟩),
  (⟨10,8192,696,0,1⟩,⟨1205,[7, 1, 2, 12, 0, 13, 11, 3, 4, 9, 8, 5, 10, 6, 14],[4, 1, 2, 7, 8, 11, 13, 0, 10, 9, 12, 6, 3, 5, 14]⟩),
  (⟨9,1024,184,0,1⟩,⟨1319,[3, 9, 14, 12, 13, 5, 4, 0, 2, 7, 8, 10, 11, 6, 1],[7, 14, 8, 0, 6, 5, 13, 9, 10, 1, 11, 12, 3, 4, 2]⟩)]
def path7_322 : List (Audit64.Path (Codec64.parse key7_322).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_322 : Quick64.row (Codec64.parse key7_322).rows (cert7_322.map Prod.fst) path7_322 = true := by decide
theorem pass7_322 : test key7_322 keys8 cert7_322 = true := by decide +kernel
theorem row7_322 : ready key7_322 keys8 := bundle _ _ cert7_322 path7_322 audit7_322 pass7_322
def key7_60 : Key := [0, 0, 0, 4, 5, 0, 5, 0, 5, 7, 1, 0, 4, 9, 1, 135, 1, 135, 137, 0, 10, 11, 12, 1, 6, 1, 4, 1, 8, 135, 137, 138, 1, 7, 135, 137, 138, 142]
def cert7_60 : List (Raw64.Move × Ticket) := [
  (⟨7,3072,32,0,0⟩,⟨1109,[5, 7, 3, 4, 9, 11, 1, 6, 2, 0, 10, 8, 12, 13],[9, 6, 8, 2, 3, 0, 7, 1, 11, 4, 10, 5, 12, 13]⟩),
  (⟨11,12288,1440,0,0⟩,⟨963,[2, 12, 13, 11, 0, 9, 7, 8, 3, 4, 5, 10, 1, 6],[4, 12, 0, 8, 9, 10, 13, 6, 7, 5, 11, 3, 1, 2]⟩),
  (⟨10,12288,416,0,0⟩,⟨1718,[12, 13, 1, 7, 8, 2, 9, 3, 4, 0, 5, 10, 6, 11],[9, 2, 5, 7, 8, 10, 12, 3, 4, 6, 11, 13, 0, 1]⟩),
  (⟨8,3072,160,0,0⟩,⟨1201,[5, 9, 6, 12, 13, 10, 3, 4, 11, 2, 1, 7, 0, 8],[12, 10, 9, 6, 7, 0, 2, 11, 13, 1, 5, 8, 3, 4]⟩),
  (⟨7,1024,32,0,1⟩,⟨1637,[12, 13, 7, 2, 0, 5, 9, 1, 6, 3, 4, 11, 8, 10, 14],[4, 7, 3, 9, 10, 5, 8, 2, 12, 6, 13, 11, 0, 1, 14]⟩),
  (⟨7,2048,32,0,1⟩,⟨376,[1, 7, 11, 2, 10, 0, 12, 13, 9, 14, 3, 4, 6, 8, 5],[5, 0, 3, 10, 11, 14, 12, 1, 13, 8, 4, 2, 6, 7, 9]⟩),
  (⟨5,1024,0,0,1⟩,⟨1685,[7, 8, 3, 4, 12, 13, 5, 9, 1, 6, 10, 14, 0, 11, 2],[12, 8, 14, 2, 3, 6, 9, 0, 1, 7, 10, 13, 4, 5, 11]⟩),
  (⟨14,13312,15776,1,0⟩,⟨1766,[10, 12, 13, 9, 14, 0, 11, 3, 4, 5, 2, 1, 7, 8, 6],[5, 11, 10, 7, 8, 9, 14, 12, 13, 3, 0, 6, 1, 2, 4]⟩),
  (⟨14,12544,15776,1,0⟩,⟨1627,[5, 10, 0, 9, 6, 14, 11, 7, 3, 4, 1, 12, 13, 8, 2],[2, 10, 14, 8, 9, 0, 4, 7, 13, 3, 1, 6, 11, 12, 5]⟩),
  (⟨14,9472,15776,1,0⟩,⟨1345,[11, 2, 8, 7, 1, 14, 0, 5, 4, 6, 12, 3, 13, 10, 9],[6, 4, 1, 11, 8, 7, 9, 3, 2, 14, 13, 0, 10, 12, 5]⟩),
  (⟨14,5376,15776,1,0⟩,⟨1345,[11, 2, 8, 7, 1, 14, 0, 5, 3, 6, 13, 4, 12, 10, 9],[6, 4, 1, 8, 11, 7, 9, 3, 2, 14, 13, 0, 12, 10, 5]⟩),
  (⟨14,3328,15776,1,0⟩,⟨1619,[12, 13, 9, 14, 2, 11, 0, 3, 4, 1, 6, 7, 8, 10, 5],[6, 9, 4, 7, 8, 14, 10, 11, 12, 2, 13, 5, 0, 1, 3]⟩),
  (⟨14,12416,15776,1,0⟩,⟨1627,[5, 10, 0, 9, 6, 14, 11, 8, 3, 4, 1, 12, 13, 7, 2],[2, 10, 14, 8, 9, 0, 4, 13, 7, 3, 1, 6, 11, 12, 5]⟩),
  (⟨14,9344,15776,1,0⟩,⟨1345,[11, 2, 7, 8, 1, 14, 0, 5, 4, 6, 12, 3, 13, 10, 9],[6, 4, 1, 11, 8, 7, 9, 2, 3, 14, 13, 0, 10, 12, 5]⟩),
  (⟨14,5248,15776,1,0⟩,⟨1345,[11, 2, 7, 8, 1, 14, 0, 5, 3, 6, 13, 4, 12, 10, 9],[6, 4, 1, 8, 11, 7, 9, 2, 3, 14, 13, 0, 12, 10, 5]⟩),
  (⟨14,3200,15776,1,0⟩,⟨1619,[12, 13, 9, 14, 2, 11, 0, 3, 4, 1, 6, 8, 7, 10, 5],[6, 9, 4, 7, 8, 14, 10, 12, 11, 2, 13, 5, 0, 1, 3]⟩),
  (⟨14,3104,15776,1,0⟩,⟨492,[9, 6, 1, 5, 11, 7, 8, 10, 0, 2, 3, 4, 14, 12, 13],[8, 2, 9, 10, 11, 3, 1, 5, 6, 0, 7, 4, 13, 14, 12]⟩),
  (⟨14,2336,15776,1,0⟩,⟨1084,[14, 11, 12, 13, 3, 4, 10, 8, 6, 2, 0, 7, 1, 9, 5],[10, 12, 9, 4, 5, 14, 8, 11, 7, 13, 6, 1, 2, 3, 0]⟩),
  (⟨14,1312,15776,1,0⟩,⟨1684,[11, 7, 3, 4, 12, 13, 6, 14, 9, 8, 10, 0, 5, 2, 1],[11, 14, 13, 2, 3, 12, 6, 1, 9, 8, 10, 0, 4, 5, 7]⟩),
  (⟨14,2208,15776,1,0⟩,⟨1084,[14, 11, 12, 13, 3, 4, 10, 7, 6, 2, 0, 8, 1, 9, 5],[10, 12, 9, 4, 5, 14, 8, 7, 11, 13, 6, 1, 2, 3, 0]⟩),
  (⟨14,1184,15776,1,0⟩,⟨1684,[11, 8, 3, 4, 12, 13, 6, 14, 9, 7, 10, 0, 5, 2, 1],[11, 14, 13, 2, 3, 12, 6, 9, 1, 8, 10, 0, 4, 5, 7]⟩),
  (⟨11,4096,1440,0,1⟩,⟨735,[6, 12, 1, 2, 3, 13, 5, 9, 4, 10, 11, 14, 0, 7, 8],[12, 2, 3, 4, 8, 6, 0, 13, 14, 7, 9, 10, 1, 5, 11]⟩),
  (⟨11,8192,1440,0,1⟩,⟨735,[6, 13, 1, 2, 4, 12, 5, 9, 3, 10, 11, 14, 0, 7, 8],[12, 2, 3, 8, 4, 6, 0, 13, 14, 7, 9, 10, 5, 1, 11]⟩),
  (⟨10,4096,416,0,1⟩,⟨496,[6, 0, 10, 14, 12, 5, 2, 1, 7, 8, 11, 9, 4, 13, 3],[1, 7, 6, 14, 12, 5, 0, 8, 9, 11, 2, 10, 4, 13, 3]⟩),
  (⟨10,8192,416,0,1⟩,⟨496,[6, 0, 10, 14, 13, 5, 2, 1, 7, 8, 11, 9, 3, 12, 4],[1, 7, 6, 12, 14, 5, 0, 8, 9, 11, 2, 10, 13, 4, 3]⟩),
  (⟨8,1024,160,0,1⟩,⟨646,[6, 0, 12, 13, 9, 7, 3, 4, 5, 14, 11, 8, 2, 1, 10],[1, 13, 12, 6, 7, 8, 0, 5, 11, 4, 14, 10, 2, 3, 9]⟩),
  (⟨8,2048,160,0,1⟩,⟨935,[9, 12, 13, 2, 11, 1, 5, 3, 4, 0, 14, 10, 6, 7, 8],[9, 5, 3, 7, 8, 6, 12, 13, 14, 0, 11, 4, 1, 2, 10]⟩)]
def path7_60 : List (Audit64.Path (Codec64.parse key7_60).rows) := [⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_60 : Quick64.row (Codec64.parse key7_60).rows (cert7_60.map Prod.fst) path7_60 = true := by decide
theorem pass7_60 : test key7_60 keys8 cert7_60 = true := by decide +kernel
theorem row7_60 : ready key7_60 keys8 := bundle _ _ cert7_60 path7_60 audit7_60 pass7_60
def key7_345 : Key := [0, 0, 4, 1, 1, 1, 0, 8, 1, 5, 134, 1, 4, 134, 136, 0, 6, 0, 7, 12, 0, 4, 9, 12, 0, 5, 9, 13]
def cert7_345 : List (Raw64.Move × Ticket) := [
  (⟨3,128,4,0,1⟩,⟨1093,[2, 0, 5, 9, 12, 1, 3, 6, 11, 7, 4, 10, 8],[1, 5, 0, 6, 10, 2, 7, 9, 12, 3, 11, 8, 4]⟩),
  (⟨2,64,0,0,1⟩,⟨1027,[2, 6, 10, 0, 9, 3, 1, 12, 8, 7, 4, 11, 5],[3, 6, 0, 5, 10, 12, 1, 9, 8, 4, 2, 11, 7]⟩),
  (⟨7,0,220,0,2⟩,⟨1576,[2, 12, 13, 7, 0, 10, 1, 3, 6, 11, 5, 9, 8, 4],[4, 6, 0, 7, 13, 10, 8, 3, 12, 11, 5, 9, 1, 2]⟩),
  (⟨6,0,220,0,2⟩,⟨1576,[3, 12, 13, 6, 1, 11, 0, 2, 7, 10, 5, 8, 9, 4],[6, 4, 7, 0, 13, 10, 3, 8, 11, 12, 9, 5, 1, 2]⟩),
  (⟨4,0,220,0,2⟩,⟨1820,[2, 3, 6, 7, 10, 11, 12, 13, 5, 0, 1, 8, 9, 4],[9, 10, 0, 1, 13, 8, 2, 3, 11, 12, 4, 5, 6, 7]⟩),
  (⟨3,0,220,0,2⟩,⟨1576,[6, 12, 13, 3, 9, 11, 8, 7, 2, 10, 5, 0, 1, 4],[11, 12, 8, 3, 13, 10, 0, 7, 6, 4, 9, 5, 1, 2]⟩),
  (⟨2,0,220,0,2⟩,⟨1576,[7, 12, 13, 2, 8, 10, 9, 6, 3, 11, 5, 1, 0, 4],[12, 11, 3, 8, 13, 10, 7, 0, 4, 6, 5, 9, 1, 2]⟩),
  (⟨12,144,220,1,1⟩,⟨1777,[2, 7, 6, 9, 13, 5, 11, 10, 4, 8, 3, 1, 0, 12],[12, 11, 0, 10, 8, 5, 2, 1, 9, 3, 7, 6, 13, 4]⟩),
  (⟨12,80,220,1,1⟩,⟨1777,[3, 6, 7, 8, 13, 5, 10, 11, 4, 9, 2, 0, 1, 12],[11, 12, 10, 0, 8, 5, 1, 2, 3, 9, 6, 7, 13, 4]⟩),
  (⟨12,24,220,1,1⟩,⟨1777,[6, 3, 2, 0, 13, 5, 10, 11, 4, 1, 7, 8, 9, 12],[3, 9, 2, 1, 8, 5, 0, 10, 11, 12, 6, 7, 13, 4]⟩),
  (⟨12,20,220,1,1⟩,⟨1777,[7, 2, 3, 1, 13, 5, 11, 10, 4, 0, 6, 9, 8, 12],[9, 3, 1, 2, 8, 5, 10, 0, 12, 11, 7, 6, 13, 4]⟩),
  (⟨12,128,220,1,2⟩,⟨1767,[3, 2, 4, 10, 5, 12, 7, 11, 8, 1, 6, 13, 14, 0, 9],[13, 9, 1, 0, 2, 4, 10, 6, 8, 14, 3, 7, 5, 11, 12]⟩),
  (⟨12,64,220,1,2⟩,⟨1767,[2, 3, 4, 11, 5, 12, 6, 10, 9, 0, 7, 13, 14, 1, 8],[9, 13, 0, 1, 2, 4, 6, 10, 14, 8, 7, 3, 5, 11, 12]⟩),
  (⟨12,16,220,1,2⟩,⟨1399,[4, 12, 5, 0, 1, 8, 9, 13, 14, 2, 3, 6, 7, 10, 11],[3, 4, 9, 10, 0, 2, 11, 12, 5, 6, 13, 14, 1, 7, 8]⟩),
  (⟨12,8,220,1,2⟩,⟨1767,[7, 6, 4, 11, 5, 12, 3, 10, 1, 8, 2, 13, 14, 9, 0],[14, 8, 10, 6, 2, 4, 1, 0, 9, 13, 7, 3, 5, 11, 12]⟩),
  (⟨12,4,220,1,2⟩,⟨1767,[6, 7, 4, 10, 5, 12, 2, 11, 0, 9, 3, 13, 14, 8, 1],[8, 14, 6, 10, 2, 4, 0, 1, 13, 9, 3, 7, 5, 11, 12]⟩)]
def path7_345 : List (Audit64.Path (Codec64.parse key7_345).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_345 : Quick64.row (Codec64.parse key7_345).rows (cert7_345.map Prod.fst) path7_345 = true := by decide
theorem pass7_345 : test key7_345 keys8 cert7_345 = true := by decide +kernel
theorem row7_345 : ready key7_345 keys8 := bundle _ _ cert7_345 path7_345 audit7_345 pass7_345
def key7_392 : Key := [0, 0, 4, 1, 5, 1, 4, 0, 0, 1, 8, 9, 0, 0, 5, 8, 11, 0, 4, 9, 11, 1, 9, 1, 8, 1, 11]
def cert7_392 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨401,[0, 1, 7, 6, 8, 9, 4, 5, 13, 10, 11, 2, 3, 12],[0, 1, 11, 12, 6, 7, 3, 2, 4, 5, 9, 10, 13, 8]⟩)]
def path7_392 : List (Audit64.Path (Codec64.parse key7_392).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_392 : Quick64.row (Codec64.parse key7_392).rows (cert7_392.map Prod.fst) path7_392 = true := by decide
theorem pass7_392 : test key7_392 keys8 cert7_392 = true := by decide +kernel
theorem row7_392 : ready key7_392 keys8 := bundle _ _ cert7_392 path7_392 audit7_392 pass7_392
def key7_813 : Key := [1, 1, 0, 4, 1, 0, 6, 7, 0, 6, 0, 5, 9, 0, 1, 130, 1, 0, 9, 11, 12, 0, 10, 11, 13, 1, 8, 11]
def cert7_813 : List (Raw64.Move × Ticket) := [
  (⟨12,2,0,0,0⟩,⟨1535,[1, 0, 12, 6, 10, 9, 7, 11, 3, 8, 4, 5, 2],[1, 0, 12, 8, 10, 11, 3, 6, 9, 5, 4, 7, 2]⟩),
  (⟨12,0,0,0,1⟩,⟨1112,[1, 11, 4, 12, 0, 10, 2, 7, 6, 5, 9, 13, 8, 3],[4, 0, 6, 13, 2, 9, 8, 7, 12, 10, 5, 1, 3, 11]⟩)]
def path7_813 : List (Audit64.Path (Codec64.parse key7_813).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_813 : Quick64.row (Codec64.parse key7_813).rows (cert7_813.map Prod.fst) path7_813 = true := by decide
theorem pass7_813 : test key7_813 keys8 cert7_813 = true := by decide +kernel
theorem row7_813 : ready key7_813 keys8 := bundle _ _ cert7_813 path7_813 audit7_813 pass7_813
def key7_720 : Key := [1, 0, 1, 5, 1, 0, 4, 1, 133, 1, 133, 135, 0, 4, 5, 8, 0, 9, 0, 10, 12, 1, 8, 130, 133, 135, 136, 0, 12, 13, 0, 5, 7, 15]
def cert7_720 : List (Raw64.Move × Ticket) := [
  (⟨0,8,0,0,0⟩,⟨469,[4, 0, 8, 9, 5, 6, 10, 2, 11, 7, 1, 12, 3],[1, 10, 7, 12, 0, 4, 5, 9, 2, 3, 6, 8, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨1129,[2, 7, 11, 3, 13, 5, 6, 12, 4, 1, 8, 9, 0, 10],[12, 9, 0, 3, 8, 5, 6, 1, 10, 11, 13, 2, 7, 4]⟩)]
def path7_720 : List (Audit64.Path (Codec64.parse key7_720).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_720 : Quick64.row (Codec64.parse key7_720).rows (cert7_720.map Prod.fst) path7_720 = true := by decide
theorem pass7_720 : test key7_720 keys8 cert7_720 = true := by decide +kernel
theorem row7_720 : ready key7_720 keys8 := bundle _ _ cert7_720 path7_720 audit7_720 pass7_720
def key7_442 : Key := [0, 1, 0, 4, 0, 4, 0, 4, 7, 1, 1, 135, 1, 135, 136, 0, 6, 9, 0, 5, 8, 0, 10, 11, 12, 1, 7, 135, 136, 137, 1, 6, 13, 135, 141]
def cert7_442 : List (Raw64.Move × Ticket) := [
  (⟨12,2,0,0,0⟩,⟨1373,[11, 3, 10, 5, 4, 2, 0, 1, 6, 7, 9, 12, 8],[6, 7, 5, 1, 4, 3, 8, 9, 12, 10, 2, 0, 11]⟩),
  (⟨12,0,0,0,1⟩,⟨1268,[1, 4, 13, 8, 11, 12, 2, 10, 9, 5, 6, 7, 0, 3],[12, 0, 6, 13, 1, 9, 10, 11, 3, 8, 7, 4, 5, 2]⟩)]
def path7_442 : List (Audit64.Path (Codec64.parse key7_442).rows) := [⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_442 : Quick64.row (Codec64.parse key7_442).rows (cert7_442.map Prod.fst) path7_442 = true := by decide
theorem pass7_442 : test key7_442 keys8 cert7_442 = true := by decide +kernel
theorem row7_442 : ready key7_442 keys8 := bundle _ _ cert7_442 path7_442 audit7_442 pass7_442
def key7_148 : Key := [0, 0, 1, 1, 0, 4, 1, 5, 133, 0, 8, 0, 4, 6, 1, 8, 10, 133, 0, 5, 10, 11, 0, 4, 5, 7]
def cert7_148 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨968,[8, 3, 5, 2, 0, 9, 4, 6, 11, 1, 10, 7],[4, 9, 3, 1, 6, 2, 7, 11, 0, 5, 10, 8]⟩)]
def path7_148 : List (Audit64.Path (Codec64.parse key7_148).rows) := [⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_148 : Quick64.row (Codec64.parse key7_148).rows (cert7_148.map Prod.fst) path7_148 = true := by decide
theorem pass7_148 : test key7_148 keys8 cert7_148 = true := by decide +kernel
theorem row7_148 : ready key7_148 keys8 := bundle _ _ cert7_148 path7_148 audit7_148 pass7_148
def key7_612 : Key := [1, 0, 0, 0, 6, 0, 5, 0, 4, 8, 0, 6, 7, 8, 0, 4, 5, 1, 11, 1, 9, 130, 1, 6, 130, 139, 1, 7, 130, 139, 140, 1, 5]
def cert7_612 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨424,[4, 1, 0, 5, 7, 2, 3, 12, 10, 11, 8, 9, 6],[2, 1, 5, 6, 0, 3, 12, 4, 10, 11, 8, 9, 7]⟩),
  (⟨0,0,0,0,1⟩,⟨880,[4, 13, 9, 12, 10, 11, 5, 0, 2, 3, 6, 8, 7, 1],[7, 13, 8, 9, 0, 6, 10, 12, 11, 2, 4, 5, 3, 1]⟩)]
def path7_612 : List (Audit64.Path (Codec64.parse key7_612).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_612 : Quick64.row (Codec64.parse key7_612).rows (cert7_612.map Prod.fst) path7_612 = true := by decide
theorem pass7_612 : test key7_612 keys8 cert7_612 = true := by decide +kernel
theorem row7_612 : ready key7_612 keys8 := bundle _ _ cert7_612 path7_612 audit7_612 pass7_612
def key7_196 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 4, 5, 8, 1, 0, 5, 0, 5, 11, 1, 4, 132, 133, 134, 0, 10, 1, 11, 14, 132, 133, 134, 139, 1, 12, 14, 132, 133, 134, 139, 141, 0, 4, 6, 7]
def cert7_196 : List (Raw64.Move × Ticket) := [
  (⟨11,64,0,0,0⟩,⟨941,[7, 2, 3, 5, 4, 11, 6, 1, 12, 0, 9, 13, 8, 10],[9, 7, 1, 2, 4, 3, 6, 0, 12, 10, 13, 5, 8, 11]⟩),
  (⟨11,0,0,0,1⟩,⟨1431,[6, 10, 4, 7, 11, 1, 9, 12, 14, 2, 3, 5, 8, 13, 0],[14, 5, 9, 10, 2, 11, 0, 3, 12, 6, 1, 4, 7, 13, 8]⟩)]
def path7_196 : List (Audit64.Path (Codec64.parse key7_196).rows) := []
theorem audit7_196 : Quick64.row (Codec64.parse key7_196).rows (cert7_196.map Prod.fst) path7_196 = true := by decide
theorem pass7_196 : test key7_196 keys8 cert7_196 = true := by decide +kernel
theorem row7_196 : ready key7_196 keys8 := bundle _ _ cert7_196 path7_196 audit7_196 pass7_196
def key7_661 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 5, 11, 0, 6, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 13, 14, 0, 12, 15, 16]
def cert7_661 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 7, 10, 6, 5, 3, 11, 4, 8, 13, 12, 1, 0, 2],[12, 11, 13, 5, 7, 4, 3, 1, 8, 0, 2, 6, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 10, 1, 11, 13, 7, 2, 9, 3, 14, 0, 12, 4, 6, 5],[10, 2, 6, 8, 12, 14, 13, 5, 0, 7, 1, 3, 11, 4, 9]⟩)]
def path7_661 : List (Audit64.Path (Codec64.parse key7_661).rows) := []
theorem audit7_661 : Quick64.row (Codec64.parse key7_661).rows (cert7_661.map Prod.fst) path7_661 = true := by decide
theorem pass7_661 : test key7_661 keys8 cert7_661 = true := by decide +kernel
theorem row7_661 : ready key7_661 keys8 := bundle _ _ cert7_661 path7_661 audit7_661 pass7_661
def key7_942 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 130, 131, 132, 0, 7, 1, 0, 8, 0, 4, 8, 9, 1, 7, 130, 131, 132, 134, 0, 5, 6, 0, 10, 11, 14, 1, 11, 130, 131, 132, 134, 139, 0, 7, 9, 16]
def cert7_942 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨55,[5, 10, 4, 7, 14, 11, 1, 2, 8, 3, 13, 6, 0, 12, 9],[12, 6, 7, 9, 2, 0, 11, 3, 8, 14, 1, 5, 13, 10, 4]⟩)]
def path7_942 : List (Audit64.Path (Codec64.parse key7_942).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_942 : Quick64.row (Codec64.parse key7_942).rows (cert7_942.map Prod.fst) path7_942 = true := by decide
theorem pass7_942 : test key7_942 keys8 cert7_942 = true := by decide +kernel
theorem row7_942 : ready key7_942 keys8 := bundle _ _ cert7_942 path7_942 audit7_942 pass7_942
end Joined64
