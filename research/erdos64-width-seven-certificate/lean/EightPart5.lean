import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_14 : Key := [0, 0, 0, 1, 1, 0, 1, 9, 1, 9, 136, 0, 5, 6, 8, 0, 4, 6, 7, 1, 6, 136, 137, 0, 4, 5, 9, 1, 4, 1, 5]
def cert7_14 : List (Raw64.Move × Ticket) := [
  (⟨3,8208,0,0,0⟩,⟨643,[2, 8, 6, 7, 0, 5, 4, 11, 13, 1, 3, 10, 12, 9],[4, 9, 0, 10, 6, 5, 2, 3, 1, 13, 11, 7, 12, 8]⟩),
  (⟨7,4096,88,0,1⟩,⟨864,[1, 14, 4, 8, 0, 13, 5, 10, 7, 9, 3, 11, 12, 6, 2],[4, 0, 14, 10, 2, 6, 13, 8, 3, 9, 7, 11, 12, 5, 1]⟩),
  (⟨7,8192,88,0,1⟩,⟨864,[0, 14, 3, 9, 1, 12, 5, 10, 7, 8, 4, 11, 13, 6, 2],[0, 4, 14, 2, 10, 6, 13, 8, 9, 3, 7, 11, 5, 12, 1]⟩),
  (⟨6,4096,24,0,1⟩,⟨729,[6, 4, 9, 8, 12, 1, 0, 5, 11, 10, 3, 2, 14, 13, 7],[6, 5, 11, 10, 1, 7, 0, 14, 3, 2, 9, 8, 4, 13, 12]⟩),
  (⟨6,8192,24,0,1⟩,⟨729,[6, 3, 8, 9, 13, 0, 1, 5, 11, 10, 4, 2, 14, 12, 7],[5, 6, 11, 1, 10, 7, 0, 14, 2, 3, 9, 8, 13, 4, 12]⟩),
  (⟨4,4096,8,0,1⟩,⟨1049,[2, 10, 9, 8, 12, 4, 5, 6, 7, 1, 11, 14, 13, 0, 3],[13, 9, 0, 14, 5, 6, 7, 8, 3, 2, 1, 10, 4, 12, 11]⟩),
  (⟨3,8192,0,0,1⟩,⟨1322,[4, 3, 14, 13, 12, 8, 2, 11, 5, 6, 7, 9, 10, 1, 0],[14, 13, 6, 1, 0, 8, 9, 10, 5, 11, 12, 7, 4, 3, 2]⟩),
  (⟨3,16,0,0,1⟩,⟨1246,[14, 1, 8, 13, 12, 0, 3, 11, 10, 5, 2, 6, 7, 9, 4],[5, 1, 10, 6, 14, 9, 11, 12, 2, 13, 8, 7, 4, 3, 0]⟩),
  (⟨14,8336,13528,1,0⟩,⟨374,[1, 5, 6, 8, 0, 4, 12, 9, 11, 10, 7, 2, 14, 3, 13],[4, 0, 11, 13, 5, 1, 2, 10, 3, 7, 9, 8, 6, 14, 12]⟩),
  (⟨14,4240,13528,1,0⟩,⟨993,[0, 3, 6, 13, 14, 9, 2, 12, 1, 5, 4, 11, 7, 8, 10],[0, 8, 6, 1, 10, 9, 2, 12, 13, 5, 14, 11, 7, 3, 4]⟩),
  (⟨14,8272,13528,1,0⟩,⟨374,[1, 5, 7, 8, 0, 4, 12, 9, 11, 10, 6, 2, 14, 3, 13],[4, 0, 11, 13, 5, 1, 10, 2, 3, 7, 9, 8, 6, 14, 12]⟩),
  (⟨14,4176,13528,1,0⟩,⟨993,[0, 3, 7, 13, 14, 9, 2, 12, 1, 5, 4, 11, 6, 8, 10],[0, 8, 6, 1, 10, 9, 12, 2, 13, 5, 14, 11, 7, 3, 4]⟩),
  (⟨14,8328,13528,1,0⟩,⟨993,[1, 4, 6, 12, 14, 8, 2, 13, 0, 5, 3, 11, 7, 9, 10],[8, 0, 6, 10, 1, 9, 2, 12, 5, 13, 14, 11, 3, 7, 4]⟩),
  (⟨14,4232,13528,1,0⟩,⟨374,[0, 5, 6, 9, 1, 3, 13, 8, 11, 10, 7, 2, 14, 4, 12],[0, 4, 11, 5, 13, 1, 2, 10, 7, 3, 9, 8, 14, 6, 12]⟩),
  (⟨14,8264,13528,1,0⟩,⟨993,[1, 4, 7, 12, 14, 8, 2, 13, 0, 5, 3, 11, 6, 9, 10],[8, 0, 6, 10, 1, 9, 12, 2, 5, 13, 14, 11, 3, 7, 4]⟩),
  (⟨14,4168,13528,1,0⟩,⟨374,[0, 5, 7, 9, 1, 3, 13, 8, 11, 10, 6, 2, 14, 4, 12],[0, 4, 11, 5, 13, 1, 10, 2, 7, 3, 9, 8, 14, 6, 12]⟩),
  (⟨12,8192,1240,0,1⟩,⟨1633,[6, 7, 8, 0, 12, 9, 2, 4, 11, 13, 10, 5, 14, 3, 1],[3, 14, 6, 13, 7, 11, 0, 1, 2, 5, 10, 8, 4, 9, 12]⟩),
  (⟨10,4096,216,0,1⟩,⟨913,[8, 14, 4, 12, 3, 10, 13, 6, 7, 0, 1, 5, 9, 2, 11],[9, 10, 13, 4, 2, 11, 7, 8, 0, 12, 5, 14, 3, 6, 1]⟩),
  (⟨10,8192,216,0,1⟩,⟨913,[9, 14, 3, 13, 4, 10, 12, 6, 7, 1, 0, 5, 8, 2, 11],[10, 9, 13, 2, 4, 11, 7, 8, 12, 0, 5, 14, 6, 3, 1]⟩)]
