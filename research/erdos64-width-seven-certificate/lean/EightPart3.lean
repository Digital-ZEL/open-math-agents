import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_114 : Key := [0, 0, 1, 0, 1, 5, 1, 5, 134, 1, 1, 7, 1, 7, 1, 4, 0, 4, 6, 0, 7, 14, 0, 4, 5, 0, 10, 15, 16]
def cert7_114 : List (Raw64.Move × Ticket) := [
  (⟨2,80,0,0,0⟩,⟨598,[0, 10, 5, 2, 6, 9, 7, 8, 4, 11, 13, 12, 1, 3],[0, 12, 3, 13, 8, 2, 4, 6, 7, 5, 1, 9, 11, 10]⟩),
  (⟨2,96,0,0,0⟩,⟨598,[0, 10, 4, 2, 6, 9, 7, 8, 5, 11, 13, 12, 1, 3],[0, 12, 3, 13, 2, 8, 4, 6, 7, 5, 1, 9, 11, 10]⟩),
  (⟨7,256,116,0,1⟩,⟨1174,[6, 0, 13, 10, 4, 5, 11, 3, 12, 2, 9, 1, 14, 8, 7],[1, 11, 9, 7, 4, 5, 0, 14, 13, 10, 3, 6, 8, 2, 12]⟩),
  (⟨7,512,116,0,1⟩,⟨151,[12, 10, 0, 4, 5, 9, 6, 8, 3, 7, 14, 11, 1, 2, 13],[2, 12, 13, 8, 3, 4, 6, 9, 7, 5, 1, 11, 0, 14, 10]⟩),
  (⟨6,512,52,0,1⟩,⟨1166,[14, 12, 6, 0, 11, 7, 8, 2, 4, 5, 1, 3, 13, 9, 10],[3, 10, 7, 11, 8, 9, 2, 5, 6, 13, 14, 4, 1, 12, 0]⟩),
  (⟨2,16,0,0,1⟩,⟨1432,[4, 1, 6, 10, 9, 0, 11, 12, 7, 8, 14, 13, 2, 5, 3],[5, 1, 12, 14, 0, 13, 2, 8, 9, 4, 3, 6, 7, 11, 10]⟩),
  (⟨2,32,0,0,1⟩,⟨1432,[5, 1, 6, 10, 9, 0, 11, 12, 7, 8, 14, 13, 2, 4, 3],[5, 1, 12, 14, 13, 0, 2, 8, 9, 4, 3, 6, 7, 11, 10]⟩),
  (⟨2,64,0,0,1⟩,⟨1445,[14, 2, 4, 5, 1, 0, 10, 11, 9, 6, 12, 7, 8, 3, 13],[5, 4, 1, 13, 2, 3, 9, 11, 12, 8, 6, 7, 10, 14, 0]⟩),
  (⟨14,608,1012,1,0⟩,⟨1075,[14, 6, 4, 10, 1, 13, 5, 2, 11, 0, 3, 7, 8, 12, 9],[9, 4, 7, 10, 2, 6, 1, 11, 12, 14, 3, 8, 13, 5, 0]⟩),
  (⟨14,592,1012,1,0⟩,⟨1075,[14, 6, 5, 10, 1, 13, 4, 2, 11, 0, 3, 7, 8, 12, 9],[9, 4, 7, 10, 6, 2, 1, 11, 12, 14, 3, 8, 13, 5, 0]⟩),
  (⟨14,324,1012,1,0⟩,⟨1075,[14, 6, 7, 0, 3, 13, 8, 9, 12, 10, 1, 4, 5, 11, 2],[3, 10, 14, 4, 11, 12, 1, 2, 6, 7, 9, 13, 8, 5, 0]⟩),
  (⟨14,196,1012,1,0⟩,⟨1075,[14, 6, 8, 0, 3, 13, 7, 9, 12, 10, 1, 4, 5, 11, 2],[3, 10, 14, 4, 11, 12, 1, 6, 2, 7, 9, 13, 8, 5, 0]⟩),
  (⟨8,512,244,0,1⟩,⟨354,[11, 8, 2, 7, 4, 5, 1, 9, 14, 12, 10, 0, 3, 6, 13],[11, 6, 2, 12, 4, 5, 13, 3, 1, 7, 10, 0, 9, 14, 8]⟩)]
