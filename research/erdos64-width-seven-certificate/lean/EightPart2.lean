import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_688 : Key := [1, 0, 0, 5, 1, 1, 1, 0, 5, 9, 0, 7, 8, 0, 6, 0, 6, 12, 1, 5, 0, 4, 10, 11, 1, 13, 140, 1, 12, 140, 142]
def cert7_688 : List (Raw64.Move × Ticket) := [
  (⟨5,12288,25,0,0⟩,⟨963,[1, 12, 13, 5, 6, 7, 3, 4, 8, 9, 0, 10, 2, 11],[10, 0, 12, 6, 7, 3, 4, 5, 8, 9, 11, 13, 1, 2]⟩),
  (⟨4,1056,9,0,0⟩,⟨1216,[3, 8, 9, 1, 5, 0, 7, 6, 10, 11, 12, 13, 2, 4],[5, 3, 12, 0, 13, 4, 7, 6, 1, 2, 8, 9, 10, 11]⟩),
  (⟨3,1040,1,0,0⟩,⟨1360,[0, 11, 3, 6, 1, 4, 10, 8, 9, 2, 12, 13, 5, 7],[0, 4, 9, 2, 5, 12, 3, 13, 7, 8, 6, 1, 10, 11]⟩),
  (⟨3,1056,1,0,0⟩,⟨1760,[0, 5, 12, 13, 1, 8, 9, 6, 2, 3, 4, 7, 10, 11],[0, 4, 8, 9, 10, 1, 7, 11, 5, 6, 12, 13, 2, 3]⟩),
  (⟨3,48,1,0,0⟩,⟨954,[6, 12, 13, 11, 10, 1, 2, 8, 9, 7, 4, 5, 3, 0],[13, 5, 6, 12, 10, 11, 0, 9, 7, 8, 4, 3, 1, 2]⟩),
  (⟨5,4096,25,0,1⟩,⟨735,[11, 12, 2, 1, 8, 13, 0, 7, 9, 10, 5, 14, 6, 3, 4],[6, 3, 2, 13, 14, 10, 12, 7, 4, 8, 9, 0, 1, 5, 11]⟩),
  (⟨5,8192,25,0,1⟩,⟨735,[11, 13, 2, 1, 9, 12, 0, 7, 8, 10, 5, 14, 6, 3, 4],[6, 3, 2, 13, 14, 10, 12, 7, 8, 4, 9, 0, 5, 1, 11]⟩),
  (⟨4,1024,9,0,1⟩,⟨1791,[12, 13, 0, 8, 9, 14, 10, 6, 11, 5, 3, 2, 4, 7, 1],[2, 14, 11, 10, 12, 9, 7, 13, 3, 4, 6, 8, 0, 1, 5]⟩),
  (⟨4,32,9,0,1⟩,⟨233,[4, 8, 9, 0, 10, 14, 1, 5, 7, 6, 3, 12, 13, 11, 2],[3, 6, 14, 10, 0, 7, 9, 8, 1, 2, 4, 13, 11, 12, 5]⟩),
  (⟨3,1024,1,0,1⟩,⟨590,[8, 9, 5, 1, 12, 13, 4, 0, 2, 6, 3, 14, 10, 7, 11],[7, 3, 8, 10, 6, 2, 9, 13, 0, 1, 12, 14, 4, 5, 11]⟩),
  (⟨3,16,1,0,1⟩,⟨381,[2, 11, 0, 6, 14, 4, 1, 7, 3, 8, 9, 5, 12, 13, 10],[2, 6, 0, 8, 5, 11, 3, 7, 9, 10, 14, 1, 12, 13, 4]⟩),
  (⟨3,32,1,0,1⟩,⟨1420,[10, 1, 6, 2, 7, 4, 3, 14, 0, 8, 9, 12, 13, 11, 5],[8, 1, 3, 6, 5, 14, 2, 4, 9, 10, 0, 13, 11, 12, 7]⟩),
  (⟨0,1024,0,0,1⟩,⟨1705,[12, 13, 7, 3, 4, 2, 6, 1, 10, 0, 14, 8, 9, 11, 5],[9, 7, 5, 3, 4, 14, 6, 2, 11, 12, 8, 13, 0, 1, 10]⟩),
  (⟨14,13312,13369,1,0⟩,⟨1766,[10, 12, 13, 7, 14, 6, 5, 8, 9, 0, 1, 2, 3, 4, 11],[9, 10, 11, 12, 13, 6, 5, 3, 7, 8, 0, 14, 1, 2, 4]⟩),
  (⟨14,12304,13369,1,0⟩,⟨1627,[0, 10, 6, 7, 11, 14, 5, 3, 8, 9, 2, 12, 13, 4, 1],[0, 14, 10, 7, 13, 6, 2, 3, 8, 9, 1, 4, 11, 12, 5]⟩),
  (⟨14,9232,13369,1,0⟩,⟨1345,[5, 1, 4, 3, 2, 14, 6, 0, 9, 11, 12, 8, 13, 10, 7],[7, 1, 4, 3, 2, 0, 6, 14, 11, 8, 13, 9, 10, 12, 5]⟩),
  (⟨14,5136,13369,1,0⟩,⟨1345,[5, 1, 4, 3, 2, 14, 6, 0, 8, 11, 13, 9, 12, 10, 7],[7, 1, 4, 3, 2, 0, 6, 14, 8, 11, 13, 9, 12, 10, 5]⟩),
  (⟨14,1072,13369,1,0⟩,⟨1619,[12, 13, 7, 14, 1, 5, 6, 8, 9, 2, 11, 3, 4, 10, 0],[14, 4, 9, 11, 12, 5, 6, 2, 7, 8, 13, 10, 0, 1, 3]⟩),
  (⟨14,12296,13369,1,0⟩,⟨1627,[0, 10, 6, 7, 11, 14, 5, 4, 8, 9, 2, 12, 13, 3, 1],[0, 14, 10, 13, 7, 6, 2, 3, 8, 9, 1, 4, 11, 12, 5]⟩),
  (⟨14,9224,13369,1,0⟩,⟨1345,[5, 1, 3, 4, 2, 14, 6, 0, 9, 11, 12, 8, 13, 10, 7],[7, 1, 4, 2, 3, 0, 6, 14, 11, 8, 13, 9, 10, 12, 5]⟩),
  (⟨14,5128,13369,1,0⟩,⟨1345,[5, 1, 3, 4, 2, 14, 6, 0, 8, 11, 13, 9, 12, 10, 7],[7, 1, 4, 2, 3, 0, 6, 14, 8, 11, 13, 9, 12, 10, 5]⟩),
  (⟨14,1064,13369,1,0⟩,⟨1619,[12, 13, 7, 14, 1, 5, 6, 8, 9, 2, 11, 4, 3, 10, 0],[14, 4, 9, 12, 11, 5, 6, 2, 7, 8, 13, 10, 0, 1, 3]⟩),
  (⟨14,1057,13369,1,0⟩,⟨492,[7, 11, 2, 0, 5, 3, 4, 10, 6, 1, 8, 9, 14, 12, 13],[3, 9, 2, 5, 6, 4, 8, 0, 10, 11, 7, 1, 13, 14, 12]⟩),
  (⟨14,1041,13369,1,0⟩,⟨1684,[5, 3, 8, 9, 12, 13, 11, 14, 7, 4, 10, 6, 0, 1, 2],[12, 13, 14, 1, 9, 0, 11, 8, 2, 3, 10, 6, 4, 5, 7]⟩),
  (⟨14,49,13369,1,0⟩,⟨1084,[14, 5, 12, 13, 8, 9, 10, 4, 11, 1, 6, 3, 2, 7, 0],[14, 9, 12, 11, 7, 1, 10, 13, 4, 5, 6, 8, 2, 3, 0]⟩),
  (⟨14,1033,13369,1,0⟩,⟨1684,[5, 4, 8, 9, 12, 13, 11, 14, 7, 3, 10, 6, 0, 1, 2],[12, 13, 14, 9, 1, 0, 11, 8, 2, 3, 10, 6, 4, 5, 7]⟩),
  (⟨14,41,13369,1,0⟩,⟨1084,[14, 5, 12, 13, 8, 9, 10, 3, 11, 1, 6, 4, 2, 7, 0],[14, 9, 12, 7, 11, 1, 10, 13, 4, 5, 6, 8, 2, 3, 0]⟩)]
