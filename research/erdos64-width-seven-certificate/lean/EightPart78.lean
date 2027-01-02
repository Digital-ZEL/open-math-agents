import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_534 : Key := [0, 1, 1, 131, 1, 4, 1, 131, 132, 0, 8, 0, 4, 1, 10, 0, 6, 1, 131, 132, 134, 137, 0, 5, 9, 12, 0, 10, 12, 13, 1, 0, 4, 9, 16]
def cert7_534 : List (Raw64.Move × Ticket) := [
  (⟨2,4104,2,0,0⟩,⟨1475,[12, 3, 6, 2, 11, 8, 13, 0, 10, 4, 1, 5, 7, 9],[7, 10, 3, 1, 9, 11, 2, 12, 5, 13, 8, 4, 0, 6]⟩),
  (⟨1,136,0,0,0⟩,⟨1289,[4, 10, 12, 7, 0, 6, 8, 13, 3, 9, 1, 2, 5, 11],[4, 10, 11, 8, 0, 12, 5, 3, 6, 9, 1, 13, 2, 7]⟩),
  (⟨4,128,14,0,1⟩,⟨370,[10, 13, 1, 2, 3, 11, 4, 12, 0, 8, 5, 14, 6, 7, 9],[8, 2, 3, 4, 6, 10, 12, 13, 9, 14, 0, 5, 7, 1, 11]⟩),
  (⟨2,4096,2,0,1⟩,⟨907,[2, 1, 14, 0, 8, 10, 5, 9, 12, 3, 11, 4, 7, 6, 13],[3, 1, 0, 9, 11, 6, 13, 12, 4, 7, 5, 10, 8, 14, 2]⟩),
  (⟨2,8,2,0,1⟩,⟨1325,[9, 5, 4, 0, 10, 14, 2, 6, 13, 1, 8, 3, 11, 12, 7],[3, 9, 6, 11, 2, 1, 7, 14, 10, 0, 4, 12, 13, 8, 5]⟩),
  (⟨1,8,0,0,1⟩,⟨180,[11, 13, 5, 6, 8, 7, 4, 0, 2, 12, 10, 14, 1, 3, 9],[7, 12, 8, 13, 6, 2, 3, 5, 4, 14, 10, 0, 9, 1, 11]⟩),
  (⟨1,128,0,0,1⟩,⟨255,[5, 1, 12, 0, 6, 4, 2, 9, 14, 13, 3, 7, 11, 8, 10],[3, 1, 6, 10, 5, 0, 4, 11, 13, 7, 14, 12, 2, 9, 8]⟩),
  (⟨14,4232,4766,1,0⟩,⟨1856,[4, 9, 7, 12, 14, 3, 1, 2, 8, 10, 6, 13, 5, 11, 0],[14, 6, 7, 5, 0, 12, 10, 2, 8, 1, 9, 13, 3, 11, 4]⟩),
  (⟨14,648,4766,1,0⟩,⟨1856,[2, 12, 3, 9, 14, 7, 1, 4, 5, 10, 0, 11, 8, 13, 6],[10, 6, 0, 2, 7, 8, 14, 5, 12, 3, 9, 11, 1, 13, 4]⟩),
  (⟨14,4120,4766,1,0⟩,⟨1846,[1, 7, 3, 4, 14, 12, 2, 9, 8, 11, 0, 5, 6, 10, 13],[10, 0, 6, 2, 3, 11, 12, 1, 8, 7, 13, 9, 5, 14, 4]⟩),
  (⟨14,644,4766,1,0⟩,⟨1852,[1, 3, 2, 7, 14, 9, 4, 12, 5, 13, 6, 8, 0, 10, 11],[12, 0, 2, 1, 6, 8, 10, 3, 11, 5, 13, 14, 7, 9, 4]⟩),
  (⟨14,4114,4766,1,0⟩,⟨1845,[2, 3, 1, 12, 14, 4, 7, 9, 6, 11, 10, 13, 0, 8, 5],[12, 2, 0, 1, 5, 14, 8, 6, 13, 7, 10, 9, 3, 11, 4]⟩),
  (⟨14,518,4766,1,0⟩,⟨1843,[4, 7, 1, 9, 14, 2, 3, 12, 0, 13, 10, 11, 5, 6, 8],[8, 2, 5, 6, 0, 12, 13, 1, 14, 3, 10, 11, 7, 9, 4]⟩),
  (⟨14,22,4766,1,0⟩,⟨1850,[9, 12, 2, 4, 14, 1, 3, 7, 0, 6, 5, 8, 11, 13, 10],[8, 5, 2, 6, 3, 10, 9, 7, 11, 0, 14, 12, 1, 13, 4]⟩),
  (⟨9,4096,158,0,1⟩,⟨1205,[3, 10, 5, 6, 8, 12, 13, 1, 2, 4, 0, 7, 9, 11, 14],[10, 7, 8, 0, 9, 2, 3, 11, 4, 12, 1, 13, 5, 6, 14]⟩)]
