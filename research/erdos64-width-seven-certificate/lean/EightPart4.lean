import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_13 : Key := [0, 0, 0, 1, 1, 0, 1, 9, 1, 9, 136, 0, 5, 6, 7, 0, 4, 6, 8, 1, 6, 136, 137, 0, 4, 5, 9, 1, 4, 1, 5]
def cert7_13 : List (Raw64.Move × Ticket) := [
  (⟨3,4112,0,0,0⟩,⟨643,[2, 9, 6, 7, 1, 5, 4, 11, 12, 0, 3, 10, 13, 8],[9, 4, 0, 10, 6, 5, 2, 3, 13, 1, 11, 7, 8, 12]⟩),
  (⟨7,4096,88,0,1⟩,⟨864,[1, 14, 3, 8, 0, 13, 5, 10, 7, 9, 4, 11, 12, 6, 2],[4, 0, 14, 2, 10, 6, 13, 8, 3, 9, 7, 11, 12, 5, 1]⟩),
  (⟨7,8192,88,0,1⟩,⟨864,[0, 14, 4, 9, 1, 12, 5, 10, 7, 8, 3, 11, 13, 6, 2],[0, 4, 14, 10, 2, 6, 13, 8, 9, 3, 7, 11, 5, 12, 1]⟩),
  (⟨6,4096,24,0,1⟩,⟨729,[6, 3, 9, 8, 12, 1, 0, 5, 11, 10, 4, 2, 14, 13, 7],[6, 5, 11, 1, 10, 7, 0, 14, 3, 2, 9, 8, 4, 13, 12]⟩),
  (⟨6,8192,24,0,1⟩,⟨729,[6, 4, 8, 9, 13, 0, 1, 5, 11, 10, 3, 2, 14, 12, 7],[5, 6, 11, 10, 1, 7, 0, 14, 2, 3, 9, 8, 13, 4, 12]⟩),
  (⟨4,8192,8,0,1⟩,⟨1049,[2, 10, 8, 9, 13, 4, 5, 6, 7, 0, 11, 14, 12, 1, 3],[9, 13, 0, 14, 5, 6, 7, 8, 2, 3, 1, 10, 12, 4, 11]⟩),
  (⟨3,4096,0,0,1⟩,⟨1322,[4, 3, 14, 12, 13, 9, 2, 11, 5, 6, 7, 8, 10, 0, 1],[13, 14, 6, 1, 0, 8, 9, 10, 11, 5, 12, 7, 3, 4, 2]⟩),
  (⟨3,16,0,0,1⟩,⟨1246,[14, 0, 9, 12, 13, 1, 3, 11, 10, 5, 2, 6, 7, 8, 4],[1, 5, 10, 6, 14, 9, 11, 12, 13, 2, 8, 7, 3, 4, 0]⟩),
  (⟨14,8336,13528,1,0⟩,⟨993,[1, 3, 6, 12, 14, 8, 2, 13, 0, 5, 4, 11, 7, 9, 10],[8, 0, 6, 1, 10, 9, 2, 12, 5, 13, 14, 11, 3, 7, 4]⟩),
  (⟨14,4240,13528,1,0⟩,⟨374,[0, 5, 6, 9, 1, 4, 13, 8, 11, 10, 7, 2, 14, 3, 12],[0, 4, 11, 13, 5, 1, 2, 10, 7, 3, 9, 8, 14, 6, 12]⟩),
  (⟨14,8272,13528,1,0⟩,⟨993,[1, 3, 7, 12, 14, 8, 2, 13, 0, 5, 4, 11, 6, 9, 10],[8, 0, 6, 1, 10, 9, 12, 2, 5, 13, 14, 11, 3, 7, 4]⟩),
  (⟨14,4176,13528,1,0⟩,⟨374,[0, 5, 7, 9, 1, 4, 13, 8, 11, 10, 6, 2, 14, 3, 12],[0, 4, 11, 13, 5, 1, 10, 2, 7, 3, 9, 8, 14, 6, 12]⟩),
  (⟨14,8328,13528,1,0⟩,⟨374,[1, 5, 6, 8, 0, 3, 12, 9, 11, 10, 7, 2, 14, 4, 13],[4, 0, 11, 5, 13, 1, 2, 10, 3, 7, 9, 8, 6, 14, 12]⟩),
  (⟨14,4232,13528,1,0⟩,⟨993,[0, 4, 6, 13, 14, 9, 2, 12, 1, 5, 3, 11, 7, 8, 10],[0, 8, 6, 10, 1, 9, 2, 12, 13, 5, 14, 11, 7, 3, 4]⟩),
  (⟨14,8264,13528,1,0⟩,⟨374,[1, 5, 7, 8, 0, 3, 12, 9, 11, 10, 6, 2, 14, 4, 13],[4, 0, 11, 5, 13, 1, 10, 2, 3, 7, 9, 8, 6, 14, 12]⟩),
  (⟨14,4168,13528,1,0⟩,⟨993,[0, 4, 7, 13, 14, 9, 2, 12, 1, 5, 3, 11, 6, 8, 10],[0, 8, 6, 10, 1, 9, 12, 2, 13, 5, 14, 11, 7, 3, 4]⟩),
  (⟨12,8192,1240,0,1⟩,⟨1633,[6, 7, 8, 0, 12, 9, 2, 3, 11, 13, 10, 5, 14, 4, 1],[3, 14, 6, 7, 13, 11, 0, 1, 2, 5, 10, 8, 4, 9, 12]⟩),
  (⟨10,4096,216,0,1⟩,⟨913,[8, 14, 3, 12, 4, 10, 13, 6, 7, 0, 1, 5, 9, 2, 11],[9, 10, 13, 2, 4, 11, 7, 8, 0, 12, 5, 14, 3, 6, 1]⟩),
  (⟨10,8192,216,0,1⟩,⟨913,[9, 14, 4, 13, 3, 10, 12, 6, 7, 1, 0, 5, 8, 2, 11],[10, 9, 13, 4, 2, 11, 7, 8, 12, 0, 5, 14, 6, 3, 1]⟩)]
