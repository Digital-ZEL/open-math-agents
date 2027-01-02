import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_404 : Key := [1, 1, 1, 1, 132, 1, 1, 0, 6, 0, 7, 10, 0, 5, 11, 0, 4, 10, 0, 8, 9, 0, 12, 13, 14]
def cert6_404 : List (Raw64.Move × Ticket) := [
  (⟨4,32,15,0,1⟩,⟨87,[8, 9, 6, 7, 0, 1, 10, 4, 5, 2, 3, 11, 12],[4, 5, 9, 10, 7, 8, 2, 3, 0, 1, 6, 11, 12]⟩),
  (⟨3,16,7,0,1⟩,⟨927,[1, 4, 3, 10, 9, 2, 6, 12, 7, 8, 5, 11, 0],[12, 0, 5, 2, 1, 10, 6, 8, 9, 4, 3, 11, 7]⟩),
  (⟨3,32,7,0,1⟩,⟨927,[1, 5, 3, 10, 9, 2, 6, 12, 7, 8, 4, 11, 0],[12, 0, 5, 2, 10, 1, 6, 8, 9, 4, 3, 11, 7]⟩),
  (⟨2,16,3,0,1⟩,⟨723,[12, 7, 3, 4, 10, 0, 6, 1, 11, 5, 8, 9, 2],[5, 7, 12, 2, 3, 9, 6, 1, 10, 11, 4, 8, 0]⟩),
  (⟨2,32,3,0,1⟩,⟨723,[12, 7, 3, 5, 10, 0, 6, 1, 11, 4, 8, 9, 2],[5, 7, 12, 2, 9, 3, 6, 1, 10, 11, 4, 8, 0]⟩),
  (⟨1,4,1,0,1⟩,⟨450,[6, 12, 9, 4, 5, 0, 8, 11, 7, 2, 1, 10, 3],[5, 10, 9, 12, 3, 4, 0, 8, 6, 2, 11, 7, 1]⟩),
  (⟨0,2,0,0,1⟩,⟨736,[3, 0, 2, 8, 11, 9, 4, 5, 6, 12, 1, 7, 10],[1, 10, 2, 0, 6, 7, 8, 11, 3, 5, 12, 4, 9]⟩),
  (⟨0,8,0,0,1⟩,⟨792,[4, 5, 0, 9, 2, 3, 6, 7, 8, 11, 1, 12, 10],[2, 10, 4, 5, 0, 1, 6, 7, 8, 3, 12, 9, 11]⟩),
  (⟨12,35,63,1,0⟩,⟨175,[8, 9, 2, 3, 10, 5, 6, 7, 0, 1, 4, 12, 11],[8, 9, 2, 3, 10, 5, 6, 7, 0, 1, 4, 12, 11]⟩),
  (⟨12,19,63,1,0⟩,⟨175,[8, 9, 2, 3, 10, 4, 6, 7, 0, 1, 5, 12, 11],[8, 9, 2, 3, 5, 10, 6, 7, 0, 1, 4, 12, 11]⟩),
  (⟨5,0,63,0,2⟩,⟨369,[6, 7, 0, 1, 12, 13, 5, 4, 11, 8, 9, 10, 2, 3],[2, 3, 12, 13, 7, 6, 0, 1, 9, 10, 11, 8, 4, 5]⟩),
  (⟨4,0,63,0,2⟩,⟨369,[6, 7, 0, 1, 12, 13, 4, 5, 11, 8, 9, 10, 2, 3],[2, 3, 12, 13, 6, 7, 0, 1, 9, 10, 11, 8, 4, 5]⟩),
  (⟨3,0,63,0,2⟩,⟨335,[10, 11, 12, 13, 6, 1, 7, 4, 5, 9, 3, 2, 8, 0],[13, 5, 11, 10, 7, 8, 4, 6, 12, 9, 0, 1, 2, 3]⟩),
  (⟨2,0,63,0,2⟩,⟨335,[10, 11, 12, 13, 7, 0, 6, 4, 5, 8, 2, 3, 9, 1],[5, 13, 10, 11, 7, 8, 6, 4, 9, 12, 0, 1, 2, 3]⟩),
  (⟨1,0,63,0,2⟩,⟨793,[12, 13, 11, 10, 4, 5, 9, 6, 7, 1, 8, 0, 3, 2],[11, 9, 13, 12, 4, 5, 7, 8, 10, 6, 3, 2, 0, 1]⟩),
  (⟨0,0,63,0,2⟩,⟨793,[12, 13, 11, 10, 4, 5, 8, 7, 6, 0, 9, 1, 2, 3],[9, 11, 12, 13, 4, 5, 8, 7, 6, 10, 3, 2, 0, 1]⟩),
  (⟨12,34,63,1,1⟩,⟨770,[5, 12, 0, 8, 9, 3, 10, 7, 13, 1, 2, 11, 6, 4],[2, 9, 10, 5, 13, 0, 12, 7, 3, 4, 6, 11, 1, 8]⟩),
  (⟨12,18,63,1,1⟩,⟨770,[4, 12, 0, 8, 9, 3, 10, 7, 13, 1, 2, 11, 6, 5],[2, 9, 10, 5, 0, 13, 12, 7, 3, 4, 6, 11, 1, 8]⟩),
  (⟨12,6,63,1,1⟩,⟨535,[9, 3, 2, 0, 7, 12, 1, 10, 4, 5, 13, 8, 6, 11],[3, 6, 2, 1, 8, 9, 12, 4, 11, 0, 7, 13, 5, 10]⟩),
  (⟨12,33,63,1,1⟩,⟨770,[5, 12, 1, 9, 8, 2, 10, 6, 13, 0, 3, 11, 7, 4],[9, 2, 5, 10, 13, 0, 7, 12, 4, 3, 6, 11, 1, 8]⟩),
  (⟨12,17,63,1,1⟩,⟨770,[4, 12, 1, 9, 8, 2, 10, 6, 13, 0, 3, 11, 7, 5],[9, 2, 5, 10, 0, 13, 7, 12, 4, 3, 6, 11, 1, 8]⟩),
  (⟨12,9,63,1,1⟩,⟨535,[8, 2, 3, 1, 6, 12, 0, 10, 4, 5, 13, 9, 7, 11],[6, 3, 1, 2, 8, 9, 4, 12, 0, 11, 7, 13, 5, 10]⟩),
  (⟨12,3,63,1,1⟩,⟨840,[13, 4, 5, 8, 9, 6, 7, 11, 10, 2, 3, 12, 0, 1],[12, 13, 9, 10, 1, 2, 5, 6, 3, 4, 8, 7, 11, 0]⟩)]
