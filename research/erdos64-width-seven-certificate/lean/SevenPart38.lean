import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_98 : Key := [0, 0, 1, 5, 1, 0, 4, 7, 0, 4, 5, 1, 4, 1, 132, 1, 132, 137, 0, 5, 8, 1, 13, 132, 137, 138, 0, 9, 11, 12]
def cert6_98 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,12,0,1⟩,⟨708,[2, 11, 12, 5, 10, 3, 0, 9, 6, 4, 1, 7, 8],[6, 10, 0, 5, 9, 3, 8, 11, 12, 7, 4, 1, 2]⟩),
  (⟨3,256,4,0,1⟩,⟨619,[2, 11, 4, 0, 10, 3, 8, 12, 9, 6, 1, 7, 5],[3, 10, 0, 5, 2, 12, 9, 11, 6, 8, 4, 1, 7]⟩),
  (⟨3,128,4,0,1⟩,⟨619,[2, 11, 4, 0, 10, 3, 7, 12, 9, 6, 1, 8, 5],[3, 10, 0, 5, 2, 12, 9, 6, 11, 8, 4, 1, 7]⟩),
  (⟨2,8,0,0,1⟩,⟨17,[0, 11, 2, 10, 7, 8, 12, 9, 5, 4, 1, 6, 3],[0, 10, 2, 12, 9, 8, 11, 4, 5, 7, 3, 1, 6]⟩),
  (⟨2,64,0,0,1⟩,⟨828,[12, 10, 3, 7, 8, 4, 1, 6, 11, 2, 0, 5, 9],[10, 6, 9, 2, 5, 11, 7, 3, 4, 12, 1, 8, 0]⟩),
  (⟨12,324,1484,1,0⟩,⟨171,[0, 1, 3, 10, 11, 8, 4, 9, 2, 6, 7, 12, 5],[0, 1, 8, 2, 6, 12, 9, 10, 5, 7, 3, 4, 11]⟩),
  (⟨12,196,1484,1,0⟩,⟨171,[0, 1, 3, 10, 11, 7, 4, 9, 2, 6, 8, 12, 5],[0, 1, 8, 2, 6, 12, 9, 5, 10, 7, 3, 4, 11]⟩),
  (⟨7,0,1484,0,2⟩,⟨365,[4, 9, 2, 6, 12, 13, 7, 8, 5, 0, 1, 11, 3, 10],[9, 10, 2, 12, 0, 8, 3, 6, 7, 1, 13, 11, 4, 5]⟩),
  (⟨6,0,1484,0,2⟩,⟨793,[12, 13, 5, 11, 7, 8, 1, 9, 4, 6, 0, 2, 3, 10],[10, 6, 11, 12, 8, 2, 9, 4, 5, 7, 13, 3, 0, 1]⟩),
  (⟨3,0,1484,0,2⟩,⟨335,[11, 5, 12, 13, 9, 6, 4, 7, 8, 1, 3, 10, 0, 2],[12, 9, 13, 10, 6, 1, 5, 7, 8, 4, 11, 0, 2, 3]⟩),
  (⟨2,0,1484,0,2⟩,⟨793,[12, 13, 5, 11, 7, 8, 0, 4, 9, 2, 1, 6, 10, 3],[6, 10, 9, 13, 7, 2, 11, 4, 5, 8, 12, 3, 0, 1]⟩),
  (⟨12,1088,1484,1,1⟩,⟨535,[1, 3, 10, 2, 4, 12, 6, 11, 7, 8, 13, 0, 9, 5],[11, 0, 3, 1, 4, 13, 6, 8, 9, 12, 2, 7, 5, 10]⟩),
  (⟨12,320,1484,1,1⟩,⟨770,[8, 12, 2, 0, 1, 3, 11, 4, 13, 6, 10, 5, 9, 7],[3, 4, 2, 5, 7, 11, 9, 13, 0, 12, 10, 6, 1, 8]⟩),
  (⟨12,192,1484,1,1⟩,⟨770,[7, 12, 2, 0, 1, 3, 11, 4, 13, 6, 10, 5, 9, 8],[3, 4, 2, 5, 7, 11, 9, 0, 13, 12, 10, 6, 1, 8]⟩),
  (⟨12,260,1484,1,1⟩,⟨770,[8, 12, 6, 1, 0, 10, 11, 9, 13, 2, 3, 5, 4, 7],[4, 3, 9, 10, 12, 11, 2, 13, 0, 7, 5, 6, 1, 8]⟩),
  (⟨12,132,1484,1,1⟩,⟨770,[7, 12, 6, 1, 0, 10, 11, 9, 13, 2, 3, 5, 4, 8],[4, 3, 9, 10, 12, 11, 2, 0, 13, 7, 5, 6, 1, 8]⟩),
  (⟨12,68,1484,1,1⟩,⟨836,[13, 7, 8, 0, 1, 4, 9, 5, 11, 3, 10, 12, 2, 6],[3, 4, 12, 9, 5, 7, 13, 1, 2, 6, 10, 8, 11, 0]⟩),
  (⟨12,12,1484,1,1⟩,⟨535,[0, 10, 3, 6, 9, 12, 2, 11, 7, 8, 13, 1, 4, 5],[0, 11, 6, 2, 12, 13, 3, 8, 9, 4, 1, 7, 5, 10]⟩),
  (⟨10,0,1484,0,2⟩,⟨335,[11, 5, 12, 13, 4, 2, 9, 7, 8, 0, 10, 3, 1, 6],[9, 12, 5, 11, 4, 1, 13, 7, 8, 6, 10, 0, 2, 3]⟩),
  (⟨8,0,1484,0,2⟩,⟨365,[4, 9, 2, 6, 12, 13, 8, 7, 5, 0, 1, 11, 3, 10],[9, 10, 2, 12, 0, 8, 3, 7, 6, 1, 13, 11, 4, 5]⟩)]