def path7_13 : List (Audit64.Path (Codec64.parse key7_13).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_13 : Quick64.row (Codec64.parse key7_13).rows (cert7_13.map Prod.fst) path7_13 = true := by decide
theorem pass7_13 : test key7_13 keys8 cert7_13 = true := by decide +kernel
theorem row7_13 : ready key7_13 keys8 := bundle _ _ cert7_13 path7_13 audit7_13 pass7_13
def key7_580 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 7, 10, 0, 6, 10, 0, 9, 11, 12, 0, 8, 11, 13]
def cert7_580 : List (Raw64.Move × Ticket) := [
  (⟨3,16,6,0,1⟩,⟨633,[8, 3, 5, 12, 0, 11, 2, 6, 1, 7, 9, 10, 4],[4, 8, 6, 1, 12, 2, 7, 9, 0, 10, 11, 5, 3]⟩),
  (⟨2,32,2,0,1⟩,⟨1261,[12, 0, 3, 11, 10, 6, 5, 9, 7, 1, 2, 4, 8],[1, 9, 10, 2, 11, 6, 5, 8, 12, 7, 4, 3, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[4, 12, 13, 5, 10, 7, 8, 2, 3, 6, 0, 9, 11, 1],[10, 13, 7, 8, 0, 3, 9, 5, 6, 11, 4, 12, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[5, 12, 13, 4, 11, 7, 9, 3, 2, 6, 0, 8, 10, 1],[10, 13, 8, 7, 3, 0, 9, 5, 11, 6, 12, 4, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[2, 12, 13, 3, 8, 6, 10, 4, 5, 7, 0, 11, 9, 1],[10, 13, 0, 3, 7, 8, 5, 9, 4, 12, 6, 11, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[3, 12, 13, 2, 9, 6, 11, 5, 4, 7, 0, 10, 8, 1],[10, 13, 3, 0, 8, 7, 5, 9, 12, 4, 11, 6, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1807,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[4, 5, 3, 9, 13, 0, 6, 7, 1, 11, 2, 8, 10, 12],[5, 8, 10, 2, 0, 1, 6, 7, 11, 3, 12, 9, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[5, 4, 2, 8, 13, 0, 6, 7, 1, 10, 3, 9, 11, 12],[5, 8, 2, 10, 1, 0, 6, 7, 3, 11, 9, 12, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[2, 3, 5, 11, 13, 0, 7, 6, 1, 9, 4, 10, 8, 12],[5, 8, 0, 1, 10, 2, 7, 6, 12, 9, 11, 3, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[3, 2, 4, 10, 13, 0, 7, 6, 1, 8, 5, 11, 9, 12],[5, 8, 1, 0, 2, 10, 7, 6, 9, 12, 3, 11, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[2, 4, 1, 7, 0, 12, 5, 6, 11, 8, 3, 13, 14, 10, 9],[4, 2, 0, 10, 1, 6, 7, 3, 9, 14, 13, 8, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[3, 5, 1, 7, 0, 12, 4, 6, 10, 9, 2, 13, 14, 11, 8],[4, 2, 10, 0, 6, 1, 7, 3, 14, 9, 8, 13, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[4, 2, 1, 6, 0, 12, 3, 7, 9, 10, 5, 13, 14, 8, 11],[4, 2, 1, 6, 0, 10, 3, 7, 13, 8, 9, 14, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[5, 3, 1, 6, 0, 12, 2, 7, 8, 11, 4, 13, 14, 9, 10],[4, 2, 6, 1, 10, 0, 3, 7, 8, 13, 14, 9, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1378,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_580 : List (Audit64.Path (Codec64.parse key7_580).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_580 : Quick64.row (Codec64.parse key7_580).rows (cert7_580.map Prod.fst) path7_580 = true := by decide
theorem pass7_580 : test key7_580 keys8 cert7_580 = true := by decide +kernel
theorem row7_580 : ready key7_580 keys8 := bundle _ _ cert7_580 path7_580 audit7_580 pass7_580
def key7_387 : Key := [0, 0, 4, 1, 5, 0, 0, 5, 7, 0, 8, 1, 7, 132, 1, 7, 132, 136, 1, 0, 4, 9, 1, 9, 0, 4, 12, 13]
def cert7_387 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,1⟩,⟨477,[4, 3, 0, 10, 9, 11, 8, 6, 7, 2, 12, 5, 1],[2, 12, 9, 1, 0, 11, 7, 8, 6, 4, 3, 5, 10]⟩),
  (⟨7,0,1476,0,2⟩,⟨1295,[8, 4, 12, 13, 3, 2, 10, 11, 7, 1, 5, 6, 0, 9],[12, 9, 5, 4, 1, 10, 11, 8, 0, 13, 6, 7, 2, 3]⟩),
  (⟨6,0,1476,0,2⟩,⟨1295,[8, 4, 12, 13, 3, 2, 10, 11, 6, 1, 5, 7, 0, 9],[12, 9, 5, 4, 1, 10, 8, 11, 0, 13, 6, 7, 2, 3]⟩),
  (⟨2,0,1476,0,2⟩,⟨285,[11, 1, 12, 13, 3, 9, 2, 6, 7, 10, 8, 5, 0, 4],[12, 1, 6, 4, 13, 11, 7, 8, 10, 5, 9, 0, 2, 3]⟩),
  (⟨12,1152,1476,1,1⟩,⟨325,[12, 9, 8, 2, 13, 0, 3, 5, 4, 10, 1, 11, 6, 7],[5, 10, 3, 6, 8, 7, 12, 13, 2, 1, 9, 11, 0, 4]⟩),
  (⟨12,1088,1476,1,1⟩,⟨325,[12, 9, 8, 2, 13, 0, 3, 5, 4, 10, 1, 11, 7, 6],[5, 10, 3, 6, 8, 7, 13, 12, 2, 1, 9, 11, 0, 4]⟩),
  (⟨12,132,1476,1,1⟩,⟨325,[12, 0, 8, 10, 13, 9, 3, 1, 4, 2, 5, 11, 6, 7],[1, 7, 9, 6, 8, 10, 12, 13, 2, 5, 3, 11, 0, 4]⟩),
  (⟨12,68,1476,1,1⟩,⟨325,[12, 0, 8, 10, 13, 9, 3, 1, 4, 2, 5, 11, 7, 6],[1, 7, 9, 6, 8, 10, 13, 12, 2, 5, 3, 11, 0, 4]⟩),
  (⟨10,0,1476,0,2⟩,⟨285,[11, 5, 12, 13, 3, 0, 10, 6, 7, 2, 8, 1, 9, 4],[5, 11, 9, 4, 13, 1, 7, 8, 10, 12, 6, 0, 2, 3]⟩),
  (⟨8,0,1476,0,2⟩,⟨853,[4, 12, 13, 3, 1, 5, 0, 9, 6, 7, 11, 8, 2, 10],[6, 4, 12, 3, 0, 5, 8, 9, 11, 7, 13, 10, 1, 2]⟩),
  (⟨12,1024,1476,1,2⟩,⟨1881,[2, 6, 7, 8, 10, 3, 0, 5, 9, 4, 12, 13, 14, 11, 1],[6, 14, 0, 5, 9, 7, 1, 2, 3, 8, 4, 13, 10, 11, 12]⟩),
  (⟨12,256,1476,1,2⟩,⟨1499,[13, 14, 4, 1, 5, 8, 11, 6, 7, 3, 12, 2, 10, 0, 9],[13, 3, 11, 9, 2, 4, 7, 8, 5, 14, 12, 6, 10, 0, 1]⟩),
  (⟨12,128,1476,1,2⟩,⟨130,[3, 11, 4, 2, 10, 8, 1, 5, 12, 6, 0, 9, 13, 14, 7],[10, 6, 3, 0, 2, 7, 9, 14, 5, 11, 4, 1, 8, 12, 13]⟩),
  (⟨12,64,1476,1,2⟩,⟨130,[3, 11, 4, 2, 10, 8, 1, 5, 12, 7, 0, 9, 13, 14, 6],[10, 6, 3, 0, 2, 7, 14, 9, 5, 11, 4, 1, 8, 12, 13]⟩),
  (⟨12,4,1476,1,2⟩,⟨1881,[10, 6, 7, 8, 2, 3, 9, 1, 0, 4, 12, 13, 14, 11, 5],[8, 7, 4, 5, 9, 14, 1, 2, 3, 6, 0, 13, 10, 11, 12]⟩)]
def path7_387 : List (Audit64.Path (Codec64.parse key7_387).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_387 : Quick64.row (Codec64.parse key7_387).rows (cert7_387.map Prod.fst) path7_387 = true := by decide
theorem pass7_387 : test key7_387 keys8 cert7_387 = true := by decide +kernel
theorem row7_387 : ready key7_387 keys8 := bundle _ _ cert7_387 path7_387 audit7_387 pass7_387
def key7_487 : Key := [0, 1, 1, 0, 4, 1, 4, 0, 7, 1, 1, 136, 0, 6, 7, 0, 9, 10, 11, 0, 5, 9, 0, 8, 12, 14, 1, 4]
def cert7_487 : List (Raw64.Move × Ticket) := [
  (⟨4,4096,0,0,0⟩,⟨753,[11, 1, 5, 12, 0, 6, 7, 3, 8, 10, 2, 4, 9],[4, 1, 10, 7, 11, 2, 5, 6, 8, 12, 9, 0, 3]⟩),
  (⟨4,64,0,0,0⟩,⟨1548,[1, 2, 8, 0, 9, 5, 7, 6, 10, 3, 11, 12, 4],[3, 0, 1, 9, 12, 5, 7, 6, 2, 4, 8, 10, 11]⟩),
  (⟨4,128,0,0,0⟩,⟨1548,[1, 2, 8, 0, 9, 5, 6, 7, 10, 3, 11, 12, 4],[3, 0, 1, 9, 12, 5, 6, 7, 2, 4, 8, 10, 11]⟩),
  (⟨4,0,0,0,1⟩,⟨704,[10, 2, 4, 9, 11, 5, 8, 13, 3, 6, 7, 0, 1, 12],[11, 12, 1, 8, 2, 5, 9, 10, 6, 3, 0, 4, 13, 7]⟩)]
def path7_487 : List (Audit64.Path (Codec64.parse key7_487).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_487 : Quick64.row (Codec64.parse key7_487).rows (cert7_487.map Prod.fst) path7_487 = true := by decide
theorem pass7_487 : test key7_487 keys8 cert7_487 = true := by decide +kernel
theorem row7_487 : ready key7_487 keys8 := bundle _ _ cert7_487 path7_487 audit7_487 pass7_487
def key7_923 : Key := [1, 1, 130, 0, 4, 5, 0, 1, 130, 131, 1, 7, 130, 131, 134, 1, 0, 8, 0, 10, 1, 11, 130, 131, 134, 0, 10, 11, 12, 0, 6, 7, 0, 7, 12, 15]
def cert7_923 : List (Raw64.Move × Ticket) := [
  (⟨6,32,0,0,0⟩,⟨1560,[5, 9, 7, 0, 1, 6, 4, 3, 8, 12, 10, 2, 11],[3, 4, 11, 7, 6, 0, 5, 2, 8, 1, 10, 12, 9]⟩),
  (⟨6,0,0,0,1⟩,⟨583,[8, 10, 4, 11, 7, 0, 1, 2, 9, 5, 3, 12, 6, 13],[5, 6, 7, 10, 2, 9, 12, 4, 0, 8, 1, 3, 11, 13]⟩)]
def path7_923 : List (Audit64.Path (Codec64.parse key7_923).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_923 : Quick64.row (Codec64.parse key7_923).rows (cert7_923.map Prod.fst) path7_923 = true := by decide
theorem pass7_923 : test key7_923 keys8 cert7_923 = true := by decide +kernel
theorem row7_923 : ready key7_923 keys8 := bundle _ _ cert7_923 path7_923 audit7_923 pass7_923
def key7_930 : Key := [1, 1, 130, 1, 1, 0, 0, 0, 5, 8, 0, 4, 8, 10, 0, 5, 7, 1, 9, 130, 1, 9, 130, 139, 0, 6, 8, 0, 9, 12, 15]
def cert7_930 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨198,[1, 11, 4, 12, 7, 0, 8, 6, 5, 3, 9, 10, 2],[5, 0, 12, 9, 2, 8, 7, 4, 6, 10, 11, 1, 3]⟩),
  (⟨1,0,0,0,1⟩,⟨1317,[13, 11, 2, 5, 4, 8, 0, 7, 3, 6, 1, 12, 9, 10],[6, 10, 2, 8, 4, 3, 9, 7, 5, 12, 13, 1, 11, 0]⟩)]
def path7_930 : List (Audit64.Path (Codec64.parse key7_930).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_930 : Quick64.row (Codec64.parse key7_930).rows (cert7_930.map Prod.fst) path7_930 = true := by decide
theorem pass7_930 : test key7_930 keys8 cert7_930 = true := by decide +kernel
theorem row7_930 : ready key7_930 keys8 := bundle _ _ cert7_930 path7_930 audit7_930 pass7_930
def key7_594 : Key := [1, 0, 0, 0, 1, 7, 130, 1, 1, 6, 134, 0, 9, 10, 1, 130, 134, 136, 0, 4, 6, 7, 1, 5, 134, 0, 5, 7, 11, 0, 5, 6, 12]
def cert7_594 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,0,0,0⟩,⟨788,[12, 5, 2, 1, 9, 7, 4, 8, 6, 11, 10, 3, 0],[12, 3, 2, 11, 6, 1, 8, 5, 7, 4, 10, 9, 0]⟩),
  (⟨6,32,0,0,0⟩,⟨513,[11, 3, 7, 8, 12, 9, 6, 2, 0, 4, 5, 1, 10],[8, 11, 7, 1, 9, 10, 6, 2, 3, 5, 12, 0, 4]⟩),
  (⟨6,0,0,0,1⟩,⟨1138,[10, 9, 6, 0, 4, 13, 3, 7, 1, 5, 2, 8, 11, 12],[3, 8, 10, 6, 4, 9, 2, 7, 11, 1, 0, 12, 13, 5]⟩)]
def path7_594 : List (Audit64.Path (Codec64.parse key7_594).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_594 : Quick64.row (Codec64.parse key7_594).rows (cert7_594.map Prod.fst) path7_594 = true := by decide
theorem pass7_594 : test key7_594 keys8 cert7_594 = true := by decide +kernel
theorem row7_594 : ready key7_594 keys8 := bundle _ _ cert7_594 path7_594 audit7_594 pass7_594
def key7_317 : Key := [0, 0, 4, 0, 5, 1, 1, 6, 133, 1, 4, 1, 133, 134, 0, 7, 0, 6, 11, 1, 12, 0, 4, 5, 0, 8, 10, 11, 1, 14, 133, 134, 136]
def cert7_317 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨185,[0, 7, 11, 10, 9, 13, 12, 1, 4, 8, 3, 6, 2, 5],[0, 7, 12, 10, 8, 13, 11, 1, 9, 4, 3, 2, 6, 5]⟩)]
def path7_317 : List (Audit64.Path (Codec64.parse key7_317).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_317 : Quick64.row (Codec64.parse key7_317).rows (cert7_317.map Prod.fst) path7_317 = true := by decide
theorem pass7_317 : test key7_317 keys8 cert7_317 = true := by decide +kernel
theorem row7_317 : ready key7_317 keys8 := bundle _ _ cert7_317 path7_317 audit7_317 pass7_317
def key7_772 : Key := [1, 0, 4, 1, 130, 1, 130, 132, 0, 5, 1, 8, 132, 133, 0, 0, 5, 0, 10, 11, 0, 9, 10, 12, 0, 6, 7, 10, 1, 11, 130, 132, 133, 135, 1, 8]
def cert7_772 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1727,[2, 3, 10, 1, 7, 6, 9, 13, 11, 0, 5, 8, 12, 4],[9, 3, 0, 1, 13, 10, 5, 4, 11, 6, 2, 8, 12, 7]⟩)]
def path7_772 : List (Audit64.Path (Codec64.parse key7_772).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_772 : Quick64.row (Codec64.parse key7_772).rows (cert7_772.map Prod.fst) path7_772 = true := by decide
theorem pass7_772 : test key7_772 keys8 cert7_772 = true := by decide +kernel
theorem row7_772 : ready key7_772 keys8 := bundle _ _ cert7_772 path7_772 audit7_772 pass7_772
def key7_272 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 6, 1, 5, 6, 133, 134, 135, 136, 1, 4, 6, 133, 134, 135, 136, 138, 0, 0, 9, 10, 14, 0, 7, 8, 14, 0, 4, 5, 14]
def cert7_272 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨1274,[9, 1, 7, 0, 2, 8, 11, 12, 10, 13, 3, 4, 5, 6],[3, 1, 4, 10, 11, 12, 13, 2, 5, 0, 8, 6, 7, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨1168,[9, 10, 0, 11, 12, 8, 7, 14, 2, 1, 3, 4, 5, 6, 13],[2, 9, 8, 10, 11, 12, 13, 6, 5, 0, 1, 3, 4, 14, 7]⟩)]
def path7_272 : List (Audit64.Path (Codec64.parse key7_272).rows) := []
theorem audit7_272 : Quick64.row (Codec64.parse key7_272).rows (cert7_272.map Prod.fst) path7_272 = true := by decide
theorem pass7_272 : test key7_272 keys8 cert7_272 = true := by decide +kernel
theorem row7_272 : ready key7_272 keys8 := bundle _ _ cert7_272 path7_272 audit7_272 pass7_272
def key7_782 : Key := [1, 1, 0, 0, 4, 0, 6, 7, 1, 130, 1, 130, 135, 0, 6, 8, 0, 7, 1, 6, 130, 135, 136, 1, 11, 12, 130, 135, 136, 139, 0, 5, 12, 0, 9, 10, 15]
def cert7_782 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1780,[5, 6, 0, 10, 9, 8, 3, 4, 12, 11, 13, 1, 7, 2],[2, 11, 13, 6, 7, 0, 1, 12, 5, 4, 3, 9, 8, 10]⟩)]
def path7_782 : List (Audit64.Path (Codec64.parse key7_782).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_782 : Quick64.row (Codec64.parse key7_782).rows (cert7_782.map Prod.fst) path7_782 = true := by decide
theorem pass7_782 : test key7_782 keys8 cert7_782 = true := by decide +kernel
theorem row7_782 : ready key7_782 keys8 := bundle _ _ cert7_782 path7_782 audit7_782 pass7_782
def key7_314 : Key := [0, 0, 4, 0, 5, 0, 6, 1, 7, 0, 6, 1, 9, 134, 0, 4, 9, 1, 7, 11, 134, 136, 0, 4, 8, 1, 13, 134, 136, 138, 1, 5, 134, 136, 138, 140]
def cert7_314 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1336,[10, 3, 6, 2, 9, 11, 0, 12, 5, 1, 4, 8, 7],[6, 9, 3, 1, 10, 8, 2, 12, 11, 4, 0, 5, 7]⟩)]
def path7_314 : List (Audit64.Path (Codec64.parse key7_314).rows) := []
theorem audit7_314 : Quick64.row (Codec64.parse key7_314).rows (cert7_314.map Prod.fst) path7_314 = true := by decide
theorem pass7_314 : test key7_314 keys8 cert7_314 = true := by decide +kernel
theorem row7_314 : ready key7_314 keys8 := bundle _ _ cert7_314 path7_314 audit7_314 pass7_314
end Joined64
