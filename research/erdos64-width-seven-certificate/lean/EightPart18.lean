import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_799 : Key := [1, 1, 0, 1, 1, 133, 0, 7, 0, 8, 0, 4, 6, 9, 0, 5, 6, 10, 1, 133, 134, 1, 133, 134, 139, 1, 6, 0, 10, 13, 0, 9, 14, 16]
def cert7_799 : List (Raw64.Move × Ticket) := [
  (⟨1,1032,1,0,0⟩,⟨1530,[11, 9, 7, 10, 3, 12, 0, 2, 6, 8, 5, 4, 13, 1],[6, 13, 7, 4, 11, 10, 8, 2, 9, 1, 3, 0, 5, 12]⟩),
  (⟨0,528,0,0,0⟩,⟨775,[8, 9, 7, 4, 10, 1, 0, 13, 5, 2, 12, 11, 3, 6],[6, 5, 9, 12, 3, 8, 13, 2, 0, 1, 4, 11, 10, 7]⟩),
  (⟨1,1024,1,0,1⟩,⟨1331,[0, 8, 3, 13, 11, 14, 12, 1, 5, 2, 10, 7, 4, 9, 6],[0, 7, 9, 2, 12, 8, 14, 11, 1, 13, 10, 4, 6, 3, 5]⟩),
  (⟨1,8,1,0,1⟩,⟨1841,[9, 3, 10, 4, 12, 5, 2, 13, 8, 7, 6, 1, 14, 0, 11],[13, 11, 6, 1, 3, 5, 10, 9, 8, 0, 2, 14, 4, 7, 12]⟩),
  (⟨0,512,0,0,1⟩,⟨885,[2, 4, 1, 11, 7, 3, 8, 14, 12, 9, 13, 0, 10, 6, 5],[11, 2, 0, 5, 1, 14, 13, 4, 6, 9, 12, 3, 8, 10, 7]⟩),
  (⟨0,16,0,0,1⟩,⟨1030,[2, 11, 12, 13, 6, 3, 10, 4, 7, 8, 14, 9, 5, 1, 0],[14, 13, 0, 5, 7, 12, 4, 8, 9, 11, 6, 1, 2, 3, 10]⟩),
  (⟨14,1552,3611,1,0⟩,⟨1859,[1, 3, 4, 10, 14, 9, 0, 11, 2, 7, 6, 13, 5, 8, 12],[6, 0, 8, 1, 2, 12, 10, 9, 13, 5, 3, 7, 14, 11, 4]⟩),
  (⟨14,1544,3611,1,0⟩,⟨1859,[0, 4, 3, 9, 14, 10, 1, 11, 2, 8, 5, 12, 6, 7, 13],[0, 6, 8, 2, 1, 10, 12, 13, 9, 3, 5, 7, 11, 14, 4]⟩),
  (⟨14,2066,3611,1,0⟩,⟨1847,[0, 9, 4, 11, 14, 1, 3, 10, 5, 13, 2, 6, 7, 12, 8],[0, 5, 10, 6, 2, 8, 11, 12, 14, 1, 7, 3, 13, 9, 4]⟩),
  (⟨14,530,3611,1,0⟩,⟨1858,[10, 11, 1, 9, 14, 4, 0, 3, 5, 7, 8, 12, 2, 13, 6],[6, 2, 12, 7, 5, 8, 14, 9, 10, 3, 0, 1, 11, 13, 4]⟩),
  (⟨14,2057,3611,1,0⟩,⟨1847,[1, 10, 3, 11, 14, 0, 4, 9, 6, 12, 2, 5, 8, 13, 7],[5, 0, 10, 2, 6, 11, 8, 14, 12, 7, 1, 3, 9, 13, 4]⟩),
  (⟨14,1033,3611,1,0⟩,⟨1858,[9, 11, 0, 10, 14, 3, 1, 4, 6, 8, 7, 13, 2, 12, 5],[2, 6, 12, 5, 7, 14, 8, 10, 9, 0, 3, 1, 13, 11, 4]⟩),
  (⟨14,2051,3611,1,0⟩,⟨1843,[3, 4, 0, 1, 14, 11, 9, 10, 12, 13, 7, 8, 5, 6, 2],[2, 3, 14, 0, 1, 12, 13, 10, 11, 6, 7, 5, 8, 9, 4]⟩),
  (⟨10,2048,539,0,1⟩,⟨1205,[0, 6, 8, 5, 12, 11, 2, 4, 9, 1, 7, 3, 10, 13, 14],[0, 9, 6, 11, 7, 3, 1, 10, 2, 8, 12, 5, 4, 13, 14]⟩),
  (⟨9,2048,27,0,1⟩,⟨1319,[4, 9, 14, 7, 10, 0, 1, 8, 12, 3, 5, 11, 13, 2, 6],[5, 6, 13, 9, 0, 10, 14, 3, 7, 1, 4, 11, 8, 12, 2]⟩)]
