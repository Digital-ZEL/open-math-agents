import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_822 : Key := [1, 1, 1, 0, 0, 7, 0, 7, 1, 1, 136, 0, 6, 0, 7, 10, 11, 0, 4, 9, 12, 0, 5, 8, 12, 1, 8, 1, 9]
def cert7_822 : List (Raw64.Move × Ticket) := [
  (⟨2,4160,3,0,0⟩,⟨1616,[0, 12, 8, 5, 9, 10, 6, 13, 4, 11, 3, 7, 2, 1],[0, 13, 12, 10, 8, 3, 6, 11, 2, 4, 5, 9, 1, 7]⟩),
  (⟨2,8256,3,0,0⟩,⟨1616,[1, 13, 8, 4, 9, 11, 6, 12, 5, 10, 3, 7, 2, 0],[13, 0, 12, 10, 3, 8, 6, 11, 2, 4, 9, 5, 7, 1]⟩),
  (⟨2,4224,3,0,0⟩,⟨1616,[0, 12, 8, 5, 9, 10, 7, 13, 4, 11, 3, 6, 2, 1],[0, 13, 12, 10, 8, 3, 11, 6, 2, 4, 5, 9, 1, 7]⟩),
  (⟨2,8320,3,0,0⟩,⟨1616,[1, 13, 8, 4, 9, 11, 7, 12, 5, 10, 3, 6, 2, 0],[13, 0, 12, 10, 3, 8, 11, 6, 2, 4, 9, 5, 7, 1]⟩),
  (⟨0,4098,0,0,0⟩,⟨597,[11, 8, 13, 10, 4, 6, 7, 1, 5, 3, 9, 0, 2, 12],[11, 7, 12, 9, 4, 8, 5, 6, 1, 10, 3, 0, 13, 2]⟩),
  (⟨7,4096,71,0,1⟩,⟨786,[3, 13, 4, 7, 0, 2, 6, 12, 5, 8, 1, 11, 14, 10, 9],[4, 10, 5, 0, 2, 8, 6, 3, 9, 14, 13, 11, 7, 1, 12]⟩),
  (⟨7,8192,71,0,1⟩,⟨786,[3, 12, 5, 7, 1, 2, 6, 13, 4, 8, 0, 10, 14, 11, 9],[10, 4, 5, 0, 8, 2, 6, 3, 9, 14, 11, 13, 1, 7, 12]⟩),
  (⟨6,4096,7,0,1⟩,⟨653,[4, 11, 0, 7, 12, 9, 1, 5, 8, 13, 2, 3, 14, 6, 10],[2, 6, 10, 11, 0, 7, 13, 3, 8, 5, 14, 1, 4, 9, 12]⟩),
  (⟨6,8192,7,0,1⟩,⟨653,[5, 10, 1, 7, 13, 9, 0, 4, 8, 12, 2, 3, 14, 6, 11],[6, 2, 10, 11, 7, 0, 13, 3, 8, 5, 1, 14, 9, 4, 12]⟩),
  (⟨2,4096,3,0,1⟩,⟨1609,[14, 1, 12, 11, 13, 4, 8, 5, 3, 10, 6, 7, 2, 0, 9],[13, 1, 12, 8, 5, 7, 10, 11, 6, 14, 9, 3, 2, 4, 0]⟩),
  (⟨2,8192,3,0,1⟩,⟨1609,[14, 0, 13, 10, 12, 5, 8, 4, 3, 11, 6, 7, 2, 1, 9],[1, 13, 12, 8, 7, 5, 10, 11, 6, 14, 3, 9, 4, 2, 0]⟩),
  (⟨2,64,3,0,1⟩,⟨1591,[12, 13, 7, 6, 8, 14, 0, 1, 4, 5, 9, 2, 10, 11, 3],[6, 7, 11, 14, 8, 9, 3, 2, 4, 10, 12, 13, 0, 1, 5]⟩),
  (⟨2,128,3,0,1⟩,⟨1591,[12, 13, 6, 7, 8, 14, 0, 1, 4, 5, 9, 2, 10, 11, 3],[6, 7, 11, 14, 8, 9, 2, 3, 4, 10, 12, 13, 0, 1, 5]⟩),
  (⟨1,8192,1,0,1⟩,⟨511,[3, 5, 9, 12, 8, 6, 7, 11, 1, 2, 0, 13, 10, 14, 4],[10, 8, 9, 0, 14, 1, 5, 6, 4, 2, 12, 7, 3, 11, 13]⟩),
  (⟨0,4096,0,0,1⟩,⟨709,[4, 1, 9, 8, 14, 2, 3, 5, 13, 10, 0, 11, 6, 7, 12],[10, 1, 5, 6, 0, 7, 12, 13, 3, 2, 9, 11, 14, 8, 4]⟩),
  (⟨0,2,0,0,1⟩,⟨1237,[13, 11, 4, 2, 6, 7, 0, 3, 8, 1, 12, 14, 10, 9, 5],[6, 9, 3, 7, 2, 14, 4, 5, 8, 13, 12, 1, 10, 0, 11]⟩),
  (⟨14,8322,12487,1,0⟩,⟨993,[5, 0, 6, 12, 14, 10, 8, 13, 4, 9, 1, 3, 7, 11, 2],[1, 10, 14, 11, 8, 0, 2, 12, 6, 9, 5, 13, 3, 7, 4]⟩),
  (⟨14,4226,12487,1,0⟩,⟨374,[4, 9, 6, 11, 5, 1, 13, 10, 3, 2, 7, 8, 14, 0, 12],[13, 5, 9, 8, 0, 4, 2, 10, 11, 1, 7, 3, 14, 6, 12]⟩),
  (⟨14,8258,12487,1,0⟩,⟨993,[5, 0, 7, 12, 14, 10, 8, 13, 4, 9, 1, 3, 6, 11, 2],[1, 10, 14, 11, 8, 0, 12, 2, 6, 9, 5, 13, 3, 7, 4]⟩),
  (⟨14,4162,12487,1,0⟩,⟨374,[4, 9, 7, 11, 5, 1, 13, 10, 3, 2, 6, 8, 14, 0, 12],[13, 5, 9, 8, 0, 4, 10, 2, 11, 1, 7, 3, 14, 6, 12]⟩),
  (⟨14,8321,12487,1,0⟩,⟨374,[5, 9, 6, 10, 4, 0, 12, 11, 3, 2, 7, 8, 14, 1, 13],[5, 13, 9, 8, 4, 0, 2, 10, 11, 1, 3, 7, 6, 14, 12]⟩),
  (⟨14,4225,12487,1,0⟩,⟨993,[4, 1, 6, 13, 14, 11, 8, 12, 5, 9, 0, 3, 7, 10, 2],[10, 1, 14, 11, 0, 8, 2, 12, 6, 9, 13, 5, 7, 3, 4]⟩),
  (⟨14,8257,12487,1,0⟩,⟨374,[5, 9, 7, 10, 4, 0, 12, 11, 3, 2, 6, 8, 14, 1, 13],[5, 13, 9, 8, 4, 0, 10, 2, 11, 1, 3, 7, 6, 14, 12]⟩),
  (⟨14,4161,12487,1,0⟩,⟨993,[4, 1, 7, 13, 14, 11, 8, 12, 5, 9, 0, 3, 6, 10, 2],[10, 1, 14, 11, 0, 8, 12, 2, 6, 9, 13, 5, 7, 3, 4]⟩),
  (⟨12,8192,199,0,1⟩,⟨1633,[6, 7, 10, 4, 12, 11, 8, 0, 3, 13, 2, 9, 14, 1, 5],[7, 13, 10, 8, 3, 14, 0, 1, 6, 11, 2, 5, 4, 9, 12]⟩)]
