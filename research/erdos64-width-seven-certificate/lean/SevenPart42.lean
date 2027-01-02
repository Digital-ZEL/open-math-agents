import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_329 : Key := [1, 0, 1, 0, 5, 0, 5, 7, 0, 6, 1, 7, 1, 8, 0, 4, 5, 9, 1, 130, 132, 1, 130, 132, 139, 0, 9, 13, 14]
def cert6_329 : List (Raw64.Move × Ticket) := [
  (⟨2,192,1,0,0⟩,⟨166,[1, 2, 0, 6, 7, 3, 4, 11, 5, 8, 9, 10],[2, 0, 1, 5, 6, 8, 3, 4, 9, 10, 11, 7]⟩),
  (⟨0,192,0,0,0⟩,⟨106,[0, 3, 4, 9, 10, 11, 2, 5, 8, 6, 7, 1],[0, 11, 6, 1, 2, 7, 9, 10, 8, 3, 4, 5]⟩),
  (⟨2,64,1,0,1⟩,⟨943,[9, 10, 0, 1, 6, 7, 11, 5, 2, 12, 8, 4, 3],[2, 3, 8, 12, 11, 7, 4, 5, 10, 0, 1, 6, 9]⟩),
  (⟨2,128,1,0,1⟩,⟨943,[9, 10, 0, 1, 7, 6, 11, 5, 2, 12, 8, 3, 4],[2, 3, 8, 11, 12, 7, 5, 4, 10, 0, 1, 6, 9]⟩),
  (⟨0,64,0,0,1⟩,⟨564,[4, 7, 5, 11, 0, 8, 9, 10, 6, 12, 3, 1, 2],[4, 11, 12, 10, 0, 2, 8, 1, 5, 6, 7, 3, 9]⟩),
  (⟨0,128,0,0,1⟩,⟨564,[3, 6, 5, 11, 0, 8, 9, 10, 7, 12, 4, 1, 2],[4, 11, 12, 0, 10, 2, 1, 8, 5, 6, 7, 3, 9]⟩),
  (⟨12,193,1733,1,0⟩,⟨562,[12, 0, 11, 8, 5, 3, 4, 2, 9, 10, 1, 6, 7],[1, 10, 7, 5, 6, 4, 11, 12, 3, 8, 9, 2, 0]⟩),
  (⟨12,1029,1733,1,0⟩,⟨676,[2, 1, 3, 4, 12, 6, 7, 0, 10, 11, 9, 5, 8],[7, 1, 0, 2, 3, 11, 5, 6, 12, 10, 8, 9, 4]⟩),
  (⟨12,517,1733,1,0⟩,⟨676,[2, 1, 3, 4, 12, 6, 7, 0, 9, 11, 10, 5, 8],[7, 1, 0, 2, 3, 11, 5, 6, 12, 8, 10, 9, 4]⟩),
  (⟨7,0,1733,0,2⟩,⟨745,[0, 3, 2, 9, 10, 5, 7, 8, 6, 1, 4, 11, 12, 13],[0, 9, 2, 1, 10, 5, 8, 6, 7, 3, 4, 11, 12, 13]⟩),
  (⟨6,0,1733,0,2⟩,⟨745,[0, 4, 2, 9, 10, 5, 6, 8, 7, 1, 3, 11, 12, 13],[0, 9, 2, 10, 1, 5, 6, 8, 7, 3, 4, 11, 12, 13]⟩),
  (⟨2,0,1733,0,2⟩,⟨261,[5, 8, 3, 4, 6, 7, 9, 10, 11, 2, 12, 13, 1, 0],[13, 12, 9, 2, 3, 0, 4, 5, 1, 6, 7, 8, 10, 11]⟩),
  (⟨0,0,1733,0,2⟩,⟨386,[3, 4, 6, 7, 9, 10, 2, 11, 8, 5, 1, 12, 13, 0],[13, 10, 6, 0, 1, 9, 2, 3, 8, 4, 5, 7, 11, 12]⟩),
  (⟨12,192,1733,1,1⟩,⟨196,[5, 1, 9, 10, 0, 8, 13, 3, 4, 2, 12, 6, 7, 11],[4, 1, 9, 7, 8, 0, 11, 12, 5, 2, 3, 13, 10, 6]⟩),
  (⟨12,1028,1733,1,1⟩,⟨743,[9, 1, 6, 7, 0, 8, 3, 4, 13, 11, 12, 10, 2, 5],[4, 1, 12, 6, 7, 13, 2, 3, 5, 0, 11, 9, 10, 8]⟩),
  (⟨12,516,1733,1,1⟩,⟨743,[10, 1, 6, 7, 0, 8, 3, 4, 13, 11, 12, 9, 2, 5],[4, 1, 12, 6, 7, 13, 2, 3, 5, 11, 0, 9, 10, 8]⟩),
  (⟨12,1025,1733,1,1⟩,⟨545,[12, 6, 7, 2, 10, 3, 4, 8, 0, 13, 9, 1, 11, 5],[8, 11, 3, 5, 6, 13, 1, 2, 7, 10, 4, 12, 0, 9]⟩),
  (⟨12,513,1733,1,1⟩,⟨545,[12, 6, 7, 2, 9, 3, 4, 8, 0, 13, 10, 1, 11, 5],[8, 11, 3, 5, 6, 13, 1, 2, 7, 4, 10, 12, 0, 9]⟩),
  (⟨12,129,1733,1,1⟩,⟨497,[3, 0, 13, 6, 2, 12, 8, 7, 11, 1, 4, 5, 9, 10],[1, 9, 4, 0, 10, 11, 3, 7, 6, 12, 13, 8, 5, 2]⟩),
  (⟨12,65,1733,1,1⟩,⟨497,[4, 0, 13, 7, 2, 12, 8, 6, 11, 1, 3, 5, 9, 10],[1, 9, 4, 10, 0, 11, 7, 3, 6, 12, 13, 8, 5, 2]⟩),
  (⟨12,5,1733,1,1⟩,⟨215,[5, 12, 2, 3, 4, 0, 8, 13, 9, 10, 11, 6, 7, 1],[5, 13, 2, 3, 4, 0, 11, 12, 6, 8, 9, 10, 1, 7]⟩),
  (⟨10,0,1733,0,2⟩,⟨328,[3, 4, 2, 1, 6, 7, 5, 9, 8, 12, 13, 11, 0, 10],[12, 3, 2, 0, 1, 6, 4, 5, 8, 7, 13, 11, 9, 10]⟩),
  (⟨9,0,1733,0,2⟩,⟨328,[3, 4, 2, 1, 6, 7, 5, 10, 8, 12, 13, 11, 0, 9],[12, 3, 2, 0, 1, 6, 4, 5, 8, 13, 7, 11, 9, 10]⟩)]
