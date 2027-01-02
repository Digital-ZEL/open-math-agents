import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_189 : Key := [0, 0, 4, 1, 5, 1, 132, 1, 133, 0, 4, 8, 1, 1, 4, 132, 133, 0, 9, 10, 1, 0, 12, 13, 0, 5, 7, 14]
def cert6_189 : List (Raw64.Move × Ticket) := [
  (⟨2,576,0,0,0⟩,⟨512,[5, 3, 7, 2, 10, 4, 9, 6, 0, 11, 1, 8],[8, 10, 3, 1, 5, 0, 7, 2, 11, 6, 4, 9]⟩),
  (⟨2,80,0,0,0⟩,⟨391,[1, 2, 6, 8, 4, 9, 5, 11, 7, 0, 3, 10],[9, 0, 1, 10, 4, 6, 2, 8, 3, 5, 11, 7]⟩),
  (⟨7,512,92,0,1⟩,⟨190,[1, 5, 3, 6, 12, 8, 11, 9, 10, 2, 4, 7, 0],[12, 0, 9, 2, 10, 1, 3, 11, 5, 7, 8, 6, 4]⟩),
  (⟨6,128,28,0,1⟩,⟨574,[10, 9, 12, 5, 0, 8, 3, 7, 6, 2, 1, 4, 11],[4, 10, 9, 6, 11, 3, 8, 7, 5, 1, 0, 12, 2]⟩),
  (⟨4,512,12,0,1⟩,⟨741,[3, 5, 6, 9, 10, 12, 8, 1, 4, 7, 0, 11, 2],[10, 7, 12, 0, 8, 1, 2, 9, 6, 3, 4, 11, 5]⟩),
  (⟨3,64,4,0,1⟩,⟨759,[4, 5, 6, 10, 1, 7, 11, 3, 2, 8, 12, 0, 9],[11, 4, 8, 7, 0, 1, 2, 5, 9, 12, 3, 6, 10]⟩),
  (⟨2,512,0,0,1⟩,⟨485,[1, 12, 9, 0, 5, 11, 8, 10, 7, 6, 4, 3, 2],[3, 0, 12, 11, 10, 4, 9, 8, 6, 2, 7, 5, 1]⟩),
  (⟨2,16,0,0,1⟩,⟨207,[8, 0, 6, 1, 3, 11, 9, 4, 7, 2, 10, 5, 12],[1, 3, 9, 4, 7, 11, 2, 8, 0, 6, 10, 5, 12]⟩),
  (⟨2,64,0,0,1⟩,⟨402,[8, 3, 2, 5, 12, 4, 0, 10, 7, 6, 1, 11, 9],[6, 10, 2, 1, 5, 3, 9, 8, 0, 12, 7, 11, 4]⟩),
  (⟨7,0,732,0,2⟩,⟨25,[8, 11, 7, 9, 2, 4, 12, 13, 0, 3, 6, 10, 1, 5],[8, 12, 4, 9, 5, 13, 10, 2, 0, 3, 11, 1, 6, 7]⟩),
  (⟨6,0,732,0,2⟩,⟨23,[0, 11, 6, 2, 4, 9, 12, 13, 8, 3, 7, 1, 5, 10],[0, 11, 3, 9, 4, 12, 2, 10, 8, 5, 13, 1, 6, 7]⟩),
  (⟨4,0,732,0,2⟩,⟨20,[1, 10, 4, 3, 6, 7, 12, 13, 5, 2, 9, 11, 0, 8],[12, 0, 9, 3, 2, 8, 4, 5, 13, 10, 1, 11, 6, 7]⟩),
  (⟨3,0,732,0,2⟩,⟨23,[0, 8, 3, 4, 2, 9, 12, 13, 11, 6, 7, 5, 1, 10],[0, 12, 4, 2, 3, 11, 9, 10, 1, 5, 13, 8, 6, 7]⟩),
  (⟨2,0,732,0,2⟩,⟨20,[5, 10, 2, 6, 3, 7, 12, 13, 1, 4, 9, 8, 0, 11],[12, 8, 2, 4, 9, 0, 3, 5, 11, 10, 1, 13, 6, 7]⟩),
  (⟨12,640,732,1,1⟩,⟨860,[13, 2, 3, 4, 6, 7, 9, 12, 0, 10, 1, 5, 8, 11],[8, 10, 1, 2, 3, 11, 4, 5, 12, 6, 9, 13, 7, 0]⟩),
  (⟨12,576,732,1,1⟩,⟨660,[13, 8, 10, 12, 6, 9, 3, 4, 5, 11, 2, 7, 0, 1],[12, 13, 10, 6, 7, 8, 4, 11, 1, 5, 2, 9, 3, 0]⟩),
  (⟨12,144,732,1,1⟩,⟨667,[13, 0, 5, 12, 4, 7, 2, 6, 1, 8, 3, 9, 10, 11],[1, 8, 6, 10, 4, 2, 7, 5, 9, 11, 12, 13, 3, 0]⟩),
  (⟨12,80,732,1,1⟩,⟨657,[13, 5, 8, 12, 4, 6, 7, 9, 0, 10, 2, 3, 1, 11],[8, 12, 10, 11, 4, 1, 5, 6, 2, 7, 9, 13, 3, 0]⟩),
  (⟨12,520,732,1,1⟩,⟨671,[13, 10, 11, 12, 3, 9, 2, 6, 1, 8, 4, 7, 0, 5],[12, 8, 6, 4, 10, 13, 7, 11, 9, 5, 1, 2, 3, 0]⟩),
  (⟨12,24,732,1,1⟩,⟨877,[13, 2, 6, 7, 9, 3, 4, 12, 5, 11, 0, 1, 8, 10],[10, 11, 1, 5, 6, 8, 2, 3, 12, 4, 13, 9, 7, 0]⟩),
  (⟨12,132,732,1,1⟩,⟨668,[13, 0, 1, 12, 2, 7, 3, 4, 5, 11, 6, 9, 8, 10],[1, 2, 4, 6, 7, 8, 10, 5, 12, 11, 13, 9, 3, 0]⟩),
  (⟨12,68,732,1,1⟩,⟨865,[13, 3, 4, 7, 9, 2, 6, 12, 1, 8, 0, 5, 10, 11],[10, 8, 5, 1, 2, 11, 6, 3, 9, 4, 12, 13, 7, 0]⟩),
  (⟨12,12,732,1,1⟩,⟨657,[13, 1, 11, 12, 2, 3, 7, 9, 0, 10, 4, 6, 5, 8],[8, 1, 4, 5, 10, 12, 11, 6, 13, 7, 9, 2, 3, 0]⟩),
  (⟨9,0,732,0,2⟩,⟨22,[1, 5, 9, 7, 3, 6, 12, 13, 10, 2, 4, 0, 8, 11],[11, 0, 9, 4, 10, 1, 5, 3, 12, 2, 8, 13, 6, 7]⟩)]
