import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_385 : Key := [1, 1, 0, 5, 0, 4, 0, 6, 0, 7, 8, 0, 1, 10, 1, 10, 137, 0, 6, 7, 10, 1, 9, 1, 8]
def cert6_385 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,3,0,1⟩,⟨449,[4, 8, 5, 3, 9, 1, 10, 0, 12, 2, 11, 7, 6],[7, 5, 9, 3, 0, 2, 12, 11, 1, 4, 6, 10, 8]⟩),
  (⟨7,2048,3,0,1⟩,⟨449,[5, 8, 4, 2, 9, 0, 11, 1, 12, 3, 10, 7, 6],[5, 7, 3, 9, 2, 0, 12, 11, 1, 4, 10, 6, 8]⟩),
  (⟨1,1024,1,0,1⟩,⟨629,[12, 3, 4, 11, 9, 6, 0, 7, 8, 2, 10, 1, 5],[6, 11, 9, 1, 2, 12, 5, 7, 8, 4, 10, 3, 0]⟩),
  (⟨0,2048,0,0,1⟩,⟨487,[0, 1, 10, 3, 11, 9, 7, 8, 5, 6, 2, 4, 12],[0, 1, 10, 3, 11, 8, 9, 6, 7, 5, 2, 4, 12]⟩),
  (⟨0,2,0,0,1⟩,⟨531,[9, 7, 8, 1, 11, 6, 5, 2, 12, 10, 0, 3, 4],[10, 3, 7, 11, 12, 6, 5, 1, 2, 0, 9, 4, 8]⟩),
  (⟨12,259,3459,1,0⟩,⟨173,[2, 3, 10, 11, 6, 8, 4, 5, 0, 1, 7, 12, 9],[8, 9, 0, 1, 6, 7, 4, 10, 5, 12, 2, 3, 11]⟩),
  (⟨12,131,3459,1,0⟩,⟨173,[2, 3, 10, 11, 6, 7, 4, 5, 0, 1, 8, 12, 9],[8, 9, 0, 1, 6, 7, 4, 5, 10, 12, 2, 3, 11]⟩),
  (⟨8,1024,131,0,1⟩,⟨935,[0, 11, 10, 7, 6, 3, 5, 1, 2, 12, 8, 4, 9],[0, 7, 8, 5, 11, 6, 4, 3, 10, 12, 2, 1, 9]⟩),
  (⟨8,2048,131,0,1⟩,⟨935,[1, 10, 11, 7, 6, 2, 4, 0, 3, 12, 8, 5, 9],[7, 0, 5, 8, 6, 11, 4, 3, 10, 12, 1, 2, 9]⟩),
  (⟨7,0,3459,0,2⟩,⟨366,[4, 5, 0, 1, 12, 13, 7, 8, 9, 2, 3, 6, 10, 11],[2, 3, 9, 10, 0, 1, 11, 6, 7, 8, 12, 13, 4, 5]⟩),
  (⟨1,0,3459,0,2⟩,⟨793,[12, 13, 9, 6, 7, 8, 3, 5, 4, 1, 2, 0, 11, 10],[11, 9, 10, 6, 8, 7, 3, 4, 5, 2, 13, 12, 0, 1]⟩),
  (⟨0,0,3459,0,2⟩,⟨793,[12, 13, 9, 6, 7, 8, 2, 4, 5, 0, 3, 1, 10, 11],[9, 11, 6, 10, 7, 8, 3, 4, 5, 2, 12, 13, 0, 1]⟩),
  (⟨12,1026,3459,1,1⟩,⟨535,[3, 11, 10, 0, 4, 12, 1, 6, 7, 8, 13, 2, 5, 9],[3, 6, 11, 0, 4, 12, 7, 8, 9, 13, 2, 1, 5, 10]⟩),
  (⟨12,258,3459,1,1⟩,⟨770,[8, 12, 0, 2, 3, 11, 6, 4, 13, 1, 10, 9, 5, 7],[2, 9, 3, 4, 7, 12, 6, 13, 0, 11, 10, 5, 1, 8]⟩),
  (⟨12,130,3459,1,1⟩,⟨770,[7, 12, 0, 2, 3, 11, 6, 4, 13, 1, 10, 9, 5, 8],[2, 9, 3, 4, 7, 12, 6, 0, 13, 11, 10, 5, 1, 8]⟩),
  (⟨12,2049,3459,1,1⟩,⟨535,[2, 10, 11, 1, 5, 12, 0, 6, 7, 8, 13, 3, 4, 9],[6, 3, 0, 11, 12, 4, 7, 8, 9, 13, 1, 2, 5, 10]⟩),
  (⟨12,257,3459,1,1⟩,⟨770,[8, 12, 1, 3, 2, 10, 6, 5, 13, 0, 11, 9, 4, 7],[9, 2, 4, 3, 12, 7, 6, 13, 0, 11, 5, 10, 1, 8]⟩),
  (⟨12,129,3459,1,1⟩,⟨770,[7, 12, 1, 3, 2, 10, 6, 5, 13, 0, 11, 9, 4, 8],[9, 2, 4, 3, 12, 7, 6, 0, 13, 11, 5, 10, 1, 8]⟩),
  (⟨12,3,3459,1,1⟩,⟨838,[13, 7, 8, 2, 3, 4, 5, 9, 6, 10, 11, 12, 0, 1],[12, 13, 3, 4, 5, 6, 8, 1, 2, 7, 9, 10, 11, 0]⟩),
  (⟨11,0,3459,0,2⟩,⟨335,[6, 9, 12, 13, 5, 1, 4, 7, 8, 3, 11, 10, 2, 0],[13, 5, 12, 9, 6, 4, 0, 7, 8, 1, 11, 10, 2, 3]⟩),
  (⟨10,0,3459,0,2⟩,⟨335,[6, 9, 12, 13, 4, 0, 5, 7, 8, 2, 10, 11, 3, 1],[5, 13, 9, 12, 4, 6, 0, 7, 8, 1, 10, 11, 2, 3]⟩),
  (⟨8,0,3459,0,2⟩,⟨366,[4, 5, 0, 1, 12, 13, 8, 7, 9, 2, 3, 6, 10, 11],[2, 3, 9, 10, 0, 1, 11, 7, 6, 8, 12, 13, 4, 5]⟩)]
