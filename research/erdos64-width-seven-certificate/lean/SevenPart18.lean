import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_371 : Key := [1, 1, 0, 0, 4, 6, 1, 1, 6, 0, 0, 7, 10, 1, 130, 131, 1, 11, 0, 5, 10, 12, 0, 6, 8, 10]
def cert6_371 : List (Raw64.Move × Ticket) := [
  (⟨5,768,19,0,0⟩,⟨236,[2, 5, 7, 10, 6, 11, 1, 4, 8, 0, 3, 9],[9, 6, 0, 10, 7, 1, 4, 2, 8, 11, 3, 5]⟩),
  (⟨0,18,0,0,0⟩,⟨699,[4, 10, 9, 0, 11, 1, 3, 8, 5, 7, 2, 6],[3, 5, 10, 6, 0, 8, 11, 9, 7, 2, 1, 4]⟩),
  (⟨5,256,19,0,1⟩,⟨178,[6, 2, 8, 4, 10, 1, 5, 7, 0, 12, 11, 9, 3],[8, 5, 1, 12, 3, 6, 0, 7, 2, 11, 4, 10, 9]⟩),
  (⟨5,512,19,0,1⟩,⟨227,[2, 10, 1, 9, 7, 8, 11, 6, 5, 4, 3, 0, 12],[11, 2, 0, 10, 9, 8, 7, 4, 5, 3, 1, 6, 12]⟩),
  (⟨4,512,3,0,1⟩,⟨607,[9, 11, 10, 6, 2, 12, 8, 4, 1, 7, 0, 3, 5],[10, 8, 4, 11, 7, 12, 3, 9, 6, 0, 2, 1, 5]⟩),
  (⟨1,32,1,0,1⟩,⟨694,[4, 7, 5, 10, 11, 8, 12, 6, 2, 0, 3, 1, 9],[9, 11, 8, 10, 0, 2, 7, 1, 5, 12, 3, 4, 6]⟩),
  (⟨0,2,0,0,1⟩,⟨701,[9, 3, 5, 7, 1, 6, 2, 10, 11, 4, 0, 8, 12],[10, 4, 6, 1, 9, 2, 5, 3, 11, 0, 7, 8, 12]⟩),
  (⟨0,16,0,0,1⟩,⟨764,[4, 0, 12, 11, 10, 9, 3, 1, 8, 6, 7, 2, 5],[1, 7, 11, 6, 0, 12, 9, 10, 8, 5, 4, 3, 2]⟩),
  (⟨12,784,819,1,0⟩,⟨177,[7, 11, 0, 5, 10, 8, 2, 3, 4, 9, 1, 12, 6],[2, 10, 6, 7, 8, 3, 12, 0, 5, 9, 4, 1, 11]⟩),
  (⟨12,530,819,1,0⟩,⟨177,[7, 11, 0, 5, 10, 1, 2, 3, 4, 9, 8, 12, 6],[2, 5, 6, 7, 8, 3, 12, 0, 10, 9, 4, 1, 11]⟩),
  (⟨5,0,819,0,2⟩,⟨335,[10, 6, 12, 13, 3, 4, 2, 1, 8, 7, 5, 0, 11, 9],[11, 7, 6, 4, 5, 10, 1, 9, 8, 13, 0, 12, 2, 3]⟩),
  (⟨4,0,819,0,2⟩,⟨793,[12, 13, 6, 10, 1, 8, 7, 3, 2, 4, 11, 9, 5, 0],[13, 4, 8, 7, 9, 12, 2, 6, 5, 11, 3, 10, 0, 1]⟩),
  (⟨1,0,819,0,2⟩,⟨370,[2, 3, 4, 9, 12, 13, 1, 8, 6, 7, 11, 10, 0, 5],[12, 6, 0, 1, 2, 13, 8, 9, 7, 3, 11, 10, 4, 5]⟩),
  (⟨0,0,819,0,2⟩,⟨335,[10, 6, 12, 13, 2, 9, 3, 1, 8, 11, 0, 5, 7, 4],[10, 7, 4, 6, 13, 11, 1, 12, 8, 5, 0, 9, 2, 3]⟩),
  (⟨12,768,819,1,1⟩,⟨770,[8, 12, 4, 7, 11, 0, 10, 3, 13, 9, 5, 6, 2, 1],[5, 13, 12, 7, 2, 10, 11, 3, 0, 9, 6, 4, 1, 8]⟩),
  (⟨12,544,819,1,1⟩,⟨535,[11, 0, 5, 4, 3, 12, 9, 10, 1, 8, 13, 7, 2, 6],[1, 8, 12, 4, 3, 2, 13, 11, 9, 6, 7, 0, 5, 10]⟩),
  (⟨12,528,819,1,1⟩,⟨842,[13, 1, 8, 7, 11, 2, 3, 6, 10, 0, 5, 12, 4, 9],[9, 1, 5, 6, 12, 10, 7, 3, 2, 13, 8, 4, 11, 0]⟩),
  (⟨12,272,819,1,1⟩,⟨770,[8, 12, 9, 11, 7, 5, 10, 2, 13, 4, 0, 6, 3, 1],[10, 13, 7, 12, 9, 5, 11, 4, 0, 2, 6, 3, 1, 8]⟩),
  (⟨12,514,819,1,1⟩,⟨770,[1, 12, 4, 7, 11, 0, 10, 3, 13, 9, 5, 6, 2, 8],[5, 0, 12, 7, 2, 10, 11, 3, 13, 9, 6, 4, 1, 8]⟩),
  (⟨12,18,819,1,1⟩,⟨770,[1, 12, 9, 11, 7, 5, 10, 2, 13, 4, 0, 6, 3, 8],[10, 0, 7, 12, 9, 5, 11, 4, 13, 2, 6, 3, 1, 8]⟩),
  (⟨12,17,819,1,1⟩,⟨535,[7, 5, 0, 9, 2, 12, 4, 10, 1, 8, 13, 11, 3, 6],[2, 8, 4, 12, 6, 1, 13, 0, 9, 3, 7, 11, 5, 10]⟩),
  (⟨9,0,819,0,2⟩,⟨793,[12, 13, 6, 10, 1, 8, 11, 2, 3, 9, 7, 4, 0, 5],[12, 4, 7, 8, 11, 13, 2, 10, 5, 9, 3, 6, 0, 1]⟩),
  (⟨8,0,819,0,2⟩,⟨370,[2, 3, 4, 9, 12, 13, 8, 1, 6, 7, 11, 10, 0, 5],[12, 7, 0, 1, 2, 13, 8, 9, 6, 3, 11, 10, 4, 5]⟩)]