def path6_189 : List (Audit64.Path (Codec64.parse key6_189).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_189 : Quick64.row (Codec64.parse key6_189).rows (cert6_189.map Prod.fst) path6_189 = true := by decide
theorem pass6_189 : test key6_189 keys7 cert6_189 = true := by decide +kernel
theorem row6_189 : ready key6_189 keys7 := bundle _ _ cert6_189 path6_189 audit6_189 pass6_189
def key6_105 : Key := [0, 0, 1, 5, 1, 4, 132, 0, 5, 0, 4, 8, 1, 9, 132, 133, 1, 8, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_105 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[2, 10, 7, 8, 0, 6, 5, 12, 4, 1, 11, 9, 3],[4, 9, 0, 12, 8, 6, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[2, 11, 7, 8, 0, 6, 5, 12, 4, 1, 10, 9, 3],[4, 9, 0, 12, 8, 6, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 4, 7, 10, 8, 3, 5, 2, 9, 11, 1, 0, 6],[11, 10, 7, 5, 1, 6, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 4, 7, 11, 8, 3, 5, 2, 9, 10, 1, 0, 6],[11, 10, 7, 5, 1, 6, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨177,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨177,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨88,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 2, 4, 10, 11, 0, 7, 6, 1, 3],[9, 12, 5, 13, 6, 4, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 3, 5, 10, 11, 1, 6, 7, 0, 2],[12, 9, 13, 5, 4, 6, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 4, 5, 3, 0, 2, 6, 7],[10, 6, 11, 9, 7, 8, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 5, 4, 2, 1, 3, 7, 6],[6, 10, 9, 11, 8, 7, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 0, 1, 6, 8, 5, 13, 3, 7, 9, 4, 10],[3, 4, 2, 9, 12, 7, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 0, 1, 6, 8, 5, 13, 3, 7, 9, 4, 11],[3, 4, 2, 9, 12, 7, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,136,3276,1,1⟩,⟨535,[1, 6, 7, 2, 5, 12, 3, 8, 10, 11, 13, 0, 4, 9],[11, 0, 3, 6, 12, 4, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 1, 0, 7, 8, 4, 13, 2, 6, 9, 5, 10],[4, 3, 9, 2, 7, 12, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 1, 0, 7, 8, 4, 13, 2, 6, 9, 5, 11],[4, 3, 9, 2, 7, 12, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,68,3276,1,1⟩,⟨535,[0, 7, 6, 3, 4, 12, 2, 8, 10, 11, 13, 1, 5, 9],[0, 11, 6, 3, 4, 12, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨842,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨370,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨370,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_105 : List (Audit64.Path (Codec64.parse key6_105).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_105 : Quick64.row (Codec64.parse key6_105).rows (cert6_105.map Prod.fst) path6_105 = true := by decide
theorem pass6_105 : test key6_105 keys7 cert6_105 = true := by decide +kernel
theorem row6_105 : ready key6_105 keys7 := bundle _ _ cert6_105 path6_105 audit6_105 pass6_105
def key6_408 : Key := [1, 1, 1, 130, 131, 1, 0, 7, 0, 4, 6, 0, 5, 8, 0, 4, 10, 1, 0, 8, 9, 0, 11, 12, 13]
def cert6_408 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨850,[8, 1, 2, 5, 6, 0, 4, 7, 9, 10, 3, 11],[5, 1, 2, 10, 6, 3, 4, 7, 0, 8, 9, 11]⟩)]
def path6_408 : List (Audit64.Path (Codec64.parse key6_408).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_408 : Quick64.row (Codec64.parse key6_408).rows (cert6_408.map Prod.fst) path6_408 = true := by decide
theorem pass6_408 : test key6_408 keys7 cert6_408 = true := by decide +kernel
theorem row6_408 : ready key6_408 keys7 := bundle _ _ cert6_408 path6_408 audit6_408 pass6_408
def key6_196 : Key := [0, 1, 0, 1, 131, 1, 131, 133, 0, 4, 5, 1, 6, 131, 133, 134, 0, 6, 9, 1, 11, 131, 133, 134, 0, 4, 10, 1, 6, 1, 4, 131, 133, 134, 136, 0, 7, 8, 13]
def cert6_196 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,0,0,0⟩,⟨160,[7, 0, 10, 8, 6, 1, 11, 3, 4, 2, 5, 12, 9],[1, 5, 9, 7, 8, 10, 4, 0, 3, 12, 2, 6, 11]⟩),
  (⟨6,0,0,0,1⟩,⟨891,[1, 11, 9, 7, 8, 5, 3, 4, 2, 12, 6, 10, 0, 13],[12, 0, 8, 6, 7, 5, 10, 3, 4, 2, 11, 1, 9, 13]⟩)]
def path6_196 : List (Audit64.Path (Codec64.parse key6_196).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_196 : Quick64.row (Codec64.parse key6_196).rows (cert6_196.map Prod.fst) path6_196 = true := by decide
theorem pass6_196 : test key6_196 keys7 cert6_196 = true := by decide +kernel
theorem row6_196 : ready key6_196 keys7 := bundle _ _ cert6_196 path6_196 audit6_196 pass6_196
def key6_1 : Key := [0, 0, 0, 0, 4, 1, 6, 1, 6, 134, 1, 5, 134, 135, 1, 5, 134, 135, 136, 0, 4, 5, 6, 1, 7, 134, 135, 136, 137, 1, 4, 134, 135, 136, 137, 139, 0, 7, 13, 1, 15]
def cert6_1 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨294,[8, 1, 2, 4, 5, 6, 7, 0, 3, 10, 12, 13, 9, 11],[7, 1, 2, 8, 3, 4, 5, 6, 0, 12, 9, 13, 10, 11]⟩)]
def path6_1 : List (Audit64.Path (Codec64.parse key6_1).rows) := [⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_1 : Quick64.row (Codec64.parse key6_1).rows (cert6_1.map Prod.fst) path6_1 = true := by decide
theorem pass6_1 : test key6_1 keys7 cert6_1 = true := by decide +kernel
theorem row6_1 : ready key6_1 keys7 := bundle _ _ cert6_1 path6_1 audit6_1 pass6_1
def key6_203 : Key := [0, 1, 0, 4, 1, 131, 1, 131, 133, 0, 6, 1, 9, 131, 133, 134, 0, 7, 8, 9, 0, 4, 5, 6, 1, 0, 4, 10, 13]
def cert6_203 : List (Raw64.Move × Ticket) := [
  (⟨6,512,0,0,0⟩,⟨454,[6, 1, 10, 3, 4, 9, 5, 8, 0, 7, 2],[8, 1, 10, 3, 4, 6, 0, 9, 7, 5, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨504,[8, 9, 1, 2, 7, 5, 11, 3, 4, 0, 10, 6],[9, 2, 3, 7, 8, 5, 11, 4, 0, 1, 10, 6]⟩)]
def path6_203 : List (Audit64.Path (Codec64.parse key6_203).rows) := []
theorem audit6_203 : Quick64.row (Codec64.parse key6_203).rows (cert6_203.map Prod.fst) path6_203 = true := by decide
theorem pass6_203 : test key6_203 keys7 cert6_203 = true := by decide +kernel
theorem row6_203 : ready key6_203 keys7 := bundle _ _ cert6_203 path6_203 audit6_203 pass6_203
def key6_435 : Key := [1, 1, 130, 0, 5, 1, 130, 131, 1, 130, 131, 133, 1, 0, 6, 8, 0, 6, 7, 10, 0, 5, 9, 1, 130, 131, 133, 134, 1, 130, 131, 133, 134, 139, 0, 13, 14, 0, 4, 12, 15]
def cert6_435 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨750,[5, 1, 11, 12, 2, 3, 4, 9, 10, 8, 6, 7, 0],[12, 1, 4, 5, 6, 0, 10, 11, 9, 7, 8, 2, 3]⟩),
  (⟨1,0,0,0,1⟩,⟨60,[8, 2, 1, 6, 7, 0, 12, 9, 10, 11, 13, 5, 3, 4],[5, 2, 1, 12, 13, 11, 3, 4, 0, 7, 8, 9, 6, 10]⟩)]
def path6_435 : List (Audit64.Path (Codec64.parse key6_435).rows) := []
theorem audit6_435 : Quick64.row (Codec64.parse key6_435).rows (cert6_435.map Prod.fst) path6_435 = true := by decide
theorem pass6_435 : test key6_435 keys7 cert6_435 = true := by decide +kernel
theorem row6_435 : ready key6_435 keys7 := bundle _ _ cert6_435 path6_435 audit6_435 pass6_435
end Joined64
