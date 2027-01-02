import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_369 : Key := [1, 1, 0, 0, 0, 4, 5, 7, 0, 6, 1, 7, 1, 0, 6, 7, 0, 6, 11, 12, 1, 9, 137, 1, 9, 137, 140]
def cert6_369 : List (Raw64.Move × Ticket) := [
  (⟨6,1152,3,0,0⟩,⟨315,[9, 8, 3, 4, 0, 1, 11, 10, 5, 6, 2, 7],[4, 5, 10, 2, 3, 8, 9, 11, 1, 0, 7, 6]⟩),
  (⟨6,2176,3,0,0⟩,⟨315,[9, 8, 3, 4, 0, 1, 10, 11, 5, 6, 2, 7],[4, 5, 10, 2, 3, 8, 9, 11, 1, 0, 6, 7]⟩),
  (⟨6,1024,3,0,1⟩,⟨550,[3, 0, 1, 7, 10, 6, 9, 8, 12, 11, 4, 5, 2],[1, 2, 12, 0, 10, 11, 5, 3, 7, 6, 4, 9, 8]⟩),
  (⟨6,2048,3,0,1⟩,⟨550,[3, 0, 1, 7, 11, 6, 9, 8, 12, 10, 4, 5, 2],[1, 2, 12, 0, 10, 11, 5, 3, 7, 6, 9, 4, 8]⟩),
  (⟨6,128,3,0,1⟩,⟨944,[7, 10, 11, 9, 2, 0, 1, 5, 3, 12, 6, 4, 8],[5, 6, 4, 8, 11, 7, 10, 0, 12, 3, 1, 2, 9]⟩),
  (⟨1,128,1,0,1⟩,⟨507,[5, 6, 10, 11, 9, 2, 3, 8, 4, 12, 0, 1, 7],[10, 11, 5, 6, 8, 0, 1, 12, 7, 4, 2, 3, 9]⟩),
  (⟨0,2,0,0,1⟩,⟨707,[7, 5, 6, 2, 10, 11, 3, 4, 1, 9, 0, 12, 8],[10, 8, 3, 6, 7, 1, 2, 0, 12, 9, 4, 5, 11]⟩),
  (⟨0,128,0,0,1⟩,⟨444,[2, 1, 8, 5, 12, 3, 10, 11, 0, 7, 9, 4, 6],[8, 1, 0, 5, 11, 3, 12, 9, 2, 10, 6, 7, 4]⟩),
  (⟨7,0,3267,0,2⟩,⟨432,[7, 6, 2, 0, 1, 10, 11, 3, 9, 8, 12, 13, 5, 4],[3, 4, 2, 7, 13, 12, 1, 0, 9, 8, 5, 6, 10, 11]⟩),
  (⟨6,0,3267,0,2⟩,⟨213,[4, 8, 0, 1, 9, 10, 11, 12, 13, 7, 6, 3, 2, 5],[2, 3, 12, 11, 0, 13, 10, 9, 1, 4, 5, 6, 7, 8]⟩),
  (⟨1,0,3267,0,2⟩,⟨882,[10, 11, 3, 9, 1, 7, 8, 2, 5, 6, 0, 4, 12, 13],[10, 4, 7, 2, 11, 8, 9, 5, 6, 3, 0, 1, 12, 13]⟩),
  (⟨0,0,3267,0,2⟩,⟨882,[10, 11, 3, 9, 0, 7, 8, 2, 5, 6, 1, 4, 12, 13],[4, 10, 7, 2, 11, 8, 9, 5, 6, 3, 0, 1, 12, 13]⟩),
  (⟨12,2176,3267,1,1⟩,⟨700,[7, 4, 13, 9, 10, 2, 0, 1, 6, 12, 11, 3, 8, 5],[6, 7, 5, 11, 1, 13, 8, 0, 12, 3, 4, 10, 9, 2]⟩),
  (⟨12,1152,3267,1,1⟩,⟨700,[7, 4, 13, 9, 11, 2, 0, 1, 6, 12, 10, 3, 8, 5],[6, 7, 5, 11, 1, 13, 8, 0, 12, 3, 10, 4, 9, 2]⟩),
  (⟨12,192,3267,1,1⟩,⟨932,[10, 11, 13, 7, 2, 0, 1, 5, 6, 9, 8, 3, 12, 4],[5, 6, 4, 11, 13, 7, 8, 3, 10, 9, 0, 1, 12, 2]⟩),
  (⟨12,66,3267,1,1⟩,⟨220,[2, 12, 6, 5, 3, 10, 11, 8, 1, 4, 13, 9, 0, 7],[12, 8, 0, 4, 9, 3, 2, 13, 7, 11, 5, 6, 1, 10]⟩),
  (⟨12,65,3267,1,1⟩,⟨220,[2, 12, 6, 5, 3, 10, 11, 8, 0, 4, 13, 9, 1, 7],[8, 12, 0, 4, 9, 3, 2, 13, 7, 11, 5, 6, 1, 10]⟩),
  (⟨11,0,3267,0,2⟩,⟨163,[4, 9, 6, 0, 1, 7, 3, 5, 12, 13, 8, 2, 11, 10],[3, 4, 11, 6, 0, 7, 2, 5, 10, 1, 13, 12, 8, 9]⟩),
  (⟨10,0,3267,0,2⟩,⟨163,[4, 9, 6, 0, 1, 7, 3, 5, 12, 13, 8, 2, 10, 11],[3, 4, 11, 6, 0, 7, 2, 5, 10, 1, 12, 13, 8, 9]⟩)]