def path7_822 : List (Audit64.Path (Codec64.parse key7_822).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_822 : Quick64.row (Codec64.parse key7_822).rows (cert7_822.map Prod.fst) path7_822 = true := by decide
theorem pass7_822 : test key7_822 keys8 cert7_822 = true := by decide +kernel
theorem row7_822 : ready key7_822 keys8 := bundle _ _ cert7_822 path7_822 audit7_822 pass7_822
def key7_470 : Key := [0, 1, 1, 0, 0, 1, 7, 1, 7, 135, 0, 6, 8, 0, 5, 8, 11, 1, 4, 0, 4, 8, 0, 4, 7, 14]
def cert7_470 : List (Raw64.Move × Ticket) := [
  (⟨6,512,38,0,1⟩,⟨47,[6, 11, 4, 7, 8, 12, 5, 3, 10, 9, 1, 2, 0],[12, 10, 11, 7, 2, 6, 0, 3, 4, 9, 8, 1, 5]⟩),
  (⟨5,512,6,0,1⟩,⟨1276,[9, 4, 12, 5, 6, 11, 7, 8, 10, 3, 1, 2, 0],[12, 10, 11, 9, 1, 3, 4, 6, 7, 0, 8, 5, 2]⟩),
  (⟨6,0,614,0,2⟩,⟨863,[3, 12, 13, 6, 5, 1, 2, 10, 7, 8, 9, 0, 11, 4],[11, 5, 6, 0, 13, 4, 3, 8, 9, 10, 7, 12, 1, 2]⟩),
  (⟨5,0,614,0,2⟩,⟨863,[3, 12, 13, 5, 6, 1, 2, 10, 7, 8, 9, 0, 11, 4],[11, 5, 6, 0, 13, 3, 4, 8, 9, 10, 7, 12, 1, 2]⟩),
  (⟨2,0,614,0,2⟩,⟨245,[11, 2, 9, 4, 3, 0, 7, 5, 6, 8, 1, 10, 12, 13],[5, 10, 1, 4, 3, 7, 8, 6, 9, 2, 11, 0, 12, 13]⟩),
  (⟨1,0,614,0,2⟩,⟨245,[11, 1, 9, 4, 3, 0, 8, 5, 6, 7, 2, 10, 12, 13],[5, 1, 10, 4, 3, 7, 8, 9, 6, 2, 11, 0, 12, 13]⟩),
  (⟨12,576,614,1,1⟩,⟨1762,[1, 2, 5, 4, 0, 13, 10, 7, 8, 11, 6, 9, 3, 12],[4, 0, 1, 12, 3, 2, 10, 7, 8, 11, 6, 9, 13, 5]⟩),
  (⟨12,544,614,1,1⟩,⟨1762,[1, 2, 6, 4, 0, 13, 10, 7, 8, 11, 5, 9, 3, 12],[4, 0, 1, 12, 3, 10, 2, 7, 8, 11, 6, 9, 13, 5]⟩),
  (⟨12,6,614,1,1⟩,⟨1067,[12, 1, 2, 11, 7, 8, 3, 4, 5, 6, 10, 0, 9, 13],[11, 1, 2, 6, 7, 8, 9, 4, 5, 12, 10, 3, 0, 13]⟩),
  (⟨9,0,614,0,2⟩,⟨926,[0, 1, 2, 3, 10, 12, 13, 5, 6, 11, 9, 7, 8, 4],[0, 1, 2, 3, 13, 7, 8, 11, 12, 10, 4, 9, 5, 6]⟩),
  (⟨12,512,614,1,2⟩,⟨796,[10, 9, 11, 3, 13, 14, 1, 2, 4, 0, 7, 8, 12, 5, 6],[9, 6, 7, 3, 8, 13, 14, 10, 11, 1, 0, 2, 12, 4, 5]⟩),
  (⟨12,64,614,1,2⟩,⟨916,[0, 6, 9, 10, 1, 2, 13, 14, 4, 5, 7, 8, 3, 12, 11],[0, 4, 5, 12, 8, 9, 1, 10, 11, 2, 3, 14, 13, 6, 7]⟩),
  (⟨12,32,614,1,2⟩,⟨916,[0, 5, 9, 10, 1, 2, 13, 14, 4, 6, 7, 8, 3, 12, 11],[0, 4, 5, 12, 8, 1, 9, 10, 11, 2, 3, 14, 13, 6, 7]⟩),
  (⟨12,4,614,1,2⟩,⟨2,[8, 10, 3, 12, 1, 9, 4, 2, 7, 5, 6, 13, 14, 11, 0],[14, 4, 7, 2, 6, 9, 10, 8, 0, 5, 1, 13, 3, 11, 12]⟩),
  (⟨12,2,614,1,2⟩,⟨2,[7, 10, 3, 12, 2, 9, 4, 1, 8, 5, 6, 13, 14, 11, 0],[14, 7, 4, 2, 6, 9, 10, 0, 8, 5, 1, 13, 3, 11, 12]⟩)]
def path7_470 : List (Audit64.Path (Codec64.parse key7_470).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_470 : Quick64.row (Codec64.parse key7_470).rows (cert7_470.map Prod.fst) path7_470 = true := by decide
theorem pass7_470 : test key7_470 keys8 cert7_470 = true := by decide +kernel
theorem row7_470 : ready key7_470 keys8 := bundle _ _ cert7_470 path7_470 audit7_470 pass7_470
def key7_520 : Key := [0, 1, 1, 131, 0, 4, 0, 7, 1, 0, 4, 7, 9, 1, 4, 131, 132, 135, 0, 8, 1, 0, 8, 12, 13, 0, 5, 6, 12]
def cert7_520 : List (Raw64.Move × Ticket) := [
  (⟨2,512,2,0,1⟩,⟨630,[4, 8, 9, 5, 7, 12, 11, 2, 3, 0, 6, 1, 10],[9, 11, 7, 8, 0, 3, 10, 4, 1, 2, 12, 6, 5]⟩),
  (⟨1,512,0,0,1⟩,⟨952,[4, 5, 7, 8, 12, 10, 3, 0, 2, 11, 1, 9, 6],[7, 10, 8, 6, 0, 1, 12, 2, 3, 11, 5, 9, 4]⟩),
  (⟨7,0,678,0,2⟩,⟨245,[8, 7, 9, 3, 11, 10, 0, 1, 2, 6, 5, 4, 12, 13],[6, 7, 8, 3, 11, 10, 9, 1, 0, 2, 5, 4, 12, 13]⟩),
  (⟨5,0,678,0,2⟩,⟨245,[8, 5, 9, 3, 11, 10, 6, 1, 2, 0, 7, 4, 12, 13],[9, 7, 8, 3, 11, 1, 6, 10, 0, 2, 5, 4, 12, 13]⟩),
  (⟨2,0,678,0,2⟩,⟨863,[11, 12, 13, 2, 1, 5, 7, 4, 0, 6, 9, 10, 8, 3],[8, 4, 3, 13, 7, 5, 9, 6, 12, 10, 11, 0, 1, 2]⟩),
  (⟨1,0,678,0,2⟩,⟨863,[11, 12, 13, 1, 2, 5, 7, 4, 0, 6, 9, 10, 8, 3],[8, 3, 4, 13, 7, 5, 9, 6, 12, 10, 11, 0, 1, 2]⟩),
  (⟨12,160,678,1,1⟩,⟨1067,[12, 5, 7, 8, 0, 6, 11, 3, 1, 2, 4, 10, 9, 13],[4, 8, 9, 7, 10, 1, 5, 2, 3, 12, 11, 6, 0, 13]⟩),
  (⟨12,516,678,1,1⟩,⟨1762,[5, 7, 1, 3, 10, 13, 4, 0, 6, 8, 2, 9, 11, 12],[7, 2, 10, 3, 6, 0, 8, 1, 9, 11, 4, 12, 13, 5]⟩),
  (⟨12,514,678,1,1⟩,⟨1762,[5, 7, 2, 3, 10, 13, 4, 0, 6, 8, 1, 9, 11, 12],[7, 10, 2, 3, 6, 0, 8, 1, 9, 11, 4, 12, 13, 5]⟩),
  (⟨9,0,678,0,2⟩,⟨926,[10, 5, 7, 11, 4, 12, 13, 1, 2, 8, 9, 0, 6, 3],[11, 7, 8, 13, 4, 1, 12, 2, 9, 10, 0, 3, 5, 6]⟩),
  (⟨12,512,678,1,2⟩,⟨796,[4, 9, 8, 11, 13, 14, 5, 7, 3, 10, 0, 6, 12, 1, 2],[10, 13, 14, 8, 0, 6, 11, 7, 2, 1, 9, 3, 12, 4, 5]⟩),
  (⟨12,128,678,1,2⟩,⟨2,[6, 4, 11, 12, 5, 9, 3, 7, 0, 1, 2, 13, 14, 8, 10],[8, 9, 10, 6, 1, 4, 0, 7, 13, 5, 14, 2, 3, 11, 12]⟩),
  (⟨12,32,678,1,2⟩,⟨2,[0, 4, 11, 12, 7, 9, 3, 5, 6, 1, 2, 13, 14, 8, 10],[0, 9, 10, 6, 1, 7, 8, 4, 13, 5, 14, 2, 3, 11, 12]⟩),
  (⟨12,4,678,1,2⟩,⟨916,[10, 2, 9, 4, 5, 7, 13, 14, 3, 1, 0, 6, 11, 12, 8],[10, 9, 1, 8, 3, 4, 11, 5, 14, 2, 0, 12, 13, 6, 7]⟩),
  (⟨12,2,678,1,2⟩,⟨916,[10, 1, 9, 4, 5, 7, 13, 14, 3, 2, 0, 6, 11, 12, 8],[10, 1, 9, 8, 3, 4, 11, 5, 14, 2, 0, 12, 13, 6, 7]⟩)]
def path7_520 : List (Audit64.Path (Codec64.parse key7_520).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_520 : Quick64.row (Codec64.parse key7_520).rows (cert7_520.map Prod.fst) path7_520 = true := by decide
theorem pass7_520 : test key7_520 keys8 cert7_520 = true := by decide +kernel
theorem row7_520 : ready key7_520 keys8 := bundle _ _ cert7_520 path7_520 audit7_520 pass7_520
def key7_515 : Key := [0, 1, 1, 131, 0, 1, 4, 1, 131, 132, 1, 131, 132, 135, 0, 5, 6, 0, 11, 0, 4, 7, 8, 1, 7, 0, 4, 9, 12, 0, 7, 10, 12]
def cert7_515 : List (Raw64.Move × Ticket) := [
  (⟨4,64,0,0,0⟩,⟨1654,[1, 2, 9, 11, 6, 7, 12, 4, 0, 3, 10, 8, 5],[8, 0, 1, 9, 7, 12, 4, 5, 11, 2, 10, 3, 6]⟩),
  (⟨4,0,0,0,1⟩,⟨1638,[1, 2, 8, 9, 0, 6, 13, 4, 3, 12, 11, 7, 5, 10],[4, 0, 1, 8, 7, 12, 5, 11, 2, 3, 13, 10, 9, 6]⟩)]
def path7_515 : List (Audit64.Path (Codec64.parse key7_515).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_515 : Quick64.row (Codec64.parse key7_515).rows (cert7_515.map Prod.fst) path7_515 = true := by decide
theorem pass7_515 : test key7_515 keys8 cert7_515 = true := by decide +kernel
theorem row7_515 : ready key7_515 keys8 := bundle _ _ cert7_515 path7_515 audit7_515 pass7_515
def key7_157 : Key := [0, 0, 1, 1, 1, 133, 0, 4, 1, 5, 0, 6, 9, 0, 7, 8, 1, 4, 9, 0, 4, 5, 6, 0, 5, 11, 12]
def cert7_157 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨753,[10, 6, 11, 9, 5, 3, 4, 7, 2, 1, 12, 0, 8],[11, 9, 8, 5, 6, 4, 1, 7, 12, 3, 0, 2, 10]⟩)]
def path7_157 : List (Audit64.Path (Codec64.parse key7_157).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_157 : Quick64.row (Codec64.parse key7_157).rows (cert7_157.map Prod.fst) path7_157 = true := by decide
theorem pass7_157 : test key7_157 keys8 cert7_157 = true := by decide +kernel
theorem row7_157 : ready key7_157 keys8 := bundle _ _ cert7_157 path7_157 audit7_157 pass7_157
def key7_110 : Key := [0, 0, 1, 0, 0, 5, 7, 1, 7, 0, 4, 7, 8, 0, 4, 5, 1, 11, 0, 5, 6, 1, 4, 13]
def cert7_110 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨205,[7, 3, 4, 6, 2, 11, 0, 1, 5, 8, 9, 10],[6, 7, 4, 1, 2, 8, 3, 0, 9, 10, 11, 5]⟩)]
def path7_110 : List (Audit64.Path (Codec64.parse key7_110).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_110 : Quick64.row (Codec64.parse key7_110).rows (cert7_110.map Prod.fst) path7_110 = true := by decide
theorem pass7_110 : test key7_110 keys8 cert7_110 = true := by decide +kernel
theorem row7_110 : ready key7_110 keys8 := bundle _ _ cert7_110 path7_110 audit7_110 pass7_110
def key7_630 : Key := [1, 0, 0, 1, 6, 0, 6, 7, 0, 4, 8, 0, 5, 6, 0, 5, 9, 10, 0, 5, 1, 12, 1, 12, 139]
def cert7_630 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨214,[8, 5, 4, 2, 6, 7, 1, 3, 9, 10, 0, 11],[10, 6, 3, 7, 2, 1, 4, 5, 0, 8, 9, 11]⟩)]
def path7_630 : List (Audit64.Path (Codec64.parse key7_630).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_630 : Quick64.row (Codec64.parse key7_630).rows (cert7_630.map Prod.fst) path7_630 = true := by decide
theorem pass7_630 : test key7_630 keys8 cert7_630 = true := by decide +kernel
theorem row7_630 : ready key7_630 keys8 := bundle _ _ cert7_630 path7_630 audit7_630 pass7_630
def key7_389 : Key := [0, 0, 4, 1, 5, 0, 4, 1, 1, 134, 1, 134, 135, 0, 8, 0, 4, 7, 1, 7, 134, 135, 136, 0, 5, 11, 13, 1, 11, 134, 135, 136, 0, 9, 10, 12]
def cert7_389 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1011,[8, 4, 11, 5, 6, 12, 7, 1, 9, 2, 13, 10, 0, 3],[12, 7, 9, 13, 1, 3, 4, 6, 0, 8, 11, 2, 5, 10]⟩)]
def path7_389 : List (Audit64.Path (Codec64.parse key7_389).rows) := [⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_389 : Quick64.row (Codec64.parse key7_389).rows (cert7_389.map Prod.fst) path7_389 = true := by decide
theorem pass7_389 : test key7_389 keys8 cert7_389 = true := by decide +kernel
theorem row7_389 : ready key7_389 keys8 := bundle _ _ cert7_389 path7_389 audit7_389 pass7_389
def key7_832 : Key := [1, 1, 1, 130, 1, 130, 131, 132, 0, 0, 7, 8, 0, 5, 1, 130, 132, 133, 1, 8, 0, 6, 10, 0, 4, 8, 10, 0, 11, 13, 0, 4, 9, 15]
def cert7_832 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1137,[3, 4, 0, 8, 2, 10, 1, 13, 5, 11, 9, 7, 6, 12],[2, 6, 4, 0, 1, 8, 12, 11, 3, 10, 5, 9, 13, 7]⟩)]
def path7_832 : List (Audit64.Path (Codec64.parse key7_832).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_832 : Quick64.row (Codec64.parse key7_832).rows (cert7_832.map Prod.fst) path7_832 = true := by decide
theorem pass7_832 : test key7_832 keys8 cert7_832 = true := by decide +kernel
theorem row7_832 : ready key7_832 keys8 := bundle _ _ cert7_832 path7_832 audit7_832 pass7_832
def key7_491 : Key := [0, 1, 1, 0, 4, 6, 0, 4, 5, 0, 1, 9, 132, 1, 9, 132, 136, 1, 132, 136, 137, 0, 9, 0, 6, 8, 13, 0, 4, 7, 12, 1, 13, 132, 136, 137, 138]
def cert7_491 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1466,[1, 13, 9, 0, 3, 12, 8, 2, 4, 5, 11, 10, 6, 7],[3, 0, 7, 4, 8, 9, 12, 13, 6, 2, 11, 10, 5, 1]⟩)]
def path7_491 : List (Audit64.Path (Codec64.parse key7_491).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_491 : Quick64.row (Codec64.parse key7_491).rows (cert7_491.map Prod.fst) path7_491 = true := by decide
theorem pass7_491 : test key7_491 keys8 cert7_491 = true := by decide +kernel
theorem row7_491 : ready key7_491 keys8 := bundle _ _ cert7_491 path7_491 audit7_491 pass7_491
def key7_867 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 7, 13, 0, 8, 12, 0, 6, 13, 15, 0, 5, 12, 14]
def cert7_867 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨334,[7, 8, 2, 3, 6, 5, 10, 12, 11, 13, 9, 14, 1, 4, 0],[14, 12, 2, 3, 13, 5, 4, 0, 1, 10, 6, 8, 7, 9, 11]⟩)]
def path7_867 : List (Audit64.Path (Codec64.parse key7_867).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_867 : Quick64.row (Codec64.parse key7_867).rows (cert7_867.map Prod.fst) path7_867 = true := by decide
theorem pass7_867 : test key7_867 keys8 cert7_867 = true := by decide +kernel
theorem row7_867 : ready key7_867 keys8 := bundle _ _ cert7_867 path7_867 audit7_867 pass7_867
end Joined64