def path7_114 : List (Audit64.Path (Codec64.parse key7_114).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_114 : Quick64.row (Codec64.parse key7_114).rows (cert7_114.map Prod.fst) path7_114 = true := by decide
theorem pass7_114 : test key7_114 keys8 cert7_114 = true := by decide +kernel
theorem row7_114 : ready key7_114 keys8 := bundle _ _ cert7_114 path7_114 audit7_114 pass7_114
def key7_288 : Key := [0, 0, 4, 0, 4, 0, 5, 1, 7, 1, 6, 1, 1, 136, 0, 4, 5, 1, 0, 6, 7, 13, 0, 10, 11, 12]
def cert7_288 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,1⟩,⟨931,[8, 6, 7, 2, 9, 3, 10, 5, 11, 4, 0, 12, 1],[10, 12, 3, 5, 9, 7, 1, 2, 0, 4, 6, 8, 11]⟩),
  (⟨7,0,752,0,2⟩,⟨427,[0, 1, 10, 2, 3, 6, 11, 4, 5, 8, 7, 9, 12, 13],[0, 1, 3, 4, 7, 8, 5, 10, 9, 11, 2, 6, 12, 13]⟩),
  (⟨6,0,752,0,2⟩,⟨427,[0, 1, 10, 2, 3, 7, 11, 4, 5, 8, 6, 9, 12, 13],[0, 1, 3, 4, 7, 8, 10, 5, 9, 11, 2, 6, 12, 13]⟩),
  (⟨5,0,752,0,2⟩,⟨248,[0, 11, 9, 3, 2, 1, 6, 7, 8, 10, 5, 4, 12, 13],[0, 5, 4, 3, 11, 10, 6, 7, 8, 2, 9, 1, 12, 13]⟩),
  (⟨4,0,752,0,2⟩,⟨248,[1, 11, 9, 2, 3, 0, 6, 7, 8, 10, 4, 5, 12, 13],[5, 0, 3, 4, 10, 11, 6, 7, 8, 2, 9, 1, 12, 13]⟩),
  (⟨9,0,752,0,2⟩,⟨316,[9, 8, 4, 5, 0, 1, 12, 13, 2, 3, 10, 6, 7, 11],[4, 5, 8, 9, 2, 3, 11, 12, 1, 0, 10, 13, 6, 7]⟩),
  (⟨12,512,752,1,2⟩,⟨1691,[6, 7, 0, 1, 9, 12, 4, 5, 8, 11, 13, 14, 10, 2, 3],[2, 3, 13, 14, 6, 7, 0, 1, 8, 4, 12, 9, 5, 10, 11]⟩),
  (⟨12,128,752,1,2⟩,⟨1774,[4, 5, 6, 8, 0, 1, 11, 9, 7, 10, 13, 14, 2, 3, 12],[4, 5, 12, 13, 0, 1, 2, 8, 3, 7, 9, 6, 14, 10, 11]⟩),
  (⟨12,64,752,1,2⟩,⟨1774,[4, 5, 7, 8, 0, 1, 11, 9, 6, 10, 13, 14, 2, 3, 12],[4, 5, 12, 13, 0, 1, 8, 2, 3, 7, 9, 6, 14, 10, 11]⟩),
  (⟨12,32,752,1,2⟩,⟨1020,[3, 4, 0, 12, 5, 10, 1, 11, 2, 13, 14, 9, 6, 7, 8],[2, 6, 8, 0, 1, 4, 12, 13, 14, 11, 5, 7, 3, 9, 10]⟩),
  (⟨12,16,752,1,2⟩,⟨1020,[2, 5, 1, 12, 4, 10, 0, 11, 3, 13, 14, 9, 6, 7, 8],[6, 2, 0, 8, 4, 1, 12, 13, 14, 11, 5, 7, 3, 9, 10]⟩)]