def path6_369 : List (Audit64.Path (Codec64.parse key6_369).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_369 : Quick64.row (Codec64.parse key6_369).rows (cert6_369.map Prod.fst) path6_369 = true := by decide
theorem pass6_369 : test key6_369 keys7 cert6_369 = true := by decide +kernel
theorem row6_369 : ready key6_369 keys7 := bundle _ _ cert6_369 path6_369 audit6_369 pass6_369
def key6_305 : Key := [1, 0, 0, 4, 1, 5, 1, 0, 5, 1, 1, 136, 1, 5, 0, 6, 9, 0, 6, 7, 8, 1, 13, 0, 9, 10, 11]
def cert6_305 : List (Raw64.Move × Ticket) := [
  (⟨3,256,0,0,0⟩,⟨289,[5, 1, 9, 4, 12, 3, 10, 8, 11, 2, 0, 6, 7],[10, 1, 9, 5, 3, 0, 11, 12, 7, 2, 6, 8, 4]⟩),
  (⟨3,2048,0,0,0⟩,⟨575,[9, 11, 4, 2, 3, 10, 0, 6, 7, 1, 12, 8, 5],[6, 9, 3, 4, 2, 12, 7, 8, 11, 0, 5, 1, 10]⟩),
  (⟨3,16,0,0,0⟩,⟨72,[5, 3, 10, 9, 1, 4, 6, 7, 2, 0, 8, 12, 11],[9, 4, 8, 1, 5, 0, 6, 7, 10, 3, 2, 12, 11]⟩),
  (⟨3,64,0,0,0⟩,⟨10,[5, 2, 3, 4, 10, 9, 0, 1, 7, 8, 12, 11, 6],[6, 7, 1, 2, 3, 0, 12, 8, 9, 5, 4, 11, 10]⟩),
  (⟨3,128,0,0,0⟩,⟨10,[5, 2, 3, 4, 10, 9, 0, 1, 6, 8, 12, 11, 7],[6, 7, 1, 2, 3, 0, 8, 12, 9, 5, 4, 11, 10]⟩),
  (⟨3,0,0,0,1⟩,⟨822,[0, 13, 4, 5, 1, 9, 6, 7, 10, 12, 2, 3, 8, 11],[0, 4, 10, 11, 2, 3, 6, 7, 12, 5, 8, 13, 9, 1]⟩)]
def path6_305 : List (Audit64.Path (Codec64.parse key6_305).rows) := [⟨⟨3,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_305 : Quick64.row (Codec64.parse key6_305).rows (cert6_305.map Prod.fst) path6_305 = true := by decide
theorem pass6_305 : test key6_305 keys7 cert6_305 = true := by decide +kernel
theorem row6_305 : ready key6_305 keys7 := bundle _ _ cert6_305 path6_305 audit6_305 pass6_305
def key6_250 : Key := [0, 1, 1, 131, 1, 4, 0, 7, 0, 8, 1, 8, 1, 0, 4, 0, 5, 6, 12, 1, 4, 9, 0, 9, 11, 12]
def cert6_250 : List (Raw64.Move × Ticket) := [
  (⟨3,64,0,0,0⟩,⟨157,[4, 11, 10, 1, 2, 3, 7, 0, 9, 6, 5, 8],[7, 3, 4, 5, 0, 10, 9, 6, 11, 8, 2, 1]⟩),
  (⟨3,0,0,0,1⟩,⟨575,[0, 10, 6, 3, 5, 4, 12, 1, 2, 11, 9, 7, 8],[0, 7, 8, 3, 5, 4, 2, 11, 12, 10, 1, 9, 6]⟩)]
def path6_250 : List (Audit64.Path (Codec64.parse key6_250).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_250 : Quick64.row (Codec64.parse key6_250).rows (cert6_250.map Prod.fst) path6_250 = true := by decide
theorem pass6_250 : test key6_250 keys7 cert6_250 = true := by decide +kernel
theorem row6_250 : ready key6_250 keys7 := bundle _ _ cert6_250 path6_250 audit6_250 pass6_250
def key6_57 : Key := [0, 0, 1, 0, 4, 0, 6, 7, 1, 4, 132, 0, 5, 8, 1, 10, 0, 4, 5, 1, 5, 12, 1, 7, 132, 135]
def cert6_57 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,0,0,0⟩,⟨757,[10, 9, 1, 7, 6, 0, 2, 8, 4, 3, 5],[5, 2, 6, 9, 8, 10, 4, 3, 7, 1, 0]⟩),
  (⟨9,4,0,0,0⟩,⟨894,[10, 2, 8, 4, 5, 7, 1, 0, 6, 9, 3],[7, 6, 1, 10, 3, 4, 8, 5, 2, 9, 0]⟩),
  (⟨9,0,0,0,1⟩,⟨479,[4, 7, 11, 3, 8, 10, 9, 2, 6, 0, 5, 1],[9, 11, 7, 3, 0, 10, 8, 1, 4, 6, 5, 2]⟩)]
def path6_57 : List (Audit64.Path (Codec64.parse key6_57).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_57 : Quick64.row (Codec64.parse key6_57).rows (cert6_57.map Prod.fst) path6_57 = true := by decide
theorem pass6_57 : test key6_57 keys7 cert6_57 = true := by decide +kernel
theorem row6_57 : ready key6_57 keys7 := bundle _ _ cert6_57 path6_57 audit6_57 pass6_57
def key6_301 : Key := [1, 0, 0, 1, 130, 1, 130, 133, 0, 6, 0, 4, 5, 6, 1, 6, 0, 7, 8, 9, 1, 5, 0, 5, 9, 13]
def cert6_301 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨901,[3, 4, 6, 2, 7, 1, 9, 5, 0, 10, 8],[8, 5, 3, 0, 1, 7, 2, 4, 10, 6, 9]⟩),
  (⟨9,0,0,0,1⟩,⟨153,[1, 5, 0, 7, 11, 3, 4, 10, 2, 9, 6, 8],[2, 0, 8, 5, 6, 1, 10, 3, 11, 9, 7, 4]⟩)]
