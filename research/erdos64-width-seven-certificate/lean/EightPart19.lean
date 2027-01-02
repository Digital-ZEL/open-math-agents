import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_800 : Key := [1, 1, 0, 1, 1, 133, 0, 7, 0, 8, 0, 5, 6, 9, 0, 4, 6, 10, 1, 133, 134, 1, 133, 134, 139, 1, 6, 0, 9, 13, 0, 10, 14, 16]
def cert7_800 : List (Raw64.Move × Ticket) := [
  (⟨1,1040,1,0,0⟩,⟨1530,[11, 9, 8, 10, 4, 12, 0, 2, 5, 7, 6, 3, 13, 1],[6, 13, 7, 11, 4, 8, 10, 9, 2, 1, 3, 0, 5, 12]⟩),
  (⟨0,520,0,0,0⟩,⟨775,[7, 9, 8, 3, 10, 1, 0, 13, 6, 2, 12, 11, 4, 5],[6, 5, 9, 3, 12, 13, 8, 0, 2, 1, 4, 11, 10, 7]⟩),
  (⟨1,1024,1,0,1⟩,⟨1331,[0, 7, 4, 13, 11, 14, 12, 1, 6, 2, 10, 8, 3, 9, 5],[0, 7, 9, 12, 2, 14, 8, 1, 11, 13, 10, 4, 6, 3, 5]⟩),
  (⟨1,16,1,0,1⟩,⟨1841,[9, 4, 10, 3, 12, 6, 2, 13, 7, 8, 5, 1, 14, 0, 11],[13, 11, 6, 3, 1, 10, 5, 8, 9, 0, 2, 14, 4, 7, 12]⟩),
  (⟨0,512,0,0,1⟩,⟨885,[2, 3, 1, 11, 8, 4, 7, 14, 12, 9, 13, 0, 10, 5, 6],[11, 2, 0, 1, 5, 13, 14, 6, 4, 9, 12, 3, 8, 10, 7]⟩),
  (⟨0,8,0,0,1⟩,⟨1030,[2, 11, 12, 13, 5, 4, 10, 3, 8, 7, 14, 9, 6, 1, 0],[14, 13, 0, 7, 5, 4, 12, 9, 8, 11, 6, 1, 2, 3, 10]⟩),
  (⟨14,1552,3611,1,0⟩,⟨1859,[0, 3, 4, 9, 14, 10, 1, 11, 2, 7, 6, 12, 5, 8, 13],[0, 6, 8, 1, 2, 12, 10, 9, 13, 3, 5, 7, 11, 14, 4]⟩),
  (⟨14,1544,3611,1,0⟩,⟨1859,[1, 4, 3, 10, 14, 9, 0, 11, 2, 8, 5, 13, 6, 7, 12],[6, 0, 8, 2, 1, 10, 12, 13, 9, 5, 3, 7, 14, 11, 4]⟩),
  (⟨14,2058,3611,1,0⟩,⟨1847,[0, 9, 3, 11, 14, 1, 4, 10, 6, 13, 2, 5, 8, 12, 7],[0, 5, 10, 2, 6, 11, 8, 14, 12, 1, 7, 3, 13, 9, 4]⟩),
  (⟨14,522,3611,1,0⟩,⟨1858,[10, 11, 1, 9, 14, 3, 0, 4, 6, 8, 7, 12, 2, 13, 5],[6, 2, 12, 5, 7, 14, 8, 10, 9, 3, 0, 1, 11, 13, 4]⟩),
  (⟨14,2065,3611,1,0⟩,⟨1847,[1, 10, 4, 11, 14, 0, 3, 9, 5, 12, 2, 6, 7, 13, 8],[5, 0, 10, 6, 2, 8, 11, 12, 14, 7, 1, 3, 9, 13, 4]⟩),
  (⟨14,1041,3611,1,0⟩,⟨1858,[9, 11, 0, 10, 14, 4, 1, 3, 5, 7, 8, 13, 2, 12, 6],[2, 6, 12, 7, 5, 8, 14, 9, 10, 0, 3, 1, 13, 11, 4]⟩),
  (⟨14,2051,3611,1,0⟩,⟨1847,[3, 4, 0, 1, 14, 11, 9, 10, 12, 13, 7, 8, 5, 6, 2],[2, 3, 14, 0, 1, 12, 13, 10, 11, 6, 7, 5, 8, 9, 4]⟩),
  (⟨10,2048,539,0,1⟩,⟨1205,[0, 5, 7, 6, 12, 11, 2, 3, 9, 1, 8, 4, 10, 13, 14],[0, 9, 6, 7, 11, 1, 3, 2, 10, 8, 12, 5, 4, 13, 14]⟩),
  (⟨9,2048,27,0,1⟩,⟨1319,[3, 9, 14, 8, 10, 0, 1, 7, 12, 4, 6, 11, 13, 2, 5],[5, 6, 13, 0, 9, 14, 10, 7, 3, 1, 4, 11, 8, 12, 2]⟩)]