def path6_404 : List (Audit64.Path (Codec64.parse key6_404).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_404 : Quick64.row (Codec64.parse key6_404).rows (cert6_404.map Prod.fst) path6_404 = true := by decide
theorem pass6_404 : test key6_404 keys7 cert6_404 = true := by decide +kernel
theorem row6_404 : ready key6_404 keys7 := bundle _ _ cert6_404 path6_404 audit6_404 pass6_404
def key6_412 : Key := [1, 1, 1, 131, 0, 5, 6, 0, 1, 0, 9, 1, 0, 4, 8, 10, 0, 4, 11, 0, 7, 10, 13, 1, 8, 131, 132, 1, 8, 131, 132]
def cert6_412 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨51,[4, 9, 8, 2, 10, 7, 1, 6, 11, 12, 5, 3, 0],[12, 6, 3, 11, 0, 10, 7, 5, 2, 1, 4, 8, 9]⟩),
  (⟨0,4,0,0,0⟩,⟨51,[4, 9, 8, 1, 10, 7, 2, 6, 11, 12, 5, 3, 0],[12, 3, 6, 11, 0, 10, 7, 5, 2, 1, 4, 8, 9]⟩),
  (⟨0,128,0,0,0⟩,⟨278,[3, 10, 4, 11, 12, 5, 0, 1, 2, 9, 6, 7, 8],[6, 7, 8, 0, 2, 5, 10, 11, 12, 9, 1, 3, 4]⟩),
  (⟨0,0,0,0,1⟩,⟨361,[4, 8, 1, 2, 7, 0, 11, 12, 10, 9, 5, 6, 13, 3],[5, 2, 3, 13, 0, 10, 11, 4, 1, 9, 8, 6, 7, 12]⟩)]
