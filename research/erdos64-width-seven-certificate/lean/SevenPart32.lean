import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_151 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 7, 1, 7, 134, 1, 5, 0, 6, 1, 11, 0, 7, 11, 1, 4, 1, 13, 134, 135, 140]
def cert6_151 : List (Raw64.Move × Ticket) := [
  (⟨6,2304,48,0,0⟩,⟨336,[2, 1, 11, 8, 0, 6, 10, 3, 9, 4, 5, 7],[4, 1, 0, 7, 9, 10, 5, 11, 3, 8, 6, 2]⟩),
  (⟨6,256,48,0,1⟩,⟨538,[7, 11, 4, 5, 9, 1, 3, 12, 6, 8, 0, 2, 10],[10, 5, 11, 6, 2, 3, 8, 0, 9, 4, 12, 1, 7]⟩),
  (⟨6,2048,48,0,1⟩,⟨516,[7, 4, 5, 1, 8, 2, 3, 9, 0, 11, 6, 10, 12],[8, 3, 5, 6, 1, 2, 10, 0, 4, 7, 11, 9, 12]⟩),
  (⟨5,256,16,0,1⟩,⟨154,[2, 3, 12, 10, 8, 11, 0, 7, 5, 1, 9, 6, 4],[6, 9, 0, 1, 12, 8, 11, 7, 4, 10, 3, 5, 2]⟩),
  (⟨4,256,0,0,1⟩,⟨783,[6, 10, 3, 1, 8, 5, 11, 2, 0, 9, 4, 12, 7],[8, 3, 7, 2, 10, 5, 0, 12, 4, 9, 1, 6, 11]⟩),
  (⟨12,1344,3440,1,0⟩,⟨563,[12, 8, 3, 7, 9, 0, 1, 11, 4, 5, 2, 6, 10],[5, 6, 10, 2, 8, 9, 11, 3, 1, 4, 12, 7, 0]⟩),
  (⟨12,2336,3440,1,0⟩,⟨677,[11, 2, 0, 1, 12, 6, 10, 8, 5, 3, 4, 9, 7],[2, 3, 1, 9, 10, 8, 5, 12, 7, 11, 6, 0, 4]⟩),
  (⟨12,2320,3440,1,0⟩,⟨677,[11, 2, 0, 1, 12, 6, 10, 8, 4, 3, 5, 9, 7],[2, 3, 1, 9, 8, 10, 5, 12, 7, 11, 6, 0, 4]⟩),
  (⟨8,1024,112,0,1⟩,⟨635,[6, 0, 8, 4, 5, 1, 7, 9, 12, 11, 2, 10, 3],[1, 5, 10, 12, 3, 4, 0, 6, 2, 7, 11, 9, 8]⟩),
  (⟨6,0,3440,0,2⟩,⟨745,[8, 0, 11, 4, 5, 9, 6, 7, 10, 2, 1, 3, 12, 13],[1, 10, 9, 11, 3, 4, 6, 7, 0, 5, 8, 2, 12, 13]⟩),
  (⟨5,0,3440,0,2⟩,⟨329,[0, 1, 11, 2, 6, 10, 9, 4, 7, 12, 13, 3, 8, 5],[0, 1, 3, 11, 7, 13, 4, 8, 12, 6, 5, 2, 9, 10]⟩),
  (⟨4,0,3440,0,2⟩,⟨329,[0, 1, 11, 2, 6, 10, 9, 5, 7, 12, 13, 3, 8, 4],[0, 1, 3, 11, 13, 7, 4, 8, 12, 6, 5, 2, 9, 10]⟩),
  (⟨12,2304,3440,1,1⟩,⟨216,[9, 12, 11, 0, 1, 8, 7, 13, 4, 5, 3, 6, 10, 2],[3, 4, 13, 10, 8, 9, 11, 6, 5, 0, 12, 2, 1, 7]⟩),
  (⟨12,1280,3440,1,1⟩,⟨497,[1, 8, 13, 6, 11, 12, 7, 10, 3, 2, 0, 9, 4, 5],[10, 0, 9, 8, 12, 13, 3, 6, 1, 11, 7, 4, 5, 2]⟩),
  (⟨12,1088,3440,1,1⟩,⟨197,[9, 2, 4, 5, 8, 7, 13, 0, 1, 11, 12, 6, 10, 3],[7, 8, 1, 13, 2, 3, 11, 5, 4, 0, 12, 9, 10, 6]⟩),
  (⟨12,320,3440,1,1⟩,⟨497,[0, 8, 13, 10, 11, 12, 7, 6, 3, 2, 1, 9, 4, 5],[0, 10, 9, 8, 12, 13, 7, 6, 1, 11, 3, 4, 5, 2]⟩),
  (⟨12,2080,3440,1,1⟩,⟨744,[4, 2, 6, 10, 8, 7, 0, 1, 13, 3, 12, 5, 11, 9],[6, 7, 1, 9, 0, 11, 2, 5, 4, 13, 3, 12, 10, 8]⟩),
  (⟨12,288,3440,1,1⟩,⟨546,[12, 6, 10, 11, 5, 0, 1, 7, 8, 13, 4, 2, 3, 9],[5, 6, 11, 12, 10, 4, 1, 7, 8, 13, 2, 3, 0, 9]⟩),
  (⟨12,2064,3440,1,1⟩,⟨744,[5, 2, 6, 10, 8, 7, 0, 1, 13, 3, 12, 4, 11, 9],[6, 7, 1, 9, 11, 0, 2, 5, 4, 13, 3, 12, 10, 8]⟩),
  (⟨12,272,3440,1,1⟩,⟨546,[12, 6, 10, 11, 4, 0, 1, 7, 8, 13, 5, 2, 3, 9],[5, 6, 11, 12, 4, 10, 1, 7, 8, 13, 2, 3, 0, 9]⟩),
  (⟨11,0,3440,0,2⟩,⟨266,[9, 7, 0, 1, 6, 10, 4, 5, 3, 11, 12, 13, 2, 8],[2, 3, 12, 8, 6, 7, 4, 1, 13, 0, 5, 9, 10, 11]⟩),
  (⟨10,0,3440,0,2⟩,⟨745,[8, 1, 11, 4, 5, 9, 10, 7, 6, 2, 0, 3, 12, 13],[10, 1, 9, 11, 3, 4, 8, 7, 0, 5, 6, 2, 12, 13]⟩),
  (⟨8,0,3440,0,2⟩,⟨396,[0, 1, 6, 10, 4, 5, 11, 3, 7, 9, 2, 12, 13, 8],[0, 1, 10, 7, 4, 5, 2, 8, 13, 9, 3, 6, 11, 12]⟩)]
