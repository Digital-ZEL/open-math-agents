import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_687 : Key := [1, 0, 0, 5, 1, 1, 1, 0, 5, 9, 0, 7, 8, 0, 6, 0, 6, 12, 1, 5, 0, 4, 10, 11, 1, 12, 140, 1, 13, 140, 142]
def cert7_687 : List (Raw64.Move × Ticket) := [
  (⟨5,12288,25,0,0⟩,⟨962,[1, 12, 13, 5, 6, 7, 3, 4, 8, 9, 0, 10, 2, 11],[10, 0, 12, 6, 7, 3, 4, 5, 8, 9, 11, 13, 1, 2]⟩),
  (⟨4,1056,9,0,0⟩,⟨1215,[3, 8, 9, 1, 5, 0, 7, 6, 10, 11, 12, 13, 2, 4],[5, 3, 12, 0, 13, 4, 7, 6, 1, 2, 8, 9, 10, 11]⟩),
  (⟨3,1040,1,0,0⟩,⟨1359,[0, 11, 3, 6, 1, 4, 10, 8, 9, 2, 12, 13, 5, 7],[0, 4, 9, 2, 5, 12, 3, 13, 7, 8, 6, 1, 10, 11]⟩),
  (⟨3,1056,1,0,0⟩,⟨1759,[0, 5, 12, 13, 1, 8, 9, 6, 2, 3, 4, 7, 10, 11],[0, 4, 8, 9, 10, 1, 7, 11, 5, 6, 12, 13, 2, 3]⟩),
  (⟨3,48,1,0,0⟩,⟨953,[6, 12, 13, 11, 10, 1, 2, 8, 9, 7, 4, 5, 3, 0],[13, 5, 6, 12, 10, 11, 0, 9, 7, 8, 4, 3, 1, 2]⟩),
  (⟨5,4096,25,0,1⟩,⟨735,[11, 12, 2, 1, 9, 13, 0, 7, 8, 10, 5, 14, 6, 3, 4],[6, 3, 2, 13, 14, 10, 12, 7, 8, 4, 9, 0, 1, 5, 11]⟩),
  (⟨5,8192,25,0,1⟩,⟨735,[11, 13, 2, 1, 8, 12, 0, 7, 9, 10, 5, 14, 6, 3, 4],[6, 3, 2, 13, 14, 10, 12, 7, 4, 8, 9, 0, 5, 1, 11]⟩),
  (⟨4,1024,9,0,1⟩,⟨1783,[12, 13, 0, 8, 9, 14, 10, 6, 11, 5, 3, 2, 4, 7, 1],[2, 14, 11, 10, 12, 9, 7, 13, 3, 4, 6, 8, 0, 1, 5]⟩),
  (⟨4,32,9,0,1⟩,⟨232,[4, 8, 9, 0, 10, 14, 1, 5, 7, 6, 3, 12, 13, 11, 2],[3, 6, 14, 10, 0, 7, 9, 8, 1, 2, 4, 13, 11, 12, 5]⟩),
  (⟨3,1024,1,0,1⟩,⟨589,[8, 9, 5, 1, 12, 13, 4, 0, 2, 6, 3, 14, 10, 7, 11],[7, 3, 8, 10, 6, 2, 9, 13, 0, 1, 12, 14, 4, 5, 11]⟩),
  (⟨3,16,1,0,1⟩,⟨380,[2, 11, 0, 6, 14, 4, 1, 7, 3, 8, 9, 5, 12, 13, 10],[2, 6, 0, 8, 5, 11, 3, 7, 9, 10, 14, 1, 12, 13, 4]⟩),
  (⟨3,32,1,0,1⟩,⟨1419,[10, 1, 6, 2, 7, 4, 3, 14, 0, 8, 9, 12, 13, 11, 5],[8, 1, 3, 6, 5, 14, 2, 4, 9, 10, 0, 13, 11, 12, 7]⟩),
  (⟨0,1024,0,0,1⟩,⟨1704,[12, 13, 7, 3, 4, 2, 6, 1, 10, 0, 14, 8, 9, 11, 5],[9, 7, 5, 3, 4, 14, 6, 2, 11, 12, 8, 13, 0, 1, 10]⟩),
  (⟨14,13312,13369,1,0⟩,⟨1765,[10, 12, 13, 7, 14, 6, 5, 8, 9, 0, 1, 2, 3, 4, 11],[9, 10, 11, 12, 13, 6, 5, 3, 7, 8, 0, 14, 1, 2, 4]⟩),
  (⟨14,12304,13369,1,0⟩,⟨1626,[0, 10, 6, 7, 11, 14, 5, 3, 8, 9, 2, 12, 13, 4, 1],[0, 14, 10, 7, 13, 6, 2, 3, 8, 9, 1, 4, 11, 12, 5]⟩),
  (⟨14,9232,13369,1,0⟩,⟨1345,[5, 1, 4, 3, 2, 14, 6, 0, 8, 11, 12, 9, 13, 10, 7],[7, 1, 4, 3, 2, 0, 6, 14, 8, 11, 13, 9, 10, 12, 5]⟩),
  (⟨14,5136,13369,1,0⟩,⟨1345,[5, 1, 4, 3, 2, 14, 6, 0, 9, 11, 13, 8, 12, 10, 7],[7, 1, 4, 3, 2, 0, 6, 14, 11, 8, 13, 9, 12, 10, 5]⟩),
  (⟨14,1072,13369,1,0⟩,⟨1618,[12, 13, 7, 14, 1, 5, 6, 8, 9, 2, 11, 3, 4, 10, 0],[14, 4, 9, 11, 12, 5, 6, 2, 7, 8, 13, 10, 0, 1, 3]⟩),
  (⟨14,12296,13369,1,0⟩,⟨1626,[0, 10, 6, 7, 11, 14, 5, 4, 8, 9, 2, 12, 13, 3, 1],[0, 14, 10, 13, 7, 6, 2, 3, 8, 9, 1, 4, 11, 12, 5]⟩),
  (⟨14,9224,13369,1,0⟩,⟨1345,[5, 1, 3, 4, 2, 14, 6, 0, 8, 11, 12, 9, 13, 10, 7],[7, 1, 4, 2, 3, 0, 6, 14, 8, 11, 13, 9, 10, 12, 5]⟩),
  (⟨14,5128,13369,1,0⟩,⟨1345,[5, 1, 3, 4, 2, 14, 6, 0, 9, 11, 13, 8, 12, 10, 7],[7, 1, 4, 2, 3, 0, 6, 14, 11, 8, 13, 9, 12, 10, 5]⟩),
  (⟨14,1064,13369,1,0⟩,⟨1618,[12, 13, 7, 14, 1, 5, 6, 8, 9, 2, 11, 4, 3, 10, 0],[14, 4, 9, 12, 11, 5, 6, 2, 7, 8, 13, 10, 0, 1, 3]⟩),
  (⟨14,1057,13369,1,0⟩,⟨491,[7, 11, 2, 0, 5, 3, 4, 10, 6, 1, 8, 9, 14, 12, 13],[3, 9, 2, 5, 6, 4, 8, 0, 10, 11, 7, 1, 13, 14, 12]⟩),
  (⟨14,1041,13369,1,0⟩,⟨1682,[5, 3, 8, 9, 12, 13, 11, 14, 7, 4, 10, 6, 0, 1, 2],[12, 13, 14, 1, 9, 0, 11, 8, 2, 3, 10, 6, 4, 5, 7]⟩),
  (⟨14,49,13369,1,0⟩,⟨1083,[14, 5, 12, 13, 8, 9, 10, 4, 11, 1, 6, 3, 2, 7, 0],[14, 9, 12, 11, 7, 1, 10, 13, 4, 5, 6, 8, 2, 3, 0]⟩),
  (⟨14,1033,13369,1,0⟩,⟨1682,[5, 4, 8, 9, 12, 13, 11, 14, 7, 3, 10, 6, 0, 1, 2],[12, 13, 14, 9, 1, 0, 11, 8, 2, 3, 10, 6, 4, 5, 7]⟩),
  (⟨14,41,13369,1,0⟩,⟨1083,[14, 5, 12, 13, 8, 9, 10, 3, 11, 1, 6, 4, 2, 7, 0],[14, 9, 12, 7, 11, 1, 10, 13, 4, 5, 6, 8, 2, 3, 0]⟩)]
