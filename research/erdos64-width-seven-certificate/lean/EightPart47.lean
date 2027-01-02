import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_845 : Key := [1, 1, 1, 131, 0, 0, 5, 7, 1, 131, 132, 0, 9, 0, 6, 10, 0, 11, 1, 7, 0, 4, 7, 10, 1, 12, 131, 132, 1, 131, 132, 141, 0, 8, 12, 16]
def cert7_845 : List (Raw64.Move × Ticket) := [
  (⟨0,6144,0,0,0⟩,⟨189,[6, 4, 13, 10, 12, 3, 2, 5, 1, 11, 9, 7, 0, 8],[12, 8, 6, 5, 1, 7, 0, 11, 13, 10, 3, 9, 4, 2]⟩),
  (⟨5,4096,7,0,1⟩,⟨1349,[11, 4, 12, 2, 0, 9, 10, 3, 1, 8, 13, 5, 7, 14, 6],[4, 8, 3, 7, 1, 11, 14, 12, 9, 5, 6, 0, 2, 10, 13]⟩),
  (⟨2,512,3,0,1⟩,⟨673,[6, 7, 5, 4, 3, 8, 0, 9, 1, 14, 12, 10, 2, 11, 13],[6, 8, 12, 4, 3, 2, 0, 1, 5, 7, 11, 13, 10, 14, 9]⟩),
  (⟨0,2048,0,0,1⟩,⟨1518,[5, 9, 7, 14, 11, 8, 4, 3, 0, 6, 13, 1, 12, 10, 2],[8, 11, 14, 7, 6, 0, 9, 2, 5, 1, 13, 4, 12, 10, 3]⟩),
  (⟨0,4096,0,0,1⟩,⟨1305,[1, 8, 14, 12, 3, 4, 9, 11, 2, 10, 6, 0, 13, 5, 7],[11, 0, 8, 4, 5, 13, 10, 14, 1, 6, 9, 7, 3, 12, 2]⟩),
  (⟨14,6148,6695,1,0⟩,⟨1854,[1, 5, 2, 12, 14, 11, 0, 9, 3, 10, 7, 13, 4, 6, 8],[6, 0, 2, 8, 12, 1, 13, 10, 14, 7, 9, 5, 3, 11, 4]⟩),
  (⟨14,2084,6695,1,0⟩,⟨1853,[0, 12, 5, 11, 14, 2, 1, 9, 3, 4, 6, 8, 10, 13, 7],[0, 6, 5, 8, 9, 2, 10, 14, 11, 7, 12, 3, 1, 13, 4]⟩),
  (⟨14,6146,6695,1,0⟩,⟨1858,[2, 9, 1, 11, 14, 12, 0, 5, 6, 10, 4, 8, 3, 7, 13],[6, 2, 0, 12, 10, 7, 8, 13, 11, 1, 9, 3, 5, 14, 4]⟩),
  (⟨14,4610,6695,1,0⟩,⟨1859,[0, 11, 9, 12, 14, 1, 2, 5, 6, 7, 3, 13, 8, 10, 4],[0, 5, 6, 10, 14, 7, 8, 9, 12, 2, 13, 1, 3, 11, 4]⟩),
  (⟨14,545,6695,1,0⟩,⟨1849,[1, 2, 5, 9, 14, 0, 11, 12, 8, 13, 3, 6, 4, 7, 10],[5, 0, 1, 10, 12, 2, 11, 13, 8, 3, 14, 6, 7, 9, 4]⟩),
  (⟨14,37,6695,1,0⟩,⟨1848,[9, 11, 0, 2, 14, 5, 1, 12, 4, 13, 7, 10, 3, 8, 6],[2, 6, 3, 12, 8, 5, 14, 10, 13, 0, 11, 1, 7, 9, 4]⟩),
  (⟨14,515,6695,1,0⟩,⟨1848,[5, 12, 0, 1, 14, 9, 2, 11, 7, 8, 4, 10, 6, 13, 3],[2, 3, 6, 14, 10, 0, 12, 8, 9, 5, 11, 7, 1, 13, 4]⟩),
  (⟨9,2048,39,0,1⟩,⟨1205,[12, 6, 7, 4, 10, 11, 8, 5, 0, 2, 13, 1, 9, 3, 14],[8, 11, 9, 13, 3, 7, 1, 2, 6, 12, 4, 5, 0, 10, 14]⟩)]