def path7_799 : List (Audit64.Path (Codec64.parse key7_799).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_799 : Quick64.row (Codec64.parse key7_799).rows (cert7_799.map Prod.fst) path7_799 = true := by decide
theorem pass7_799 : test key7_799 keys8 cert7_799 = true := by decide +kernel
theorem row7_799 : ready key7_799 keys8 := bundle _ _ cert7_799 path7_799 audit7_799 pass7_799
def key7_146 : Key := [0, 0, 1, 1, 0, 1, 8, 0, 4, 5, 0, 4, 8, 0, 5, 8, 11, 1, 4, 1, 5, 0, 6, 7, 10]
def cert7_146 : List (Raw64.Move × Ticket) := [
  (⟨2,8,0,0,1⟩,⟨17,[11, 0, 1, 7, 8, 12, 9, 10, 3, 5, 6, 2, 4],[1, 2, 11, 8, 12, 9, 10, 3, 4, 6, 7, 0, 5]⟩),
  (⟨9,1024,44,0,1⟩,⟨14,[4, 0, 11, 9, 1, 7, 2, 3, 12, 8, 6, 5, 10],[1, 4, 6, 7, 0, 11, 10, 5, 9, 3, 12, 2, 8]⟩),
  (⟨5,0,1580,0,2⟩,⟨853,[6, 12, 13, 11, 0, 1, 7, 8, 2, 3, 4, 5, 9, 10],[4, 5, 8, 9, 10, 11, 0, 6, 7, 12, 13, 3, 1, 2]⟩),
  (⟨3,0,1580,0,2⟩,⟨1295,[5, 6, 12, 13, 11, 9, 10, 4, 3, 0, 1, 2, 7, 8],[9, 10, 11, 8, 7, 0, 1, 12, 13, 5, 6, 4, 2, 3]⟩),
  (⟨2,0,1580,0,2⟩,⟨1295,[5, 6, 12, 13, 11, 9, 10, 4, 2, 0, 1, 3, 7, 8],[9, 10, 8, 11, 7, 0, 1, 12, 13, 5, 6, 4, 2, 3]⟩),
  (⟨12,1032,1580,1,1⟩,⟨325,[12, 8, 5, 9, 13, 7, 11, 1, 6, 10, 0, 4, 2, 3],[10, 7, 12, 13, 11, 2, 8, 5, 1, 3, 9, 6, 0, 4]⟩),
  (⟨12,520,1580,1,1⟩,⟨325,[12, 7, 5, 10, 13, 8, 11, 0, 6, 9, 1, 4, 2, 3],[7, 10, 12, 13, 11, 2, 8, 1, 5, 9, 3, 6, 0, 4]⟩),
  (⟨12,1028,1580,1,1⟩,⟨325,[12, 8, 5, 9, 13, 7, 11, 1, 6, 10, 0, 4, 3, 2],[10, 7, 13, 12, 11, 2, 8, 5, 1, 3, 9, 6, 0, 4]⟩),
  (⟨12,516,1580,1,1⟩,⟨325,[12, 7, 5, 10, 13, 8, 11, 0, 6, 9, 1, 4, 3, 2],[7, 10, 13, 12, 11, 2, 8, 1, 5, 9, 3, 6, 0, 4]⟩),
  (⟨10,0,1580,0,2⟩,⟨285,[4, 1, 12, 13, 11, 7, 10, 2, 3, 9, 5, 0, 8, 6],[11, 1, 7, 8, 0, 10, 13, 5, 12, 9, 6, 4, 2, 3]⟩),
  (⟨9,0,1580,0,2⟩,⟨285,[4, 0, 12, 13, 11, 8, 9, 2, 3, 10, 5, 1, 7, 6],[1, 11, 7, 8, 0, 10, 13, 12, 5, 6, 9, 4, 2, 3]⟩),
  (⟨12,1024,1580,1,2⟩,⟨1881,[9, 2, 3, 5, 10, 11, 7, 1, 8, 6, 12, 13, 14, 4, 0],[14, 7, 1, 2, 13, 3, 9, 6, 8, 0, 4, 5, 10, 11, 12]⟩),
  (⟨12,512,1580,1,2⟩,⟨1881,[10, 2, 3, 5, 9, 11, 8, 0, 7, 6, 12, 13, 14, 4, 1],[7, 14, 1, 2, 13, 3, 9, 8, 6, 4, 0, 5, 10, 11, 12]⟩),
  (⟨12,32,1580,1,2⟩,⟨1499,[13, 14, 6, 0, 1, 5, 4, 2, 3, 11, 12, 9, 10, 7, 8],[3, 4, 7, 8, 6, 5, 2, 13, 14, 11, 12, 9, 10, 0, 1]⟩),
  (⟨12,8,1580,1,2⟩,⟨130,[11, 4, 6, 9, 10, 5, 0, 1, 12, 2, 7, 8, 13, 14, 3],[6, 7, 9, 14, 1, 5, 2, 10, 11, 3, 4, 0, 8, 12, 13]⟩),
  (⟨12,4,1580,1,2⟩,⟨130,[11, 4, 6, 9, 10, 5, 0, 1, 12, 3, 7, 8, 13, 14, 2],[6, 7, 14, 9, 1, 5, 2, 10, 11, 3, 4, 0, 8, 12, 13]⟩)]
def path7_146 : List (Audit64.Path (Codec64.parse key7_146).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_146 : Quick64.row (Codec64.parse key7_146).rows (cert7_146.map Prod.fst) path7_146 = true := by decide
theorem pass7_146 : test key7_146 keys8 cert7_146 = true := by decide +kernel
theorem row7_146 : ready key7_146 keys8 := bundle _ _ cert7_146 path7_146 audit7_146 pass7_146
def key7_797 : Key := [1, 1, 0, 1, 0, 6, 1, 130, 131, 133, 0, 7, 0, 4, 5, 8, 0, 10, 0, 9, 10, 12, 1, 6, 0, 6, 8, 12]
def cert7_797 : List (Raw64.Move × Ticket) := [
  (⟨0,1026,0,0,0⟩,⟨1561,[10, 1, 3, 9, 11, 2, 8, 5, 0, 4, 6, 7],[8, 1, 5, 2, 9, 7, 10, 11, 6, 3, 0, 4]⟩),
  (⟨1,1024,1,0,1⟩,⟨629,[11, 4, 10, 3, 5, 12, 7, 1, 8, 6, 9, 0, 2],[11, 7, 12, 3, 1, 4, 9, 6, 8, 10, 2, 0, 5]⟩),
  (⟨0,1024,0,0,1⟩,⟨952,[11, 3, 5, 4, 12, 2, 8, 9, 1, 7, 0, 10, 6],[10, 8, 5, 1, 3, 2, 12, 9, 6, 7, 11, 0, 4]⟩),
  (⟨0,2,0,0,1⟩,⟨895,[11, 10, 5, 3, 7, 4, 9, 2, 8, 0, 6, 1, 12],[9, 11, 7, 3, 5, 2, 10, 4, 8, 6, 1, 0, 12]⟩),
  (⟨5,0,1067,0,2⟩,⟨245,[4, 5, 10, 8, 7, 2, 9, 0, 1, 6, 3, 11, 12, 13],[7, 8, 5, 10, 0, 1, 9, 4, 3, 6, 2, 11, 12, 13]⟩),
  (⟨3,0,1067,0,2⟩,⟨245,[4, 3, 10, 8, 7, 2, 6, 0, 1, 9, 5, 11, 12, 13],[7, 8, 5, 1, 0, 10, 6, 4, 3, 9, 2, 11, 12, 13]⟩),
  (⟨1,0,1067,0,2⟩,⟨862,[7, 12, 13, 1, 0, 3, 5, 11, 6, 9, 10, 2, 4, 8],[4, 3, 11, 5, 12, 6, 8, 0, 13, 9, 10, 7, 1, 2]⟩),
  (⟨0,0,1067,0,2⟩,⟨862,[7, 12, 13, 0, 1, 3, 5, 11, 6, 9, 10, 2, 4, 8],[3, 4, 11, 5, 12, 6, 8, 0, 13, 9, 10, 7, 1, 2]⟩),
  (⟨12,40,1067,1,1⟩,⟨1066,[12, 3, 5, 4, 6, 9, 7, 8, 0, 1, 11, 2, 10, 13],[8, 9, 11, 1, 3, 2, 4, 6, 7, 5, 12, 10, 0, 13]⟩),
  (⟨12,1026,1067,1,1⟩,⟨1761,[3, 5, 0, 8, 2, 13, 11, 6, 9, 4, 1, 10, 7, 12],[2, 10, 4, 0, 9, 1, 7, 12, 3, 8, 11, 6, 13, 5]⟩),
  (⟨12,1025,1067,1,1⟩,⟨1761,[3, 5, 1, 8, 2, 13, 11, 6, 9, 4, 0, 10, 7, 12],[10, 2, 4, 0, 9, 1, 7, 12, 3, 8, 11, 6, 13, 5]⟩),
  (⟨10,0,1067,0,2⟩,⟨925,[2, 3, 5, 7, 11, 12, 13, 0, 1, 4, 10, 6, 9, 8],[7, 8, 0, 1, 9, 2, 11, 3, 13, 12, 10, 4, 5, 6]⟩),
  (⟨12,1024,1067,1,2⟩,⟨795,[11, 10, 4, 7, 13, 14, 3, 5, 8, 2, 6, 9, 12, 0, 1],[13, 14, 9, 6, 2, 7, 10, 3, 8, 11, 1, 0, 12, 4, 5]⟩),
  (⟨12,32,1067,1,2⟩,⟨2,[6, 11, 7, 12, 3, 10, 8, 5, 9, 0, 1, 13, 14, 4, 2],[9, 10, 14, 4, 13, 7, 0, 2, 6, 8, 5, 1, 3, 11, 12]⟩),
  (⟨12,8,1067,1,2⟩,⟨2,[9, 11, 7, 12, 5, 10, 8, 3, 6, 0, 1, 13, 14, 4, 2],[9, 10, 14, 7, 13, 4, 8, 2, 6, 0, 5, 1, 3, 11, 12]⟩),
  (⟨12,2,1067,1,2⟩,⟨915,[2, 1, 10, 11, 3, 5, 13, 14, 8, 0, 6, 9, 7, 12, 4],[9, 1, 0, 4, 14, 5, 10, 12, 8, 11, 2, 3, 13, 6, 7]⟩),
  (⟨12,1,1067,1,2⟩,⟨915,[2, 0, 10, 11, 3, 5, 13, 14, 8, 1, 6, 9, 7, 12, 4],[1, 9, 0, 4, 14, 5, 10, 12, 8, 11, 2, 3, 13, 6, 7]⟩)]
def path7_797 : List (Audit64.Path (Codec64.parse key7_797).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_797 : Quick64.row (Codec64.parse key7_797).rows (cert7_797.map Prod.fst) path7_797 = true := by decide
theorem pass7_797 : test key7_797 keys8 cert7_797 = true := by decide +kernel
theorem row7_797 : ready key7_797 keys8 := bundle _ _ cert7_797 path7_797 audit7_797 pass7_797
def key7_116 : Key := [0, 0, 1, 0, 1, 7, 1, 7, 134, 0, 5, 7, 1, 134, 135, 1, 134, 135, 137, 0, 4, 6, 10, 1, 4, 0, 5, 11, 12, 0, 4, 5, 14]
def cert7_116 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨712,[0, 2, 3, 10, 11, 1, 5, 9, 7, 8, 6, 12, 4],[0, 5, 1, 2, 12, 6, 10, 8, 9, 7, 3, 4, 11]⟩),
  (⟨10,16,0,0,0⟩,⟨712,[0, 2, 3, 10, 11, 1, 4, 9, 7, 8, 6, 12, 5],[0, 5, 1, 2, 6, 12, 10, 8, 9, 7, 3, 4, 11]⟩),
  (⟨10,0,0,0,1⟩,⟨1663,[4, 5, 0, 3, 6, 2, 11, 12, 10, 1, 7, 8, 13, 9],[2, 9, 5, 3, 0, 1, 4, 10, 11, 13, 8, 6, 7, 12]⟩)]
def path7_116 : List (Audit64.Path (Codec64.parse key7_116).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_116 : Quick64.row (Codec64.parse key7_116).rows (cert7_116.map Prod.fst) path7_116 = true := by decide
theorem pass7_116 : test key7_116 keys8 cert7_116 = true := by decide +kernel
theorem row7_116 : ready key7_116 keys8 := bundle _ _ cert7_116 path7_116 audit7_116 pass7_116
def key7_637 : Key := [1, 0, 0, 1, 130, 1, 130, 133, 1, 130, 133, 134, 0, 5, 0, 4, 5, 0, 6, 9, 11, 0, 5, 7, 8, 1, 10, 135, 0, 6, 10, 1, 6, 15]
def cert7_637 : List (Raw64.Move × Ticket) := [
  (⟨12,1,0,0,0⟩,⟨1788,[3, 4, 0, 9, 10, 2, 8, 5, 12, 1, 6, 11, 7],[2, 9, 5, 0, 1, 7, 10, 12, 6, 3, 4, 11, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨529,[2, 8, 12, 13, 6, 3, 4, 11, 5, 9, 1, 0, 10, 7],[11, 10, 0, 5, 6, 8, 4, 13, 1, 9, 12, 7, 2, 3]⟩)]
def path7_637 : List (Audit64.Path (Codec64.parse key7_637).rows) := [⟨⟨12,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_637 : Quick64.row (Codec64.parse key7_637).rows (cert7_637.map Prod.fst) path7_637 = true := by decide
theorem pass7_637 : test key7_637 keys8 cert7_637 = true := by decide +kernel
theorem row7_637 : ready key7_637 keys8 := bundle _ _ cert7_637 path7_637 audit7_637 pass7_637
def key7_423 : Key := [0, 1, 0, 1, 4, 1, 4, 133, 0, 4, 0, 5, 6, 9, 0, 6, 0, 6, 11, 1, 11, 1, 12, 0, 9, 13, 14]
def cert7_423 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1302,[1, 8, 12, 10, 11, 3, 4, 5, 6, 7, 0, 9, 2],[10, 0, 12, 5, 6, 7, 8, 9, 1, 11, 3, 4, 2]⟩)]
def path7_423 : List (Audit64.Path (Codec64.parse key7_423).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_423 : Quick64.row (Codec64.parse key7_423).rows (cert7_423.map Prod.fst) path7_423 = true := by decide
theorem pass7_423 : test key7_423 keys8 cert7_423 = true := by decide +kernel
theorem row7_423 : ready key7_423 keys8 := bundle _ _ cert7_423 path7_423 audit7_423 pass7_423
def key7_209 : Key := [0, 0, 1, 4, 1, 0, 6, 0, 4, 5, 7, 1, 5, 132, 133, 0, 1, 8, 136, 1, 11, 0, 5, 8, 11, 0, 4, 11, 12]
def cert7_209 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1283,[3, 0, 8, 11, 6, 12, 2, 5, 4, 1, 9, 10, 7],[1, 9, 6, 0, 8, 7, 4, 12, 2, 10, 11, 3, 5]⟩)]
def path7_209 : List (Audit64.Path (Codec64.parse key7_209).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_209 : Quick64.row (Codec64.parse key7_209).rows (cert7_209.map Prod.fst) path7_209 = true := by decide
theorem pass7_209 : test key7_209 keys8 cert7_209 = true := by decide +kernel
theorem row7_209 : ready key7_209 keys8 := bundle _ _ cert7_209 path7_209 audit7_209 pass7_209
def key7_814 : Key := [1, 1, 0, 4, 1, 0, 6, 7, 1, 130, 133, 0, 7, 1, 130, 133, 135, 0, 9, 10, 0, 10, 0, 5, 8, 12, 1, 13, 135, 137, 0, 6, 11, 13]
def cert7_814 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨966,[2, 11, 5, 8, 13, 4, 1, 6, 7, 0, 12, 3, 9, 10],[9, 6, 0, 11, 5, 2, 7, 8, 3, 12, 13, 1, 10, 4]⟩)]
def path7_814 : List (Audit64.Path (Codec64.parse key7_814).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_814 : Quick64.row (Codec64.parse key7_814).rows (cert7_814.map Prod.fst) path7_814 = true := by decide
theorem pass7_814 : test key7_814 keys8 cert7_814 = true := by decide +kernel
theorem row7_814 : ready key7_814 keys8 := bundle _ _ cert7_814 path7_814 audit7_814 pass7_814
def key7_528 : Key := [0, 1, 1, 131, 1, 0, 7, 0, 5, 8, 0, 6, 0, 4, 10, 1, 4, 0, 8, 10, 11, 0, 4, 6, 9]
def cert7_528 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1051,[5, 1, 10, 3, 0, 2, 9, 8, 11, 6, 7, 4],[4, 1, 5, 3, 11, 0, 9, 10, 7, 6, 2, 8]⟩)]
def path7_528 : List (Audit64.Path (Codec64.parse key7_528).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_528 : Quick64.row (Codec64.parse key7_528).rows (cert7_528.map Prod.fst) path7_528 = true := by decide
theorem pass7_528 : test key7_528 keys8 cert7_528 = true := by decide +kernel
theorem row7_528 : ready key7_528 keys8 := bundle _ _ cert7_528 path7_528 audit7_528 pass7_528
def key7_119 : Key := [0, 0, 1, 0, 4, 0, 6, 1, 0, 6, 1, 8, 132, 1, 8, 132, 137, 1, 5, 132, 137, 138, 1, 5, 132, 137, 138, 139, 0, 4, 5, 7, 1, 7, 10, 132, 137, 138, 139, 140, 0, 4, 9, 10]
def cert7_119 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨760,[13, 12, 11, 5, 6, 3, 7, 8, 0, 4, 1, 9, 10, 2, 14],[8, 10, 13, 5, 9, 3, 4, 6, 7, 11, 12, 2, 1, 0, 14]⟩)]
def path7_119 : List (Audit64.Path (Codec64.parse key7_119).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_119 : Quick64.row (Codec64.parse key7_119).rows (cert7_119.map Prod.fst) path7_119 = true := by decide
theorem pass7_119 : test key7_119 keys8 cert7_119 = true := by decide +kernel
theorem row7_119 : ready key7_119 keys8 := bundle _ _ cert7_119 path7_119 audit7_119 pass7_119
def key7_545 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 4, 131, 132, 133, 0, 5, 0, 6, 9, 0, 1, 4, 11, 131, 132, 133, 134, 1, 4, 1, 131, 132, 133, 134, 138, 0, 9, 10, 11, 0, 8, 14, 0, 7, 11, 16]
def cert7_545 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨1839,[8, 1, 2, 10, 7, 0, 3, 5, 6, 13, 12, 9, 11, 4],[5, 1, 2, 6, 13, 7, 8, 4, 0, 11, 3, 12, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨741,[0, 14, 12, 13, 8, 3, 7, 5, 6, 11, 1, 2, 9, 4, 10],[0, 10, 11, 5, 13, 7, 8, 6, 4, 12, 14, 9, 2, 3, 1]⟩)]
def path7_545 : List (Audit64.Path (Codec64.parse key7_545).rows) := []
theorem audit7_545 : Quick64.row (Codec64.parse key7_545).rows (cert7_545.map Prod.fst) path7_545 = true := by decide
theorem pass7_545 : test key7_545 keys8 cert7_545 = true := by decide +kernel
theorem row7_545 : ready key7_545 keys8 := bundle _ _ cert7_545 path7_545 audit7_545 pass7_545
def key7_875 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 6, 13, 0, 5, 12, 0, 8, 12, 14, 0, 7, 13, 15]
def cert7_875 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨329,[7, 9, 1, 4, 6, 5, 11, 12, 10, 13, 8, 14, 2, 3, 0],[14, 2, 12, 13, 3, 5, 4, 0, 10, 1, 8, 6, 7, 9, 11]⟩)]
def path7_875 : List (Audit64.Path (Codec64.parse key7_875).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_875 : Quick64.row (Codec64.parse key7_875).rows (cert7_875.map Prod.fst) path7_875 = true := by decide
theorem pass7_875 : test key7_875 keys8 cert7_875 = true := by decide +kernel
theorem row7_875 : ready key7_875 keys8 := bundle _ _ cert7_875 path7_875 audit7_875 pass7_875
end Joined64