def path7_687 : List (Audit64.Path (Codec64.parse key7_687).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_687 : Quick64.row (Codec64.parse key7_687).rows (cert7_687.map Prod.fst) path7_687 = true := by decide
theorem pass7_687 : test key7_687 keys8 cert7_687 = true := by decide +kernel
theorem row7_687 : ready key7_687 keys8 := bundle _ _ cert7_687 path7_687 audit7_687 pass7_687
def key7_313 : Key := [0, 0, 4, 0, 5, 0, 4, 1, 7, 1, 6, 1, 1, 136, 0, 4, 5, 1, 0, 6, 7, 13, 0, 10, 11, 12]
def cert7_313 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,1⟩,⟨931,[8, 6, 7, 2, 9, 3, 10, 5, 11, 4, 1, 12, 0],[12, 10, 3, 5, 9, 7, 1, 2, 0, 4, 6, 8, 11]⟩),
  (⟨7,0,752,0,2⟩,⟨433,[0, 1, 10, 2, 3, 6, 11, 4, 5, 8, 7, 9, 12, 13],[0, 1, 3, 4, 7, 8, 5, 10, 9, 11, 2, 6, 12, 13]⟩),
  (⟨6,0,752,0,2⟩,⟨433,[0, 1, 10, 2, 3, 7, 11, 4, 5, 8, 6, 9, 12, 13],[0, 1, 3, 4, 7, 8, 10, 5, 9, 11, 2, 6, 12, 13]⟩),
  (⟨5,0,752,0,2⟩,⟨248,[1, 11, 9, 3, 2, 0, 6, 7, 8, 10, 5, 4, 12, 13],[5, 0, 4, 3, 11, 10, 6, 7, 8, 2, 9, 1, 12, 13]⟩),
  (⟨4,0,752,0,2⟩,⟨248,[0, 11, 9, 2, 3, 1, 6, 7, 8, 10, 4, 5, 12, 13],[0, 5, 3, 4, 10, 11, 6, 7, 8, 2, 9, 1, 12, 13]⟩),
  (⟨9,0,752,0,2⟩,⟨317,[9, 8, 4, 5, 0, 1, 12, 13, 2, 3, 10, 6, 7, 11],[4, 5, 8, 9, 2, 3, 11, 12, 1, 0, 10, 13, 6, 7]⟩),
  (⟨12,512,752,1,2⟩,⟨1693,[6, 7, 0, 1, 9, 12, 4, 5, 8, 11, 13, 14, 10, 2, 3],[2, 3, 13, 14, 6, 7, 0, 1, 8, 4, 12, 9, 5, 10, 11]⟩),
  (⟨12,128,752,1,2⟩,⟨1775,[4, 5, 6, 8, 0, 1, 11, 9, 7, 10, 13, 14, 2, 3, 12],[4, 5, 12, 13, 0, 1, 2, 8, 3, 7, 9, 6, 14, 10, 11]⟩),
  (⟨12,64,752,1,2⟩,⟨1775,[4, 5, 7, 8, 0, 1, 11, 9, 6, 10, 13, 14, 2, 3, 12],[4, 5, 12, 13, 0, 1, 8, 2, 3, 7, 9, 6, 14, 10, 11]⟩),
  (⟨12,32,752,1,2⟩,⟨1020,[3, 4, 1, 12, 5, 10, 0, 11, 2, 13, 14, 9, 6, 7, 8],[6, 2, 8, 0, 1, 4, 12, 13, 14, 11, 5, 7, 3, 9, 10]⟩),
  (⟨12,16,752,1,2⟩,⟨1020,[2, 5, 0, 12, 4, 10, 1, 11, 3, 13, 14, 9, 6, 7, 8],[2, 6, 0, 8, 4, 1, 12, 13, 14, 11, 5, 7, 3, 9, 10]⟩)]