def path7_845 : List (Audit64.Path (Codec64.parse key7_845).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_845 : Quick64.row (Codec64.parse key7_845).rows (cert7_845.map Prod.fst) path7_845 = true := by decide
theorem pass7_845 : test key7_845 keys8 cert7_845 = true := by decide +kernel
theorem row7_845 : ready key7_845 keys8 := bundle _ _ cert7_845 path7_845 audit7_845 pass7_845
def key7_59 : Key := [0, 0, 0, 4, 5, 0, 5, 0, 5, 7, 1, 0, 4, 9, 1, 135, 1, 135, 137, 0, 10, 11, 12, 1, 6, 1, 4, 1, 7, 135, 137, 138, 1, 8, 135, 137, 138, 142]
def cert7_59 : List (Raw64.Move × Ticket) := [
  (⟨7,3072,32,0,0⟩,⟨1108,[5, 7, 3, 4, 9, 11, 1, 6, 2, 0, 10, 8, 12, 13],[9, 6, 8, 2, 3, 0, 7, 1, 11, 4, 10, 5, 12, 13]⟩),
  (⟨11,12288,1440,0,0⟩,⟨962,[2, 12, 13, 11, 0, 9, 7, 8, 3, 4, 5, 10, 1, 6],[4, 12, 0, 8, 9, 10, 13, 6, 7, 5, 11, 3, 1, 2]⟩),
  (⟨10,12288,416,0,0⟩,⟨1717,[12, 13, 1, 7, 8, 2, 9, 3, 4, 0, 5, 10, 6, 11],[9, 2, 5, 7, 8, 10, 12, 3, 4, 6, 11, 13, 0, 1]⟩),
  (⟨8,3072,160,0,0⟩,⟨1200,[5, 9, 6, 12, 13, 10, 3, 4, 11, 2, 1, 7, 0, 8],[12, 10, 9, 6, 7, 0, 2, 11, 13, 1, 5, 8, 3, 4]⟩),
  (⟨7,1024,32,0,1⟩,⟨1636,[12, 13, 7, 2, 0, 5, 9, 1, 6, 3, 4, 11, 8, 10, 14],[4, 7, 3, 9, 10, 5, 8, 2, 12, 6, 13, 11, 0, 1, 14]⟩),
  (⟨7,2048,32,0,1⟩,⟨375,[1, 7, 11, 2, 10, 0, 12, 13, 9, 14, 3, 4, 6, 8, 5],[5, 0, 3, 10, 11, 14, 12, 1, 13, 8, 4, 2, 6, 7, 9]⟩),
  (⟨5,1024,0,0,1⟩,⟨1683,[7, 8, 3, 4, 12, 13, 5, 9, 1, 6, 10, 14, 0, 11, 2],[12, 8, 14, 2, 3, 6, 9, 0, 1, 7, 10, 13, 4, 5, 11]⟩),
  (⟨14,13312,15776,1,0⟩,⟨1765,[10, 12, 13, 9, 14, 0, 11, 3, 4, 5, 2, 1, 7, 8, 6],[5, 11, 10, 7, 8, 9, 14, 12, 13, 3, 0, 6, 1, 2, 4]⟩),
  (⟨14,12544,15776,1,0⟩,⟨1626,[5, 10, 0, 9, 6, 14, 11, 7, 3, 4, 1, 12, 13, 8, 2],[2, 10, 14, 8, 9, 0, 4, 7, 13, 3, 1, 6, 11, 12, 5]⟩),
  (⟨14,9472,15776,1,0⟩,⟨1345,[11, 2, 8, 7, 1, 14, 0, 5, 3, 6, 12, 4, 13, 10, 9],[6, 4, 1, 8, 11, 7, 9, 3, 2, 14, 13, 0, 10, 12, 5]⟩),
  (⟨14,5376,15776,1,0⟩,⟨1345,[11, 2, 8, 7, 1, 14, 0, 5, 4, 6, 13, 3, 12, 10, 9],[6, 4, 1, 11, 8, 7, 9, 3, 2, 14, 13, 0, 12, 10, 5]⟩),
  (⟨14,3328,15776,1,0⟩,⟨1618,[12, 13, 9, 14, 2, 11, 0, 3, 4, 1, 6, 7, 8, 10, 5],[6, 9, 4, 7, 8, 14, 10, 11, 12, 2, 13, 5, 0, 1, 3]⟩),
  (⟨14,12416,15776,1,0⟩,⟨1626,[5, 10, 0, 9, 6, 14, 11, 8, 3, 4, 1, 12, 13, 7, 2],[2, 10, 14, 8, 9, 0, 4, 13, 7, 3, 1, 6, 11, 12, 5]⟩),
  (⟨14,9344,15776,1,0⟩,⟨1345,[11, 2, 7, 8, 1, 14, 0, 5, 3, 6, 12, 4, 13, 10, 9],[6, 4, 1, 8, 11, 7, 9, 2, 3, 14, 13, 0, 10, 12, 5]⟩),
  (⟨14,5248,15776,1,0⟩,⟨1345,[11, 2, 7, 8, 1, 14, 0, 5, 4, 6, 13, 3, 12, 10, 9],[6, 4, 1, 11, 8, 7, 9, 2, 3, 14, 13, 0, 12, 10, 5]⟩),
  (⟨14,3200,15776,1,0⟩,⟨1618,[12, 13, 9, 14, 2, 11, 0, 3, 4, 1, 6, 8, 7, 10, 5],[6, 9, 4, 7, 8, 14, 10, 12, 11, 2, 13, 5, 0, 1, 3]⟩),
  (⟨14,3104,15776,1,0⟩,⟨491,[9, 6, 1, 5, 11, 7, 8, 10, 0, 2, 3, 4, 14, 12, 13],[8, 2, 9, 10, 11, 3, 1, 5, 6, 0, 7, 4, 13, 14, 12]⟩),
  (⟨14,2336,15776,1,0⟩,⟨1083,[14, 11, 12, 13, 3, 4, 10, 8, 6, 2, 0, 7, 1, 9, 5],[10, 12, 9, 4, 5, 14, 8, 11, 7, 13, 6, 1, 2, 3, 0]⟩),
  (⟨14,1312,15776,1,0⟩,⟨1682,[11, 7, 3, 4, 12, 13, 6, 14, 9, 8, 10, 0, 5, 2, 1],[11, 14, 13, 2, 3, 12, 6, 1, 9, 8, 10, 0, 4, 5, 7]⟩),
  (⟨14,2208,15776,1,0⟩,⟨1083,[14, 11, 12, 13, 3, 4, 10, 7, 6, 2, 0, 8, 1, 9, 5],[10, 12, 9, 4, 5, 14, 8, 7, 11, 13, 6, 1, 2, 3, 0]⟩),
  (⟨14,1184,15776,1,0⟩,⟨1682,[11, 8, 3, 4, 12, 13, 6, 14, 9, 7, 10, 0, 5, 2, 1],[11, 14, 13, 2, 3, 12, 6, 9, 1, 8, 10, 0, 4, 5, 7]⟩),
  (⟨11,4096,1440,0,1⟩,⟨735,[6, 12, 1, 2, 4, 13, 5, 9, 3, 10, 11, 14, 0, 7, 8],[12, 2, 3, 8, 4, 6, 0, 13, 14, 7, 9, 10, 1, 5, 11]⟩),
  (⟨11,8192,1440,0,1⟩,⟨735,[6, 13, 1, 2, 3, 12, 5, 9, 4, 10, 11, 14, 0, 7, 8],[12, 2, 3, 4, 8, 6, 0, 13, 14, 7, 9, 10, 5, 1, 11]⟩),
  (⟨10,4096,416,0,1⟩,⟨496,[6, 0, 10, 14, 12, 5, 2, 1, 7, 8, 11, 9, 3, 13, 4],[1, 7, 6, 12, 14, 5, 0, 8, 9, 11, 2, 10, 4, 13, 3]⟩),
  (⟨10,8192,416,0,1⟩,⟨496,[6, 0, 10, 14, 13, 5, 2, 1, 7, 8, 11, 9, 4, 12, 3],[1, 7, 6, 14, 12, 5, 0, 8, 9, 11, 2, 10, 13, 4, 3]⟩),
  (⟨8,1024,160,0,1⟩,⟨645,[6, 0, 12, 13, 9, 7, 3, 4, 5, 14, 11, 8, 2, 1, 10],[1, 13, 12, 6, 7, 8, 0, 5, 11, 4, 14, 10, 2, 3, 9]⟩),
  (⟨8,2048,160,0,1⟩,⟨934,[9, 12, 13, 2, 11, 1, 5, 3, 4, 0, 14, 10, 6, 7, 8],[9, 5, 3, 7, 8, 6, 12, 13, 14, 0, 11, 4, 1, 2, 10]⟩)]
def path7_59 : List (Audit64.Path (Codec64.parse key7_59).rows) := [⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_59 : Quick64.row (Codec64.parse key7_59).rows (cert7_59.map Prod.fst) path7_59 = true := by decide
theorem pass7_59 : test key7_59 keys8 cert7_59 = true := by decide +kernel
theorem row7_59 : ready key7_59 keys8 := bundle _ _ cert7_59 path7_59 audit7_59 pass7_59
def key7_69 : Key := [0, 0, 0, 4, 5, 1, 5, 0, 1, 4, 133, 0, 6, 8, 0, 5, 8, 1, 10, 1, 1, 8, 0, 4, 11, 13]
def cert7_69 : List (Raw64.Move × Ticket) := [
  (⟨5,1024,8,0,1⟩,⟨1261,[12, 1, 8, 11, 4, 2, 10, 0, 7, 3, 5, 9, 6],[7, 1, 5, 9, 4, 10, 12, 8, 2, 11, 6, 3, 0]⟩),
  (⟨8,512,40,0,1⟩,⟨633,[6, 8, 10, 12, 1, 11, 5, 2, 3, 7, 0, 4, 9],[10, 4, 7, 8, 11, 6, 0, 9, 1, 12, 2, 5, 3]⟩),
  (⟨5,0,1832,0,2⟩,⟨1576,[8, 12, 13, 5, 0, 2, 11, 10, 9, 7, 1, 4, 6, 3],[4, 10, 5, 13, 11, 3, 12, 9, 0, 8, 7, 6, 1, 2]⟩),
  (⟨3,0,1832,0,2⟩,⟨1799,[5, 8, 9, 10, 2, 7, 12, 13, 1, 0, 4, 6, 11, 3],[9, 8, 4, 13, 10, 0, 11, 5, 1, 2, 3, 12, 6, 7]⟩),
  (⟨12,1032,1832,1,1⟩,⟨1777,[9, 10, 8, 0, 13, 1, 2, 7, 3, 11, 5, 6, 4, 12],[3, 5, 6, 8, 12, 10, 11, 7, 2, 0, 1, 9, 13, 4]⟩),
  (⟨12,520,1832,1,1⟩,⟨1777,[10, 9, 5, 6, 13, 1, 2, 7, 3, 4, 8, 0, 11, 12],[11, 5, 6, 8, 9, 2, 3, 7, 10, 1, 0, 12, 13, 4]⟩),
  (⟨12,264,1832,1,1⟩,⟨1777,[5, 8, 10, 11, 13, 1, 7, 2, 3, 0, 9, 4, 6, 12],[9, 5, 7, 8, 11, 0, 12, 6, 1, 10, 2, 3, 13, 4]⟩),
  (⟨12,40,1832,1,1⟩,⟨1777,[8, 5, 9, 4, 13, 1, 7, 2, 3, 6, 10, 11, 0, 12],[12, 5, 7, 8, 3, 1, 9, 6, 0, 2, 10, 11, 13, 4]⟩),
  (⟨10,0,1832,0,2⟩,⟨1576,[9, 12, 13, 10, 4, 7, 6, 5, 8, 2, 1, 0, 11, 3],[11, 10, 9, 13, 4, 7, 6, 5, 8, 0, 3, 12, 1, 2]⟩),
  (⟨9,0,1832,0,2⟩,⟨1576,[10, 12, 13, 9, 11, 7, 0, 8, 5, 2, 1, 6, 4, 3],[6, 10, 9, 13, 12, 8, 11, 5, 7, 3, 0, 4, 1, 2]⟩),
  (⟨8,0,1832,0,2⟩,⟨1576,[5, 12, 13, 8, 6, 2, 4, 9, 10, 7, 1, 11, 0, 3],[12, 10, 5, 13, 6, 0, 4, 9, 3, 7, 8, 11, 1, 2]⟩),
  (⟨12,1024,1832,1,2⟩,⟨1767,[5, 9, 3, 7, 1, 12, 10, 2, 11, 6, 8, 13, 14, 4, 0],[14, 4, 7, 2, 13, 0, 9, 3, 10, 1, 6, 8, 5, 11, 12]⟩),
  (⟨12,512,1832,1,2⟩,⟨1767,[8, 10, 3, 7, 1, 12, 9, 2, 4, 0, 5, 13, 14, 11, 6],[9, 4, 7, 2, 8, 10, 14, 3, 0, 6, 1, 13, 5, 11, 12]⟩),
  (⟨12,256,1832,1,2⟩,⟨1767,[9, 5, 3, 2, 1, 12, 8, 7, 0, 4, 10, 13, 14, 6, 11],[8, 4, 3, 2, 9, 1, 13, 7, 6, 0, 10, 14, 5, 11, 12]⟩),
  (⟨12,32,1832,1,2⟩,⟨1767,[10, 8, 3, 2, 1, 12, 5, 7, 6, 11, 9, 13, 14, 0, 4],[13, 4, 3, 2, 14, 6, 8, 7, 1, 10, 0, 9, 5, 11, 12]⟩),
  (⟨12,8,1832,1,2⟩,⟨1382,[3, 12, 1, 0, 4, 6, 11, 13, 14, 5, 8, 9, 10, 2, 7],[3, 2, 13, 0, 4, 9, 5, 14, 10, 11, 12, 6, 1, 7, 8]⟩)]
def path7_69 : List (Audit64.Path (Codec64.parse key7_69).rows) := [⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_69 : Quick64.row (Codec64.parse key7_69).rows (cert7_69.map Prod.fst) path7_69 = true := by decide
theorem pass7_69 : test key7_69 keys8 cert7_69 = true := by decide +kernel
theorem row7_69 : ready key7_69 keys8 := bundle _ _ cert7_69 path7_69 audit7_69 pass7_69
def key7_141 : Key := [0, 0, 1, 0, 6, 0, 5, 0, 4, 8, 0, 4, 5, 1, 9, 1, 8, 137, 1, 7, 1, 5, 137, 138, 1, 4, 137, 138, 140, 0, 7, 10, 13]
def cert7_141 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨562,[4, 5, 0, 1, 7, 8, 12, 6, 10, 11, 3, 9, 2, 13],[2, 3, 12, 10, 0, 1, 7, 4, 5, 11, 8, 9, 6, 13]⟩)]
def path7_141 : List (Audit64.Path (Codec64.parse key7_141).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_141 : Quick64.row (Codec64.parse key7_141).rows (cert7_141.map Prod.fst) path7_141 = true := by decide
theorem pass7_141 : test key7_141 keys8 cert7_141 = true := by decide +kernel
theorem row7_141 : ready key7_141 keys8 := bundle _ _ cert7_141 path7_141 audit7_141 pass7_141
def key7_707 : Key := [1, 0, 1, 0, 5, 1, 5, 130, 1, 5, 130, 134, 0, 6, 0, 10, 1, 11, 0, 4, 7, 0, 11, 12, 1, 14, 0, 7, 10, 13]
def cert7_707 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨829,[7, 0, 9, 3, 11, 13, 12, 8, 10, 1, 6, 2, 4, 5],[1, 9, 11, 3, 12, 13, 10, 0, 7, 2, 8, 4, 6, 5]⟩)]
def path7_707 : List (Audit64.Path (Codec64.parse key7_707).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_707 : Quick64.row (Codec64.parse key7_707).rows (cert7_707.map Prod.fst) path7_707 = true := by decide
theorem pass7_707 : test key7_707 keys8 cert7_707 = true := by decide +kernel
theorem row7_707 : ready key7_707 keys8 := bundle _ _ cert7_707 path7_707 audit7_707 pass7_707
def key7_541 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 7, 0, 5, 6, 0, 0, 10, 1, 4, 10, 1, 4, 11, 0, 8, 9, 0, 10, 11, 14]
def cert7_541 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨1309,[12, 4, 1, 2, 6, 0, 10, 3, 7, 11, 5, 9, 8],[5, 2, 3, 7, 1, 10, 4, 8, 12, 11, 6, 9, 0]⟩)]
def path7_541 : List (Audit64.Path (Codec64.parse key7_541).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_541 : Quick64.row (Codec64.parse key7_541).rows (cert7_541.map Prod.fst) path7_541 = true := by decide
theorem pass7_541 : test key7_541 keys8 cert7_541 = true := by decide +kernel
theorem row7_541 : ready key7_541 keys8 := bundle _ _ cert7_541 path7_541 audit7_541 pass7_541
def key7_253 : Key := [0, 0, 4, 0, 0, 6, 0, 1, 4, 5, 0, 5, 6, 8, 0, 4, 7, 8, 1, 7, 1, 6, 138, 1, 8, 138, 139]
def cert7_253 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨733,[5, 10, 2, 3, 4, 8, 9, 11, 0, 1, 6, 7],[8, 9, 2, 3, 4, 0, 10, 11, 5, 6, 1, 7]⟩)]
def path7_253 : List (Audit64.Path (Codec64.parse key7_253).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_253 : Quick64.row (Codec64.parse key7_253).rows (cert7_253.map Prod.fst) path7_253 = true := by decide
theorem pass7_253 : test key7_253 keys8 cert7_253 = true := by decide +kernel
theorem row7_253 : ready key7_253 keys8 := bundle _ _ cert7_253 path7_253 audit7_253 pass7_253
def key7_3 : Key := [0, 0, 0, 0, 6, 1, 6, 1, 7, 134, 1, 5, 134, 135, 0, 5, 10, 1, 4, 11, 134, 135, 0, 4, 5, 1, 4, 134, 135, 138, 0, 6, 7, 13]
def cert7_3 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,0,0,0⟩,⟨1009,[1, 8, 10, 4, 5, 9, 2, 3, 11, 6, 7, 0],[11, 0, 6, 7, 3, 4, 9, 10, 1, 5, 2, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨1203,[10, 6, 7, 9, 0, 8, 1, 12, 4, 5, 11, 2, 3],[4, 6, 11, 12, 8, 9, 1, 2, 5, 3, 0, 10, 7]⟩)]
def path7_3 : List (Audit64.Path (Codec64.parse key7_3).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_3 : Quick64.row (Codec64.parse key7_3).rows (cert7_3.map Prod.fst) path7_3 = true := by decide
theorem pass7_3 : test key7_3 keys8 cert7_3 = true := by decide +kernel
theorem row7_3 : ready key7_3 keys8 := bundle _ _ cert7_3 path7_3 audit7_3 pass7_3
def key7_415 : Key := [0, 1, 0, 0, 6, 1, 4, 131, 0, 4, 7, 0, 4, 6, 8, 1, 131, 134, 1, 131, 134, 137, 1, 6, 131, 1, 9, 0, 5, 7, 0, 11, 12, 15]
def cert7_415 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨923,[2, 7, 8, 0, 11, 10, 13, 12, 4, 5, 1, 6, 9, 3],[3, 10, 0, 13, 8, 9, 11, 1, 2, 12, 5, 4, 7, 6]⟩)]
def path7_415 : List (Audit64.Path (Codec64.parse key7_415).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_415 : Quick64.row (Codec64.parse key7_415).rows (cert7_415.map Prod.fst) path7_415 = true := by decide
theorem pass7_415 : test key7_415 keys8 cert7_415 = true := by decide +kernel
theorem row7_415 : ready key7_415 keys8 := bundle _ _ cert7_415 path7_415 audit7_415 pass7_415
def key7_935 : Key := [1, 1, 130, 1, 130, 1, 130, 131, 132, 0, 7, 0, 4, 0, 6, 9, 1, 130, 131, 132, 133, 0, 11, 1, 0, 6, 8, 13, 0, 5, 10, 12, 0, 8, 9, 12]
def cert7_935 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨58,[12, 2, 11, 3, 4, 1, 9, 5, 8, 0, 13, 6, 7, 10],[9, 5, 1, 3, 4, 7, 11, 12, 8, 6, 13, 2, 0, 10]⟩)]
def path7_935 : List (Audit64.Path (Codec64.parse key7_935).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_935 : Quick64.row (Codec64.parse key7_935).rows (cert7_935.map Prod.fst) path7_935 = true := by decide
theorem pass7_935 : test key7_935 keys8 cert7_935 = true := by decide +kernel
theorem row7_935 : ready key7_935 keys8 := bundle _ _ cert7_935 path7_935 audit7_935 pass7_935
def key7_664 : Key := [1, 0, 0, 5, 0, 4, 1, 5, 7, 1, 6, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 11, 0, 5, 10, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_664 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[8, 6, 10, 7, 5, 3, 11, 4, 9, 13, 12, 1, 0, 2],[12, 11, 13, 5, 7, 4, 1, 3, 0, 8, 2, 6, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[9, 10, 1, 11, 13, 6, 2, 8, 3, 14, 0, 12, 4, 7, 5],[10, 2, 6, 8, 12, 14, 5, 13, 7, 0, 1, 3, 11, 4, 9]⟩)]
def path7_664 : List (Audit64.Path (Codec64.parse key7_664).rows) := []
theorem audit7_664 : Quick64.row (Codec64.parse key7_664).rows (cert7_664.map Prod.fst) path7_664 = true := by decide
theorem pass7_664 : test key7_664 keys8 cert7_664 = true := by decide +kernel
theorem row7_664 : ready key7_664 keys8 := bundle _ _ cert7_664 path7_664 audit7_664 pass7_664
def key7_948 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 8, 0, 8, 0, 8, 10, 1, 0, 4, 6, 9, 0, 5, 7, 9, 1, 10, 130, 131, 132, 133, 1, 11, 130, 131, 132, 133, 141, 0, 4, 5, 12]
def cert7_948 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨584,[6, 7, 2, 10, 9, 8, 4, 11, 12, 1, 5, 3, 13, 0],[13, 9, 2, 11, 6, 10, 0, 1, 5, 4, 3, 7, 8, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨738,[13, 3, 5, 9, 14, 10, 11, 12, 4, 0, 6, 7, 1, 8, 2],[9, 12, 14, 1, 8, 2, 10, 11, 13, 3, 5, 6, 7, 0, 4]⟩)]
def path7_948 : List (Audit64.Path (Codec64.parse key7_948).rows) := []
theorem audit7_948 : Quick64.row (Codec64.parse key7_948).rows (cert7_948.map Prod.fst) path7_948 = true := by decide
theorem pass7_948 : test key7_948 keys8 cert7_948 = true := by decide +kernel
theorem row7_948 : ready key7_948 keys8 := bundle _ _ cert7_948 path7_948 audit7_948 pass7_948
end Joined64