def path6_329 : List (Audit64.Path (Codec64.parse key6_329).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_329 : Quick64.row (Codec64.parse key6_329).rows (cert6_329.map Prod.fst) path6_329 = true := by decide
theorem pass6_329 : test key6_329 keys7 cert6_329 = true := by decide +kernel
theorem row6_329 : ready key6_329 keys7 := bundle _ _ cert6_329 path6_329 audit6_329 pass6_329
def key6_102 : Key := [0, 0, 1, 5, 1, 4, 132, 0, 4, 0, 5, 8, 1, 8, 132, 133, 1, 9, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_102 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[2, 10, 7, 8, 0, 6, 4, 12, 5, 1, 11, 9, 3],[4, 9, 0, 12, 6, 8, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[2, 11, 7, 8, 0, 6, 4, 12, 5, 1, 10, 9, 3],[4, 9, 0, 12, 6, 8, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 5, 7, 10, 8, 3, 4, 2, 9, 11, 1, 0, 6],[11, 10, 7, 5, 6, 1, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 5, 7, 11, 8, 3, 4, 2, 9, 10, 1, 0, 6],[11, 10, 7, 5, 6, 1, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨171,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨171,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨45,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 2, 5, 10, 11, 0, 7, 6, 1, 3],[9, 12, 5, 13, 4, 6, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 3, 4, 10, 11, 1, 6, 7, 0, 2],[12, 9, 13, 5, 6, 4, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 5, 4, 3, 0, 2, 6, 7],[10, 6, 11, 9, 8, 7, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 4, 5, 2, 1, 3, 7, 6],[6, 10, 9, 11, 7, 8, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 0, 1, 6, 8, 4, 13, 3, 7, 9, 5, 10],[3, 4, 2, 9, 7, 12, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 0, 1, 6, 8, 4, 13, 3, 7, 9, 5, 11],[3, 4, 2, 9, 7, 12, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,136,3276,1,1⟩,⟨535,[1, 6, 7, 2, 4, 12, 3, 8, 10, 11, 13, 0, 5, 9],[11, 0, 3, 6, 4, 12, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 1, 0, 7, 8, 5, 13, 2, 6, 9, 4, 10],[4, 3, 9, 2, 12, 7, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 1, 0, 7, 8, 5, 13, 2, 6, 9, 4, 11],[4, 3, 9, 2, 12, 7, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,68,3276,1,1⟩,⟨535,[0, 7, 6, 3, 5, 12, 2, 8, 10, 11, 13, 1, 4, 9],[0, 11, 6, 3, 12, 4, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨836,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨365,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨365,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_102 : List (Audit64.Path (Codec64.parse key6_102).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_102 : Quick64.row (Codec64.parse key6_102).rows (cert6_102.map Prod.fst) path6_102 = true := by decide
theorem pass6_102 : test key6_102 keys7 cert6_102 = true := by decide +kernel
theorem row6_102 : ready key6_102 keys7 := bundle _ _ cert6_102 path6_102 audit6_102 pass6_102
def key6_376 : Key := [1, 1, 0, 1, 6, 130, 1, 133, 0, 0, 9, 0, 6, 8, 10, 0, 4, 6, 9, 1, 10, 0, 5, 8, 9]
def cert6_376 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨326,[2, 8, 1, 6, 0, 3, 4, 10, 9, 5, 7],[4, 2, 0, 5, 6, 9, 3, 10, 1, 8, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨567,[6, 9, 2, 8, 4, 10, 5, 7, 0, 3, 1, 11],[8, 10, 2, 9, 4, 6, 0, 7, 3, 1, 5, 11]⟩)]
def path6_376 : List (Audit64.Path (Codec64.parse key6_376).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_376 : Quick64.row (Codec64.parse key6_376).rows (cert6_376.map Prod.fst) path6_376 = true := by decide
theorem pass6_376 : test key6_376 keys7 cert6_376 = true := by decide +kernel
theorem row6_376 : ready key6_376 keys7 := bundle _ _ cert6_376 path6_376 audit6_376 pass6_376
def key6_149 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 4, 7, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 134, 135, 136, 137, 1, 7, 1, 7, 0, 5, 11, 12, 0, 6, 9, 10]
def cert6_149 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨264,[1, 2, 3, 4, 9, 10, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 4, 5, 6, 7]⟩),
  (⟨4,1024,0,0,0⟩,⟨264,[1, 2, 3, 4, 10, 9, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 5, 4, 6, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨412,[3, 13, 1, 2, 11, 12, 5, 6, 7, 8, 4, 9, 10, 0],[13, 2, 3, 0, 10, 6, 7, 8, 9, 11, 12, 4, 5, 1]⟩)]
def path6_149 : List (Audit64.Path (Codec64.parse key6_149).rows) := []
theorem audit6_149 : Quick64.row (Codec64.parse key6_149).rows (cert6_149.map Prod.fst) path6_149 = true := by decide
theorem pass6_149 : test key6_149 keys7 cert6_149 = true := by decide +kernel
theorem row6_149 : ready key6_149 keys7 := bundle _ _ cert6_149 path6_149 audit6_149 pass6_149
def key6_381 : Key := [1, 1, 0, 4, 1, 130, 0, 6, 7, 0, 6, 8, 1, 0, 9, 0, 5, 10, 1, 11, 130, 133, 1, 11, 130, 133, 139, 0, 4, 10, 12]
def cert6_381 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨707,[3, 7, 12, 5, 9, 10, 0, 11, 6, 4, 8, 1, 2],[6, 11, 12, 0, 9, 3, 8, 1, 10, 4, 5, 7, 2]⟩)]
def path6_381 : List (Audit64.Path (Codec64.parse key6_381).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_381 : Quick64.row (Codec64.parse key6_381).rows (cert6_381.map Prod.fst) path6_381 = true := by decide
theorem pass6_381 : test key6_381 keys7 cert6_381 = true := by decide +kernel
theorem row6_381 : ready key6_381 keys7 := bundle _ _ cert6_381 path6_381 audit6_381 pass6_381
def key6_226 : Key := [0, 1, 1, 1, 131, 132, 1, 131, 132, 133, 0, 4, 5, 0, 4, 6, 9, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 137, 0, 11, 12, 0, 5, 6, 13, 0, 4, 7, 8]
def cert6_226 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨71,[0, 9, 10, 11, 5, 2, 12, 3, 4, 1, 6, 7, 8],[0, 9, 5, 7, 8, 4, 10, 11, 12, 1, 2, 3, 6]⟩)]
def path6_226 : List (Audit64.Path (Codec64.parse key6_226).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_226 : Quick64.row (Codec64.parse key6_226).rows (cert6_226.map Prod.fst) path6_226 = true := by decide
theorem pass6_226 : test key6_226 keys7 cert6_226 = true := by decide +kernel
theorem row6_226 : ready key6_226 keys7 := bundle _ _ cert6_226 path6_226 audit6_226 pass6_226
def key6_452 : Key := [1, 1, 130, 1, 130, 131, 0, 6, 1, 130, 131, 132, 1, 130, 131, 132, 134, 0, 6, 9, 0, 10, 0, 4, 5, 0, 7, 9, 12, 0, 7, 8, 11, 1, 11]
def cert6_452 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨398,[2, 6, 5, 0, 1, 9, 4, 8, 3, 7, 11, 12, 10],[3, 4, 0, 8, 6, 2, 1, 9, 7, 5, 12, 10, 11]⟩)]
def path6_452 : List (Audit64.Path (Codec64.parse key6_452).rows) := [⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_452 : Quick64.row (Codec64.parse key6_452).rows (cert6_452.map Prod.fst) path6_452 = true := by decide
theorem pass6_452 : test key6_452 keys7 cert6_452 = true := by decide +kernel
theorem row6_452 : ready key6_452 keys7 := bundle _ _ cert6_452 path6_452 audit6_452 pass6_452
end Joined64