def path6_385 : List (Audit64.Path (Codec64.parse key6_385).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_385 : Quick64.row (Codec64.parse key6_385).rows (cert6_385.map Prod.fst) path6_385 = true := by decide
theorem pass6_385 : test key6_385 keys7 cert6_385 = true := by decide +kernel
theorem row6_385 : ready key6_385 keys7 := bundle _ _ cert6_385 path6_385 audit6_385 pass6_385
def key6_398 : Key := [1, 1, 1, 1, 1, 0, 4, 0, 5, 6, 0, 7, 8, 0, 9, 10, 0, 12, 1, 13, 1, 13, 140, 0, 6, 9, 11]
def cert6_398 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,0⟩,⟨615,[11, 2, 5, 8, 6, 7, 1, 3, 4, 12, 10, 0, 9],[11, 6, 1, 7, 8, 2, 4, 5, 3, 12, 10, 0, 9]⟩),
  (⟨2,2048,0,0,0⟩,⟨615,[10, 2, 5, 8, 6, 7, 1, 3, 4, 12, 11, 0, 9],[11, 6, 1, 7, 8, 2, 4, 5, 3, 12, 0, 10, 9]⟩),
  (⟨2,2,0,0,0⟩,⟨900,[10, 11, 2, 12, 1, 6, 3, 4, 5, 8, 7, 0, 9],[11, 4, 2, 6, 7, 8, 5, 10, 9, 12, 0, 1, 3]⟩),
  (⟨2,0,0,0,1⟩,⟨114,[6, 9, 13, 7, 10, 11, 0, 3, 4, 1, 2, 12, 8, 5],[6, 9, 10, 7, 8, 13, 0, 3, 12, 1, 4, 5, 11, 2]⟩)]