def path7_14 : List (Audit64.Path (Codec64.parse key7_14).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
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
theorem audit7_14 : Quick64.row (Codec64.parse key7_14).rows (cert7_14.map Prod.fst) path7_14 = true := by decide
theorem pass7_14 : test key7_14 keys8 cert7_14 = true := by decide +kernel
theorem row7_14 : ready key7_14 keys8 := bundle _ _ cert7_14 path7_14 audit7_14 pass7_14
def key7_581 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 7, 11, 0, 8, 11, 0, 9, 10, 12, 0, 6, 10, 13]
def cert7_581 : List (Raw64.Move × Ticket) := [
  (⟨4,32,14,0,1⟩,⟨1093,[2, 10, 0, 9, 12, 8, 4, 3, 7, 5, 1, 6, 11],[2, 10, 0, 7, 6, 9, 11, 8, 5, 3, 1, 12, 4]⟩),
  (⟨2,8,2,0,1⟩,⟨1261,[12, 0, 5, 9, 8, 6, 3, 11, 7, 1, 2, 4, 10],[1, 9, 10, 6, 11, 2, 5, 8, 4, 3, 12, 7, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[2, 12, 13, 5, 10, 6, 8, 4, 3, 7, 0, 9, 11, 1],[10, 13, 0, 8, 7, 3, 5, 9, 6, 11, 4, 12, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[3, 12, 13, 4, 9, 7, 11, 5, 2, 6, 0, 10, 8, 1],[10, 13, 8, 0, 3, 7, 9, 5, 12, 4, 11, 6, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[4, 12, 13, 3, 8, 7, 10, 2, 5, 6, 0, 11, 9, 1],[10, 13, 7, 3, 0, 8, 9, 5, 4, 12, 6, 11, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[5, 12, 13, 2, 11, 6, 9, 3, 4, 7, 0, 8, 10, 1],[10, 13, 3, 7, 8, 0, 5, 9, 11, 6, 12, 4, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1812,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[2, 5, 3, 9, 13, 0, 7, 6, 1, 11, 4, 8, 10, 12],[5, 8, 0, 2, 10, 1, 7, 6, 11, 3, 12, 9, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[3, 4, 2, 10, 13, 0, 6, 7, 1, 8, 5, 11, 9, 12],[5, 8, 2, 0, 1, 10, 6, 7, 9, 12, 3, 11, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[4, 3, 5, 11, 13, 0, 6, 7, 1, 9, 2, 10, 8, 12],[5, 8, 10, 1, 0, 2, 6, 7, 12, 9, 11, 3, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[5, 2, 4, 8, 13, 0, 7, 6, 1, 10, 3, 9, 11, 12],[5, 8, 1, 10, 2, 0, 7, 6, 3, 11, 9, 12, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[4, 2, 1, 6, 0, 12, 5, 7, 11, 8, 3, 13, 14, 10, 9],[4, 2, 1, 10, 0, 6, 3, 7, 9, 14, 13, 8, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[5, 3, 1, 7, 0, 12, 4, 6, 8, 11, 2, 13, 14, 9, 10],[4, 2, 10, 1, 6, 0, 7, 3, 8, 13, 14, 9, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[2, 4, 1, 7, 0, 12, 3, 6, 9, 10, 5, 13, 14, 8, 11],[4, 2, 0, 6, 1, 10, 7, 3, 13, 8, 9, 14, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[3, 5, 1, 6, 0, 12, 2, 7, 10, 9, 4, 13, 14, 11, 8],[4, 2, 6, 0, 10, 1, 3, 7, 14, 9, 8, 13, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1381,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_581 : List (Audit64.Path (Codec64.parse key7_581).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_581 : Quick64.row (Codec64.parse key7_581).rows (cert7_581.map Prod.fst) path7_581 = true := by decide
theorem pass7_581 : test key7_581 keys8 cert7_581 = true := by decide +kernel
theorem row7_581 : ready key7_581 keys8 := bundle _ _ cert7_581 path7_581 audit7_581 pass7_581
def key7_498 : Key := [0, 1, 1, 1, 4, 132, 1, 4, 132, 133, 0, 0, 0, 5, 9, 0, 6, 9, 10, 1, 9, 132, 133, 134, 0, 10, 11, 0, 4, 10, 14]
def cert7_498 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨785,[7, 9, 10, 0, 3, 4, 1, 2, 11, 12, 6, 5, 8],[3, 6, 7, 4, 5, 11, 10, 0, 12, 1, 2, 8, 9]⟩),
  (⟨4,0,542,0,2⟩,⟨432,[6, 10, 5, 7, 8, 3, 0, 1, 2, 11, 4, 9, 12, 13],[6, 7, 8, 5, 10, 2, 0, 3, 4, 11, 1, 9, 12, 13]⟩),
  (⟨3,0,542,0,2⟩,⟨432,[6, 10, 5, 7, 8, 4, 0, 1, 2, 11, 3, 9, 12, 13],[6, 7, 8, 10, 5, 2, 0, 3, 4, 11, 1, 9, 12, 13]⟩),
  (⟨2,0,542,0,2⟩,⟨248,[6, 0, 9, 7, 8, 10, 3, 4, 11, 5, 2, 1, 12, 13],[1, 11, 10, 6, 7, 9, 0, 3, 4, 2, 5, 8, 12, 13]⟩),
  (⟨1,0,542,0,2⟩,⟨248,[10, 0, 9, 8, 7, 6, 3, 4, 11, 5, 1, 2, 12, 13],[1, 10, 11, 6, 7, 9, 5, 4, 3, 2, 0, 8, 12, 13]⟩),
  (⟨9,0,542,0,2⟩,⟨315,[9, 11, 1, 2, 6, 10, 12, 13, 7, 8, 5, 3, 4, 0],[13, 2, 3, 11, 12, 10, 4, 8, 9, 0, 5, 1, 6, 7]⟩),
  (⟨12,512,542,1,2⟩,⟨1692,[3, 4, 6, 10, 9, 12, 1, 2, 11, 0, 13, 14, 5, 7, 8],[9, 6, 7, 0, 1, 12, 2, 13, 14, 4, 3, 8, 5, 10, 11]⟩),
  (⟨12,16,542,1,2⟩,⟨1773,[1, 2, 3, 11, 6, 10, 0, 9, 4, 5, 13, 14, 7, 8, 12],[6, 0, 1, 2, 8, 9, 4, 12, 13, 7, 5, 3, 14, 10, 11]⟩),
  (⟨12,8,542,1,2⟩,⟨1773,[1, 2, 4, 11, 6, 10, 0, 9, 3, 5, 13, 14, 7, 8, 12],[6, 0, 1, 8, 2, 9, 4, 12, 13, 7, 5, 3, 14, 10, 11]⟩),
  (⟨12,4,542,1,2⟩,⟨1020,[7, 1, 6, 12, 2, 5, 10, 0, 8, 13, 14, 9, 3, 4, 11],[7, 1, 4, 12, 13, 5, 2, 0, 8, 11, 6, 14, 3, 9, 10]⟩),
  (⟨12,2,542,1,2⟩,⟨1020,[8, 2, 10, 12, 1, 5, 6, 0, 7, 13, 14, 9, 3, 4, 11],[7, 4, 1, 12, 13, 5, 6, 8, 0, 11, 2, 14, 3, 9, 10]⟩)]
def path7_498 : List (Audit64.Path (Codec64.parse key7_498).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_498 : Quick64.row (Codec64.parse key7_498).rows (cert7_498.map Prod.fst) path7_498 = true := by decide
theorem pass7_498 : test key7_498 keys8 cert7_498 = true := by decide +kernel
theorem row7_498 : ready key7_498 keys8 := bundle _ _ cert7_498 path7_498 audit7_498 pass7_498
def key7_496 : Key := [0, 1, 1, 1, 1, 4, 0, 7, 1, 134, 0, 5, 6, 0, 4, 10, 0, 12, 1, 13, 134, 136, 0, 9, 11, 13, 0, 4, 7, 9]
def cert7_496 : List (Raw64.Move × Ticket) := [
  (⟨3,1024,0,0,0⟩,⟨841,[5, 1, 2, 8, 11, 9, 3, 6, 7, 12, 0, 4, 10],[10, 1, 2, 6, 11, 0, 7, 8, 3, 5, 12, 4, 9]⟩),
  (⟨3,64,0,0,0⟩,⟨273,[3, 7, 4, 11, 12, 8, 1, 2, 6, 5, 0, 10, 9],[10, 6, 7, 0, 2, 9, 8, 1, 5, 12, 11, 3, 4]⟩),
  (⟨3,0,0,0,1⟩,⟨157,[11, 8, 0, 3, 7, 1, 2, 12, 6, 9, 10, 5, 4, 13],[2, 5, 6, 3, 12, 11, 8, 4, 1, 9, 10, 0, 7, 13]⟩)]
def path7_496 : List (Audit64.Path (Codec64.parse key7_496).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_496 : Quick64.row (Codec64.parse key7_496).rows (cert7_496.map Prod.fst) path7_496 = true := by decide
theorem pass7_496 : test key7_496 keys8 cert7_496 = true := by decide +kernel
theorem row7_496 : ready key7_496 keys8 := bundle _ _ cert7_496 path7_496 audit7_496 pass7_496
def key7_940 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 0, 4, 7, 0, 0, 5, 7, 0, 6, 7, 11, 0, 8, 10, 0, 8, 9, 13, 1, 10, 130, 131, 132, 1, 10, 130, 131, 132, 141]
def cert7_940 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨747,[10, 13, 6, 0, 4, 9, 11, 12, 7, 8, 5, 1, 2, 3],[3, 11, 12, 13, 4, 10, 2, 8, 9, 5, 0, 6, 7, 1]⟩)]
def path7_940 : List (Audit64.Path (Codec64.parse key7_940).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_940 : Quick64.row (Codec64.parse key7_940).rows (cert7_940.map Prod.fst) path7_940 = true := by decide
theorem pass7_940 : test key7_940 keys8 cert7_940 = true := by decide +kernel
theorem row7_940 : ready key7_940 keys8 := bundle _ _ cert7_940 path7_940 audit7_940 pass7_940
def key7_933 : Key := [1, 1, 130, 1, 130, 0, 0, 1, 0, 5, 6, 8, 0, 4, 0, 8, 11, 0, 6, 9, 11, 0, 7, 8, 12, 1, 7, 130, 1, 7, 130, 141]
def cert7_933 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1282,[1, 9, 13, 2, 6, 5, 3, 7, 11, 12, 10, 0, 4, 8],[11, 0, 3, 6, 12, 5, 4, 7, 13, 1, 10, 8, 9, 2]⟩)]
def path7_933 : List (Audit64.Path (Codec64.parse key7_933).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_933 : Quick64.row (Codec64.parse key7_933).rows (cert7_933.map Prod.fst) path7_933 = true := by decide
theorem pass7_933 : test key7_933 keys8 cert7_933 = true := by decide +kernel
theorem row7_933 : ready key7_933 keys8 := bundle _ _ cert7_933 path7_933 audit7_933 pass7_933
def key7_597 : Key := [1, 0, 0, 0, 4, 1, 6, 130, 1, 134, 1, 134, 135, 0, 9, 10, 0, 6, 7, 0, 4, 5, 6, 0, 5, 7, 12, 1, 5, 11, 134, 135, 136]
def cert7_597 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨421,[9, 0, 8, 1, 11, 5, 6, 3, 12, 7, 4, 2, 10],[1, 3, 11, 7, 10, 5, 6, 9, 2, 0, 12, 4, 8]⟩)]
def path7_597 : List (Audit64.Path (Codec64.parse key7_597).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_597 : Quick64.row (Codec64.parse key7_597).rows (cert7_597.map Prod.fst) path7_597 = true := by decide
theorem pass7_597 : test key7_597 keys8 cert7_597 = true := by decide +kernel
theorem row7_597 : ready key7_597 keys8 := bundle _ _ cert7_597 path7_597 audit7_597 pass7_597
def key7_332 : Key := [0, 0, 4, 1, 1, 0, 0, 4, 5, 1, 5, 8, 132, 0, 8, 0, 7, 9, 11, 1, 8, 0, 4, 6, 11]
def cert7_332 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1053,[4, 9, 7, 11, 8, 10, 1, 2, 3, 0, 5, 6],[9, 6, 7, 8, 0, 10, 11, 2, 4, 1, 5, 3]⟩)]
def path7_332 : List (Audit64.Path (Codec64.parse key7_332).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_332 : Quick64.row (Codec64.parse key7_332).rows (cert7_332.map Prod.fst) path7_332 = true := by decide
theorem pass7_332 : test key7_332 keys8 cert7_332 = true := by decide +kernel
theorem row7_332 : ready key7_332 keys8 := bundle _ _ cert7_332 path7_332 audit7_332 pass7_332
def key7_773 : Key := [1, 1, 0, 0, 0, 4, 7, 0, 5, 7, 1, 6, 7, 1, 6, 136, 0, 6, 0, 9, 12, 0, 8, 12, 1, 14, 136, 137, 1, 13, 136, 137, 141]
def cert7_773 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨872,[8, 0, 1, 13, 4, 5, 6, 3, 2, 9, 10, 7, 11, 12],[1, 2, 8, 7, 4, 5, 6, 11, 0, 9, 10, 12, 13, 3]⟩)]
def path7_773 : List (Audit64.Path (Codec64.parse key7_773).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_773 : Quick64.row (Codec64.parse key7_773).rows (cert7_773.map Prod.fst) path7_773 = true := by decide
theorem pass7_773 : test key7_773 keys8 cert7_773 = true := by decide +kernel
theorem row7_773 : ready key7_773 keys8 := bundle _ _ cert7_773 path7_773 audit7_773 pass7_773
def key7_282 : Key := [0, 0, 4, 0, 4, 0, 0, 7, 0, 7, 1, 5, 1, 6, 136, 0, 4, 8, 1, 5, 9, 136, 137, 1, 6, 9, 136, 137, 139, 1, 7, 1, 8, 136, 137, 139, 140, 1, 12, 136, 137, 139, 140, 142]
def cert7_282 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1042,[4, 12, 9, 10, 13, 6, 2, 7, 5, 3, 14, 0, 8, 1, 11],[11, 13, 6, 9, 0, 8, 5, 7, 12, 2, 3, 14, 1, 4, 10]⟩)]
def path7_282 : List (Audit64.Path (Codec64.parse key7_282).rows) := [⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_282 : Quick64.row (Codec64.parse key7_282).rows (cert7_282.map Prod.fst) path7_282 = true := by decide
theorem pass7_282 : test key7_282 keys8 cert7_282 = true := by decide +kernel
theorem row7_282 : ready key7_282 keys8 := bundle _ _ cert7_282 path7_282 audit7_282 pass7_282
def key7_790 : Key := [1, 1, 0, 0, 6, 0, 5, 0, 8, 1, 9, 130, 0, 6, 7, 0, 4, 11, 0, 8, 9, 1, 12, 13, 130, 136, 1, 6, 130, 136, 140, 1, 7, 130, 136, 140, 141]
def cert7_790 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1129,[13, 9, 7, 0, 1, 11, 12, 8, 5, 10, 2, 3, 4, 6],[3, 4, 10, 11, 12, 8, 13, 2, 7, 1, 9, 5, 6, 0]⟩)]
def path7_790 : List (Audit64.Path (Codec64.parse key7_790).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit7_790 : Quick64.row (Codec64.parse key7_790).rows (cert7_790.map Prod.fst) path7_790 = true := by decide
theorem pass7_790 : test key7_790 keys8 cert7_790 = true := by decide +kernel
theorem row7_790 : ready key7_790 keys8 := bundle _ _ cert7_790 path7_790 audit7_790 pass7_790
def key7_315 : Key := [0, 0, 4, 0, 5, 0, 6, 1, 7, 1, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 10, 11, 0, 6, 11, 0, 4, 5, 12, 1, 4, 13, 134, 135, 136, 137]
def cert7_315 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨85,[0, 9, 3, 4, 5, 6, 12, 8, 1, 7, 2, 10, 11],[0, 8, 10, 2, 3, 4, 5, 9, 7, 1, 11, 12, 6]⟩)]
def path7_315 : List (Audit64.Path (Codec64.parse key7_315).rows) := []
theorem audit7_315 : Quick64.row (Codec64.parse key7_315).rows (cert7_315.map Prod.fst) path7_315 = true := by decide
theorem pass7_315 : test key7_315 keys8 cert7_315 = true := by decide +kernel
theorem row7_315 : ready key7_315 keys8 := bundle _ _ cert7_315 path7_315 audit7_315 pass7_315
end Joined64
