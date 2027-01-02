import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_886 : Key := [1, 1, 130, 0, 0, 1, 1, 6, 1, 7, 130, 131, 1, 130, 131, 136, 0, 6, 7, 8, 0, 4, 0, 5, 13, 1, 137, 0, 7, 13, 14, 0, 6, 11, 15]
def cert7_886 : List (Raw64.Move × Ticket) := [
  (⟨6,2048,51,0,1⟩,⟨1879,[0, 1, 7, 11, 5, 8, 4, 2, 12, 3, 9, 10, 6, 13, 14],[0, 1, 7, 9, 6, 4, 12, 2, 5, 10, 11, 3, 8, 13, 14]⟩),
  (⟨5,64,19,0,1⟩,⟨1795,[0, 1, 6, 11, 7, 3, 12, 4, 5, 14, 13, 9, 10, 2, 8],[0, 1, 13, 5, 7, 8, 2, 4, 14, 11, 12, 3, 6, 10, 9]⟩),
  (⟨4,2048,3,0,1⟩,⟨1484,[7, 14, 2, 8, 12, 3, 6, 4, 9, 10, 5, 11, 0, 1, 13],[12, 13, 2, 5, 7, 10, 6, 0, 3, 8, 9, 11, 4, 14, 1]⟩),
  (⟨4,128,3,0,1⟩,⟨904,[8, 5, 6, 7, 11, 0, 1, 14, 12, 3, 13, 2, 9, 10, 4],[5, 6, 11, 9, 14, 1, 2, 3, 0, 12, 13, 4, 8, 10, 7]⟩),
  (⟨1,16,1,0,1⟩,⟨1567,[7, 5, 4, 9, 1, 12, 2, 3, 11, 14, 6, 13, 10, 0, 8],[13, 4, 6, 7, 2, 1, 10, 0, 14, 3, 12, 8, 5, 11, 9]⟩),
  (⟨0,16,0,0,1⟩,⟨1519,[5, 6, 9, 14, 4, 7, 12, 3, 8, 2, 0, 11, 13, 1, 10],[10, 13, 9, 7, 4, 0, 1, 5, 8, 2, 14, 11, 6, 12, 3]⟩),
  (⟨14,2144,2291,1,0⟩,⟨1682,[4, 7, 9, 10, 0, 1, 2, 14, 13, 11, 6, 8, 5, 3, 12],[4, 5, 6, 13, 0, 12, 10, 1, 11, 2, 3, 9, 14, 8, 7]⟩),
  (⟨14,224,2291,1,0⟩,⟨1682,[4, 11, 9, 10, 0, 1, 2, 14, 13, 7, 6, 8, 5, 3, 12],[4, 5, 6, 13, 0, 12, 10, 9, 11, 2, 3, 1, 14, 8, 7]⟩),
  (⟨14,2128,2291,1,0⟩,⟨1618,[0, 1, 13, 14, 3, 4, 8, 9, 10, 12, 2, 7, 11, 6, 5],[0, 1, 10, 4, 5, 14, 13, 11, 6, 7, 8, 12, 9, 2, 3]⟩),
  (⟨14,208,2291,1,0⟩,⟨1618,[0, 1, 13, 14, 3, 4, 8, 9, 10, 12, 2, 11, 7, 6, 5],[0, 1, 10, 4, 5, 14, 13, 12, 6, 7, 8, 11, 9, 2, 3]⟩),
  (⟨14,2096,2291,1,0⟩,⟨1083,[14, 4, 0, 1, 9, 10, 6, 11, 2, 3, 8, 7, 12, 13, 5],[2, 3, 8, 9, 1, 14, 6, 11, 10, 4, 5, 7, 12, 13, 0]⟩),
  (⟨14,176,2291,1,0⟩,⟨1083,[14, 4, 0, 1, 9, 10, 6, 7, 2, 3, 8, 11, 12, 13, 5],[2, 3, 8, 9, 1, 14, 6, 7, 10, 4, 5, 11, 12, 13, 0]⟩),
  (⟨14,112,2291,1,0⟩,⟨491,[13, 2, 12, 5, 4, 7, 11, 6, 8, 3, 9, 10, 14, 0, 1],[13, 14, 1, 9, 4, 3, 7, 5, 8, 10, 11, 6, 2, 0, 12]⟩),
  (⟨14,2114,2291,1,0⟩,⟨1345,[4, 3, 11, 7, 12, 14, 8, 5, 9, 2, 0, 10, 1, 6, 13],[10, 12, 9, 1, 0, 7, 13, 3, 6, 8, 11, 2, 4, 14, 5]⟩),
  (⟨14,194,2291,1,0⟩,⟨1345,[4, 3, 7, 11, 12, 14, 8, 5, 9, 2, 0, 10, 1, 6, 13],[10, 12, 9, 1, 0, 7, 13, 2, 6, 8, 11, 3, 4, 14, 5]⟩),
  (⟨14,2113,2291,1,0⟩,⟨1345,[4, 3, 11, 7, 12, 14, 8, 5, 10, 2, 1, 9, 0, 6, 13],[12, 10, 9, 1, 0, 7, 13, 3, 6, 11, 8, 2, 4, 14, 5]⟩),
  (⟨14,193,2291,1,0⟩,⟨1345,[4, 3, 7, 11, 12, 14, 8, 5, 10, 2, 1, 9, 0, 6, 13],[12, 10, 9, 1, 0, 7, 13, 2, 6, 11, 8, 3, 4, 14, 5]⟩),
  (⟨14,2051,2291,1,0⟩,⟨1626,[5, 6, 8, 13, 2, 14, 4, 7, 9, 10, 12, 0, 1, 11, 3],[11, 12, 4, 14, 6, 0, 1, 7, 2, 8, 9, 13, 10, 3, 5]⟩),
  (⟨14,131,2291,1,0⟩,⟨1626,[5, 6, 8, 13, 2, 14, 4, 11, 9, 10, 12, 0, 1, 7, 3],[11, 12, 4, 14, 6, 0, 1, 13, 2, 8, 9, 7, 10, 3, 5]⟩),
  (⟨14,67,2291,1,0⟩,⟨1765,[6, 0, 1, 13, 14, 8, 4, 9, 10, 5, 3, 12, 7, 11, 2],[1, 2, 14, 10, 6, 9, 0, 12, 5, 7, 8, 13, 11, 3, 4]⟩)]