def path6_398 : List (Audit64.Path (Codec64.parse key6_398).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_398 : Quick64.row (Codec64.parse key6_398).rows (cert6_398.map Prod.fst) path6_398 = true := by decide
theorem pass6_398 : test key6_398 keys7 cert6_398 = true := by decide +kernel
theorem row6_398 : ready key6_398 keys7 := bundle _ _ cert6_398 path6_398 audit6_398 pass6_398
def key6_293 : Key := [1, 0, 0, 0, 4, 5, 0, 6, 1, 5, 6, 1, 6, 7, 130, 0, 5, 8, 1, 130, 136, 1, 130, 136, 138, 0, 8, 12, 13, 1, 11]
def cert6_293 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨734,[0, 10, 8, 9, 4, 7, 1, 5, 11, 3, 6, 12, 2],[0, 6, 12, 9, 4, 7, 10, 5, 2, 3, 1, 8, 11]⟩)]
def path6_293 : List (Audit64.Path (Codec64.parse key6_293).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_293 : Quick64.row (Codec64.parse key6_293).rows (cert6_293.map Prod.fst) path6_293 = true := by decide
theorem pass6_293 : test key6_293 keys7 cert6_293 = true := by decide +kernel
theorem row6_293 : ready key6_293 keys7 := bundle _ _ cert6_293 path6_293 audit6_293 pass6_293
def key6_101 : Key := [0, 0, 1, 5, 1, 4, 0, 4, 7, 0, 5, 8, 1, 1, 136, 1, 0, 9, 10, 11, 0, 4, 5, 12]
def cert6_101 : List (Raw64.Move × Ticket) := [
  (⟨3,4,0,0,0⟩,⟨90,[5, 0, 3, 10, 4, 6, 7, 1, 2, 9, 8],[1, 7, 8, 2, 4, 0, 5, 6, 10, 9, 3]⟩),
  (⟨3,0,0,0,1⟩,⟨712,[8, 0, 2, 6, 7, 5, 9, 11, 10, 1, 4, 3],[1, 9, 2, 11, 10, 5, 3, 4, 0, 6, 8, 7]⟩)]
def path6_101 : List (Audit64.Path (Codec64.parse key6_101).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_101 : Quick64.row (Codec64.parse key6_101).rows (cert6_101.map Prod.fst) path6_101 = true := by decide
theorem pass6_101 : test key6_101 keys7 cert6_101 = true := by decide +kernel
theorem row6_101 : ready key6_101 keys7 := bundle _ _ cert6_101 path6_101 audit6_101 pass6_101
def key6_319 : Key := [1, 0, 0, 5, 1, 1, 133, 0, 6, 0, 5, 1, 9, 0, 4, 10, 11, 1, 6, 130, 133, 134, 137, 1, 10, 130, 133, 134, 137, 139, 0, 5, 7, 8, 1, 9]
def cert6_319 : List (Raw64.Move × Ticket) := [
  (⟨7,4096,0,0,0⟩,⟨898,[3, 4, 8, 7, 11, 2, 6, 10, 12, 1, 5, 0, 9],[11, 9, 5, 0, 1, 10, 6, 3, 2, 12, 7, 4, 8]⟩),
  (⟨7,16,0,0,0⟩,⟨99,[6, 2, 5, 7, 11, 10, 12, 0, 1, 4, 3, 9, 8],[7, 8, 1, 10, 9, 2, 0, 3, 12, 11, 5, 4, 6]⟩),
  (⟨7,8,0,0,0⟩,⟨99,[6, 2, 5, 7, 11, 10, 12, 0, 1, 3, 4, 9, 8],[7, 8, 1, 9, 10, 2, 0, 3, 12, 11, 5, 4, 6]⟩),
  (⟨7,1,0,0,0⟩,⟨381,[5, 2, 12, 0, 11, 3, 4, 1, 9, 10, 6, 7, 8],[3, 7, 1, 5, 6, 0, 10, 11, 12, 8, 9, 4, 2]⟩),
  (⟨7,0,0,0,1⟩,⟨514,[7, 3, 4, 1, 12, 9, 10, 5, 13, 6, 0, 2, 8, 11],[10, 3, 11, 1, 2, 7, 9, 0, 12, 5, 6, 13, 4, 8]⟩)]
def path6_319 : List (Audit64.Path (Codec64.parse key6_319).rows) := []
theorem audit6_319 : Quick64.row (Codec64.parse key6_319).rows (cert6_319.map Prod.fst) path6_319 = true := by decide
theorem pass6_319 : test key6_319 keys7 cert6_319 = true := by decide +kernel
theorem row6_319 : ready key6_319 keys7 := bundle _ _ cert6_319 path6_319 audit6_319 pass6_319
def key6_93 : Key := [0, 0, 1, 4, 1, 132, 1, 4, 1, 5, 0, 6, 0, 4, 5, 1, 0, 10, 11, 12, 0, 5, 7, 10]
def cert6_93 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨249,[0, 2, 9, 6, 7, 3, 5, 1, 10, 8, 4],[0, 7, 1, 5, 10, 6, 3, 4, 9, 2, 8]⟩),
  (⟨2,0,0,0,1⟩,⟨581,[9, 8, 3, 4, 5, 11, 6, 7, 0, 1, 2, 10],[8, 9, 10, 2, 3, 4, 6, 7, 1, 0, 11, 5]⟩)]