def path6_412 : List (Audit64.Path (Codec64.parse key6_412).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_412 : Quick64.row (Codec64.parse key6_412).rows (cert6_412.map Prod.fst) path6_412 = true := by decide
theorem pass6_412 : test key6_412 keys7 cert6_412 = true := by decide +kernel
theorem row6_412 : ready key6_412 keys7 := bundle _ _ cert6_412 path6_412 audit6_412 pass6_412
def key6_353 : Key := [1, 0, 4, 0, 1, 1, 6, 133, 0, 0, 6, 0, 5, 7, 9, 1, 9, 134, 1, 10, 133, 134, 1, 10, 133, 134, 139, 1, 5, 134, 0, 6, 9, 15]
def cert6_353 : List (Raw64.Move × Ticket) := [
  (⟨11,1,0,0,0⟩,⟨81,[7, 11, 12, 5, 6, 0, 3, 1, 8, 9, 10, 2, 4],[5, 7, 11, 6, 12, 3, 4, 0, 8, 9, 10, 1, 2]⟩),
  (⟨11,0,0,0,1⟩,⟨786,[0, 3, 12, 7, 1, 5, 13, 4, 11, 2, 8, 9, 10, 6],[0, 4, 9, 1, 7, 5, 13, 3, 10, 11, 12, 8, 2, 6]⟩)]
def path6_353 : List (Audit64.Path (Codec64.parse key6_353).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_353 : Quick64.row (Codec64.parse key6_353).rows (cert6_353.map Prod.fst) path6_353 = true := by decide
theorem pass6_353 : test key6_353 keys7 cert6_353 = true := by decide +kernel
theorem row6_353 : ready key6_353 keys7 := bundle _ _ cert6_353 path6_353 audit6_353 pass6_353
def key6_107 : Key := [0, 0, 1, 5, 1, 5, 132, 0, 4, 0, 4, 0, 9, 0, 5, 8, 1, 4, 1, 11, 132, 133, 138, 1, 9, 10, 139, 1, 8, 10, 139]
def cert6_107 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨902,[2, 3, 10, 11, 8, 12, 5, 0, 9, 6, 4, 1, 7],[7, 11, 0, 1, 10, 6, 9, 12, 4, 8, 2, 3, 5]⟩)]
def path6_107 : List (Audit64.Path (Codec64.parse key6_107).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_107 : Quick64.row (Codec64.parse key6_107).rows (cert6_107.map Prod.fst) path6_107 = true := by decide
theorem pass6_107 : test key6_107 keys7 cert6_107 = true := by decide +kernel
theorem row6_107 : ready key6_107 keys7 := bundle _ _ cert6_107 path6_107 audit6_107 pass6_107
def key6_324 : Key := [1, 0, 0, 5, 1, 130, 0, 5, 1, 5, 6, 1, 8, 130, 133, 0, 4, 6, 1, 133, 0, 7, 8, 0, 11, 12, 13]
def cert6_324 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨219,[7, 4, 6, 5, 1, 9, 2, 8, 3, 10, 0],[10, 4, 6, 8, 1, 3, 2, 0, 7, 5, 9]⟩),
  (⟨5,8,0,0,0⟩,⟨275,[5, 2, 10, 8, 4, 7, 3, 1, 0, 6, 9],[8, 7, 1, 6, 4, 0, 9, 5, 3, 10, 2]⟩),
  (⟨5,0,0,0,1⟩,⟨602,[8, 4, 2, 9, 5, 10, 7, 6, 1, 3, 0, 11],[10, 8, 2, 9, 1, 4, 7, 6, 0, 3, 5, 11]⟩)]