def path7_313 : List (Audit64.Path (Codec64.parse key7_313).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_313 : Quick64.row (Codec64.parse key7_313).rows (cert7_313.map Prod.fst) path7_313 = true := by decide
theorem pass7_313 : test key7_313 keys8 cert7_313 = true := by decide +kernel
theorem row7_313 : ready key7_313 keys8 := bundle _ _ cert7_313 path7_313 audit7_313 pass7_313
def key7_602 : Key := [1, 0, 0, 0, 5, 0, 6, 0, 4, 7, 0, 6, 9, 1, 5, 0, 5, 6, 8, 1, 7, 130, 137, 1, 10, 137, 139, 1, 8]
def cert7_602 : List (Raw64.Move × Ticket) := [
  (⟨7,0,3713,0,2⟩,⟨868,[4, 12, 13, 7, 1, 10, 6, 5, 9, 0, 11, 2, 3, 8],[9, 4, 11, 12, 0, 7, 6, 3, 13, 8, 5, 10, 1, 2]⟩),
  (⟨0,0,3713,0,2⟩,⟨1338,[7, 3, 10, 6, 0, 8, 11, 12, 13, 4, 1, 2, 5, 9],[4, 10, 11, 1, 9, 12, 3, 0, 5, 13, 2, 6, 7, 8]⟩),
  (⟨12,3072,3713,1,1⟩,⟨866,[2, 13, 10, 6, 11, 0, 7, 4, 12, 9, 3, 5, 1, 8],[5, 12, 0, 10, 7, 11, 3, 6, 13, 9, 2, 4, 8, 1]⟩),
  (⟨12,2176,3713,1,1⟩,⟨866,[8, 13, 7, 1, 11, 9, 10, 4, 12, 0, 5, 3, 6, 2],[9, 3, 13, 11, 7, 10, 12, 2, 0, 5, 6, 4, 8, 1]⟩),
  (⟨12,640,3713,1,1⟩,⟨1332,[0, 3, 7, 8, 11, 12, 13, 6, 1, 2, 4, 9, 10, 5],[0, 8, 9, 1, 10, 13, 7, 2, 3, 11, 12, 4, 5, 6]⟩),
  (⟨12,1025,3713,1,1⟩,⟨1332,[9, 5, 10, 2, 11, 12, 13, 1, 6, 8, 4, 0, 7, 3],[11, 7, 3, 13, 10, 1, 8, 12, 9, 0, 2, 4, 5, 6]⟩),
  (⟨12,513,3713,1,1⟩,⟨662,[3, 5, 7, 10, 0, 9, 13, 11, 4, 1, 6, 2, 8, 12],[4, 9, 11, 0, 8, 1, 10, 2, 12, 5, 3, 7, 13, 6]⟩),
  (⟨11,0,3713,0,2⟩,⟨1495,[12, 13, 3, 5, 11, 2, 8, 0, 9, 1, 6, 4, 7, 10],[7, 9, 5, 2, 11, 3, 10, 12, 6, 8, 13, 4, 0, 1]⟩),
  (⟨10,0,3713,0,2⟩,⟨868,[4, 12, 13, 10, 6, 7, 1, 3, 0, 9, 11, 8, 5, 2],[8, 6, 13, 7, 0, 12, 4, 5, 11, 9, 3, 10, 1, 2]⟩),
  (⟨9,0,3713,0,2⟩,⟨1338,[10, 5, 7, 1, 9, 2, 11, 12, 13, 4, 6, 8, 3, 0],[13, 3, 5, 12, 9, 1, 10, 2, 11, 4, 0, 6, 7, 8]⟩),
  (⟨12,2048,3713,1,2⟩,⟨33,[4, 12, 3, 5, 2, 8, 1, 6, 11, 13, 14, 0, 9, 7, 10],[11, 6, 4, 2, 0, 3, 7, 13, 5, 12, 14, 8, 1, 9, 10]⟩),
  (⟨12,1024,3713,1,2⟩,⟨1252,[0, 2, 6, 7, 1, 13, 14, 3, 9, 8, 11, 12, 5, 4, 10],[0, 4, 1, 7, 13, 12, 2, 3, 9, 8, 14, 10, 11, 5, 6]⟩),
  (⟨12,512,3713,1,2⟩,⟨811,[3, 0, 1, 10, 13, 14, 12, 6, 4, 9, 11, 2, 8, 7, 5],[1, 2, 11, 0, 8, 14, 7, 13, 12, 9, 3, 10, 6, 4, 5]⟩),
  (⟨12,128,3713,1,2⟩,⟨1252,[9, 8, 1, 10, 6, 13, 14, 5, 0, 2, 11, 12, 3, 4, 7],[8, 2, 9, 12, 13, 7, 4, 14, 1, 0, 3, 10, 11, 5, 6]⟩),
  (⟨12,1,3713,1,2⟩,⟨811,[5, 9, 6, 7, 13, 14, 12, 1, 4, 0, 11, 8, 2, 10, 3],[9, 7, 12, 14, 8, 0, 2, 3, 11, 1, 13, 10, 6, 4, 5]⟩)]
def path7_602 : List (Audit64.Path (Codec64.parse key7_602).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_602 : Quick64.row (Codec64.parse key7_602).rows (cert7_602.map Prod.fst) path7_602 = true := by decide
theorem pass7_602 : test key7_602 keys8 cert7_602 = true := by decide +kernel
theorem row7_602 : ready key7_602 keys8 := bundle _ _ cert7_602 path7_602 audit7_602 pass7_602
def key7_521 : Key := [0, 1, 1, 131, 0, 4, 0, 7, 1, 4, 1, 1, 0, 5, 6, 8, 1, 7, 131, 132, 0, 4, 9, 0, 10, 11, 0, 8, 14, 15]
def cert7_521 : List (Raw64.Move × Ticket) := [
  (⟨5,4,0,0,0⟩,⟨1182,[2, 3, 8, 1, 9, 0, 5, 4, 11, 10, 6, 7, 12],[5, 3, 0, 1, 7, 6, 10, 11, 2, 4, 9, 8, 12]⟩),
  (⟨5,2,0,0,0⟩,⟨1182,[1, 3, 8, 2, 9, 0, 5, 4, 11, 10, 6, 7, 12],[5, 0, 3, 1, 7, 6, 10, 11, 2, 4, 9, 8, 12]⟩),
  (⟨5,0,0,0,1⟩,⟨1117,[13, 0, 8, 4, 1, 2, 9, 5, 12, 6, 7, 3, 11, 10],[1, 4, 5, 11, 3, 7, 9, 10, 2, 6, 13, 12, 8, 0]⟩)]
def path7_521 : List (Audit64.Path (Codec64.parse key7_521).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_521 : Quick64.row (Codec64.parse key7_521).rows (cert7_521.map Prod.fst) path7_521 = true := by decide
theorem pass7_521 : test key7_521 keys8 cert7_521 = true := by decide +kernel
theorem row7_521 : ready key7_521 keys8 := bundle _ _ cert7_521 path7_521 audit7_521 pass7_521
def key7_158 : Key := [0, 0, 1, 1, 1, 133, 0, 5, 1, 4, 0, 7, 8, 0, 5, 9, 1, 9, 133, 134, 136, 1, 4, 139, 0, 6, 10, 12, 0, 4, 5, 11]
def cert7_158 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨129,[0, 8, 12, 3, 4, 10, 5, 1, 11, 6, 9, 7, 2, 13],[0, 7, 12, 3, 4, 6, 9, 11, 1, 10, 5, 8, 2, 13]⟩)]
def path7_158 : List (Audit64.Path (Codec64.parse key7_158).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_158 : Quick64.row (Codec64.parse key7_158).rows (cert7_158.map Prod.fst) path7_158 = true := by decide
theorem pass7_158 : test key7_158 keys8 cert7_158 = true := by decide +kernel
theorem row7_158 : ready key7_158 keys8 := bundle _ _ cert7_158 path7_158 audit7_158 pass7_158
def key7_112 : Key := [0, 0, 1, 0, 1, 1, 7, 134, 1, 134, 135, 0, 5, 10, 1, 4, 135, 1, 5, 134, 135, 136, 138, 0, 4, 5, 11, 0, 4, 7, 8, 0, 6, 7, 12]
def cert7_112 : List (Raw64.Move × Ticket) := [
  (⟨8,4,0,0,0⟩,⟨1227,[4, 1, 7, 10, 12, 5, 11, 6, 9, 8, 0, 2, 3],[10, 1, 11, 12, 0, 5, 7, 2, 9, 8, 3, 6, 4]⟩),
  (⟨8,0,0,0,1⟩,⟨92,[10, 11, 1, 7, 0, 3, 13, 2, 6, 9, 12, 4, 5, 8],[4, 2, 7, 5, 11, 12, 8, 3, 13, 9, 0, 1, 10, 6]⟩)]
def path7_112 : List (Audit64.Path (Codec64.parse key7_112).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_112 : Quick64.row (Codec64.parse key7_112).rows (cert7_112.map Prod.fst) path7_112 = true := by decide
theorem pass7_112 : test key7_112 keys8 cert7_112 = true := by decide +kernel
theorem row7_112 : ready key7_112 keys8 := bundle _ _ cert7_112 path7_112 audit7_112 pass7_112
def key7_655 : Key := [1, 0, 0, 5, 0, 4, 0, 5, 0, 6, 0, 8, 9, 0, 4, 7, 10, 1, 5, 130, 1, 6, 130, 138, 1, 7, 1, 9, 138, 139, 1, 8, 138, 139]
def cert7_655 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨170,[6, 1, 2, 0, 3, 7, 10, 13, 4, 5, 11, 12, 8, 9],[3, 1, 2, 4, 8, 9, 0, 5, 12, 13, 6, 10, 11, 7]⟩)]
def path7_655 : List (Audit64.Path (Codec64.parse key7_655).rows) := [⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_655 : Quick64.row (Codec64.parse key7_655).rows (cert7_655.map Prod.fst) path7_655 = true := by decide
theorem pass7_655 : test key7_655 keys8 cert7_655 = true := by decide +kernel
theorem row7_655 : ready key7_655 keys8 := bundle _ _ cert7_655 path7_655 audit7_655 pass7_655
def key7_393 : Key := [0, 0, 4, 1, 5, 1, 4, 0, 4, 5, 0, 8, 1, 132, 133, 1, 132, 133, 136, 0, 6, 7, 0, 10, 11, 1, 9, 0, 9, 12, 13]
def cert7_393 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1662,[6, 7, 2, 9, 5, 12, 0, 3, 11, 1, 4, 8, 10],[6, 9, 2, 7, 10, 4, 0, 1, 11, 3, 12, 8, 5]⟩)]
def path7_393 : List (Audit64.Path (Codec64.parse key7_393).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_393 : Quick64.row (Codec64.parse key7_393).rows (cert7_393.map Prod.fst) path7_393 = true := by decide
theorem pass7_393 : test key7_393 keys8 cert7_393 = true := by decide +kernel
theorem row7_393 : ready key7_393 keys8 := bundle _ _ cert7_393 path7_393 audit7_393 pass7_393
def key7_843 : Key := [1, 1, 1, 131, 0, 0, 1, 8, 131, 132, 0, 8, 0, 7, 1, 7, 131, 132, 0, 8, 10, 11, 0, 5, 6, 7, 0, 4, 9, 11, 1, 10, 131, 132, 135, 138]
def cert7_843 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨1135,[0, 6, 5, 1, 2, 9, 4, 7, 12, 3, 11, 10, 8],[0, 3, 4, 9, 6, 2, 1, 7, 12, 5, 11, 10, 8]⟩),
  (⟨5,1,0,0,0⟩,⟨1373,[12, 6, 10, 8, 4, 7, 9, 0, 1, 2, 5, 11, 3],[7, 8, 9, 12, 4, 10, 1, 5, 3, 6, 2, 11, 0]⟩),
  (⟨5,0,0,0,1⟩,⟨1268,[13, 4, 0, 3, 12, 11, 7, 10, 5, 8, 1, 2, 9, 6],[2, 10, 11, 3, 1, 8, 13, 6, 9, 12, 7, 5, 4, 0]⟩)]
