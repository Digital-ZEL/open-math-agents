import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_211 : Key := [0, 1, 0, 5, 1, 0, 4, 1, 4, 0, 4, 6, 7, 0, 0, 6, 8, 11, 1, 11, 135, 1, 11, 135, 139, 1, 8, 135]
def cert6_211 : List (Raw64.Move × Ticket) := [
  (⟨3,2560,2,0,0⟩,⟨608,[1, 0, 3, 6, 4, 9, 7, 2, 10, 5, 8, 11],[1, 0, 7, 2, 4, 9, 3, 6, 10, 5, 8, 11]⟩),
  (⟨3,3072,2,0,0⟩,⟨608,[1, 0, 3, 6, 4, 10, 7, 2, 9, 5, 8, 11],[1, 0, 7, 2, 4, 9, 3, 6, 10, 8, 5, 11]⟩),
  (⟨3,512,2,0,1⟩,⟨740,[11, 7, 1, 10, 0, 2, 9, 4, 3, 5, 12, 6, 8],[4, 2, 5, 8, 7, 9, 11, 1, 12, 6, 3, 0, 10]⟩),
  (⟨3,1024,2,0,1⟩,⟨740,[11, 7, 1, 9, 0, 2, 10, 4, 3, 5, 12, 6, 8],[4, 2, 5, 8, 7, 9, 11, 1, 12, 3, 6, 0, 10]⟩),
  (⟨3,2048,2,0,1⟩,⟨167,[2, 7, 5, 9, 10, 11, 8, 12, 0, 3, 1, 6, 4],[8, 10, 0, 9, 12, 2, 11, 1, 6, 3, 4, 5, 7]⟩),
  (⟨1,2048,0,0,1⟩,⟨240,[6, 2, 4, 0, 7, 8, 12, 9, 10, 3, 5, 11, 1],[3, 12, 1, 9, 2, 10, 0, 4, 5, 7, 8, 11, 6]⟩),
  (⟨1,32,0,0,1⟩,⟨464,[8, 12, 1, 7, 2, 11, 5, 4, 6, 9, 10, 0, 3],[11, 2, 4, 12, 7, 6, 8, 3, 0, 9, 10, 5, 1]⟩),
  (⟨12,3074,3626,1,0⟩,⟨176,[2, 4, 3, 5, 7, 10, 0, 6, 1, 11, 9, 12, 8],[6, 8, 0, 2, 1, 3, 7, 4, 12, 10, 5, 9, 11]⟩),
  (⟨12,2562,3626,1,0⟩,⟨176,[2, 4, 3, 5, 7, 9, 0, 6, 1, 11, 10, 12, 8],[6, 8, 0, 2, 1, 3, 7, 4, 12, 5, 10, 9, 11]⟩),
  (⟨5,0,3626,0,2⟩,⟨335,[7, 8, 12, 13, 6, 11, 0, 9, 10, 2, 5, 3, 4, 1],[6, 13, 9, 11, 12, 10, 4, 0, 1, 7, 8, 5, 2, 3]⟩),
  (⟨3,0,3626,0,2⟩,⟨335,[7, 8, 12, 13, 0, 1, 6, 9, 10, 4, 3, 5, 2, 11],[4, 5, 12, 10, 9, 11, 6, 0, 1, 7, 8, 13, 2, 3]⟩),
  (⟨1,0,3626,0,2⟩,⟨793,[12, 13, 8, 7, 9, 10, 4, 0, 6, 1, 2, 11, 3, 5],[7, 9, 10, 12, 6, 13, 8, 3, 2, 4, 5, 11, 0, 1]⟩),
  (⟨12,3072,3626,1,1⟩,⟨770,[10, 12, 1, 4, 2, 5, 7, 0, 13, 11, 3, 8, 6, 9],[7, 2, 4, 10, 3, 5, 12, 6, 11, 13, 0, 9, 1, 8]⟩),
  (⟨12,2560,3626,1,1⟩,⟨770,[9, 12, 1, 4, 2, 5, 7, 0, 13, 11, 3, 8, 6, 10],[7, 2, 4, 10, 3, 5, 12, 6, 11, 0, 13, 9, 1, 8]⟩),
  (⟨12,2056,3626,1,1⟩,⟨535,[2, 5, 3, 1, 0, 12, 11, 7, 9, 10, 13, 4, 6, 8],[4, 3, 0, 2, 11, 1, 12, 7, 13, 8, 9, 6, 5, 10]⟩),
  (⟨12,2050,3626,1,1⟩,⟨841,[13, 9, 10, 2, 4, 0, 6, 8, 7, 3, 5, 12, 1, 11],[5, 12, 3, 9, 4, 10, 6, 8, 7, 1, 2, 13, 11, 0]⟩),
  (⟨12,1026,3626,1,1⟩,⟨770,[10, 12, 11, 2, 4, 3, 7, 6, 13, 1, 5, 8, 0, 9],[12, 9, 3, 5, 4, 10, 7, 6, 11, 13, 0, 2, 1, 8]⟩),
  (⟨12,514,3626,1,1⟩,⟨770,[9, 12, 11, 2, 4, 3, 7, 6, 13, 1, 5, 8, 0, 10],[12, 9, 3, 5, 4, 10, 7, 6, 11, 0, 13, 2, 1, 8]⟩),
  (⟨12,34,3626,1,1⟩,⟨535,[4, 3, 5, 11, 6, 12, 1, 7, 9, 10, 13, 2, 0, 8],[12, 6, 11, 1, 0, 2, 4, 7, 13, 8, 9, 3, 5, 10]⟩),
  (⟨11,0,3626,0,2⟩,⟨793,[12, 13, 8, 7, 9, 10, 2, 6, 0, 11, 4, 1, 5, 3],[8, 11, 6, 13, 10, 12, 7, 3, 2, 4, 5, 9, 0, 1]⟩),
  (⟨10,0,3626,0,2⟩,⟨368,[0, 6, 1, 11, 12, 13, 10, 9, 8, 2, 4, 7, 3, 5],[0, 2, 9, 12, 10, 13, 1, 11, 8, 7, 6, 3, 4, 5]⟩),
  (⟨9,0,3626,0,2⟩,⟨368,[0, 6, 1, 11, 12, 13, 9, 10, 8, 2, 4, 7, 3, 5],[0, 2, 9, 12, 10, 13, 1, 11, 8, 6, 7, 3, 4, 5]⟩)]