def path7_288 : List (Audit64.Path (Codec64.parse key7_288).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_288 : Quick64.row (Codec64.parse key7_288).rows (cert7_288.map Prod.fst) path7_288 = true := by decide
theorem pass7_288 : test key7_288 keys8 cert7_288 = true := by decide +kernel
theorem row7_288 : ready key7_288 keys8 := bundle _ _ cert7_288 path7_288 audit7_288 pass7_288
def key7_939 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 7, 1, 7, 1, 8, 0, 0, 11, 0, 6, 11, 12, 0, 5, 8, 12, 0, 4, 7, 11]
def cert7_939 : List (Raw64.Move × Ticket) := [
  (⟨6,0,103,0,2⟩,⟨1338,[0, 3, 1, 10, 6, 7, 2, 12, 13, 9, 11, 8, 4, 5],[0, 2, 6, 1, 12, 13, 4, 5, 11, 9, 3, 10, 7, 8]⟩),
  (⟨5,0,103,0,2⟩,⟨1338,[1, 4, 0, 11, 5, 8, 2, 12, 13, 9, 10, 7, 3, 6],[2, 0, 6, 12, 1, 4, 13, 11, 5, 9, 10, 3, 7, 8]⟩),
  (⟨2,0,103,0,2⟩,⟨1492,[12, 13, 3, 4, 2, 7, 8, 5, 6, 10, 11, 9, 0, 1],[12, 13, 4, 2, 3, 7, 8, 5, 6, 11, 9, 10, 0, 1]⟩),
  (⟨1,0,103,0,2⟩,⟨868,[9, 12, 13, 1, 10, 0, 11, 3, 6, 5, 2, 7, 4, 8],[5, 3, 10, 7, 12, 9, 8, 11, 13, 0, 4, 6, 1, 2]⟩),
  (⟨0,0,103,0,2⟩,⟨868,[9, 12, 13, 0, 11, 1, 10, 4, 5, 6, 2, 8, 3, 7],[3, 5, 10, 12, 7, 8, 9, 13, 11, 0, 6, 4, 1, 2]⟩),
  (⟨12,96,103,1,1⟩,⟨659,[3, 4, 0, 1, 5, 6, 13, 2, 9, 10, 11, 7, 8, 12],[2, 3, 7, 0, 1, 4, 5, 11, 12, 8, 9, 10, 13, 6]⟩),
  (⟨12,66,103,1,1⟩,⟨1332,[5, 4, 1, 8, 2, 12, 13, 11, 10, 7, 9, 6, 0, 3],[12, 2, 4, 13, 1, 0, 11, 9, 3, 10, 8, 7, 5, 6]⟩),
  (⟨12,6,103,1,1⟩,⟨866,[8, 13, 1, 10, 2, 6, 0, 9, 12, 5, 3, 4, 11, 7],[6, 2, 4, 10, 11, 9, 5, 13, 0, 7, 3, 12, 8, 1]⟩),
  (⟨12,33,103,1,1⟩,⟨1332,[6, 3, 0, 7, 2, 12, 13, 10, 11, 8, 9, 5, 1, 4],[2, 12, 4, 1, 13, 11, 0, 3, 9, 10, 7, 8, 5, 6]⟩),
  (⟨12,5,103,1,1⟩,⟨866,[7, 13, 0, 11, 2, 5, 1, 9, 12, 6, 4, 3, 10, 8],[2, 6, 4, 11, 10, 5, 9, 0, 13, 7, 12, 3, 8, 1]⟩),
  (⟨12,64,103,1,2⟩,⟨811,[4, 5, 10, 0, 13, 14, 12, 11, 9, 6, 2, 7, 8, 1, 3],[3, 13, 10, 14, 0, 1, 9, 11, 12, 8, 2, 7, 6, 4, 5]⟩),
  (⟨12,32,103,1,2⟩,⟨811,[3, 6, 11, 1, 13, 14, 12, 10, 9, 5, 2, 8, 7, 0, 4],[13, 3, 10, 0, 14, 9, 1, 12, 11, 8, 7, 2, 6, 4, 5]⟩),
  (⟨12,4,103,1,2⟩,⟨37,[9, 12, 3, 4, 7, 8, 10, 11, 2, 13, 14, 5, 6, 0, 1],[13, 14, 8, 2, 3, 11, 12, 4, 5, 0, 6, 7, 1, 9, 10]⟩),
  (⟨12,2,103,1,2⟩,⟨1252,[6, 8, 10, 0, 11, 13, 14, 3, 5, 7, 2, 12, 4, 9, 1],[3, 14, 10, 7, 12, 8, 0, 9, 1, 13, 2, 4, 11, 5, 6]⟩),
  (⟨12,1,103,1,2⟩,⟨1252,[5, 7, 11, 1, 10, 13, 14, 4, 6, 8, 2, 12, 3, 9, 0],[14, 3, 10, 12, 7, 0, 8, 1, 9, 13, 4, 2, 11, 5, 6]⟩)]