def path6_301 : List (Audit64.Path (Codec64.parse key6_301).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_301 : Quick64.row (Codec64.parse key6_301).rows (cert6_301.map Prod.fst) path6_301 = true := by decide
theorem pass6_301 : test key6_301 keys7 cert6_301 = true := by decide +kernel
theorem row6_301 : ready key6_301 keys7 := bundle _ _ cert6_301 path6_301 audit6_301 pass6_301
def key6_5 : Key := [0, 0, 0, 0, 6, 1, 5, 1, 4, 1, 4, 135, 0, 4, 7, 1, 6, 134, 135, 136, 1, 6, 134, 135, 136, 138, 0, 5, 8, 11, 1, 5, 7, 135, 136, 138, 139]
def cert6_5 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨590,[1, 11, 5, 6, 3, 10, 7, 12, 2, 4, 8, 9, 0],[12, 0, 8, 4, 9, 2, 3, 6, 10, 11, 5, 1, 7]⟩)]
def path6_5 : List (Audit64.Path (Codec64.parse key6_5).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_5 : Quick64.row (Codec64.parse key6_5).rows (cert6_5.map Prod.fst) path6_5 = true := by decide
theorem pass6_5 : test key6_5 keys7 cert6_5 = true := by decide +kernel
theorem row6_5 : ready key6_5 keys7 := bundle _ _ cert6_5 path6_5 audit6_5 pass6_5
def key6_259 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 1, 0, 4, 0, 4, 7, 8, 0, 9, 10, 11, 0, 6, 11, 1, 14, 0, 4, 5, 6]
def cert6_259 : List (Raw64.Move × Ticket) := [
  (⟨2,2048,0,0,0⟩,⟨521,[2, 3, 4, 12, 0, 11, 5, 6, 8, 1, 10, 9, 7],[4, 9, 0, 1, 2, 6, 7, 12, 8, 11, 10, 5, 3]⟩),
  (⟨2,32,0,0,0⟩,⟨371,[9, 7, 3, 4, 1, 2, 8, 12, 10, 11, 0, 5, 6],[10, 4, 5, 2, 3, 11, 12, 1, 6, 0, 8, 9, 7]⟩),
  (⟨2,64,0,0,0⟩,⟨371,[9, 7, 3, 4, 1, 2, 8, 12, 10, 11, 0, 6, 5],[10, 4, 5, 2, 3, 12, 11, 1, 6, 0, 8, 9, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨885,[3, 4, 2, 7, 0, 5, 6, 10, 12, 9, 11, 13, 8, 1],[4, 13, 2, 0, 1, 5, 6, 3, 12, 9, 7, 10, 8, 11]⟩)]
def path6_259 : List (Audit64.Path (Codec64.parse key6_259).rows) := []
theorem audit6_259 : Quick64.row (Codec64.parse key6_259).rows (cert6_259.map Prod.fst) path6_259 = true := by decide
theorem pass6_259 : test key6_259 keys7 cert6_259 = true := by decide +kernel
theorem row6_259 : ready key6_259 keys7 := bundle _ _ cert6_259 path6_259 audit6_259 pass6_259
def key6_80 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 8, 136, 137, 1, 9, 136, 137, 138, 0, 9, 11, 0, 8, 10, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_80 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨140,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨140,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨909,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_80 : List (Audit64.Path (Codec64.parse key6_80).rows) := []
theorem audit6_80 : Quick64.row (Codec64.parse key6_80).rows (cert6_80.map Prod.fst) path6_80 = true := by decide
theorem pass6_80 : test key6_80 keys7 cert6_80 = true := by decide +kernel
theorem row6_80 : ready key6_80 keys7 := bundle _ _ cert6_80 path6_80 audit6_80 pass6_80
def key6_300 : Key := [1, 0, 0, 1, 130, 1, 1, 6, 133, 0, 5, 1, 10, 130, 133, 135, 0, 4, 5, 8, 0, 4, 6, 10, 0, 5, 6, 7]
def cert6_300 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,0⟩,⟨254,[0, 8, 2, 10, 6, 4, 1, 9, 3, 5, 7],[0, 6, 2, 8, 5, 9, 4, 10, 1, 7, 3]⟩),
  (⟨0,0,0,0,1⟩,⟨348,[2, 10, 4, 11, 7, 6, 3, 5, 0, 8, 1, 9],[8, 10, 0, 6, 2, 7, 5, 4, 9, 11, 1, 3]⟩)]