def path6_211 : List (Audit64.Path (Codec64.parse key6_211).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_211 : Quick64.row (Codec64.parse key6_211).rows (cert6_211.map Prod.fst) path6_211 = true := by decide
theorem pass6_211 : test key6_211 keys7 cert6_211 = true := by decide +kernel
theorem row6_211 : ready key6_211 keys7 := bundle _ _ cert6_211 path6_211 audit6_211 pass6_211
def key6_118 : Key := [0, 0, 4, 0, 0, 6, 0, 5, 0, 5, 8, 1, 7, 1, 6, 1, 6, 7, 1, 4, 1, 4, 139, 1, 9, 139, 140, 1, 8, 139, 140, 141]
def cert6_118 : List (Raw64.Move × Ticket) := [
  (⟨8,512,0,0,0⟩,⟨731,[10, 8, 9, 0, 6, 7, 4, 5, 2, 3, 1, 11, 12],[3, 10, 8, 9, 6, 7, 4, 5, 1, 2, 0, 11, 12]⟩),
  (⟨8,1024,0,0,0⟩,⟨731,[9, 8, 10, 0, 6, 7, 4, 5, 2, 3, 1, 11, 12],[3, 10, 8, 9, 6, 7, 4, 5, 1, 0, 2, 11, 12]⟩),
  (⟨8,2048,0,0,0⟩,⟨228,[0, 8, 11, 12, 9, 10, 5, 1, 4, 2, 3, 6, 7],[0, 7, 9, 10, 8, 6, 11, 12, 1, 4, 5, 2, 3]⟩),
  (⟨8,4096,0,0,0⟩,⟨228,[0, 8, 12, 11, 9, 10, 4, 1, 5, 2, 3, 6, 7],[0, 7, 9, 10, 6, 8, 11, 12, 1, 4, 5, 3, 2]⟩),
  (⟨8,0,0,0,1⟩,⟨96,[0, 2, 3, 8, 1, 4, 5, 9, 10, 11, 12, 6, 7, 13],[0, 4, 1, 2, 5, 6, 11, 12, 3, 7, 8, 9, 10, 13]⟩)]
def path6_118 : List (Audit64.Path (Codec64.parse key6_118).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_118 : Quick64.row (Codec64.parse key6_118).rows (cert6_118.map Prod.fst) path6_118 = true := by decide
theorem pass6_118 : test key6_118 keys7 cert6_118 = true := by decide +kernel
theorem row6_118 : ready key6_118 keys7 := bundle _ _ cert6_118 path6_118 audit6_118 pass6_118
def key6_214 : Key := [0, 1, 0, 5, 1, 131, 0, 0, 4, 6, 1, 8, 1, 4, 131, 133, 1, 4, 131, 133, 137, 0, 8, 10, 0, 6, 7, 13, 1, 8, 9, 131, 133, 137, 138]
def cert6_214 : List (Raw64.Move × Ticket) := [
  (⟨6,2,0,0,0⟩,⟨465,[0, 11, 4, 5, 10, 3, 6, 2, 9, 1, 7, 8],[0, 9, 7, 5, 2, 3, 6, 10, 11, 8, 4, 1]⟩),
  (⟨6,0,0,0,1⟩,⟨80,[2, 9, 6, 10, 12, 4, 7, 8, 0, 3, 1, 5, 11],[8, 10, 0, 9, 5, 11, 2, 6, 7, 1, 3, 12, 4]⟩)]
def path6_214 : List (Audit64.Path (Codec64.parse key6_214).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_214 : Quick64.row (Codec64.parse key6_214).rows (cert6_214.map Prod.fst) path6_214 = true := by decide
theorem pass6_214 : test key6_214 keys7 cert6_214 = true := by decide +kernel
theorem row6_214 : ready key6_214 keys7 := bundle _ _ cert6_214 path6_214 audit6_214 pass6_214
def key6_38 : Key := [0, 0, 0, 5, 0, 4, 0, 4, 7, 1, 5, 1, 8, 1, 7, 0, 4, 5, 9, 1, 6, 1, 6, 139]
def cert6_38 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨755,[6, 4, 3, 5, 8, 2, 1, 9, 10, 7, 0],[10, 6, 5, 2, 1, 3, 0, 9, 4, 7, 8]⟩),
  (⟨5,128,0,0,0⟩,⟨755,[7, 3, 4, 5, 8, 2, 1, 9, 10, 6, 0],[10, 6, 5, 1, 2, 3, 9, 0, 4, 7, 8]⟩),
  (⟨5,0,0,0,1⟩,⟨470,[5, 6, 7, 2, 0, 9, 10, 3, 4, 11, 8, 1],[4, 11, 3, 7, 8, 0, 1, 2, 10, 5, 6, 9]⟩)]
def path6_38 : List (Audit64.Path (Codec64.parse key6_38).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_38 : Quick64.row (Codec64.parse key6_38).rows (cert6_38.map Prod.fst) path6_38 = true := by decide
theorem pass6_38 : test key6_38 keys7 cert6_38 = true := by decide +kernel
theorem row6_38 : ready key6_38 keys7 := bundle _ _ cert6_38 path6_38 audit6_38 pass6_38
def key6_225 : Key := [0, 1, 1, 1, 4, 132, 1, 4, 132, 133, 0, 6, 0, 5, 9, 0, 10, 0, 11, 1, 11, 12, 0, 4, 9, 12]
def cert6_225 : List (Raw64.Move × Ticket) := [
  (⟨9,4,0,0,0⟩,⟨62,[8, 5, 10, 1, 6, 9, 2, 0, 3, 4, 7],[7, 3, 6, 8, 9, 1, 4, 10, 0, 5, 2]⟩),
  (⟨9,0,0,0,1⟩,⟨435,[0, 1, 10, 9, 7, 6, 2, 3, 4, 5, 11, 8],[0, 1, 6, 7, 8, 9, 5, 4, 11, 3, 2, 10]⟩)]
def path6_225 : List (Audit64.Path (Codec64.parse key6_225).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_225 : Quick64.row (Codec64.parse key6_225).rows (cert6_225.map Prod.fst) path6_225 = true := by decide
theorem pass6_225 : test key6_225 keys7 cert6_225 = true := by decide +kernel
theorem row6_225 : ready key6_225 keys7 := bundle _ _ cert6_225 path6_225 audit6_225 pass6_225
def key6_418 : Key := [1, 1, 130, 0, 0, 6, 0, 1, 6, 130, 131, 1, 6, 130, 131, 135, 1, 8, 135, 136, 0, 5, 7, 0, 4, 8, 12, 1, 1, 8, 135, 136, 0, 7, 14, 15]
def cert6_418 : List (Raw64.Move × Ticket) := [
  (⟨11,1024,0,0,0⟩,⟨544,[9, 5, 6, 1, 10, 2, 12, 7, 8, 11, 3, 4, 0],[12, 3, 5, 10, 11, 1, 2, 7, 8, 0, 4, 9, 6]⟩),
  (⟨11,128,0,0,0⟩,⟨692,[1, 12, 11, 5, 6, 10, 4, 0, 3, 7, 9, 8, 2],[7, 0, 12, 8, 6, 3, 4, 9, 11, 10, 5, 2, 1]⟩),
  (⟨11,2,0,0,0⟩,⟨605,[0, 12, 2, 3, 4, 10, 8, 7, 1, 9, 11, 5, 6],[0, 8, 2, 3, 4, 11, 12, 7, 6, 9, 5, 10, 1]⟩),
  (⟨11,0,0,0,1⟩,⟨573,[9, 0, 4, 11, 2, 1, 5, 6, 13, 7, 10, 12, 8, 3],[1, 5, 4, 13, 2, 6, 7, 9, 12, 0, 10, 3, 11, 8]⟩)]
def path6_418 : List (Audit64.Path (Codec64.parse key6_418).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_418 : Quick64.row (Codec64.parse key6_418).rows (cert6_418.map Prod.fst) path6_418 = true := by decide
theorem pass6_418 : test key6_418 keys7 cert6_418 = true := by decide +kernel
theorem row6_418 : ready key6_418 keys7 := bundle _ _ cert6_418 path6_418 audit6_418 pass6_418
def key6_190 : Key := [0, 1, 0, 0, 0, 4, 6, 7, 1, 1, 6, 131, 1, 4, 136, 0, 4, 5, 9, 0, 5, 6, 1, 7, 131, 136, 137, 1, 7, 131, 136, 137, 140, 1, 13, 136, 140, 141]
def cert6_190 : List (Raw64.Move × Ticket) := [
  (⟨1,4096,0,0,0⟩,⟨455,[8, 7, 0, 2, 1, 12, 10, 11, 6, 3, 5, 9, 4],[2, 4, 3, 9, 12, 10, 8, 1, 0, 11, 6, 7, 5]⟩),
  (⟨1,32,0,0,0⟩,⟨762,[5, 1, 12, 9, 6, 2, 0, 7, 3, 10, 11, 4, 8],[6, 1, 5, 8, 11, 0, 4, 7, 12, 3, 9, 10, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨468,[0, 6, 2, 10, 11, 1, 5, 8, 13, 9, 7, 3, 4, 12],[0, 5, 2, 11, 12, 6, 1, 10, 7, 9, 3, 4, 13, 8]⟩)]
def path6_190 : List (Audit64.Path (Codec64.parse key6_190).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_190 : Quick64.row (Codec64.parse key6_190).rows (cert6_190.map Prod.fst) path6_190 = true := by decide
theorem pass6_190 : test key6_190 keys7 cert6_190 = true := by decide +kernel
theorem row6_190 : ready key6_190 keys7 := bundle _ _ cert6_190 path6_190 audit6_190 pass6_190
def key6_444 : Key := [1, 1, 130, 1, 130, 0, 0, 0, 5, 1, 130, 131, 132, 1, 7, 8, 130, 136, 0, 6, 8, 0, 4, 8, 9, 0, 7, 10, 12, 1, 7, 9, 130, 131, 136]
def cert6_444 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨532,[3, 6, 1, 12, 11, 10, 7, 0, 4, 8, 5, 2, 9],[7, 2, 11, 0, 8, 10, 1, 6, 9, 12, 5, 4, 3]⟩)]
def path6_444 : List (Audit64.Path (Codec64.parse key6_444).rows) := [⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_444 : Quick64.row (Codec64.parse key6_444).rows (cert6_444.map Prod.fst) path6_444 = true := by decide
theorem pass6_444 : test key6_444 keys7 cert6_444 = true := by decide +kernel
theorem row6_444 : ready key6_444 keys7 := bundle _ _ cert6_444 path6_444 audit6_444 pass6_444
def key6_229 : Key := [0, 1, 1, 4, 0, 4, 5, 1, 4, 0, 6, 0, 9, 0, 9, 10, 0, 7, 1, 11, 132, 1, 10, 132, 139, 1, 12, 131, 132, 139, 140, 1, 12, 131, 132, 139, 140, 141]
def cert6_229 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨920,[11, 12, 5, 1, 3, 4, 9, 10, 6, 7, 8, 0, 2],[11, 3, 12, 4, 5, 2, 8, 9, 10, 6, 7, 0, 1]⟩),
  (⟨2,0,0,0,1⟩,⟨846,[1, 9, 10, 8, 6, 7, 4, 0, 3, 11, 12, 5, 2, 13],[7, 0, 12, 8, 6, 11, 4, 5, 3, 1, 2, 9, 10, 13]⟩)]
def path6_229 : List (Audit64.Path (Codec64.parse key6_229).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_229 : Quick64.row (Codec64.parse key6_229).rows (cert6_229.map Prod.fst) path6_229 = true := by decide
theorem pass6_229 : test key6_229 keys7 cert6_229 = true := by decide +kernel
theorem row6_229 : ready key6_229 keys7 := bundle _ _ cert6_229 path6_229 audit6_229 pass6_229
def key6_58 : Key := [0, 0, 1, 0, 4, 5, 0, 0, 8, 1, 5, 1, 8, 136, 1, 9, 136, 137, 0, 5, 6, 7, 1, 4, 8, 136, 137, 138, 1, 4, 9, 136, 137, 138, 140]
def cert6_58 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨317,[9, 3, 0, 7, 11, 2, 8, 4, 10, 12, 1, 5, 6],[2, 10, 5, 1, 7, 11, 12, 3, 6, 0, 8, 4, 9]⟩)]
def path6_58 : List (Audit64.Path (Codec64.parse key6_58).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_58 : Quick64.row (Codec64.parse key6_58).rows (cert6_58.map Prod.fst) path6_58 = true := by decide
theorem pass6_58 : test key6_58 keys7 cert6_58 = true := by decide +kernel
theorem row6_58 : ready key6_58 keys7 := bundle _ _ cert6_58 path6_58 audit6_58 pass6_58
def key6_245 : Key := [0, 1, 1, 131, 0, 5, 6, 0, 0, 8, 0, 4, 1, 10, 131, 132, 1, 4, 1, 4, 7, 131, 132, 137, 0, 8, 9, 10, 1, 9, 131, 132, 137, 139, 1, 8, 131, 132, 137, 139, 141]
def cert6_245 : List (Raw64.Move × Ticket) := [
  (⟨9,256,0,0,0⟩,⟨941,[7, 11, 12, 10, 8, 6, 3, 4, 5, 9, 0, 1, 2],[10, 11, 12, 6, 7, 8, 5, 0, 4, 9, 3, 1, 2]⟩),
  (⟨9,0,0,0,1⟩,⟨625,[13, 6, 3, 8, 7, 10, 9, 0, 11, 12, 1, 2, 4, 5],[7, 10, 11, 2, 12, 13, 1, 4, 3, 6, 5, 8, 9, 0]⟩)]
def path6_245 : List (Audit64.Path (Codec64.parse key6_245).rows) := []
theorem audit6_245 : Quick64.row (Codec64.parse key6_245).rows (cert6_245.map Prod.fst) path6_245 = true := by decide
theorem pass6_245 : test key6_245 keys7 cert6_245 = true := by decide +kernel
theorem row6_245 : ready key6_245 keys7 := bundle _ _ cert6_245 path6_245 audit6_245 pass6_245
def key6_34 : Key := [0, 0, 0, 5, 0, 1, 7, 1, 7, 134, 1, 5, 134, 135, 1, 6, 134, 135, 136, 1, 4, 134, 135, 136, 137, 1, 4, 134, 135, 136, 137, 138, 0, 4, 10, 11, 0, 5, 6, 7]
def cert6_34 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨71,[11, 0, 10, 3, 1, 7, 12, 4, 5, 6, 2, 8, 9],[1, 4, 10, 3, 7, 8, 9, 5, 11, 12, 2, 0, 6]⟩)]
def path6_34 : List (Audit64.Path (Codec64.parse key6_34).rows) := []
theorem audit6_34 : Quick64.row (Codec64.parse key6_34).rows (cert6_34.map Prod.fst) path6_34 = true := by decide
theorem pass6_34 : test key6_34 keys7 cert6_34 = true := by decide +kernel
theorem row6_34 : ready key6_34 keys7 := bundle _ _ cert6_34 path6_34 audit6_34 pass6_34
def key6_460 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 1, 130, 131, 132, 133, 134, 1, 130, 131, 132, 133, 134, 135, 0, 4, 0, 5, 11, 0, 6, 11, 12, 0, 7, 8, 0, 9, 10, 14, 0, 4, 5, 6]
def cert6_460 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨256,[10, 11, 0, 7, 12, 8, 9, 13, 3, 4, 5, 6, 1, 2],[2, 12, 13, 8, 9, 10, 11, 3, 5, 6, 0, 1, 4, 7]⟩)]
def path6_460 : List (Audit64.Path (Codec64.parse key6_460).rows) := []
theorem audit6_460 : Quick64.row (Codec64.parse key6_460).rows (cert6_460.map Prod.fst) path6_460 = true := by decide
theorem pass6_460 : test key6_460 keys7 cert6_460 = true := by decide +kernel
theorem row6_460 : ready key6_460 keys7 := bundle _ _ cert6_460 path6_460 audit6_460 pass6_460
end Joined64