def path7_886 : List (Audit64.Path (Codec64.parse key7_886).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_886 : Quick64.row (Codec64.parse key7_886).rows (cert7_886.map Prod.fst) path7_886 = true := by decide
theorem pass7_886 : test key7_886 keys8 cert7_886 = true := by decide +kernel
theorem row7_886 : ready key7_886 keys8 := bundle _ _ cert7_886 path7_886 audit7_886 pass7_886
def key7_369 : Key := [0, 0, 4, 1, 1, 132, 1, 1, 0, 8, 9, 1, 132, 133, 0, 0, 5, 7, 12, 0, 4, 6, 12, 0, 10, 11, 12, 1, 4, 132, 133, 137, 1, 5, 132, 133, 137, 142]
def cert7_369 : List (Raw64.Move × Ticket) := [
  (⟨4,32,12,0,1⟩,⟨1442,[5, 6, 7, 11, 9, 10, 0, 1, 12, 13, 2, 3, 14, 8, 4],[6, 7, 10, 11, 14, 0, 1, 2, 13, 4, 5, 3, 8, 9, 12]⟩),
  (⟨3,16,4,0,1⟩,⟨311,[11, 0, 14, 12, 4, 3, 2, 13, 9, 1, 5, 6, 10, 8, 7],[1, 9, 6, 5, 4, 10, 11, 14, 13, 8, 12, 0, 3, 7, 2]⟩),
  (⟨3,32,4,0,1⟩,⟨311,[11, 0, 14, 12, 5, 3, 2, 13, 9, 1, 4, 6, 10, 8, 7],[1, 9, 6, 5, 10, 4, 11, 14, 13, 8, 12, 0, 3, 7, 2]⟩),
  (⟨2,16,0,0,1⟩,⟨1320,[5, 9, 3, 1, 6, 4, 0, 14, 13, 12, 7, 2, 11, 10, 8],[6, 3, 11, 2, 5, 0, 4, 10, 14, 1, 13, 12, 9, 8, 7]⟩),
  (⟨2,32,0,0,1⟩,⟨1320,[4, 9, 3, 1, 6, 5, 0, 14, 13, 12, 7, 2, 11, 10, 8],[6, 3, 11, 2, 0, 5, 4, 10, 14, 1, 13, 12, 9, 8, 7]⟩),
  (⟨14,168,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 9, 2, 12, 6, 4, 5, 10, 13, 7],[3, 5, 7, 4, 10, 11, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,152,12476,1,0⟩,⟨174,[14, 11, 8, 0, 3, 1, 9, 2, 12, 6, 5, 4, 10, 13, 7],[3, 5, 7, 4, 11, 10, 9, 14, 2, 6, 12, 1, 8, 13, 0]⟩),
  (⟨14,164,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 10, 3, 13, 6, 4, 5, 9, 12, 7],[5, 3, 4, 7, 10, 11, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,148,12476,1,0⟩,⟨174,[14, 11, 8, 1, 2, 0, 10, 3, 13, 6, 5, 4, 9, 12, 7],[5, 3, 4, 7, 11, 10, 9, 14, 2, 12, 6, 1, 13, 8, 0]⟩),
  (⟨14,140,12476,1,0⟩,⟨1407,[7, 11, 14, 2, 3, 8, 0, 1, 12, 13, 9, 10, 4, 5, 6],[6, 7, 3, 4, 12, 13, 14, 0, 5, 10, 11, 1, 8, 9, 2]⟩),
  (⟨14,44,12476,1,0⟩,⟨1189,[5, 8, 14, 12, 13, 4, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 5, 0, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩),
  (⟨14,28,12476,1,0⟩,⟨1189,[4, 8, 14, 12, 13, 5, 2, 3, 7, 6, 9, 10, 0, 1, 11],[12, 13, 6, 7, 0, 5, 9, 8, 1, 10, 11, 14, 3, 4, 2]⟩)]
def path7_369 : List (Audit64.Path (Codec64.parse key7_369).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_369 : Quick64.row (Codec64.parse key7_369).rows (cert7_369.map Prod.fst) path7_369 = true := by decide
theorem pass7_369 : test key7_369 keys8 cert7_369 = true := by decide +kernel
theorem row7_369 : ready key7_369 keys8 := bundle _ _ cert7_369 path7_369 audit7_369 pass7_369
def key7_436 : Key := [0, 1, 0, 4, 0, 1, 1, 1, 131, 0, 7, 10, 0, 4, 5, 11, 1, 7, 0, 4, 6, 7, 0, 6, 8, 9]
def cert7_436 : List (Raw64.Move × Ticket) := [
  (⟨4,32,2,0,1⟩,⟨1144,[1, 0, 11, 9, 7, 5, 12, 10, 3, 4, 8, 6, 2],[1, 0, 12, 8, 9, 5, 11, 4, 10, 3, 7, 2, 6]⟩),
  (⟨1,512,0,0,1⟩,⟨831,[11, 9, 1, 8, 12, 4, 5, 0, 2, 7, 10, 6, 3],[7, 2, 8, 12, 5, 6, 11, 9, 3, 1, 10, 0, 4]⟩),
  (⟨6,0,626,0,2⟩,⟨317,[6, 2, 1, 9, 0, 10, 12, 13, 3, 8, 7, 4, 5, 11],[4, 2, 1, 8, 11, 12, 0, 10, 9, 3, 5, 13, 6, 7]⟩),
  (⟨5,0,626,0,2⟩,⟨433,[0, 10, 7, 3, 8, 4, 11, 1, 9, 2, 5, 6, 12, 13],[0, 7, 9, 3, 5, 10, 11, 2, 4, 8, 1, 6, 12, 13]⟩),
  (⟨4,0,626,0,2⟩,⟨433,[0, 10, 7, 3, 8, 5, 11, 1, 9, 2, 4, 6, 12, 13],[0, 7, 9, 3, 10, 5, 11, 2, 4, 8, 1, 6, 12, 13]⟩),
  (⟨1,0,626,0,2⟩,⟨248,[0, 11, 6, 3, 8, 10, 4, 5, 2, 7, 1, 9, 12, 13],[0, 10, 8, 3, 6, 7, 2, 9, 4, 11, 5, 1, 12, 13]⟩),
  (⟨9,0,626,0,2⟩,⟨248,[10, 11, 6, 8, 3, 0, 4, 5, 2, 7, 9, 1, 12, 13],[5, 11, 8, 4, 6, 7, 2, 9, 3, 10, 0, 1, 12, 13]⟩),
  (⟨12,512,626,1,2⟩,⟨1020,[8, 1, 10, 12, 9, 7, 0, 11, 3, 13, 14, 6, 4, 5, 2],[6, 1, 14, 8, 12, 13, 11, 5, 0, 4, 2, 7, 3, 9, 10]⟩),
  (⟨12,64,626,1,2⟩,⟨1693,[4, 5, 0, 10, 6, 12, 1, 9, 2, 11, 13, 14, 7, 3, 8],[2, 6, 8, 13, 0, 1, 4, 12, 14, 7, 3, 9, 5, 10, 11]⟩),
  (⟨12,32,626,1,2⟩,⟨1775,[1, 9, 4, 2, 0, 10, 11, 6, 5, 7, 13, 14, 3, 8, 12],[4, 0, 3, 12, 2, 8, 7, 9, 13, 1, 5, 6, 14, 10, 11]⟩),
  (⟨12,16,626,1,2⟩,⟨1775,[1, 9, 5, 2, 0, 10, 11, 6, 4, 7, 13, 14, 3, 8, 12],[4, 0, 3, 12, 8, 2, 7, 9, 13, 1, 5, 6, 14, 10, 11]⟩),
  (⟨12,2,626,1,2⟩,⟨1020,[3, 9, 0, 12, 1, 7, 10, 11, 8, 13, 14, 6, 4, 5, 2],[2, 4, 14, 0, 12, 13, 11, 5, 8, 1, 6, 7, 3, 9, 10]⟩)]
def path7_436 : List (Audit64.Path (Codec64.parse key7_436).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_436 : Quick64.row (Codec64.parse key7_436).rows (cert7_436.map Prod.fst) path7_436 = true := by decide
theorem pass7_436 : test key7_436 keys8 cert7_436 = true := by decide +kernel
theorem row7_436 : ready key7_436 keys8 := bundle _ _ cert7_436 path7_436 audit7_436 pass7_436
def key7_426 : Key := [0, 1, 0, 1, 6, 1, 4, 133, 0, 6, 1, 0, 4, 0, 6, 10, 0, 4, 10, 11, 1, 9, 133, 134, 1, 9, 133, 134, 140, 0, 5, 11, 12]
def cert7_426 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1466,[1, 13, 2, 7, 9, 3, 4, 6, 12, 5, 0, 8, 10, 11],[10, 0, 2, 5, 6, 9, 7, 3, 11, 4, 12, 13, 8, 1]⟩)]
def path7_426 : List (Audit64.Path (Codec64.parse key7_426).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_426 : Quick64.row (Codec64.parse key7_426).rows (cert7_426.map Prod.fst) path7_426 = true := by decide
theorem pass7_426 : test key7_426 keys8 cert7_426 = true := by decide +kernel
theorem row7_426 : ready key7_426 keys8 := bundle _ _ cert7_426 path7_426 audit7_426 pass7_426
def key7_847 : Key := [1, 1, 1, 131, 0, 0, 7, 0, 7, 1, 9, 0, 6, 8, 1, 1, 7, 0, 5, 8, 0, 10, 11, 12, 0, 4, 9, 14]
def cert7_847 : List (Raw64.Move × Ticket) := [
  (⟨6,2,0,0,0⟩,⟨1480,[0, 2, 10, 12, 6, 5, 9, 1, 7, 4, 3, 11, 8],[0, 7, 1, 10, 9, 5, 4, 8, 12, 6, 2, 11, 3]⟩),
  (⟨6,0,0,0,1⟩,⟨959,[11, 2, 1, 7, 9, 0, 10, 5, 3, 4, 13, 12, 6, 8],[5, 2, 1, 8, 9, 7, 12, 3, 13, 4, 6, 0, 11, 10]⟩)]
def path7_847 : List (Audit64.Path (Codec64.parse key7_847).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_847 : Quick64.row (Codec64.parse key7_847).rows (cert7_847.map Prod.fst) path7_847 = true := by decide
theorem pass7_847 : test key7_847 keys8 cert7_847 = true := by decide +kernel
theorem row7_847 : ready key7_847 keys8 := bundle _ _ cert7_847 path7_847 audit7_847 pass7_847
def key7_756 : Key := [1, 0, 4, 0, 5, 1, 0, 5, 6, 0, 1, 9, 130, 1, 9, 130, 136, 0, 7, 8, 0, 9, 12, 1, 13, 130, 136, 137, 0, 6, 7, 14]
def cert7_756 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨1135,[12, 1, 11, 6, 7, 4, 2, 8, 0, 9, 3, 5, 10],[8, 1, 6, 10, 5, 11, 3, 4, 7, 9, 12, 2, 0]⟩)]
def path7_756 : List (Audit64.Path (Codec64.parse key7_756).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_756 : Quick64.row (Codec64.parse key7_756).rows (cert7_756.map Prod.fst) path7_756 = true := by decide
theorem pass7_756 : test key7_756 keys8 cert7_756 = true := by decide +kernel
theorem row7_756 : ready key7_756 keys8 := bundle _ _ cert7_756 path7_756 audit7_756 pass7_756
def key7_454 : Key := [0, 1, 0, 4, 1, 131, 1, 131, 133, 1, 4, 6, 0, 4, 0, 5, 0, 6, 11, 0, 7, 8, 10, 0, 10, 11, 12]
def cert7_454 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1643,[3, 4, 0, 8, 11, 6, 5, 1, 9, 2, 10, 7],[2, 7, 9, 0, 1, 6, 5, 11, 3, 8, 10, 4]⟩)]
def path7_454 : List (Audit64.Path (Codec64.parse key7_454).rows) := [⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_454 : Quick64.row (Codec64.parse key7_454).rows (cert7_454.map Prod.fst) path7_454 = true := by decide
theorem pass7_454 : test key7_454 keys8 cert7_454 = true := by decide +kernel
theorem row7_454 : ready key7_454 keys8 := bundle _ _ cert7_454 path7_454 audit7_454 pass7_454
def key7_178 : Key := [0, 0, 1, 1, 132, 0, 4, 6, 1, 8, 132, 133, 0, 5, 6, 0, 4, 1, 132, 133, 135, 1, 10, 0, 4, 5, 7, 1, 11, 133, 135, 138, 0, 5, 11, 12]
def cert7_178 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨58,[0, 6, 12, 5, 4, 8, 13, 10, 7, 3, 9, 1, 11, 2],[0, 11, 13, 9, 4, 3, 1, 8, 5, 10, 7, 12, 2, 6]⟩)]
def path7_178 : List (Audit64.Path (Codec64.parse key7_178).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_178 : Quick64.row (Codec64.parse key7_178).rows (cert7_178.map Prod.fst) path7_178 = true := by decide
theorem pass7_178 : test key7_178 keys8 cert7_178 = true := by decide +kernel
theorem row7_178 : ready key7_178 keys8 := bundle _ _ cert7_178 path7_178 audit7_178 pass7_178
def key7_627 : Key := [1, 0, 0, 1, 5, 1, 0, 0, 6, 7, 9, 0, 4, 6, 1, 9, 133, 0, 5, 6, 11, 0, 5, 8, 9]
def cert7_627 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨206,[3, 7, 2, 9, 4, 8, 1, 6, 0, 11, 5, 10],[8, 6, 2, 0, 4, 10, 7, 1, 5, 3, 11, 9]⟩)]
def path7_627 : List (Audit64.Path (Codec64.parse key7_627).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_627 : Quick64.row (Codec64.parse key7_627).rows (cert7_627.map Prod.fst) path7_627 = true := by decide
theorem pass7_627 : test key7_627 keys8 cert7_627 = true := by decide +kernel
theorem row7_627 : ready key7_627 keys8 := bundle _ _ cert7_627 path7_627 audit7_627 pass7_627
def key7_204 : Key := [0, 0, 1, 4, 0, 0, 5, 7, 0, 4, 5, 0, 4, 9, 0, 5, 8, 1, 7, 1, 7, 138, 1, 10, 11, 138, 139]
def cert7_204 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨214,[3, 10, 6, 5, 1, 7, 4, 0, 8, 9, 11, 2],[7, 4, 11, 0, 6, 3, 2, 5, 8, 9, 1, 10]⟩)]
def path7_204 : List (Audit64.Path (Codec64.parse key7_204).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_204 : Quick64.row (Codec64.parse key7_204).rows (cert7_204.map Prod.fst) path7_204 = true := by decide
theorem pass7_204 : test key7_204 keys8 cert7_204 = true := by decide +kernel
theorem row7_204 : ready key7_204 keys8 := bundle _ _ cert7_204 path7_204 audit7_204 pass7_204
def key7_670 : Key := [1, 0, 0, 5, 0, 4, 1, 6, 7, 1, 5, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 10, 0, 5, 11, 1, 134, 135, 136, 137, 1, 134, 135, 136, 137, 140, 0, 12, 14, 0, 13, 15, 16]
def cert7_670 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨987,[9, 6, 11, 7, 5, 3, 10, 4, 8, 12, 13, 2, 0, 1],[12, 13, 11, 5, 7, 4, 1, 3, 8, 0, 6, 2, 9, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨809,[8, 11, 2, 10, 12, 6, 1, 9, 3, 14, 0, 13, 4, 7, 5],[10, 6, 2, 8, 12, 14, 5, 13, 0, 7, 3, 1, 4, 11, 9]⟩)]
def path7_670 : List (Audit64.Path (Codec64.parse key7_670).rows) := []
theorem audit7_670 : Quick64.row (Codec64.parse key7_670).rows (cert7_670.map Prod.fst) path7_670 = true := by decide
theorem pass7_670 : test key7_670 keys8 cert7_670 = true := by decide +kernel
theorem row7_670 : ready key7_670 keys8 := bundle _ _ cert7_670 path7_670 audit7_670 pass7_670
def key7_954 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 0, 6, 7, 8, 0, 0, 5, 0, 4, 11, 0, 10, 0, 11, 12, 13, 1, 10, 0, 6, 10, 13]
def cert7_954 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨128,[9, 5, 10, 0, 1, 11, 12, 13, 2, 3, 4, 7, 8, 6],[3, 4, 8, 9, 10, 1, 13, 11, 12, 0, 2, 5, 6, 7]⟩)]
def path7_954 : List (Audit64.Path (Codec64.parse key7_954).rows) := [⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_954 : Quick64.row (Codec64.parse key7_954).rows (cert7_954.map Prod.fst) path7_954 = true := by decide
theorem pass7_954 : test key7_954 keys8 cert7_954 = true := by decide +kernel
theorem row7_954 : ready key7_954 keys8 := bundle _ _ cert7_954 path7_954 audit7_954 pass7_954
end Joined64