def path6_98 : List (Audit64.Path (Codec64.parse key6_98).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_98 : Quick64.row (Codec64.parse key6_98).rows (cert6_98.map Prod.fst) path6_98 = true := by decide
theorem pass6_98 : test key6_98 keys7 cert6_98 = true := by decide +kernel
theorem row6_98 : ready key6_98 keys7 := bundle _ _ cert6_98 path6_98 audit6_98 pass6_98
def key6_103 : Key := [0, 0, 1, 5, 1, 4, 132, 0, 4, 0, 5, 8, 1, 9, 132, 133, 1, 8, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_103 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[3, 10, 7, 8, 1, 6, 5, 12, 4, 0, 11, 9, 2],[9, 4, 12, 0, 8, 6, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[3, 11, 7, 8, 1, 6, 5, 12, 4, 0, 10, 9, 2],[9, 4, 12, 0, 8, 6, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 4, 7, 10, 8, 2, 5, 3, 9, 11, 0, 1, 6],[10, 11, 5, 7, 1, 6, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 4, 7, 11, 8, 2, 5, 3, 9, 10, 0, 1, 6],[10, 11, 5, 7, 1, 6, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨173,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨173,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨46,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 3, 4, 10, 11, 1, 7, 6, 0, 2],[12, 9, 13, 5, 6, 4, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 2, 5, 10, 11, 0, 6, 7, 1, 3],[9, 12, 5, 13, 4, 6, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 5, 4, 3, 0, 2, 7, 6],[10, 6, 11, 9, 8, 7, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 4, 5, 2, 1, 3, 6, 7],[6, 10, 9, 11, 7, 8, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 0, 1, 7, 8, 4, 13, 3, 6, 9, 5, 10],[3, 4, 2, 9, 7, 12, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 0, 1, 7, 8, 4, 13, 3, 6, 9, 5, 11],[3, 4, 2, 9, 7, 12, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,72,3276,1,1⟩,⟨535,[1, 7, 6, 2, 4, 12, 3, 8, 10, 11, 13, 0, 5, 9],[11, 0, 3, 6, 4, 12, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 1, 0, 6, 8, 5, 13, 2, 7, 9, 4, 10],[4, 3, 9, 2, 12, 7, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 1, 0, 6, 8, 5, 13, 2, 7, 9, 4, 11],[4, 3, 9, 2, 12, 7, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,132,3276,1,1⟩,⟨535,[0, 6, 7, 3, 5, 12, 2, 8, 10, 11, 13, 1, 4, 9],[0, 11, 6, 3, 12, 4, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨838,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨366,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨366,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_103 : List (Audit64.Path (Codec64.parse key6_103).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_103 : Quick64.row (Codec64.parse key6_103).rows (cert6_103.map Prod.fst) path6_103 = true := by decide
theorem pass6_103 : test key6_103 keys7 cert6_103 = true := by decide +kernel
theorem row6_103 : ready key6_103 keys7 := bundle _ _ cert6_103 path6_103 audit6_103 pass6_103
def key6_402 : Key := [1, 1, 1, 1, 1, 133, 0, 5, 6, 0, 1, 10, 133, 134, 1, 133, 134, 137, 0, 4, 9, 12, 0, 10, 0, 7, 8, 14, 0, 10, 12, 14]
def cert6_402 : List (Raw64.Move × Ticket) := [
  (⟨8,1,0,0,0⟩,⟨801,[1, 2, 11, 3, 4, 0, 12, 7, 9, 6, 8, 5, 10],[5, 0, 1, 3, 4, 11, 9, 7, 10, 8, 12, 2, 6]⟩),
  (⟨8,0,0,0,1⟩,⟨181,[9, 6, 3, 4, 10, 5, 12, 1, 2, 11, 7, 13, 0, 8],[12, 7, 8, 2, 3, 5, 1, 10, 13, 0, 4, 9, 6, 11]⟩)]
def path6_402 : List (Audit64.Path (Codec64.parse key6_402).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_402 : Quick64.row (Codec64.parse key6_402).rows (cert6_402.map Prod.fst) path6_402 = true := by decide
theorem pass6_402 : test key6_402 keys7 cert6_402 = true := by decide +kernel
theorem row6_402 : ready key6_402 keys7 := bundle _ _ cert6_402 path6_402 audit6_402 pass6_402
def key6_187 : Key := [0, 0, 4, 1, 5, 1, 132, 1, 132, 133, 0, 0, 4, 5, 1, 10, 133, 134, 0, 4, 7, 8, 1, 9, 132, 133, 134, 137, 1, 9, 132, 133, 134, 137, 139, 0, 6, 9, 1, 15]
def cert6_187 : List (Raw64.Move × Ticket) := [
  (⟨2,4096,0,0,0⟩,⟨522,[0, 3, 4, 1, 2, 9, 10, 11, 7, 8, 5, 12, 6],[0, 3, 4, 1, 2, 10, 12, 8, 9, 5, 6, 7, 11]⟩),
  (⟨2,0,0,0,1⟩,⟨225,[6, 8, 3, 4, 2, 5, 7, 0, 11, 12, 9, 10, 13, 1],[7, 13, 4, 2, 3, 5, 0, 6, 1, 10, 11, 8, 9, 12]⟩)]
def path6_187 : List (Audit64.Path (Codec64.parse key6_187).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_187 : Quick64.row (Codec64.parse key6_187).rows (cert6_187.map Prod.fst) path6_187 = true := by decide
theorem pass6_187 : test key6_187 keys7 cert6_187 = true := by decide +kernel
theorem row6_187 : ready key6_187 keys7 := bundle _ _ cert6_187 path6_187 audit6_187 pass6_187
def key6_458 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 5, 8, 0, 4, 8, 9, 1, 1, 0, 6, 11, 12, 0, 6, 0, 7, 8, 14, 1, 14, 130, 131, 132, 133]
def cert6_458 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨717,[8, 4, 0, 1, 9, 12, 7, 10, 11, 2, 3, 5, 6],[2, 3, 9, 10, 1, 11, 12, 6, 0, 4, 7, 8, 5]⟩),
  (⟨2,128,0,0,0⟩,⟨717,[7, 4, 0, 1, 9, 12, 8, 10, 11, 2, 3, 5, 6],[2, 3, 9, 10, 1, 11, 12, 0, 6, 4, 7, 8, 5]⟩),
  (⟨2,0,0,0,1⟩,⟨460,[4, 3, 11, 13, 2, 0, 1, 9, 7, 8, 10, 5, 6, 12],[5, 6, 4, 1, 0, 11, 12, 8, 9, 7, 10, 2, 13, 3]⟩)]
def path6_458 : List (Audit64.Path (Codec64.parse key6_458).rows) := []
theorem audit6_458 : Quick64.row (Codec64.parse key6_458).rows (cert6_458.map Prod.fst) path6_458 = true := by decide
theorem pass6_458 : test key6_458 keys7 cert6_458 = true := by decide +kernel
theorem row6_458 : ready key6_458 keys7 := bundle _ _ cert6_458 path6_458 audit6_458 pass6_458
def key6_343 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 5, 130, 132, 133, 1, 0, 4, 9, 0, 1, 5, 10, 130, 132, 133, 134, 0, 6, 11, 0, 7, 11, 13, 0, 4, 5, 11]
def cert6_343 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨548,[0, 8, 2, 3, 4, 7, 6, 5, 11, 9, 10, 1],[0, 11, 2, 3, 4, 7, 6, 5, 1, 9, 10, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨612,[8, 0, 9, 10, 11, 1, 7, 6, 5, 4, 2, 3, 12],[1, 5, 10, 11, 9, 8, 7, 6, 0, 2, 3, 4, 12]⟩)]
def path6_343 : List (Audit64.Path (Codec64.parse key6_343).rows) := []
theorem audit6_343 : Quick64.row (Codec64.parse key6_343).rows (cert6_343.map Prod.fst) path6_343 = true := by decide
theorem pass6_343 : test key6_343 keys7 cert6_343 = true := by decide +kernel
theorem row6_343 : ready key6_343 keys7 := bundle _ _ cert6_343 path6_343 audit6_343 pass6_343
def key6_297 : Key := [1, 0, 0, 1, 5, 130, 1, 5, 130, 133, 0, 5, 0, 4, 9, 1, 6, 130, 133, 134, 0, 6, 9, 1, 12, 130, 133, 134, 137, 0, 11, 13, 1, 6, 130, 133, 134, 137, 139, 1, 10, 14, 130, 133, 134, 137, 139, 141]
def cert6_297 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨539,[8, 11, 0, 12, 2, 6, 13, 10, 5, 1, 9, 3, 4, 7],[2, 9, 4, 11, 12, 8, 5, 13, 0, 10, 7, 1, 3, 6]⟩)]
def path6_297 : List (Audit64.Path (Codec64.parse key6_297).rows) := []
theorem audit6_297 : Quick64.row (Codec64.parse key6_297).rows (cert6_297.map Prod.fst) path6_297 = true := by decide
theorem pass6_297 : test key6_297 keys7 cert6_297 = true := by decide +kernel
theorem row6_297 : ready key6_297 keys7 := bundle _ _ cert6_297 path6_297 audit6_297 pass6_297
end Joined64