def path6_371 : List (Audit64.Path (Codec64.parse key6_371).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_371 : Quick64.row (Codec64.parse key6_371).rows (cert6_371.map Prod.fst) path6_371 = true := by decide
theorem pass6_371 : test key6_371 keys7 cert6_371 = true := by decide +kernel
theorem row6_371 : ready key6_371 keys7 := bundle _ _ cert6_371 path6_371 audit6_371 pass6_371
def key6_117 : Key := [0, 0, 4, 0, 0, 6, 0, 5, 0, 5, 8, 1, 7, 1, 6, 1, 6, 7, 1, 4, 1, 4, 139, 1, 8, 139, 140, 1, 9, 139, 140, 141]
def cert6_117 : List (Raw64.Move × Ticket) := [
  (⟨8,512,0,0,0⟩,⟨730,[10, 8, 9, 0, 6, 7, 4, 5, 2, 3, 1, 11, 12],[3, 10, 8, 9, 6, 7, 4, 5, 1, 2, 0, 11, 12]⟩),
  (⟨8,1024,0,0,0⟩,⟨730,[9, 8, 10, 0, 6, 7, 4, 5, 2, 3, 1, 11, 12],[3, 10, 8, 9, 6, 7, 4, 5, 1, 0, 2, 11, 12]⟩),
  (⟨8,2048,0,0,0⟩,⟨228,[0, 8, 11, 12, 9, 10, 4, 1, 5, 2, 3, 6, 7],[0, 7, 9, 10, 6, 8, 11, 12, 1, 4, 5, 2, 3]⟩),
  (⟨8,4096,0,0,0⟩,⟨228,[0, 8, 12, 11, 9, 10, 5, 1, 4, 2, 3, 6, 7],[0, 7, 9, 10, 8, 6, 11, 12, 1, 4, 5, 3, 2]⟩),
  (⟨8,0,0,0,1⟩,⟨95,[0, 2, 3, 8, 1, 4, 5, 9, 10, 11, 12, 6, 7, 13],[0, 4, 1, 2, 5, 6, 11, 12, 3, 7, 8, 9, 10, 13]⟩)]
def path6_117 : List (Audit64.Path (Codec64.parse key6_117).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_117 : Quick64.row (Codec64.parse key6_117).rows (cert6_117.map Prod.fst) path6_117 = true := by decide
theorem pass6_117 : test key6_117 keys7 cert6_117 = true := by decide +kernel
theorem row6_117 : ready key6_117 keys7 := bundle _ _ cert6_117 path6_117 audit6_117 pass6_117
def key6_184 : Key := [0, 0, 4, 1, 4, 1, 1, 133, 0, 4, 6, 7, 0, 1, 10, 133, 134, 1, 10, 133, 134, 137, 1, 10, 133, 134, 137, 138, 0, 5, 8, 0, 5, 7, 14]
def cert6_184 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨913,[4, 8, 5, 3, 6, 7, 9, 11, 2, 1, 0, 10],[10, 9, 8, 3, 0, 2, 4, 5, 1, 6, 11, 7]⟩),
  (⟨2,512,0,0,0⟩,⟨913,[4, 9, 5, 3, 6, 7, 8, 11, 2, 1, 0, 10],[10, 9, 8, 3, 0, 2, 4, 5, 6, 1, 11, 7]⟩),
  (⟨2,128,0,0,0⟩,⟨913,[4, 7, 5, 3, 6, 8, 9, 11, 2, 1, 0, 10],[10, 9, 8, 3, 0, 2, 4, 1, 5, 6, 11, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨202,[1, 5, 4, 7, 8, 9, 11, 2, 6, 10, 3, 0, 12],[11, 0, 7, 10, 2, 1, 8, 3, 4, 5, 9, 6, 12]⟩)]
def path6_184 : List (Audit64.Path (Codec64.parse key6_184).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_184 : Quick64.row (Codec64.parse key6_184).rows (cert6_184.map Prod.fst) path6_184 = true := by decide
theorem pass6_184 : test key6_184 keys7 cert6_184 = true := by decide +kernel
theorem row6_184 : ready key6_184 keys7 := bundle _ _ cert6_184 path6_184 audit6_184 pass6_184
def key6_37 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 7, 1, 5, 1, 7, 1, 8, 0, 4, 5, 9, 1, 6, 1, 6, 139]
def cert6_37 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨755,[6, 3, 4, 5, 8, 2, 1, 9, 10, 7, 0],[10, 6, 5, 1, 2, 3, 0, 9, 4, 7, 8]⟩),
  (⟨5,128,0,0,0⟩,⟨755,[7, 4, 3, 5, 8, 2, 1, 9, 10, 6, 0],[10, 6, 5, 2, 1, 3, 9, 0, 4, 7, 8]⟩),
  (⟨5,0,0,0,1⟩,⟨469,[5, 6, 7, 2, 0, 9, 10, 3, 4, 11, 8, 1],[4, 11, 3, 7, 8, 0, 1, 2, 10, 5, 6, 9]⟩)]