def path6_300 : List (Audit64.Path (Codec64.parse key6_300).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_300 : Quick64.row (Codec64.parse key6_300).rows (cert6_300.map Prod.fst) path6_300 = true := by decide
theorem pass6_300 : test key6_300 keys7 cert6_300 = true := by decide +kernel
theorem row6_300 : ready key6_300 keys7 := bundle _ _ cert6_300 path6_300 audit6_300 pass6_300
def key6_110 : Key := [0, 0, 1, 5, 1, 132, 1, 132, 133, 0, 8, 0, 4, 8, 1, 4, 132, 133, 134, 1, 4, 132, 133, 134, 137, 1, 9, 132, 137, 138, 0, 5, 7, 10, 0, 5, 9, 13]
def cert6_110 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨333,[5, 11, 12, 2, 0, 4, 9, 1, 3, 10, 7, 8, 6],[4, 7, 3, 8, 5, 0, 12, 10, 11, 6, 9, 1, 2]⟩)]
def path6_110 : List (Audit64.Path (Codec64.parse key6_110).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_110 : Quick64.row (Codec64.parse key6_110).rows (cert6_110.map Prod.fst) path6_110 = true := by decide
theorem pass6_110 : test key6_110 keys7 cert6_110 = true := by decide +kernel
theorem row6_110 : ready key6_110 keys7 := bundle _ _ cert6_110 path6_110 audit6_110 pass6_110
def key6_354 : Key := [1, 0, 4, 0, 1, 5, 130, 1, 130, 133, 0, 5, 6, 8, 1, 6, 0, 8, 0, 6, 11, 0, 7, 11, 12]
def cert6_354 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨528,[2, 0, 4, 10, 3, 1, 7, 8, 6, 9, 5],[1, 5, 0, 4, 2, 10, 8, 6, 7, 9, 3]⟩)]
def path6_354 : List (Audit64.Path (Codec64.parse key6_354).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_354 : Quick64.row (Codec64.parse key6_354).rows (cert6_354.map Prod.fst) path6_354 = true := by decide
theorem pass6_354 : test key6_354 keys7 cert6_354 = true := by decide +kernel
theorem row6_354 : ready key6_354 keys7 := bundle _ _ cert6_354 path6_354 audit6_354 pass6_354
def key6_335 : Key := [1, 0, 1, 130, 0, 4, 0, 6, 1, 130, 132, 0, 5, 9, 0, 8, 9, 1, 5, 130, 132, 135, 1, 5, 130, 132, 135, 138, 1, 7, 10, 130, 132, 135, 138, 139, 0, 7, 8, 11]
def cert6_335 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨915,[0, 10, 5, 2, 1, 8, 9, 3, 12, 6, 11, 4, 7],[0, 4, 3, 7, 11, 2, 9, 12, 5, 6, 1, 10, 8]⟩)]
def path6_335 : List (Audit64.Path (Codec64.parse key6_335).rows) := []
theorem audit6_335 : Quick64.row (Codec64.parse key6_335).rows (cert6_335.map Prod.fst) path6_335 = true := by decide
theorem pass6_335 : test key6_335 keys7 cert6_335 = true := by decide +kernel
theorem row6_335 : ready key6_335 keys7 := bundle _ _ cert6_335 path6_335 audit6_335 pass6_335
end Joined64