def path7_800 : List (Audit64.Path (Codec64.parse key7_800).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_800 : Quick64.row (Codec64.parse key7_800).rows (cert7_800.map Prod.fst) path7_800 = true := by decide
theorem pass7_800 : test key7_800 keys8 cert7_800 = true := by decide +kernel
theorem row7_800 : ready key7_800 keys8 := bundle _ _ cert7_800 path7_800 audit7_800 pass7_800
def key7_404 : Key := [0, 1, 0, 0, 4, 6, 1, 0, 6, 7, 0, 4, 5, 1, 1, 0, 8, 9, 10, 0, 4, 11, 12, 1, 6]
def cert7_404 : List (Raw64.Move × Ticket) := [
  (⟨7,256,18,0,1⟩,⟨1733,[8, 4, 9, 7, 1, 6, 0, 3, 11, 5, 12, 2, 10],[6, 4, 11, 7, 1, 9, 5, 3, 0, 2, 12, 8, 10]⟩),
  (⟨1,2048,0,0,1⟩,⟨1029,[1, 12, 3, 5, 0, 2, 7, 8, 11, 10, 9, 4, 6],[4, 0, 5, 2, 11, 3, 12, 6, 7, 10, 9, 8, 1]⟩),
  (⟨7,0,2450,0,2⟩,⟨357,[6, 10, 1, 9, 5, 8, 2, 12, 13, 3, 7, 0, 11, 4],[11, 2, 6, 9, 13, 4, 0, 10, 5, 3, 1, 12, 7, 8]⟩),
  (⟨4,0,2450,0,2⟩,⟨1728,[7, 8, 10, 4, 9, 5, 1, 2, 3, 11, 12, 13, 0, 6],[12, 6, 7, 8, 3, 5, 13, 0, 1, 4, 2, 9, 10, 11]⟩),
  (⟨1,0,2450,0,2⟩,⟨1564,[11, 12, 13, 5, 10, 9, 4, 7, 8, 1, 3, 0, 2, 6],[11, 9, 12, 10, 6, 3, 13, 7, 8, 5, 4, 0, 1, 2]⟩),
  (⟨12,258,2450,1,1⟩,⟨1882,[1, 4, 8, 11, 7, 10, 6, 12, 3, 5, 9, 0, 2, 13],[11, 0, 12, 8, 1, 9, 6, 4, 2, 10, 5, 3, 7, 13]⟩),
  (⟨12,130,2450,1,1⟩,⟨1882,[1, 4, 7, 11, 8, 10, 6, 12, 3, 5, 9, 0, 2, 13],[11, 0, 12, 8, 1, 9, 6, 2, 4, 10, 5, 3, 7, 13]⟩),
  (⟨11,0,2450,0,2⟩,⟨571,[11, 2, 3, 4, 12, 13, 5, 6, 0, 7, 8, 10, 1, 9],[8, 12, 1, 2, 3, 6, 7, 9, 10, 13, 11, 0, 4, 5]⟩),
  (⟨8,0,2450,0,2⟩,⟨357,[6, 10, 1, 9, 5, 7, 2, 12, 13, 3, 8, 0, 11, 4],[11, 2, 6, 9, 13, 4, 0, 5, 10, 3, 1, 12, 7, 8]⟩),
  (⟨12,2048,2450,1,2⟩,⟨516,[5, 9, 3, 11, 1, 7, 8, 6, 10, 4, 2, 12, 0, 13, 14],[12, 4, 10, 2, 9, 0, 7, 5, 6, 1, 8, 3, 11, 13, 14]⟩),
  (⟨12,256,2450,1,2⟩,⟨705,[12, 1, 9, 10, 6, 0, 13, 14, 8, 5, 4, 11, 3, 7, 2],[5, 1, 14, 12, 10, 9, 4, 13, 8, 2, 3, 11, 0, 6, 7]⟩),
  (⟨12,128,2450,1,2⟩,⟨705,[12, 1, 9, 10, 6, 0, 13, 14, 7, 5, 4, 11, 3, 8, 2],[5, 1, 14, 12, 10, 9, 4, 8, 13, 2, 3, 11, 0, 6, 7]⟩),
  (⟨12,16,2450,1,2⟩,⟨624,[2, 3, 4, 13, 14, 1, 7, 8, 0, 11, 9, 10, 5, 12, 6],[8, 5, 0, 1, 2, 12, 14, 6, 7, 10, 11, 9, 13, 3, 4]⟩),
  (⟨12,2,2450,1,2⟩,⟨1678,[7, 8, 0, 3, 10, 5, 2, 12, 4, 13, 14, 6, 11, 1, 9],[2, 13, 6, 3, 8, 5, 11, 0, 1, 14, 4, 12, 7, 9, 10]⟩)]
def path7_404 : List (Audit64.Path (Codec64.parse key7_404).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_404 : Quick64.row (Codec64.parse key7_404).rows (cert7_404.map Prod.fst) path7_404 = true := by decide
theorem pass7_404 : test key7_404 keys8 cert7_404 = true := by decide +kernel
theorem row7_404 : ready key7_404 keys8 := bundle _ _ cert7_404 path7_404 audit7_404 pass7_404
def key7_55 : Key := [0, 0, 0, 4, 1, 4, 0, 0, 5, 6, 8, 0, 8, 1, 5, 1, 5, 137, 1, 10, 137, 138, 0, 4, 6, 10, 1, 8, 137, 138, 139]
def cert7_55 : List (Raw64.Move × Ticket) := [
  (⟨3,2048,0,0,1⟩,⟨1202,[12, 10, 0, 1, 4, 6, 5, 9, 3, 2, 11, 7, 8],[2, 3, 9, 8, 4, 6, 5, 11, 12, 7, 1, 10, 0]⟩),
  (⟨7,0,2952,0,2⟩,⟨357,[4, 1, 11, 6, 10, 8, 0, 12, 13, 2, 7, 5, 3, 9],[6, 1, 9, 12, 0, 11, 3, 10, 5, 13, 4, 2, 7, 8]⟩),
  (⟨3,0,2952,0,2⟩,⟨571,[3, 0, 2, 9, 12, 13, 10, 4, 5, 7, 8, 1, 11, 6],[1, 11, 2, 0, 7, 8, 13, 9, 10, 3, 6, 12, 4, 5]⟩),
  (⟨12,2304,2952,1,1⟩,⟨1882,[11, 9, 8, 3, 7, 1, 4, 12, 2, 10, 6, 5, 0, 13],[12, 5, 8, 3, 6, 11, 10, 4, 2, 1, 9, 0, 7, 13]⟩),
  (⟨12,2176,2952,1,1⟩,⟨1882,[11, 9, 7, 3, 8, 1, 4, 12, 2, 10, 6, 5, 0, 13],[12, 5, 8, 3, 6, 11, 10, 2, 4, 1, 9, 0, 7, 13]⟩),
  (⟨11,0,2952,0,2⟩,⟨1564,[3, 12, 13, 10, 1, 6, 9, 7, 8, 11, 2, 5, 0, 4],[12, 4, 10, 0, 13, 11, 5, 7, 8, 6, 3, 9, 1, 2]⟩),
  (⟨9,0,2952,0,2⟩,⟨1728,[7, 8, 1, 9, 6, 10, 11, 0, 2, 3, 12, 13, 5, 4],[7, 2, 8, 9, 13, 12, 4, 0, 1, 3, 5, 6, 10, 11]⟩),
  (⟨8,0,2952,0,2⟩,⟨357,[4, 1, 11, 6, 10, 7, 0, 12, 13, 2, 8, 5, 3, 9],[6, 1, 9, 12, 0, 11, 3, 5, 10, 13, 4, 2, 7, 8]⟩),
  (⟨12,2048,2952,1,2⟩,⟨1678,[7, 8, 5, 2, 1, 10, 0, 12, 9, 13, 14, 4, 3, 11, 6],[6, 4, 3, 12, 11, 2, 14, 0, 1, 8, 5, 13, 7, 9, 10]⟩),
  (⟨12,512,2952,1,2⟩,⟨624,[0, 2, 9, 13, 14, 11, 7, 8, 5, 3, 6, 1, 10, 12, 4],[0, 11, 1, 9, 14, 8, 10, 6, 7, 2, 12, 5, 13, 3, 4]⟩),
  (⟨12,256,2952,1,2⟩,⟨705,[12, 11, 6, 1, 4, 5, 13, 14, 8, 10, 9, 3, 2, 7, 0],[14, 3, 12, 11, 4, 5, 2, 13, 8, 10, 9, 1, 0, 6, 7]⟩),
  (⟨12,128,2952,1,2⟩,⟨705,[12, 11, 6, 1, 4, 5, 13, 14, 7, 10, 9, 3, 2, 8, 0],[14, 3, 12, 11, 4, 5, 2, 8, 13, 10, 9, 1, 0, 6, 7]⟩),
  (⟨12,8,2952,1,2⟩,⟨516,[10, 6, 2, 3, 11, 7, 8, 4, 1, 9, 0, 12, 5, 13, 14],[10, 8, 2, 3, 7, 12, 1, 5, 6, 9, 0, 4, 11, 13, 14]⟩)]
def path7_55 : List (Audit64.Path (Codec64.parse key7_55).rows) := [⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_55 : Quick64.row (Codec64.parse key7_55).rows (cert7_55.map Prod.fst) path7_55 = true := by decide
theorem pass7_55 : test key7_55 keys8 cert7_55 = true := by decide +kernel
theorem row7_55 : ready key7_55 keys8 := bundle _ _ cert7_55 path7_55 audit7_55 pass7_55
def key7_246 : Key := [0, 0, 4, 0, 0, 5, 6, 0, 4, 6, 0, 5, 7, 0, 4, 8, 1, 9, 1, 10, 1, 6]
def cert7_246 : List (Raw64.Move × Ticket) := [
  (⟨7,0,896,0,2⟩,⟨289,[3, 0, 10, 11, 4, 6, 7, 5, 8, 9, 2, 1],[1, 11, 10, 0, 4, 7, 5, 6, 8, 9, 2, 3]⟩),
  (⟨9,0,896,0,2⟩,⟨627,[0, 1, 10, 11, 7, 8, 5, 6, 9, 2, 3, 4],[0, 1, 9, 10, 11, 6, 7, 4, 5, 8, 2, 3]⟩),
  (⟨8,0,896,0,2⟩,⟨289,[4, 1, 10, 11, 3, 5, 8, 6, 7, 9, 2, 0],[11, 1, 10, 4, 0, 5, 7, 8, 6, 9, 2, 3]⟩),
  (⟨10,512,896,1,2⟩,⟨389,[2, 10, 11, 12, 0, 1, 9, 5, 6, 7, 8, 3, 4],[4, 5, 0, 11, 12, 7, 8, 9, 10, 6, 1, 2, 3]⟩),
  (⟨10,256,896,1,2⟩,⟨1232,[9, 0, 1, 5, 7, 4, 10, 2, 11, 12, 3, 6, 8],[1, 2, 7, 10, 5, 3, 11, 4, 12, 0, 6, 8, 9]⟩),
  (⟨10,128,896,1,2⟩,⟨1232,[9, 1, 0, 6, 8, 3, 10, 2, 11, 12, 4, 5, 7],[2, 1, 7, 5, 10, 11, 3, 12, 4, 0, 6, 8, 9]⟩),
  (⟨10,0,896,1,3⟩,⟨1128,[9, 5, 6, 11, 12, 13, 0, 1, 2, 10, 3, 4, 7, 8],[6, 7, 8, 10, 11, 1, 2, 12, 13, 0, 9, 3, 4, 5]⟩)]
def path7_246 : List (Audit64.Path (Codec64.parse key7_246).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_246 : Quick64.row (Codec64.parse key7_246).rows (cert7_246.map Prod.fst) path7_246 = true := by decide
theorem pass7_246 : test key7_246 keys8 cert7_246 = true := by decide +kernel
theorem row7_246 : ready key7_246 keys8 := bundle _ _ cert7_246 path7_246 audit7_246 pass7_246
def key7_183 : Key := [0, 0, 1, 1, 132, 0, 5, 0, 5, 8, 1, 4, 9, 1, 4, 8, 1, 5, 132, 133, 0, 6, 0, 7, 13, 0, 4, 13, 14]
def cert7_183 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨1047,[1, 8, 4, 6, 12, 0, 7, 9, 10, 11, 2, 3, 5],[5, 0, 10, 11, 2, 12, 3, 6, 1, 7, 8, 9, 4]⟩)]
def path7_183 : List (Audit64.Path (Codec64.parse key7_183).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_183 : Quick64.row (Codec64.parse key7_183).rows (cert7_183.map Prod.fst) path7_183 = true := by decide
theorem pass7_183 : test key7_183 keys8 cert7_183 = true := by decide +kernel
theorem row7_183 : ready key7_183 keys8 := bundle _ _ cert7_183 path7_183 audit7_183 pass7_183
def key7_118 : Key := [0, 0, 1, 0, 4, 0, 5, 6, 1, 4, 0, 5, 7, 1, 5, 1, 0, 6, 7, 10, 0, 4, 8, 12]
def cert7_118 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1050,[10, 8, 4, 5, 1, 2, 3, 7, 11, 6, 9, 0],[11, 4, 5, 6, 2, 3, 9, 7, 1, 10, 0, 8]⟩)]
def path7_118 : List (Audit64.Path (Codec64.parse key7_118).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_118 : Quick64.row (Codec64.parse key7_118).rows (cert7_118.map Prod.fst) path7_118 = true := by decide
theorem pass7_118 : test key7_118 keys8 cert7_118 = true := by decide +kernel
theorem row7_118 : ready key7_118 keys8 := bundle _ _ cert7_118 path7_118 audit7_118 pass7_118
def key7_692 : Key := [1, 0, 0, 5, 1, 130, 1, 130, 133, 1, 5, 0, 6, 1, 130, 133, 134, 0, 5, 1, 6, 10, 133, 134, 0, 10, 11, 0, 4, 12, 14, 0, 7, 8, 12]
def cert7_692 : List (Raw64.Move × Ticket) := [
  (⟨9,1,0,0,0⟩,⟨749,[8, 5, 6, 7, 1, 10, 2, 0, 3, 4, 11, 9, 12],[7, 4, 6, 8, 9, 1, 2, 3, 0, 11, 5, 10, 12]⟩),
  (⟨9,0,0,0,1⟩,⟨271,[2, 8, 13, 9, 12, 5, 7, 10, 0, 1, 11, 6, 3, 4],[8, 9, 0, 12, 13, 5, 11, 6, 1, 3, 7, 10, 4, 2]⟩)]
def path7_692 : List (Audit64.Path (Codec64.parse key7_692).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_692 : Quick64.row (Codec64.parse key7_692).rows (cert7_692.map Prod.fst) path7_692 = true := by decide
theorem pass7_692 : test key7_692 keys8 cert7_692 = true := by decide +kernel
theorem row7_692 : ready key7_692 keys8 := bundle _ _ cert7_692 path7_692 audit7_692 pass7_692
def key7_398 : Key := [0, 0, 4, 1, 5, 1, 132, 1, 132, 133, 0, 6, 1, 132, 133, 134, 0, 7, 8, 9, 0, 4, 9, 0, 5, 1, 13, 1, 4, 0, 10, 12, 13]
def cert7_398 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1532,[10, 11, 9, 2, 8, 12, 5, 0, 6, 7, 13, 1, 3, 4],[7, 11, 3, 12, 13, 6, 8, 9, 4, 2, 0, 1, 5, 10]⟩)]
def path7_398 : List (Audit64.Path (Codec64.parse key7_398).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_398 : Quick64.row (Codec64.parse key7_398).rows (cert7_398.map Prod.fst) path7_398 = true := by decide
theorem pass7_398 : test key7_398 keys8 cert7_398 = true := by decide +kernel
theorem row7_398 : ready key7_398 keys8 := bundle _ _ cert7_398 path7_398 audit7_398 pass7_398
def key7_889 : Key := [1, 1, 130, 0, 0, 1, 6, 130, 131, 0, 6, 0, 5, 0, 4, 10, 0, 6, 9, 1, 7, 1, 7, 1, 7, 9, 130, 131, 134, 0, 10, 11, 12]
def cert7_889 : List (Raw64.Move × Ticket) := [
  (⟨11,1024,0,0,0⟩,⟨897,[8, 10, 0, 1, 12, 6, 7, 9, 3, 2, 5, 11, 4],[2, 3, 9, 8, 12, 10, 5, 6, 0, 7, 1, 11, 4]⟩),
  (⟨11,512,0,0,0⟩,⟨897,[8, 9, 0, 1, 12, 6, 7, 10, 3, 2, 5, 11, 4],[2, 3, 9, 8, 12, 10, 5, 6, 0, 1, 7, 11, 4]⟩),
  (⟨11,0,0,0,1⟩,⟨899,[12, 13, 0, 1, 6, 7, 11, 3, 9, 10, 4, 2, 5, 8],[2, 3, 11, 7, 10, 12, 4, 5, 13, 8, 9, 6, 0, 1]⟩)]
def path7_889 : List (Audit64.Path (Codec64.parse key7_889).rows) := []
theorem audit7_889 : Quick64.row (Codec64.parse key7_889).rows (cert7_889.map Prod.fst) path7_889 = true := by decide
theorem pass7_889 : test key7_889 keys8 cert7_889 = true := by decide +kernel
theorem row7_889 : ready key7_889 keys8 := bundle _ _ cert7_889 path7_889 audit7_889 pass7_889
def key7_546 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 4, 131, 132, 133, 0, 6, 0, 5, 9, 0, 1, 4, 11, 131, 132, 133, 134, 1, 4, 1, 131, 132, 133, 134, 138, 0, 9, 10, 11, 0, 8, 14, 0, 7, 11, 16]
def cert7_546 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨1840,[8, 1, 2, 10, 7, 0, 3, 5, 6, 13, 12, 9, 11, 4],[5, 1, 2, 6, 13, 7, 8, 4, 0, 11, 3, 12, 10, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨742,[0, 14, 12, 13, 8, 3, 7, 5, 6, 11, 1, 2, 9, 4, 10],[0, 10, 11, 5, 13, 7, 8, 6, 4, 12, 14, 9, 2, 3, 1]⟩)]
def path7_546 : List (Audit64.Path (Codec64.parse key7_546).rows) := []
theorem audit7_546 : Quick64.row (Codec64.parse key7_546).rows (cert7_546.map Prod.fst) path7_546 = true := by decide
theorem pass7_546 : test key7_546 keys8 cert7_546 = true := by decide +kernel
theorem row7_546 : ready key7_546 keys8 := bundle _ _ cert7_546 path7_546 audit7_546 pass7_546
def key7_876 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 6, 13, 0, 7, 12, 0, 8, 13, 15, 0, 5, 12, 14]
def cert7_876 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨333,[7, 9, 1, 3, 6, 5, 11, 13, 10, 12, 8, 14, 2, 4, 0],[14, 2, 12, 3, 13, 5, 4, 0, 10, 1, 8, 6, 9, 7, 11]⟩)]
def path7_876 : List (Audit64.Path (Codec64.parse key7_876).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_876 : Quick64.row (Codec64.parse key7_876).rows (cert7_876.map Prod.fst) path7_876 = true := by decide
theorem pass7_876 : test key7_876 keys8 cert7_876 = true := by decide +kernel
theorem row7_876 : ready key7_876 keys8 := bundle _ _ cert7_876 path7_876 audit7_876 pass7_876
end Joined64