def path7_843 : List (Audit64.Path (Codec64.parse key7_843).rows) := []
theorem audit7_843 : Quick64.row (Codec64.parse key7_843).rows (cert7_843.map Prod.fst) path7_843 = true := by decide
theorem pass7_843 : test key7_843 keys8 cert7_843 = true := by decide +kernel
theorem row7_843 : ready key7_843 keys8 := bundle _ _ cert7_843 path7_843 audit7_843 pass7_843
def key7_494 : Key := [0, 1, 1, 0, 5, 1, 4, 7, 132, 0, 0, 6, 0, 7, 10, 1, 9, 132, 134, 1, 9, 132, 134, 138, 0, 4, 10, 0, 4, 9, 11, 1, 14, 132, 134, 138, 139]
def cert7_494 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨1673,[2, 12, 3, 4, 5, 11, 1, 6, 10, 0, 7, 8, 9],[9, 6, 0, 2, 3, 4, 7, 10, 11, 12, 8, 5, 1]⟩),
  (⟨4,0,0,0,1⟩,⟨683,[3, 4, 1, 13, 6, 10, 5, 2, 12, 8, 9, 11, 0, 7],[12, 2, 7, 0, 1, 6, 4, 13, 9, 10, 5, 11, 8, 3]⟩)]
def path7_494 : List (Audit64.Path (Codec64.parse key7_494).rows) := []
theorem audit7_494 : Quick64.row (Codec64.parse key7_494).rows (cert7_494.map Prod.fst) path7_494 = true := by decide
theorem pass7_494 : test key7_494 keys8 cert7_494 = true := by decide +kernel
theorem row7_494 : ready key7_494 keys8 := bundle _ _ cert7_494 path7_494 audit7_494 pass7_494
def key7_868 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 8, 12, 0, 7, 13, 0, 5, 12, 15, 0, 6, 13, 14]
def cert7_868 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨334,[7, 8, 2, 3, 6, 5, 11, 13, 10, 12, 9, 14, 1, 4, 0],[14, 12, 2, 3, 13, 5, 4, 0, 1, 10, 8, 6, 9, 7, 11]⟩)]
def path7_868 : List (Audit64.Path (Codec64.parse key7_868).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_868 : Quick64.row (Codec64.parse key7_868).rows (cert7_868.map Prod.fst) path7_868 = true := by decide
theorem pass7_868 : test key7_868 keys8 cert7_868 = true := by decide +kernel
theorem row7_868 : ready key7_868 keys8 := bundle _ _ cert7_868 path7_868 audit7_868 pass7_868
end Joined64