def path6_151 : List (Audit64.Path (Codec64.parse key6_151).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_151 : Quick64.row (Codec64.parse key6_151).rows (cert6_151.map Prod.fst) path6_151 = true := by decide
theorem pass6_151 : test key6_151 keys7 cert6_151 = true := by decide +kernel
theorem row6_151 : ready key6_151 keys7 := bundle _ _ cert6_151 path6_151 audit6_151 pass6_151
def key6_256 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 4, 0, 4, 9, 0, 5, 6, 9, 0, 7, 8, 10, 0, 4, 1, 13, 1, 13]
def cert6_256 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,14,0,1⟩,⟨702,[10, 8, 12, 4, 0, 11, 5, 9, 1, 2, 3, 6, 7],[4, 8, 9, 10, 3, 6, 11, 12, 1, 7, 0, 5, 2]⟩),
  (⟨4,2048,14,0,1⟩,⟨702,[11, 8, 12, 4, 0, 10, 5, 9, 1, 2, 3, 6, 7],[4, 8, 9, 10, 3, 6, 11, 12, 1, 7, 5, 0, 2]⟩),
  (⟨3,1024,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 6, 10, 7, 5, 11, 4, 0, 8],[11, 0, 1, 3, 10, 8, 5, 7, 12, 4, 6, 9, 2]⟩),
  (⟨3,2048,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 6, 11, 7, 5, 10, 4, 0, 8],[11, 0, 1, 3, 10, 8, 5, 7, 12, 4, 9, 6, 2]⟩),
  (⟨2,1024,2,0,1⟩,⟨933,[1, 11, 10, 8, 0, 12, 9, 7, 5, 2, 6, 3, 4],[4, 0, 9, 11, 12, 8, 10, 7, 3, 6, 2, 1, 5]⟩),
  (⟨2,2048,2,0,1⟩,⟨933,[1, 10, 11, 8, 0, 12, 9, 7, 5, 2, 6, 3, 4],[4, 0, 9, 11, 12, 8, 10, 7, 3, 6, 1, 2, 5]⟩),
  (⟨1,1024,0,0,1⟩,⟨156,[1, 0, 2, 11, 3, 4, 9, 7, 12, 6, 8, 10, 5],[1, 0, 2, 4, 5, 12, 9, 7, 10, 6, 11, 3, 8]⟩),
  (⟨1,2048,0,0,1⟩,⟨156,[1, 0, 2, 10, 3, 4, 9, 7, 12, 6, 8, 11, 5],[1, 0, 2, 4, 5, 12, 9, 7, 10, 6, 3, 11, 8]⟩),
  (⟨10,2048,30,0,1⟩,⟨143,[7, 8, 11, 12, 0, 9, 10, 1, 2, 3, 4, 5, 6],[4, 7, 8, 9, 10, 11, 12, 0, 1, 5, 6, 2, 3]⟩),
  (⟨4,0,3102,0,2⟩,⟨77,[4, 0, 5, 8, 1, 2, 10, 11, 12, 13, 3, 7, 9, 6],[1, 4, 5, 10, 0, 2, 13, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨3,0,3102,0,2⟩,⟨77,[3, 0, 5, 8, 1, 2, 10, 11, 12, 13, 4, 7, 9, 6],[1, 4, 5, 0, 10, 2, 13, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨2,0,3102,0,2⟩,⟨77,[2, 0, 6, 7, 3, 4, 10, 11, 12, 13, 1, 8, 9, 5],[1, 10, 0, 4, 5, 13, 2, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨1,0,3102,0,2⟩,⟨77,[1, 0, 6, 7, 3, 4, 10, 11, 12, 13, 2, 8, 9, 5],[1, 0, 10, 4, 5, 13, 2, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨11,0,3102,0,2⟩,⟨75,[11, 5, 6, 9, 1, 2, 3, 4, 12, 13, 10, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 10, 0, 8, 9]⟩),
  (⟨10,0,3102,0,2⟩,⟨75,[10, 5, 6, 9, 1, 2, 3, 4, 12, 13, 11, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 0, 10, 8, 9]⟩)]
def path6_256 : List (Audit64.Path (Codec64.parse key6_256).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_256 : Quick64.row (Codec64.parse key6_256).rows (cert6_256.map Prod.fst) path6_256 = true := by decide
theorem pass6_256 : test key6_256 keys7 cert6_256 = true := by decide +kernel
theorem row6_256 : ready key6_256 keys7 := bundle _ _ cert6_256 path6_256 audit6_256 pass6_256
def key6_54 : Key := [0, 0, 1, 0, 4, 0, 5, 0, 4, 5, 8, 1, 4, 7, 1, 8, 0, 5, 6, 7]
def cert6_54 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨246,[0, 5, 8, 1, 3, 4, 6, 7, 9, 2],[0, 3, 9, 4, 5, 1, 6, 7, 2, 8]⟩)]
def path6_54 : List (Audit64.Path (Codec64.parse key6_54).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_54 : Quick64.row (Codec64.parse key6_54).rows (cert6_54.map Prod.fst) path6_54 = true := by decide
theorem pass6_54 : test key6_54 keys7 cert6_54 = true := by decide +kernel
theorem row6_54 : ready key6_54 keys7 := bundle _ _ cert6_54 path6_54 audit6_54 pass6_54
def key6_270 : Key := [0, 1, 4, 0, 0, 5, 6, 0, 1, 8, 131, 1, 4, 131, 135, 1, 131, 135, 136, 1, 131, 135, 136, 137, 1, 7, 1, 6, 137, 138, 0, 4, 6, 8, 0, 8, 11, 12]
def cert6_270 : List (Raw64.Move × Ticket) := [
  (⟨1,512,0,0,0⟩,⟨418,[3, 6, 11, 10, 0, 12, 9, 7, 8, 4, 2, 5, 1],[4, 12, 10, 0, 9, 11, 1, 7, 8, 6, 3, 2, 5]⟩),
  (⟨1,0,0,0,1⟩,⟨825,[6, 10, 13, 5, 1, 2, 3, 12, 7, 8, 0, 4, 11, 9],[10, 4, 5, 6, 11, 3, 0, 8, 9, 13, 1, 12, 7, 2]⟩)]
def path6_270 : List (Audit64.Path (Codec64.parse key6_270).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_270 : Quick64.row (Codec64.parse key6_270).rows (cert6_270.map Prod.fst) path6_270 = true := by decide
theorem pass6_270 : test key6_270 keys7 cert6_270 = true := by decide +kernel
theorem row6_270 : ready key6_270 keys7 := bundle _ _ cert6_270 path6_270 audit6_270 pass6_270
def key6_65 : Key := [0, 0, 1, 1, 0, 6, 0, 7, 8, 1, 5, 133, 1, 4, 133, 136, 0, 8, 10, 11, 1, 5, 133, 136, 137, 1, 4, 133, 136, 137, 139, 0, 4, 5, 9]
def cert6_65 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨773,[2, 12, 0, 8, 4, 6, 7, 10, 11, 1, 5, 3, 9],[2, 9, 0, 11, 4, 10, 5, 6, 3, 12, 7, 8, 1]⟩)]
def path6_65 : List (Audit64.Path (Codec64.parse key6_65).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_65 : Quick64.row (Codec64.parse key6_65).rows (cert6_65.map Prod.fst) path6_65 = true := by decide
theorem pass6_65 : test key6_65 keys7 cert6_65 = true := by decide +kernel
theorem row6_65 : ready key6_65 keys7 := bundle _ _ cert6_65 path6_65 audit6_65 pass6_65
def key6_314 : Key := [1, 0, 0, 5, 0, 1, 0, 5, 6, 1, 6, 134, 1, 5, 134, 136, 0, 4, 10, 11, 1, 7, 134, 136, 137, 1, 7, 134, 136, 137, 139, 0, 7, 8, 9]
def cert6_314 : List (Raw64.Move × Ticket) := [
  (⟨6,1,0,0,0⟩,⟨674,[7, 2, 5, 6, 3, 9, 10, 8, 11, 4, 0, 1],[10, 11, 1, 4, 9, 2, 3, 0, 7, 5, 6, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨132,[3, 6, 0, 8, 11, 4, 1, 2, 9, 10, 12, 7, 5],[2, 6, 7, 0, 5, 12, 1, 11, 3, 8, 9, 4, 10]⟩)]
def path6_314 : List (Audit64.Path (Codec64.parse key6_314).rows) := []
theorem audit6_314 : Quick64.row (Codec64.parse key6_314).rows (cert6_314.map Prod.fst) path6_314 = true := by decide
theorem pass6_314 : test key6_314 keys7 cert6_314 = true := by decide +kernel
theorem row6_314 : ready key6_314 keys7 := bundle _ _ cert6_314 path6_314 audit6_314 pass6_314
def key6_261 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 0, 5, 9, 0, 5, 0, 7, 8, 0, 4, 6, 11, 0, 4, 9, 12, 1, 4, 10, 131, 132, 133, 134, 135, 1, 11, 131, 132, 133, 134, 135, 141]
def cert6_261 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨11,[6, 9, 10, 13, 8, 11, 12, 2, 1, 7, 0, 3, 4, 5],[10, 8, 7, 11, 12, 13, 0, 9, 4, 1, 2, 5, 6, 3]⟩)]
def path6_261 : List (Audit64.Path (Codec64.parse key6_261).rows) := []
theorem audit6_261 : Quick64.row (Codec64.parse key6_261).rows (cert6_261.map Prod.fst) path6_261 = true := by decide
theorem pass6_261 : test key6_261 keys7 cert6_261 = true := by decide +kernel
theorem row6_261 : ready key6_261 keys7 := bundle _ _ cert6_261 path6_261 audit6_261 pass6_261
end Joined64