def path7_939 : List (Audit64.Path (Codec64.parse key7_939).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_939 : Quick64.row (Codec64.parse key7_939).rows (cert7_939.map Prod.fst) path7_939 = true := by decide
theorem pass7_939 : test key7_939 keys8 cert7_939 = true := by decide +kernel
theorem row7_939 : ready key7_939 keys8 := bundle _ _ cert7_939 path7_939 audit7_939 pass7_939
def key7_522 : Key := [0, 1, 1, 131, 0, 4, 0, 7, 1, 131, 132, 1, 131, 132, 135, 0, 8, 1, 131, 132, 135, 136, 0, 4, 5, 6, 0, 9, 10, 11, 1, 8, 11, 0, 4, 7, 12]
def cert7_522 : List (Raw64.Move × Ticket) := [
  (⟨11,256,0,0,0⟩,⟨188,[11, 12, 0, 7, 8, 1, 2, 5, 6, 3, 4, 9, 10],[2, 5, 6, 9, 10, 7, 8, 3, 4, 11, 12, 0, 1]⟩),
  (⟨11,0,0,0,1⟩,⟨676,[12, 3, 8, 7, 5, 6, 0, 4, 13, 9, 11, 10, 1, 2],[6, 12, 13, 1, 7, 4, 5, 3, 2, 9, 11, 10, 0, 8]⟩)]
def path7_522 : List (Audit64.Path (Codec64.parse key7_522).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_522 : Quick64.row (Codec64.parse key7_522).rows (cert7_522.map Prod.fst) path7_522 = true := by decide
theorem pass7_522 : test key7_522 keys8 cert7_522 = true := by decide +kernel
theorem row7_522 : ready key7_522 keys8 := bundle _ _ cert7_522 path7_522 audit7_522 pass7_522
def key7_182 : Key := [0, 0, 1, 1, 132, 0, 5, 0, 5, 8, 1, 4, 8, 1, 4, 9, 1, 5, 132, 133, 0, 6, 0, 7, 13, 0, 4, 13, 14]
def cert7_182 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1047,[1, 8, 5, 6, 12, 0, 7, 9, 10, 11, 2, 3, 4],[5, 0, 10, 11, 12, 2, 3, 6, 1, 7, 8, 9, 4]⟩)]
def path7_182 : List (Audit64.Path (Codec64.parse key7_182).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_182 : Quick64.row (Codec64.parse key7_182).rows (cert7_182.map Prod.fst) path7_182 = true := by decide
theorem pass7_182 : test key7_182 keys8 cert7_182 = true := by decide +kernel
theorem row7_182 : ready key7_182 keys8 := bundle _ _ cert7_182 path7_182 audit7_182 pass7_182
def key7_115 : Key := [0, 0, 1, 0, 1, 5, 132, 0, 4, 7, 8, 0, 4, 5, 1, 10, 132, 134, 0, 7, 0, 5, 6, 7, 1, 12, 1, 12, 1, 4]
def cert7_115 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨844,[6, 13, 12, 8, 4, 10, 11, 3, 5, 9, 1, 7, 0, 2],[12, 10, 13, 7, 4, 8, 0, 11, 3, 9, 5, 6, 2, 1]⟩)]
def path7_115 : List (Audit64.Path (Codec64.parse key7_115).rows) := [⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_115 : Quick64.row (Codec64.parse key7_115).rows (cert7_115.map Prod.fst) path7_115 = true := by decide
theorem pass7_115 : test key7_115 keys8 cert7_115 = true := by decide +kernel
theorem row7_115 : ready key7_115 keys8 := bundle _ _ cert7_115 path7_115 audit7_115 pass7_115
def key7_683 : Key := [1, 0, 0, 5, 0, 6, 1, 1, 0, 7, 0, 4, 7, 10, 0, 6, 8, 9, 1, 5, 0, 5, 10, 13]
def cert7_683 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨184,[7, 9, 1, 3, 2, 4, 5, 0, 11, 6, 10, 8],[7, 2, 4, 3, 5, 6, 9, 0, 11, 1, 10, 8]⟩)]
def path7_683 : List (Audit64.Path (Codec64.parse key7_683).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_683 : Quick64.row (Codec64.parse key7_683).rows (cert7_683.map Prod.fst) path7_683 = true := by decide
theorem pass7_683 : test key7_683 keys8 cert7_683 = true := by decide +kernel
theorem row7_683 : ready key7_683 keys8 := bundle _ _ cert7_683 path7_683 audit7_683 pass7_683
def key7_397 : Key := [0, 0, 4, 1, 5, 1, 5, 132, 0, 0, 8, 1, 9, 132, 133, 1, 9, 132, 133, 136, 0, 4, 1, 8, 0, 6, 12, 0, 4, 8, 12, 1, 14]
def cert7_397 : List (Raw64.Move × Ticket) := [
  (⟨2,512,0,0,0⟩,⟨109,[0, 5, 11, 4, 12, 9, 6, 7, 2, 8, 1, 10, 3],[0, 10, 8, 12, 3, 1, 6, 7, 9, 5, 11, 2, 4]⟩),
  (⟨2,4096,0,0,0⟩,⟨1625,[6, 7, 10, 0, 5, 3, 4, 12, 9, 11, 1, 8, 2],[3, 10, 12, 5, 6, 4, 0, 1, 11, 8, 2, 9, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨995,[8, 6, 7, 3, 10, 0, 13, 2, 4, 5, 11, 12, 1, 9],[5, 12, 7, 3, 8, 9, 1, 2, 0, 13, 4, 10, 11, 6]⟩)]
def path7_397 : List (Audit64.Path (Codec64.parse key7_397).rows) := []
theorem audit7_397 : Quick64.row (Codec64.parse key7_397).rows (cert7_397.map Prod.fst) path7_397 = true := by decide
theorem pass7_397 : test key7_397 keys8 cert7_397 = true := by decide +kernel
theorem row7_397 : ready key7_397 keys8 := bundle _ _ cert7_397 path7_397 audit7_397 pass7_397
def key7_888 : Key := [1, 1, 130, 0, 0, 1, 6, 130, 131, 0, 6, 0, 4, 0, 5, 10, 0, 6, 9, 1, 7, 1, 7, 1, 7, 9, 130, 131, 134, 0, 10, 11, 12]
def cert7_888 : List (Raw64.Move × Ticket) := [
  (⟨11,1024,0,0,0⟩,⟨896,[8, 10, 0, 1, 12, 6, 7, 9, 3, 2, 5, 11, 4],[2, 3, 9, 8, 12, 10, 5, 6, 0, 7, 1, 11, 4]⟩),
  (⟨11,512,0,0,0⟩,⟨896,[8, 9, 0, 1, 12, 6, 7, 10, 3, 2, 5, 11, 4],[2, 3, 9, 8, 12, 10, 5, 6, 0, 1, 7, 11, 4]⟩),
  (⟨11,0,0,0,1⟩,⟨898,[12, 13, 0, 1, 6, 7, 11, 3, 9, 10, 4, 2, 5, 8],[2, 3, 11, 7, 10, 12, 4, 5, 13, 8, 9, 6, 0, 1]⟩)]
def path7_888 : List (Audit64.Path (Codec64.parse key7_888).rows) := []
theorem audit7_888 : Quick64.row (Codec64.parse key7_888).rows (cert7_888.map Prod.fst) path7_888 = true := by decide
theorem pass7_888 : test key7_888 keys8 cert7_888 = true := by decide +kernel
theorem row7_888 : ready key7_888 keys8 := bundle _ _ cert7_888 path7_888 audit7_888 pass7_888
def key7_497 : Key := [0, 1, 1, 1, 4, 131, 1, 131, 133, 0, 5, 6, 0, 5, 1, 9, 131, 133, 134, 0, 0, 4, 10, 0, 4, 11, 13, 0, 8, 10, 12, 1, 12, 131, 133, 134, 137, 1, 12, 131, 133, 134, 137, 142]
def cert7_497 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨263,[6, 5, 3, 9, 14, 8, 2, 10, 12, 13, 0, 11, 4, 7, 1],[10, 14, 6, 2, 12, 1, 0, 13, 5, 3, 7, 11, 8, 9, 4]⟩)]
def path7_497 : List (Audit64.Path (Codec64.parse key7_497).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_497 : Quick64.row (Codec64.parse key7_497).rows (cert7_497.map Prod.fst) path7_497 = true := by decide
theorem pass7_497 : test key7_497 keys8 cert7_497 = true := by decide +kernel
theorem row7_497 : ready key7_497 keys8 := bundle _ _ cert7_497 path7_497 audit7_497 pass7_497
def key7_869 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 8, 13, 0, 5, 12, 0, 7, 12, 14, 0, 6, 13, 15]
def cert7_869 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨333,[7, 8, 2, 4, 6, 5, 10, 13, 11, 12, 9, 14, 1, 3, 0],[14, 12, 2, 13, 3, 5, 4, 0, 1, 10, 6, 8, 9, 7, 11]⟩)]
def path7_869 : List (Audit64.Path (Codec64.parse key7_869).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_869 : Quick64.row (Codec64.parse key7_869).rows (cert7_869.map Prod.fst) path7_869 = true := by decide
theorem pass7_869 : test key7_869 keys8 cert7_869 = true := by decide +kernel
theorem row7_869 : ready key7_869 keys8 := bundle _ _ cert7_869 path7_869 audit7_869 pass7_869
end Joined64