def path6_37 : List (Audit64.Path (Codec64.parse key6_37).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_37 : Quick64.row (Codec64.parse key6_37).rows (cert6_37.map Prod.fst) path6_37 = true := by decide
theorem pass6_37 : test key6_37 keys7 cert6_37 = true := by decide +kernel
theorem row6_37 : ready key6_37 keys7 := bundle _ _ cert6_37 path6_37 audit6_37 pass6_37
def key6_222 : Key := [0, 1, 1, 1, 0, 5, 0, 8, 0, 4, 5, 8, 0, 6, 9, 0, 7, 9, 11, 1, 4, 132, 133, 1, 4, 132, 133, 139]
def cert6_222 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨517,[1, 9, 10, 5, 3, 7, 6, 0, 8, 4, 2],[7, 0, 10, 4, 9, 3, 6, 5, 8, 1, 2]⟩),
  (⟨1,8,0,0,0⟩,⟨517,[1, 9, 10, 5, 2, 8, 6, 0, 7, 4, 3],[7, 0, 4, 10, 9, 3, 6, 8, 5, 1, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨644,[11, 4, 1, 0, 9, 10, 2, 3, 7, 8, 6, 5],[3, 2, 6, 7, 1, 11, 10, 8, 9, 4, 5, 0]⟩)]