def path7_534 : List (Audit64.Path (Codec64.parse key7_534).rows) := [⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_534 : Quick64.row (Codec64.parse key7_534).rows (cert7_534.map Prod.fst) path7_534 = true := by decide
theorem pass7_534 : test key7_534 keys8 cert7_534 = true := by decide +kernel
theorem row7_534 : ready key7_534 keys8 := bundle _ _ cert7_534 path7_534 audit7_534 pass7_534
def key7_825 : Key := [1, 1, 1, 1, 130, 0, 6, 0, 5, 0, 8, 9, 0, 1, 11, 130, 131, 133, 1, 11, 130, 131, 133, 138, 0, 4, 8, 0, 7, 11, 0, 9, 14, 15, 1, 10]
def cert7_825 : List (Raw64.Move × Ticket) := [
  (⟨3,8192,7,0,1⟩,⟨246,[11, 5, 13, 4, 7, 3, 2, 12, 8, 9, 0, 10, 1, 14, 6],[10, 12, 6, 5, 3, 1, 14, 4, 8, 9, 11, 0, 7, 2, 13]⟩),
  (⟨2,8,3,0,1⟩,⟨631,[7, 11, 14, 8, 9, 0, 13, 10, 6, 1, 2, 5, 12, 4, 3],[5, 9, 10, 14, 13, 11, 8, 0, 3, 4, 7, 1, 12, 6, 2]⟩),
  (⟨1,4,1,0,1⟩,⟨1482,[14, 3, 7, 11, 13, 2, 4, 5, 8, 9, 0, 12, 6, 10, 1],[10, 14, 5, 1, 6, 7, 12, 2, 8, 9, 13, 3, 11, 4, 0]⟩),
  (⟨0,8192,0,0,1⟩,⟨1270,[2, 7, 3, 5, 1, 14, 6, 10, 13, 11, 4, 8, 9, 0, 12],[13, 4, 0, 2, 10, 3, 6, 1, 11, 12, 7, 9, 14, 8, 5]⟩),
  (⟨0,2,0,0,1⟩,⟨1547,[14, 1, 5, 11, 4, 12, 10, 8, 9, 2, 7, 13, 0, 3, 6],[12, 1, 9, 13, 4, 2, 14, 10, 7, 8, 6, 3, 5, 11, 0]⟩),
  (⟨14,522,8975,1,0⟩,⟨174,[14, 11, 12, 4, 1, 6, 5, 0, 2, 7, 8, 9, 10, 13, 3],[7, 4, 8, 14, 3, 6, 5, 9, 10, 11, 12, 1, 2, 13, 0]⟩),
  (⟨14,266,8975,1,0⟩,⟨174,[14, 11, 12, 4, 1, 6, 5, 0, 2, 7, 9, 8, 10, 13, 3],[7, 4, 8, 14, 3, 6, 5, 9, 11, 10, 12, 1, 2, 13, 0]⟩),
  (⟨14,521,8975,1,0⟩,⟨174,[14, 11, 12, 6, 0, 4, 10, 1, 13, 7, 8, 9, 5, 2, 3],[4, 7, 13, 14, 5, 12, 3, 9, 10, 11, 6, 1, 2, 8, 0]⟩),
  (⟨14,265,8975,1,0⟩,⟨174,[14, 11, 12, 6, 0, 4, 10, 1, 13, 7, 9, 8, 5, 2, 3],[4, 7, 13, 14, 5, 12, 3, 9, 11, 10, 6, 1, 2, 8, 0]⟩),
  (⟨14,515,8975,1,0⟩,⟨1189,[9, 12, 14, 2, 13, 8, 0, 1, 3, 7, 5, 10, 4, 6, 11],[6, 7, 3, 8, 12, 10, 13, 9, 5, 0, 11, 14, 1, 4, 2]⟩),
  (⟨14,259,8975,1,0⟩,⟨1189,[8, 12, 14, 2, 13, 9, 0, 1, 3, 7, 5, 10, 4, 6, 11],[6, 7, 3, 8, 12, 10, 13, 9, 0, 5, 11, 14, 1, 4, 2]⟩),
  (⟨14,11,8975,1,0⟩,⟨1407,[3, 11, 14, 0, 1, 12, 4, 6, 2, 13, 5, 10, 8, 9, 7],[3, 4, 8, 0, 6, 10, 7, 14, 12, 13, 11, 1, 5, 9, 2]⟩)]
def path7_825 : List (Audit64.Path (Codec64.parse key7_825).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_825 : Quick64.row (Codec64.parse key7_825).rows (cert7_825.map Prod.fst) path7_825 = true := by decide
theorem pass7_825 : test key7_825 keys8 cert7_825 = true := by decide +kernel
theorem row7_825 : ready key7_825 keys8 := bundle _ _ cert7_825 path7_825 audit7_825 pass7_825
def key7_622 : Key := [1, 0, 0, 1, 0, 6, 1, 0, 5, 7, 0, 4, 6, 8, 1, 130, 1, 5, 130, 138, 0, 8, 9, 10, 0, 5, 6, 12]
def cert7_622 : List (Raw64.Move × Ticket) := [
  (⟨5,256,9,0,1⟩,⟨1458,[12, 8, 2, 6, 7, 3, 10, 1, 9, 5, 0, 11, 4],[10, 7, 2, 5, 12, 9, 3, 4, 1, 8, 6, 11, 0]⟩),
  (⟨5,0,809,0,2⟩,⟨868,[7, 12, 13, 5, 10, 8, 11, 1, 3, 9, 0, 2, 6, 4],[10, 7, 11, 8, 13, 3, 12, 0, 5, 9, 4, 6, 1, 2]⟩),
  (⟨3,0,809,0,2⟩,⟨1338,[8, 1, 5, 10, 3, 2, 0, 12, 13, 7, 11, 4, 6, 9],[6, 1, 5, 4, 11, 2, 12, 9, 0, 13, 3, 10, 7, 8]⟩),
  (⟨0,0,809,0,2⟩,⟨1497,[12, 13, 1, 6, 0, 2, 4, 3, 9, 10, 11, 7, 5, 8],[4, 2, 5, 7, 6, 12, 3, 11, 13, 8, 9, 10, 0, 1]⟩),
  (⟨12,768,809,1,1⟩,⟨1332,[3, 1, 8, 2, 0, 12, 13, 10, 11, 4, 7, 9, 5, 6],[4, 1, 3, 0, 9, 12, 13, 10, 2, 11, 7, 8, 5, 6]⟩),
  (⟨12,520,809,1,1⟩,⟨665,[1, 6, 5, 8, 3, 9, 13, 0, 7, 10, 11, 2, 4, 12],[7, 0, 11, 4, 12, 2, 1, 8, 3, 5, 9, 10, 13, 6]⟩),
  (⟨12,40,809,1,1⟩,⟨1332,[9, 6, 5, 4, 0, 12, 13, 11, 10, 2, 7, 3, 8, 1],[4, 13, 9, 11, 3, 2, 1, 10, 12, 0, 8, 7, 5, 6]⟩),
  (⟨12,257,809,1,1⟩,⟨866,[2, 13, 8, 11, 0, 9, 5, 7, 12, 3, 6, 1, 10, 4],[4, 11, 0, 9, 13, 6, 10, 7, 2, 5, 12, 3, 8, 1]⟩),
  (⟨12,33,809,1,1⟩,⟨866,[4, 13, 5, 10, 0, 3, 8, 7, 12, 9, 1, 6, 11, 2],[4, 10, 13, 5, 0, 2, 11, 7, 6, 9, 3, 12, 8, 1]⟩),
  (⟨9,0,809,0,2⟩,⟨1338,[5, 6, 8, 11, 9, 4, 0, 12, 13, 7, 10, 2, 1, 3],[6, 12, 11, 13, 5, 0, 1, 9, 2, 4, 10, 3, 7, 8]⟩),
  (⟨8,0,809,0,2⟩,⟨868,[7, 12, 13, 8, 11, 5, 10, 6, 9, 3, 0, 4, 1, 2],[10, 12, 13, 9, 11, 5, 7, 0, 3, 8, 6, 4, 1, 2]⟩),
  (⟨12,512,809,1,2⟩,⟨811,[1, 3, 11, 5, 13, 14, 12, 10, 7, 9, 0, 4, 2, 8, 6],[10, 0, 12, 1, 11, 3, 14, 8, 13, 9, 7, 2, 6, 4, 5]⟩),
  (⟨12,256,809,1,2⟩,⟨1252,[9, 2, 11, 5, 10, 13, 14, 6, 3, 4, 0, 12, 1, 7, 8],[10, 12, 1, 8, 9, 3, 7, 13, 14, 0, 4, 2, 11, 5, 6]⟩),
  (⟨12,32,809,1,2⟩,⟨1252,[3, 4, 10, 8, 11, 13, 14, 1, 9, 2, 0, 12, 6, 7, 5],[10, 7, 9, 0, 1, 14, 12, 13, 3, 8, 2, 4, 11, 5, 6]⟩),
  (⟨12,8,809,1,2⟩,⟨811,[6, 9, 10, 8, 13, 14, 12, 11, 7, 3, 0, 2, 4, 5, 1],[10, 14, 11, 9, 12, 13, 0, 8, 3, 1, 2, 7, 6, 4, 5]⟩),
  (⟨12,1,809,1,2⟩,⟨38,[7, 12, 1, 6, 2, 4, 10, 11, 0, 13, 14, 3, 9, 5, 8],[8, 2, 4, 11, 5, 13, 3, 0, 14, 12, 6, 7, 1, 9, 10]⟩)]
def path7_622 : List (Audit64.Path (Codec64.parse key7_622).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_622 : Quick64.row (Codec64.parse key7_622).rows (cert7_622.map Prod.fst) path7_622 = true := by decide
theorem pass7_622 : test key7_622 keys8 cert7_622 = true := by decide +kernel
theorem row7_622 : ready key7_622 keys8 := bundle _ _ cert7_622 path7_622 audit7_622 pass7_622
def key7_242 : Key := [0, 0, 4, 0, 0, 4, 6, 0, 5, 6, 0, 4, 7, 0, 5, 8, 1, 10, 1, 9, 1, 6]
def cert7_242 : List (Raw64.Move × Ticket) := [
  (⟨7,0,896,0,2⟩,⟨289,[4, 0, 10, 11, 3, 5, 7, 6, 8, 9, 2, 1],[1, 11, 10, 4, 0, 5, 7, 6, 8, 9, 2, 3]⟩),
  (⟨9,0,896,0,2⟩,⟨626,[0, 1, 10, 11, 7, 8, 5, 6, 9, 2, 3, 4],[0, 1, 9, 10, 11, 6, 7, 4, 5, 8, 2, 3]⟩),
  (⟨8,0,896,0,2⟩,⟨289,[3, 1, 10, 11, 4, 6, 8, 5, 7, 9, 2, 0],[11, 1, 10, 0, 4, 7, 5, 8, 6, 9, 2, 3]⟩),
  (⟨10,512,896,1,2⟩,⟨388,[2, 10, 11, 12, 0, 1, 9, 5, 6, 7, 8, 3, 4],[4, 5, 0, 11, 12, 7, 8, 9, 10, 6, 1, 2, 3]⟩),
  (⟨10,256,896,1,2⟩,⟨1232,[9, 0, 1, 6, 7, 3, 10, 2, 11, 12, 4, 5, 8],[1, 2, 7, 5, 10, 11, 3, 4, 12, 0, 6, 8, 9]⟩),
  (⟨10,128,896,1,2⟩,⟨1232,[9, 1, 0, 5, 8, 4, 10, 2, 11, 12, 3, 6, 7],[2, 1, 7, 10, 5, 3, 11, 12, 4, 0, 6, 8, 9]⟩),
  (⟨10,0,896,1,3⟩,⟨1127,[9, 5, 6, 11, 12, 13, 0, 1, 2, 10, 3, 4, 7, 8],[6, 7, 8, 10, 11, 1, 2, 12, 13, 0, 9, 3, 4, 5]⟩)]
def path7_242 : List (Audit64.Path (Codec64.parse key7_242).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_242 : Quick64.row (Codec64.parse key7_242).rows (cert7_242.map Prod.fst) path7_242 = true := by decide
theorem pass7_242 : test key7_242 keys8 cert7_242 = true := by decide +kernel
theorem row7_242 : ready key7_242 keys8 := bundle _ _ cert7_242 path7_242 audit7_242 pass7_242
def key7_154 : Key := [0, 0, 1, 1, 1, 1, 133, 0, 4, 7, 0, 4, 8, 0, 5, 6, 8, 0, 4, 10, 0, 5, 9, 11, 1, 13, 1, 5, 133, 134, 135, 141]
def cert7_154 : List (Raw64.Move × Ticket) := [
  (⟨4,4,0,0,0⟩,⟨144,[0, 1, 9, 12, 5, 7, 8, 6, 11, 10, 4, 2, 3],[0, 1, 11, 12, 10, 4, 7, 5, 6, 2, 9, 8, 3]⟩),
  (⟨4,0,0,0,1⟩,⟨765,[9, 2, 1, 12, 0, 8, 13, 7, 10, 4, 5, 3, 6, 11],[4, 2, 1, 11, 9, 10, 12, 7, 5, 0, 8, 13, 3, 6]⟩)]
def path7_154 : List (Audit64.Path (Codec64.parse key7_154).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_154 : Quick64.row (Codec64.parse key7_154).rows (cert7_154.map Prod.fst) path7_154 = true := by decide
theorem pass7_154 : test key7_154 keys8 cert7_154 = true := by decide +kernel
theorem row7_154 : ready key7_154 keys8 := bundle _ _ cert7_154 path7_154 audit7_154 pass7_154
def key7_103 : Key := [0, 0, 0, 5, 1, 1, 1, 4, 0, 6, 0, 4, 6, 7, 1, 5, 133, 134, 1, 5, 133, 134, 138, 0, 4, 10, 0, 7, 8, 14, 1, 10]
def cert7_103 : List (Raw64.Move × Ticket) := [
  (⟨3,16,0,0,0⟩,⟨264,[11, 1, 5, 10, 8, 9, 12, 2, 6, 7, 3, 4, 0],[12, 1, 7, 10, 11, 2, 8, 9, 4, 5, 3, 0, 6]⟩),
  (⟨3,0,0,0,1⟩,⟨1220,[13, 2, 7, 1, 6, 12, 10, 11, 5, 8, 9, 4, 0, 3],[12, 3, 1, 13, 11, 8, 4, 2, 9, 10, 6, 7, 5, 0]⟩)]
def path7_103 : List (Audit64.Path (Codec64.parse key7_103).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_103 : Quick64.row (Codec64.parse key7_103).rows (cert7_103.map Prod.fst) path7_103 = true := by decide
theorem pass7_103 : test key7_103 keys8 cert7_103 = true := by decide +kernel
theorem row7_103 : ready key7_103 keys8 := bundle _ _ cert7_103 path7_103 audit7_103 pass7_103
def key7_626 : Key := [1, 0, 0, 1, 5, 0, 5, 0, 6, 0, 8, 9, 0, 4, 6, 8, 1, 9, 130, 0, 5, 6, 7, 1, 10, 138]
def cert7_626 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨137,[3, 2, 1, 11, 5, 4, 7, 10, 6, 9, 0, 8],[10, 2, 1, 0, 5, 4, 8, 6, 11, 9, 7, 3]⟩)]
def path7_626 : List (Audit64.Path (Codec64.parse key7_626).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_626 : Quick64.row (Codec64.parse key7_626).rows (cert7_626.map Prod.fst) path7_626 = true := by decide
theorem pass7_626 : test key7_626 keys8 cert7_626 = true := by decide +kernel
theorem row7_626 : ready key7_626 keys8 := bundle _ _ cert7_626 path7_626 audit7_626 pass7_626
def key7_378 : Key := [0, 0, 4, 1, 4, 0, 1, 1, 134, 0, 4, 0, 7, 1, 5, 1, 10, 134, 135, 0, 8, 9, 11, 1, 5, 7, 134, 135, 139, 0, 7, 10, 11]
def cert7_378 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨860,[3, 13, 2, 12, 4, 5, 0, 6, 11, 1, 7, 10, 8, 9],[6, 9, 2, 0, 4, 5, 7, 10, 12, 13, 11, 8, 3, 1]⟩)]
def path7_378 : List (Audit64.Path (Codec64.parse key7_378).rows) := [⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_378 : Quick64.row (Codec64.parse key7_378).rows (cert7_378.map Prod.fst) path7_378 = true := by decide
theorem pass7_378 : test key7_378 keys8 cert7_378 = true := by decide +kernel
theorem row7_378 : ready key7_378 keys8 := bundle _ _ cert7_378 path7_378 audit7_378 pass7_378
def key7_810 : Key := [1, 1, 0, 4, 0, 1, 7, 131, 0, 0, 5, 7, 1, 131, 134, 1, 131, 134, 137, 0, 6, 8, 9, 0, 9, 11, 12, 0, 6, 7, 10, 1, 9]
def cert7_810 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1222,[12, 9, 2, 4, 1, 0, 13, 3, 11, 10, 5, 6, 7, 8],[5, 4, 2, 7, 3, 10, 11, 12, 13, 1, 9, 8, 0, 6]⟩)]
def path7_810 : List (Audit64.Path (Codec64.parse key7_810).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_810 : Quick64.row (Codec64.parse key7_810).rows (cert7_810.map Prod.fst) path7_810 = true := by decide
theorem pass7_810 : test key7_810 keys8 cert7_810 = true := by decide +kernel
theorem row7_810 : ready key7_810 keys8 := bundle _ _ cert7_810 path7_810 audit7_810 pass7_810
def key7_489 : Key := [0, 1, 1, 0, 4, 1, 132, 0, 7, 0, 6, 7, 8, 0, 5, 8, 9, 1, 9, 132, 134, 0, 4, 0, 4, 13, 1, 13, 132, 134, 138, 1, 14, 132, 134, 138, 141]
def cert7_489 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨71,[5, 6, 0, 2, 8, 4, 7, 1, 11, 12, 9, 10, 3],[2, 7, 3, 12, 5, 0, 1, 6, 4, 10, 11, 8, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨1675,[11, 12, 4, 7, 3, 2, 8, 1, 13, 5, 6, 0, 9, 10],[11, 7, 5, 4, 2, 9, 10, 3, 6, 12, 13, 0, 1, 8]⟩)]
def path7_489 : List (Audit64.Path (Codec64.parse key7_489).rows) := []
theorem audit7_489 : Quick64.row (Codec64.parse key7_489).rows (cert7_489.map Prod.fst) path7_489 = true := by decide
theorem pass7_489 : test key7_489 keys8 cert7_489 = true := by decide +kernel
theorem row7_489 : ready key7_489 keys8 := bundle _ _ cert7_489 path7_489 audit7_489 pass7_489
def key7_865 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 7, 12, 0, 6, 13, 14, 0, 8, 13, 0, 5, 12, 16]
def cert7_865 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨328,[7, 8, 2, 4, 6, 5, 11, 12, 10, 13, 9, 14, 1, 3, 0],[14, 12, 2, 13, 3, 5, 4, 0, 1, 10, 8, 6, 7, 9, 11]⟩)]
def path7_865 : List (Audit64.Path (Codec64.parse key7_865).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_865 : Quick64.row (Codec64.parse key7_865).rows (cert7_865.map Prod.fst) path7_865 = true := by decide
theorem pass7_865 : test key7_865 keys8 cert7_865 = true := by decide +kernel
theorem row7_865 : ready key7_865 keys8 := bundle _ _ cert7_865 path7_865 audit7_865 pass7_865
end Joined64