def path6_93 : List (Audit64.Path (Codec64.parse key6_93).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_93 : Quick64.row (Codec64.parse key6_93).rows (cert6_93.map Prod.fst) path6_93 = true := by decide
theorem pass6_93 : test key6_93 keys7 cert6_93 = true := by decide +kernel
theorem row6_93 : ready key6_93 keys7 := bundle _ _ cert6_93 path6_93 audit6_93 pass6_93
def key6_302 : Key := [1, 0, 0, 4, 0, 0, 5, 6, 1, 7, 1, 7, 1, 5, 1, 130, 135, 136, 0, 4, 5, 7, 0, 6, 8, 12]
def cert6_302 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨287,[2, 4, 0, 1, 9, 7, 11, 5, 6, 3, 10, 8],[2, 3, 0, 9, 1, 7, 8, 5, 11, 4, 10, 6]⟩)]
def path6_302 : List (Audit64.Path (Codec64.parse key6_302).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_302 : Quick64.row (Codec64.parse key6_302).rows (cert6_302.map Prod.fst) path6_302 = true := by decide
theorem pass6_302 : test key6_302 keys7 cert6_302 = true := by decide +kernel
theorem row6_302 : ready key6_302 keys7 := bundle _ _ cert6_302 path6_302 audit6_302 pass6_302
def key6_84 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 9, 136, 137, 1, 8, 136, 137, 138, 0, 9, 11, 0, 8, 10, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_84 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨141,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨141,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨911,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_84 : List (Audit64.Path (Codec64.parse key6_84).rows) := []
theorem audit6_84 : Quick64.row (Codec64.parse key6_84).rows (cert6_84.map Prod.fst) path6_84 = true := by decide
theorem pass6_84 : test key6_84 keys7 cert6_84 = true := by decide +kernel
theorem row6_84 : ready key6_84 keys7 := bundle _ _ cert6_84 path6_84 audit6_84 pass6_84
def key6_326 : Key := [1, 0, 1, 0, 0, 6, 7, 0, 5, 6, 1, 5, 130, 132, 1, 5, 130, 132, 136, 1, 8, 0, 4, 9, 0, 7, 13, 1, 7, 130, 132, 136, 137, 1, 14, 130, 132, 136, 137, 141]
def cert6_326 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨290,[3, 10, 4, 0, 9, 2, 12, 1, 6, 7, 11, 8, 5],[3, 7, 5, 0, 2, 12, 8, 9, 11, 4, 1, 10, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨214,[3, 5, 11, 6, 7, 8, 4, 13, 12, 9, 2, 10, 1, 0],[13, 12, 10, 0, 6, 1, 3, 4, 5, 9, 11, 2, 8, 7]⟩)]
def path6_326 : List (Audit64.Path (Codec64.parse key6_326).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_326 : Quick64.row (Codec64.parse key6_326).rows (cert6_326.map Prod.fst) path6_326 = true := by decide
theorem pass6_326 : test key6_326 keys7 cert6_326 = true := by decide +kernel
theorem row6_326 : ready key6_326 keys7 := bundle _ _ cert6_326 path6_326 audit6_326 pass6_326
def key6_133 : Key := [0, 0, 4, 0, 1, 6, 1, 4, 133, 1, 5, 133, 134, 0, 0, 5, 6, 0, 4, 6, 1, 10, 1, 10, 12, 133, 134, 135, 1, 10, 11, 133, 134, 135, 140]
def cert6_133 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 0, 9, 5, 1, 3, 10, 12, 2, 7, 4, 8, 11],[1, 4, 8, 5, 10, 3, 0, 9, 11, 2, 6, 12, 7]⟩)]
def path6_133 : List (Audit64.Path (Codec64.parse key6_133).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_133 : Quick64.row (Codec64.parse key6_133).rows (cert6_133.map Prod.fst) path6_133 = true := by decide
theorem pass6_133 : test key6_133 keys7 cert6_133 = true := by decide +kernel
theorem row6_133 : ready key6_133 keys7 := bundle _ _ cert6_133 path6_133 audit6_133 pass6_133
def key6_413 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 5, 6, 0, 7, 0, 7, 1, 11, 131, 132, 133, 134, 0, 8, 10, 12, 0, 4, 10, 0, 9, 11, 14]
def cert6_413 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨734,[4, 5, 1, 2, 11, 10, 6, 3, 0, 9, 8, 12, 7],[8, 2, 3, 7, 0, 1, 6, 12, 10, 9, 5, 4, 11]⟩)]
def path6_413 : List (Audit64.Path (Codec64.parse key6_413).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_413 : Quick64.row (Codec64.parse key6_413).rows (cert6_413.map Prod.fst) path6_413 = true := by decide
theorem pass6_413 : test key6_413 keys7 cert6_413 = true := by decide +kernel
theorem row6_413 : ready key6_413 keys7 := bundle _ _ cert6_413 path6_413 audit6_413 pass6_413
def key6_351 : Key := [1, 0, 4, 0, 0, 5, 0, 5, 7, 1, 6, 130, 0, 9, 1, 6, 7, 130, 135, 1, 130, 135, 137, 0, 6, 8, 12, 1, 10, 130, 135, 137, 138, 1, 10, 130, 135, 137, 138, 140]
def cert6_351 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨782,[8, 12, 1, 9, 4, 10, 11, 3, 2, 0, 7, 5, 6],[9, 2, 8, 7, 4, 11, 12, 10, 0, 3, 5, 6, 1]⟩)]
def path6_351 : List (Audit64.Path (Codec64.parse key6_351).rows) := []
theorem audit6_351 : Quick64.row (Codec64.parse key6_351).rows (cert6_351.map Prod.fst) path6_351 = true := by decide
theorem pass6_351 : test key6_351 keys7 cert6_351 = true := by decide +kernel
theorem row6_351 : ready key6_351 keys7 := bundle _ _ cert6_351 path6_351 audit6_351 pass6_351
end Joined64