def path6_222 : List (Audit64.Path (Codec64.parse key6_222).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_222 : Quick64.row (Codec64.parse key6_222).rows (cert6_222.map Prod.fst) path6_222 = true := by decide
theorem pass6_222 : test key6_222 keys7 cert6_222 = true := by decide +kernel
theorem row6_222 : ready key6_222 keys7 := bundle _ _ cert6_222 path6_222 audit6_222 pass6_222
def key6_403 : Key := [1, 1, 1, 1, 132, 0, 4, 0, 5, 1, 132, 133, 0, 6, 7, 0, 4, 8, 9, 0, 8, 10, 0, 9, 11, 13]
def cert6_403 : List (Raw64.Move × Ticket) := [
  (⟨0,4,0,0,0⟩,⟨639,[3, 5, 7, 4, 10, 1, 6, 9, 0, 2, 8],[8, 5, 9, 0, 3, 1, 6, 2, 10, 7, 4]⟩),
  (⟨0,8,0,0,0⟩,⟨639,[2, 5, 7, 4, 10, 1, 6, 9, 0, 3, 8],[8, 5, 0, 9, 3, 1, 6, 2, 10, 7, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨387,[4, 9, 6, 7, 10, 5, 2, 3, 11, 8, 1, 0],[11, 10, 6, 7, 0, 5, 2, 3, 9, 1, 4, 8]⟩)]
def path6_403 : List (Audit64.Path (Codec64.parse key6_403).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_403 : Quick64.row (Codec64.parse key6_403).rows (cert6_403.map Prod.fst) path6_403 = true := by decide
theorem pass6_403 : test key6_403 keys7 cert6_403 = true := by decide +kernel
theorem row6_403 : ready key6_403 keys7 := bundle _ _ cert6_403 path6_403 audit6_403 pass6_403
def key6_181 : Key := [0, 0, 4, 1, 4, 0, 0, 5, 1, 8, 1, 5, 135, 1, 4, 135, 1, 7, 135, 136, 137, 1, 7, 135, 136, 137, 138, 0, 7, 0, 8, 11, 14, 1, 14, 135, 138, 139]
def cert6_181 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨523,[4, 8, 9, 11, 5, 0, 7, 2, 1, 6, 12, 3, 10],[5, 8, 7, 11, 0, 4, 9, 6, 1, 2, 12, 3, 10]⟩),
  (⟨7,0,0,0,1⟩,⟨710,[13, 11, 2, 6, 10, 4, 8, 9, 1, 12, 0, 5, 3, 7],[10, 8, 2, 12, 5, 11, 3, 13, 6, 7, 4, 1, 9, 0]⟩)]
def path6_181 : List (Audit64.Path (Codec64.parse key6_181).rows) := [⟨⟨7,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨12,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_181 : Quick64.row (Codec64.parse key6_181).rows (cert6_181.map Prod.fst) path6_181 = true := by decide
theorem pass6_181 : test key6_181 keys7 cert6_181 = true := by decide +kernel
theorem row6_181 : ready key6_181 keys7 := bundle _ _ cert6_181 path6_181 audit6_181 pass6_181
def key6_387 : Key := [1, 1, 0, 5, 0, 6, 0, 7, 1, 0, 7, 8, 1, 10, 130, 131, 135, 0, 4, 8, 0, 4, 6, 9, 1, 12]
def cert6_387 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨593,[11, 8, 9, 6, 3, 1, 5, 7, 0, 2, 10, 4],[8, 5, 9, 4, 11, 6, 3, 7, 1, 2, 10, 0]⟩)]
def path6_387 : List (Audit64.Path (Codec64.parse key6_387).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_387 : Quick64.row (Codec64.parse key6_387).rows (cert6_387.map Prod.fst) path6_387 = true := by decide
theorem pass6_387 : test key6_387 keys7 cert6_387 = true := by decide +kernel
theorem row6_387 : ready key6_387 keys7 := bundle _ _ cert6_387 path6_387 audit6_387 pass6_387
def key6_168 : Key := [0, 0, 4, 1, 0, 6, 1, 4, 132, 1, 5, 132, 134, 1, 7, 132, 1, 132, 134, 135, 1, 0, 7, 12, 0, 11, 0, 4, 5, 14, 1, 13, 14, 132, 134, 135, 137]
def cert6_168 : List (Raw64.Move × Ticket) := [
  (⟨12,256,0,0,0⟩,⟨481,[11, 7, 6, 0, 1, 12, 2, 9, 3, 10, 4, 5, 8],[3, 4, 6, 8, 10, 11, 2, 1, 12, 7, 9, 0, 5]⟩),
  (⟨12,0,0,0,1⟩,⟨886,[4, 5, 9, 10, 13, 8, 7, 2, 12, 0, 1, 6, 11, 3],[9, 10, 7, 13, 0, 1, 11, 6, 5, 2, 3, 12, 8, 4]⟩)]
def path6_168 : List (Audit64.Path (Codec64.parse key6_168).rows) := [⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_168 : Quick64.row (Codec64.parse key6_168).rows (cert6_168.map Prod.fst) path6_168 = true := by decide
theorem pass6_168 : test key6_168 keys7 cert6_168 = true := by decide +kernel
theorem row6_168 : ready key6_168 keys7 := bundle _ _ cert6_168 path6_168 audit6_168 pass6_168
def key6_411 : Key := [1, 1, 1, 131, 0, 1, 7, 131, 132, 1, 131, 1, 131, 132, 134, 135, 1, 131, 132, 134, 135, 136, 0, 5, 7, 0, 4, 8, 0, 9, 12, 13, 0, 10, 11, 0, 6, 7, 15]
def cert6_411 : List (Raw64.Move × Ticket) := [
  (⟨4,1,0,0,0⟩,⟨523,[8, 6, 7, 3, 1, 9, 4, 0, 10, 5, 2, 11, 12],[7, 4, 10, 3, 6, 9, 1, 2, 0, 5, 8, 11, 12]⟩),
  (⟨4,0,0,0,1⟩,⟨710,[13, 3, 0, 5, 12, 8, 6, 7, 10, 2, 9, 1, 11, 4],[2, 11, 9, 1, 13, 3, 6, 7, 5, 10, 8, 12, 4, 0]⟩)]
def path6_411 : List (Audit64.Path (Codec64.parse key6_411).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_411 : Quick64.row (Codec64.parse key6_411).rows (cert6_411.map Prod.fst) path6_411 = true := by decide
theorem pass6_411 : test key6_411 keys7 cert6_411 = true := by decide +kernel
theorem row6_411 : ready key6_411 keys7 := bundle _ _ cert6_411 path6_411 audit6_411 pass6_411
def key6_268 : Key := [0, 1, 4, 0, 0, 4, 0, 5, 6, 1, 4, 6, 0, 6, 1, 7, 131, 135, 1, 131, 135, 137, 0, 7, 8, 12, 1, 10, 131, 135, 137, 138, 1, 10, 131, 135, 137, 138, 140]
def cert6_268 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨124,[4, 3, 5, 2, 8, 10, 11, 0, 1, 9, 6, 7, 12],[7, 8, 3, 1, 0, 2, 10, 11, 4, 9, 5, 6, 12]⟩)]
def path6_268 : List (Audit64.Path (Codec64.parse key6_268).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_268 : Quick64.row (Codec64.parse key6_268).rows (cert6_268.map Prod.fst) path6_268 = true := by decide
theorem pass6_268 : test key6_268 keys7 cert6_268 = true := by decide +kernel
theorem row6_268 : ready key6_268 keys7 := bundle _ _ cert6_268 path6_268 audit6_268 pass6_268
def key6_86 : Key := [0, 0, 1, 4, 1, 4, 132, 1, 5, 132, 133, 1, 5, 132, 133, 134, 1, 132, 133, 134, 135, 1, 132, 133, 134, 135, 136, 1, 132, 133, 134, 135, 136, 137, 0, 10, 0, 10, 11, 12, 0, 5, 11, 13, 0, 4, 12, 13]
def cert6_86 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨29,[6, 11, 12, 13, 0, 1, 2, 3, 4, 5, 10, 7, 8, 9],[4, 5, 6, 7, 8, 9, 0, 11, 12, 13, 10, 1, 2, 3]⟩)]
def path6_86 : List (Audit64.Path (Codec64.parse key6_86).rows) := []
theorem audit6_86 : Quick64.row (Codec64.parse key6_86).rows (cert6_86.map Prod.fst) path6_86 = true := by decide
theorem pass6_86 : test key6_86 keys7 cert6_86 = true := by decide +kernel
theorem row6_86 : ready key6_86 keys7 := bundle _ _ cert6_86 path6_86 audit6_86 pass6_86
end Joined64