def path6_324 : List (Audit64.Path (Codec64.parse key6_324).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_324 : Quick64.row (Codec64.parse key6_324).rows (cert6_324.map Prod.fst) path6_324 = true := by decide
theorem pass6_324 : test key6_324 keys7 cert6_324 = true := by decide +kernel
theorem row6_324 : ready key6_324 keys7 := bundle _ _ cert6_324 path6_324 audit6_324 pass6_324
def key6_97 : Key := [0, 0, 1, 5, 0, 5, 0, 4, 5, 1, 1, 1, 4, 132, 0, 4, 7, 10, 1, 8, 132, 0, 7, 9, 11]
def cert6_97 : List (Raw64.Move × Ticket) := [
  (⟨7,32,0,0,0⟩,⟨324,[1, 4, 5, 8, 2, 9, 7, 10, 6, 0, 3],[9, 0, 4, 10, 1, 2, 8, 6, 3, 5, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨566,[8, 6, 1, 4, 7, 10, 0, 3, 2, 9, 5, 11],[6, 2, 8, 7, 3, 10, 1, 4, 0, 9, 5, 11]⟩)]
def path6_97 : List (Audit64.Path (Codec64.parse key6_97).rows) := [⟨⟨7,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_97 : Quick64.row (Codec64.parse key6_97).rows (cert6_97.map Prod.fst) path6_97 = true := by decide
theorem pass6_97 : test key6_97 keys7 cert6_97 = true := by decide +kernel
theorem row6_97 : ready key6_97 keys7 := bundle _ _ cert6_97 path6_97 audit6_97 pass6_97
def key6_304 : Key := [1, 0, 0, 4, 1, 0, 5, 0, 6, 8, 1, 5, 0, 4, 5, 8, 1, 9, 1, 130, 133, 136, 0, 6, 7, 13]
def cert6_304 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨647,[6, 4, 7, 10, 1, 0, 5, 9, 8, 11, 2, 3],[5, 4, 10, 11, 1, 6, 0, 2, 8, 7, 3, 9]⟩)]
def path6_304 : List (Audit64.Path (Codec64.parse key6_304).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_304 : Quick64.row (Codec64.parse key6_304).rows (cert6_304.map Prod.fst) path6_304 = true := by decide
theorem pass6_304 : test key6_304 keys7 cert6_304 = true := by decide +kernel
theorem row6_304 : ready key6_304 keys7 := bundle _ _ cert6_304 path6_304 audit6_304 pass6_304
def key6_106 : Key := [0, 0, 1, 5, 1, 4, 132, 1, 1, 1, 132, 133, 0, 5, 9, 0, 4, 8, 0, 10, 11, 12, 0, 4, 5, 10]
def cert6_106 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨776,[4, 5, 0, 1, 10, 2, 3, 6, 11, 9, 7, 8],[2, 3, 5, 6, 0, 1, 7, 10, 11, 9, 4, 8]⟩)]
def path6_106 : List (Audit64.Path (Codec64.parse key6_106).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_106 : Quick64.row (Codec64.parse key6_106).rows (cert6_106.map Prod.fst) path6_106 = true := by decide
theorem pass6_106 : test key6_106 keys7 cert6_106 = true := by decide +kernel
theorem row6_106 : ready key6_106 keys7 := bundle _ _ cert6_106 path6_106 audit6_106 pass6_106
def key6_328 : Key := [1, 0, 1, 0, 4, 5, 1, 1, 130, 0, 9, 1, 130, 135, 0, 5, 9, 11, 0, 5, 8, 10, 0, 6, 7, 10]
def cert6_328 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨775,[2, 11, 3, 8, 1, 0, 7, 9, 4, 6, 5, 10],[5, 4, 0, 2, 8, 10, 9, 6, 3, 7, 11, 1]⟩)]
def path6_328 : List (Audit64.Path (Codec64.parse key6_328).rows) := [⟨⟨5,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_328 : Quick64.row (Codec64.parse key6_328).rows (cert6_328.map Prod.fst) path6_328 = true := by decide
theorem pass6_328 : test key6_328 keys7 cert6_328 = true := by decide +kernel
theorem row6_328 : ready key6_328 keys7 := bundle _ _ cert6_328 path6_328 audit6_328 pass6_328
def key6_134 : Key := [0, 0, 4, 0, 1, 6, 1, 5, 133, 1, 4, 133, 134, 0, 0, 4, 6, 0, 5, 6, 1, 10, 1, 10, 11, 133, 134, 135, 1, 10, 12, 133, 134, 135, 140]
def cert6_134 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 0, 9, 4, 1, 3, 10, 12, 2, 8, 5, 7, 11],[1, 4, 8, 5, 3, 10, 0, 11, 9, 2, 6, 12, 7]⟩)]
def path6_134 : List (Audit64.Path (Codec64.parse key6_134).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_134 : Quick64.row (Codec64.parse key6_134).rows (cert6_134.map Prod.fst) path6_134 = true := by decide
theorem pass6_134 : test key6_134 keys7 cert6_134 = true := by decide +kernel
theorem row6_134 : ready key6_134 keys7 := bundle _ _ cert6_134 path6_134 audit6_134 pass6_134
def key6_414 : Key := [1, 1, 130, 0, 0, 0, 4, 5, 7, 1, 0, 6, 9, 0, 6, 10, 1, 7, 11, 130, 131, 1, 130, 131, 138, 0, 6, 7, 13]
def cert6_414 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨387,[2, 10, 9, 4, 3, 8, 0, 1, 5, 7, 11, 6],[6, 7, 0, 4, 3, 8, 11, 9, 5, 2, 1, 10]⟩)]
def path6_414 : List (Audit64.Path (Codec64.parse key6_414).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_414 : Quick64.row (Codec64.parse key6_414).rows (cert6_414.map Prod.fst) path6_414 = true := by decide
theorem pass6_414 : test key6_414 keys7 cert6_414 = true := by decide +kernel
theorem row6_414 : ready key6_414 keys7 := bundle _ _ cert6_414 path6_414 audit6_414 pass6_414
def key6_356 : Key := [1, 0, 4, 0, 5, 0, 0, 4, 7, 0, 6, 0, 7, 8, 9, 1, 9, 130, 1, 6, 7, 130, 137, 1, 5, 130, 137, 138]
def cert6_356 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨757,[8, 3, 4, 10, 0, 5, 9, 6, 1, 2, 7],[4, 8, 9, 1, 2, 5, 7, 10, 0, 6, 3]⟩)]
def path6_356 : List (Audit64.Path (Codec64.parse key6_356).rows) := []
theorem audit6_356 : Quick64.row (Codec64.parse key6_356).rows (cert6_356.map Prod.fst) path6_356 = true := by decide
theorem pass6_356 : test key6_356 keys7 cert6_356 = true := by decide +kernel
theorem row6_356 : ready key6_356 keys7 := bundle _ _ cert6_356 path6_356 audit6_356 pass6_356
end Joined64