def path7_688 : List (Audit64.Path (Codec64.parse key7_688).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_688 : Quick64.row (Codec64.parse key7_688).rows (cert7_688.map Prod.fst) path7_688 = true := by decide
theorem pass7_688 : test key7_688 keys8 cert7_688 = true := by decide +kernel
theorem row7_688 : ready key7_688 keys8 := bundle _ _ cert7_688 path7_688 audit7_688 pass7_688
def key7_469 : Key := [0, 1, 1, 0, 0, 1, 7, 1, 7, 135, 0, 5, 8, 0, 6, 8, 11, 1, 4, 0, 4, 8, 0, 4, 7, 14]
def cert7_469 : List (Raw64.Move × Ticket) := [
  (⟨6,512,38,0,1⟩,⟨46,[6, 11, 4, 7, 8, 12, 5, 3, 10, 9, 1, 2, 0],[12, 10, 11, 7, 2, 6, 0, 3, 4, 9, 8, 1, 5]⟩),
  (⟨5,512,6,0,1⟩,⟨1275,[9, 4, 12, 5, 6, 11, 7, 8, 10, 3, 1, 2, 0],[12, 10, 11, 9, 1, 3, 4, 6, 7, 0, 8, 5, 2]⟩),
  (⟨6,0,614,0,2⟩,⟨862,[3, 12, 13, 6, 5, 1, 2, 10, 7, 8, 9, 0, 11, 4],[11, 5, 6, 0, 13, 4, 3, 8, 9, 10, 7, 12, 1, 2]⟩),
  (⟨5,0,614,0,2⟩,⟨862,[3, 12, 13, 5, 6, 1, 2, 10, 7, 8, 9, 0, 11, 4],[11, 5, 6, 0, 13, 3, 4, 8, 9, 10, 7, 12, 1, 2]⟩),
  (⟨2,0,614,0,2⟩,⟨245,[11, 2, 9, 4, 3, 0, 8, 5, 6, 7, 1, 10, 12, 13],[5, 10, 1, 4, 3, 7, 8, 9, 6, 2, 11, 0, 12, 13]⟩),
  (⟨1,0,614,0,2⟩,⟨245,[11, 1, 9, 4, 3, 0, 7, 5, 6, 8, 2, 10, 12, 13],[5, 1, 10, 4, 3, 7, 8, 6, 9, 2, 11, 0, 12, 13]⟩),
  (⟨12,576,614,1,1⟩,⟨1761,[1, 2, 5, 4, 0, 13, 10, 7, 8, 11, 6, 9, 3, 12],[4, 0, 1, 12, 3, 2, 10, 7, 8, 11, 6, 9, 13, 5]⟩),
  (⟨12,544,614,1,1⟩,⟨1761,[1, 2, 6, 4, 0, 13, 10, 7, 8, 11, 5, 9, 3, 12],[4, 0, 1, 12, 3, 10, 2, 7, 8, 11, 6, 9, 13, 5]⟩),
  (⟨12,6,614,1,1⟩,⟨1066,[12, 1, 2, 11, 7, 8, 3, 4, 5, 6, 10, 0, 9, 13],[11, 1, 2, 6, 7, 8, 9, 4, 5, 12, 10, 3, 0, 13]⟩),
  (⟨9,0,614,0,2⟩,⟨925,[0, 1, 2, 3, 10, 12, 13, 5, 6, 11, 9, 7, 8, 4],[0, 1, 2, 3, 13, 7, 8, 11, 12, 10, 4, 9, 5, 6]⟩),
  (⟨12,512,614,1,2⟩,⟨795,[10, 9, 11, 3, 13, 14, 1, 2, 4, 0, 7, 8, 12, 5, 6],[9, 6, 7, 3, 8, 13, 14, 10, 11, 1, 0, 2, 12, 4, 5]⟩),
  (⟨12,64,614,1,2⟩,⟨915,[0, 6, 9, 10, 1, 2, 13, 14, 4, 5, 7, 8, 3, 12, 11],[0, 4, 5, 12, 8, 9, 1, 10, 11, 2, 3, 14, 13, 6, 7]⟩),
  (⟨12,32,614,1,2⟩,⟨915,[0, 5, 9, 10, 1, 2, 13, 14, 4, 6, 7, 8, 3, 12, 11],[0, 4, 5, 12, 8, 1, 9, 10, 11, 2, 3, 14, 13, 6, 7]⟩),
  (⟨12,4,614,1,2⟩,⟨2,[7, 10, 3, 12, 1, 9, 4, 2, 8, 5, 6, 13, 14, 11, 0],[14, 4, 7, 2, 6, 9, 10, 0, 8, 5, 1, 13, 3, 11, 12]⟩),
  (⟨12,2,614,1,2⟩,⟨2,[8, 10, 3, 12, 2, 9, 4, 1, 7, 5, 6, 13, 14, 11, 0],[14, 7, 4, 2, 6, 9, 10, 8, 0, 5, 1, 13, 3, 11, 12]⟩)]
def path7_469 : List (Audit64.Path (Codec64.parse key7_469).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_469 : Quick64.row (Codec64.parse key7_469).rows (cert7_469.map Prod.fst) path7_469 = true := by decide
theorem pass7_469 : test key7_469 keys8 cert7_469 = true := by decide +kernel
theorem row7_469 : ready key7_469 keys8 := bundle _ _ cert7_469 path7_469 audit7_469 pass7_469
def key7_100 : Key := [0, 0, 0, 5, 0, 6, 1, 4, 1, 5, 134, 1, 5, 134, 135, 1, 0, 7, 11, 1, 134, 0, 4, 6, 13, 0, 4, 7, 12]
def cert7_100 : List (Raw64.Move × Ticket) := [
  (⟨7,512,112,0,1⟩,⟨1202,[12, 11, 8, 1, 10, 0, 2, 4, 7, 3, 9, 5, 6],[5, 3, 6, 9, 7, 11, 12, 8, 2, 10, 4, 1, 0]⟩),
  (⟨7,0,752,0,2⟩,⟨571,[7, 8, 3, 4, 12, 13, 11, 10, 2, 5, 6, 1, 9, 0],[13, 11, 8, 2, 3, 9, 10, 0, 1, 12, 7, 6, 4, 5]⟩),
  (⟨6,0,752,0,2⟩,⟨357,[10, 1, 9, 0, 11, 5, 8, 12, 13, 3, 6, 2, 7, 4],[3, 1, 11, 9, 13, 5, 10, 12, 6, 2, 0, 4, 7, 8]⟩),
  (⟨5,0,752,0,2⟩,⟨357,[10, 1, 9, 0, 11, 6, 8, 12, 13, 3, 5, 2, 7, 4],[3, 1, 11, 9, 13, 10, 5, 12, 6, 2, 0, 4, 7, 8]⟩),
  (⟨4,0,752,0,2⟩,⟨1728,[5, 6, 1, 4, 0, 11, 9, 8, 3, 7, 12, 13, 2, 10],[4, 2, 12, 8, 3, 0, 1, 9, 7, 6, 13, 5, 10, 11]⟩),
  (⟨12,576,752,1,1⟩,⟨1882,[9, 4, 6, 7, 5, 1, 10, 12, 3, 11, 0, 2, 8, 13],[10, 5, 11, 8, 1, 4, 2, 3, 12, 0, 6, 9, 7, 13]⟩),
  (⟨12,544,752,1,1⟩,⟨1882,[9, 4, 5, 7, 6, 1, 10, 12, 3, 11, 0, 2, 8, 13],[10, 5, 11, 8, 1, 2, 4, 3, 12, 0, 6, 9, 7, 13]⟩),
  (⟨9,0,752,0,2⟩,⟨1564,[7, 12, 13, 11, 1, 0, 4, 5, 6, 9, 3, 2, 8, 10],[5, 4, 11, 10, 6, 7, 8, 0, 12, 9, 13, 3, 1, 2]⟩),
  (⟨12,512,752,1,2⟩,⟨1678,[5, 6, 2, 3, 1, 11, 8, 12, 4, 13, 14, 10, 7, 9, 0],[14, 4, 2, 3, 8, 0, 1, 12, 6, 13, 11, 5, 7, 9, 10]⟩),
  (⟨12,128,752,1,2⟩,⟨516,[11, 0, 3, 7, 9, 5, 6, 10, 1, 4, 8, 12, 2, 13, 14],[1, 8, 12, 2, 9, 5, 6, 3, 10, 4, 7, 0, 11, 13, 14]⟩),
  (⟨12,64,752,1,2⟩,⟨705,[12, 9, 0, 1, 10, 2, 13, 14, 6, 11, 4, 7, 3, 5, 8],[2, 3, 5, 12, 10, 13, 8, 11, 14, 1, 4, 9, 0, 6, 7]⟩),
  (⟨12,32,752,1,2⟩,⟨705,[12, 9, 0, 1, 10, 2, 13, 14, 5, 11, 4, 7, 3, 6, 8],[2, 3, 5, 12, 10, 8, 13, 11, 14, 1, 4, 9, 0, 6, 7]⟩),
  (⟨12,16,752,1,2⟩,⟨624,[8, 3, 4, 13, 14, 9, 5, 6, 2, 7, 0, 1, 11, 12, 10],[10, 11, 8, 1, 2, 6, 7, 9, 0, 5, 14, 12, 13, 3, 4]⟩)]
def path7_100 : List (Audit64.Path (Codec64.parse key7_100).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_100 : Quick64.row (Codec64.parse key7_100).rows (cert7_100.map Prod.fst) path7_100 = true := by decide
theorem pass7_100 : test key7_100 keys8 cert7_100 = true := by decide +kernel
theorem row7_100 : ready key7_100 keys8 := bundle _ _ cert7_100 path7_100 audit7_100 pass7_100
def key7_513 : Key := [0, 1, 1, 131, 0, 1, 1, 7, 131, 132, 1, 4, 1, 131, 132, 135, 0, 5, 6, 0, 11, 12, 0, 7, 13, 0, 4, 7, 10, 0, 4, 8, 14]
def cert7_513 : List (Raw64.Move × Ticket) := [
  (⟨6,128,0,0,0⟩,⟨1739,[1, 2, 4, 3, 7, 0, 6, 9, 10, 8, 5, 12, 11],[5, 0, 1, 3, 2, 10, 6, 4, 9, 7, 8, 12, 11]⟩),
  (⟨6,0,0,0,1⟩,⟨1176,[4, 3, 12, 10, 7, 6, 0, 8, 9, 13, 5, 1, 2, 11],[6, 11, 12, 1, 0, 10, 5, 4, 7, 8, 3, 13, 2, 9]⟩)]
def path7_513 : List (Audit64.Path (Codec64.parse key7_513).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_513 : Quick64.row (Codec64.parse key7_513).rows (cert7_513.map Prod.fst) path7_513 = true := by decide
theorem pass7_513 : test key7_513 keys8 cert7_513 = true := by decide +kernel
theorem row7_513 : ready key7_513 keys8 := bundle _ _ cert7_513 path7_513 audit7_513 pass7_513
def key7_63 : Key := [0, 0, 0, 4, 5, 1, 1, 0, 4, 1, 0, 7, 9, 0, 4, 7, 8, 0, 6, 10, 11, 1, 5, 1, 5, 1, 9, 133, 140, 141]
def cert7_63 : List (Raw64.Move × Ticket) := [
  (⟨3,1024,0,0,0⟩,⟨1094,[10, 7, 8, 2, 4, 12, 11, 1, 5, 0, 9, 6, 3],[9, 7, 3, 12, 4, 8, 11, 1, 2, 10, 0, 6, 5]⟩),
  (⟨3,2048,0,0,0⟩,⟨1094,[11, 7, 8, 2, 4, 12, 10, 1, 5, 0, 9, 6, 3],[9, 7, 3, 12, 4, 8, 11, 1, 2, 10, 6, 0, 5]⟩),
  (⟨3,16,0,0,0⟩,⟨755,[2, 6, 8, 12, 4, 7, 9, 0, 1, 3, 10, 11, 5],[7, 8, 0, 9, 4, 12, 1, 5, 2, 6, 10, 11, 3]⟩),
  (⟨3,0,0,0,1⟩,⟨820,[3, 12, 5, 9, 6, 0, 7, 4, 8, 10, 11, 2, 13, 1],[5, 13, 11, 0, 7, 2, 4, 6, 8, 3, 9, 10, 1, 12]⟩)]
def path7_63 : List (Audit64.Path (Codec64.parse key7_63).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_63 : Quick64.row (Codec64.parse key7_63).rows (cert7_63.map Prod.fst) path7_63 = true := by decide
theorem pass7_63 : test key7_63 keys8 cert7_63 = true := by decide +kernel
theorem row7_63 : ready key7_63 keys8 := bundle _ _ cert7_63 path7_63 audit7_63 pass7_63
def key7_52 : Key := [0, 0, 0, 4, 1, 0, 5, 6, 0, 5, 1, 4, 133, 0, 9, 1, 9, 1, 6, 11, 136, 1, 8, 136, 0, 4, 7, 11, 1, 5, 133, 136, 139, 140]
def cert7_52 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1428,[10, 4, 1, 12, 2, 3, 13, 0, 8, 9, 6, 5, 7, 11],[7, 2, 4, 5, 1, 11, 10, 12, 8, 9, 0, 13, 3, 6]⟩)]
def path7_52 : List (Audit64.Path (Codec64.parse key7_52).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_52 : Quick64.row (Codec64.parse key7_52).rows (cert7_52.map Prod.fst) path7_52 = true := by decide
theorem pass7_52 : test key7_52 keys8 cert7_52 = true := by decide +kernel
theorem row7_52 : ready key7_52 keys8 := bundle _ _ cert7_52 path7_52 audit7_52 pass7_52
def key7_588 : Key := [0, 1, 4, 1, 131, 0, 4, 0, 1, 131, 132, 0, 1, 10, 0, 6, 8, 0, 7, 9, 12, 1, 8, 131, 135, 0, 4, 8, 10, 1, 7, 10, 131, 135]
def cert7_588 : List (Raw64.Move × Ticket) := [
  (⟨12,1024,0,0,0⟩,⟨1183,[5, 4, 9, 1, 6, 10, 0, 3, 12, 2, 11, 7, 8],[6, 3, 9, 7, 1, 0, 4, 11, 12, 2, 5, 10, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨1119,[1, 4, 12, 7, 9, 6, 8, 2, 10, 13, 5, 11, 0, 3],[12, 0, 7, 13, 1, 10, 5, 3, 6, 4, 8, 11, 2, 9]⟩)]
def path7_588 : List (Audit64.Path (Codec64.parse key7_588).rows) := [⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_588 : Quick64.row (Codec64.parse key7_588).rows (cert7_588.map Prod.fst) path7_588 = true := by decide
theorem pass7_588 : test key7_588 keys8 cert7_588 = true := by decide +kernel
theorem row7_588 : ready key7_588 keys8 := bundle _ _ cert7_588 path7_588 audit7_588 pass7_588
def key7_316 : Key := [0, 0, 4, 0, 5, 1, 1, 4, 0, 1, 5, 134, 1, 9, 0, 8, 9, 1, 6, 133, 134, 136, 1, 133, 134, 136, 139, 0, 6, 7, 12, 0, 4, 9, 14]
def cert7_316 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨966,[11, 6, 10, 12, 13, 8, 7, 0, 9, 3, 2, 4, 1, 5],[7, 12, 10, 9, 11, 13, 1, 6, 5, 8, 2, 0, 3, 4]⟩)]
def path7_316 : List (Audit64.Path (Codec64.parse key7_316).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_316 : Quick64.row (Codec64.parse key7_316).rows (cert7_316.map Prod.fst) path7_316 = true := by decide
theorem pass7_316 : test key7_316 keys8 cert7_316 = true := by decide +kernel
theorem row7_316 : ready key7_316 keys8 := bundle _ _ cert7_316 path7_316 audit7_316 pass7_316
def key7_761 : Key := [1, 0, 4, 1, 0, 4, 0, 7, 0, 0, 5, 6, 8, 0, 7, 8, 9, 1, 130, 132, 0, 5, 9, 12, 1, 9]
def cert7_761 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨867,[0, 10, 8, 5, 1, 6, 3, 7, 2, 9, 11, 4],[0, 4, 8, 6, 11, 3, 5, 7, 2, 9, 1, 10]⟩)]
def path7_761 : List (Audit64.Path (Codec64.parse key7_761).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_761 : Quick64.row (Codec64.parse key7_761).rows (cert7_761.map Prod.fst) path7_761 = true := by decide
theorem pass7_761 : test key7_761 keys8 cert7_761 = true := by decide +kernel
theorem row7_761 : ready key7_761 keys8 := bundle _ _ cert7_761 path7_761 audit7_761 pass7_761
def key7_271 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 6, 1, 5, 6, 133, 134, 135, 136, 1, 4, 6, 133, 134, 135, 136, 138, 0, 0, 7, 8, 14, 0, 9, 10, 14, 0, 4, 5, 14]
def cert7_271 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨1273,[9, 1, 7, 0, 2, 8, 11, 12, 10, 13, 3, 4, 5, 6],[3, 1, 4, 10, 11, 12, 13, 2, 5, 0, 8, 6, 7, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨1167,[9, 10, 0, 11, 12, 8, 7, 14, 2, 1, 3, 4, 5, 6, 13],[2, 9, 8, 10, 11, 12, 13, 6, 5, 0, 1, 3, 4, 14, 7]⟩)]
def path7_271 : List (Audit64.Path (Codec64.parse key7_271).rows) := []
theorem audit7_271 : Quick64.row (Codec64.parse key7_271).rows (cert7_271.map Prod.fst) path7_271 = true := by decide
theorem pass7_271 : test key7_271 keys8 cert7_271 = true := by decide +kernel
theorem row7_271 : ready key7_271 keys8 := bundle _ _ cert7_271 path7_271 audit7_271 pass7_271
def key7_778 : Key := [1, 1, 0, 0, 0, 7, 0, 4, 7, 8, 0, 6, 7, 0, 6, 8, 0, 4, 5, 6, 1, 11, 130, 1, 10, 130, 139]
def cert7_778 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1209,[1, 3, 4, 0, 9, 10, 11, 6, 7, 5, 8, 2],[3, 0, 11, 1, 2, 9, 7, 8, 10, 4, 5, 6]⟩)]
def path7_778 : List (Audit64.Path (Codec64.parse key7_778).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_778 : Quick64.row (Codec64.parse key7_778).rows (cert7_778.map Prod.fst) path7_778 = true := by decide
theorem pass7_778 : test key7_778 keys8 cert7_778 = true := by decide +kernel
theorem row7_778 : ready key7_778 keys8 := bundle _ _ cert7_778 path7_778 audit7_778 pass7_778
def key7_305 : Key := [0, 0, 4, 0, 4, 5, 1, 1, 5, 133, 1, 4, 133, 134, 0, 0, 10, 1, 11, 133, 134, 135, 1, 10, 133, 134, 135, 138, 0, 6, 10, 11, 0, 7, 8, 9]
def cert7_305 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨457,[6, 7, 0, 1, 3, 10, 2, 12, 5, 4, 11, 8, 9],[2, 3, 6, 4, 9, 8, 0, 1, 11, 12, 5, 10, 7]⟩)]
def path7_305 : List (Audit64.Path (Codec64.parse key7_305).rows) := []
theorem audit7_305 : Quick64.row (Codec64.parse key7_305).rows (cert7_305.map Prod.fst) path7_305 = true := by decide
theorem pass7_305 : test key7_305 keys8 cert7_305 = true := by decide +kernel
theorem row7_305 : ready key7_305 keys8 := bundle _ _ cert7_305 path7_305 audit7_305 pass7_305
end Joined64
