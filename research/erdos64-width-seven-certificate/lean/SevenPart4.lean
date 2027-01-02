import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_207 : Key := [0, 1, 0, 4, 5, 0, 6, 1, 1, 0, 9, 0, 8, 10, 0, 4, 10, 11, 1, 7, 1, 7, 139, 1, 4]
def cert6_207 : List (Raw64.Move × Ticket) := [
  (⟨1,48,0,0,0⟩,⟨424,[3, 11, 8, 9, 10, 2, 0, 6, 7, 4, 5, 1],[6, 11, 5, 0, 9, 10, 7, 8, 2, 3, 4, 1]⟩),
  (⟨5,2048,18,0,1⟩,⟨442,[8, 12, 0, 7, 6, 1, 9, 10, 2, 5, 3, 4, 11],[2, 5, 8, 10, 11, 9, 4, 3, 0, 6, 7, 12, 1]⟩),
  (⟨4,2048,2,0,1⟩,⟨589,[2, 1, 9, 10, 6, 8, 12, 4, 5, 11, 7, 0, 3],[11, 1, 0, 12, 7, 8, 4, 10, 5, 2, 3, 9, 6]⟩),
  (⟨1,16,0,0,1⟩,⟨150,[3, 8, 4, 12, 5, 0, 11, 9, 10, 7, 2, 1, 6],[5, 11, 10, 0, 2, 4, 12, 9, 1, 7, 8, 6, 3]⟩),
  (⟨1,32,0,0,1⟩,⟨150,[3, 8, 5, 12, 4, 0, 11, 9, 10, 6, 2, 1, 7],[5, 11, 10, 0, 4, 2, 9, 12, 1, 7, 8, 6, 3]⟩),
  (⟨12,2096,3634,1,0⟩,⟨563,[12, 11, 3, 0, 2, 6, 7, 1, 9, 10, 8, 4, 5],[3, 7, 4, 2, 11, 12, 5, 6, 10, 8, 9, 1, 0]⟩),
  (⟨12,3074,3634,1,0⟩,⟨677,[1, 8, 6, 7, 12, 4, 5, 11, 10, 3, 9, 2, 0],[12, 0, 11, 9, 5, 6, 2, 3, 1, 10, 8, 7, 4]⟩),
  (⟨12,2562,3634,1,0⟩,⟨677,[1, 8, 6, 7, 12, 4, 5, 11, 9, 3, 10, 2, 0],[12, 0, 11, 9, 5, 6, 2, 3, 1, 8, 10, 7, 4]⟩),
  (⟨10,2048,562,0,1⟩,⟨409,[10, 1, 6, 7, 3, 4, 5, 2, 8, 0, 9, 12, 11],[9, 1, 7, 4, 5, 6, 2, 3, 8, 10, 0, 12, 11]⟩),
  (⟨9,2048,50,0,1⟩,⟨440,[0, 10, 2, 9, 11, 6, 7, 4, 5, 1, 12, 8, 3],[0, 9, 2, 12, 7, 8, 5, 6, 11, 3, 1, 4, 10]⟩),
  (⟨5,0,3634,0,2⟩,⟨745,[11, 7, 1, 9, 10, 2, 5, 0, 4, 8, 6, 3, 12, 13],[7, 2, 5, 11, 8, 6, 10, 1, 9, 3, 4, 0, 12, 13]⟩),
  (⟨4,0,3634,0,2⟩,⟨745,[11, 6, 1, 9, 10, 2, 4, 0, 5, 8, 7, 3, 12, 13],[7, 2, 5, 11, 6, 8, 1, 10, 9, 3, 4, 0, 12, 13]⟩),
  (⟨1,0,3634,0,2⟩,⟨266,[2, 0, 6, 7, 4, 5, 9, 10, 3, 1, 12, 13, 8, 11],[1, 9, 0, 8, 4, 5, 2, 3, 12, 6, 7, 13, 10, 11]⟩),
  (⟨12,3072,3634,1,1⟩,⟨546,[12, 4, 5, 1, 10, 6, 7, 0, 11, 13, 9, 8, 3, 2],[7, 3, 13, 12, 1, 2, 5, 6, 11, 10, 4, 8, 0, 9]⟩),
  (⟨12,2560,3634,1,1⟩,⟨546,[12, 4, 5, 1, 9, 6, 7, 0, 11, 13, 10, 8, 3, 2],[7, 3, 13, 12, 1, 2, 5, 6, 11, 4, 10, 8, 0, 9]⟩),
  (⟨12,2080,3634,1,1⟩,⟨497,[7, 11, 13, 4, 1, 12, 0, 5, 3, 8, 6, 2, 9, 10],[6, 4, 11, 8, 3, 7, 10, 0, 9, 12, 13, 1, 5, 2]⟩),
  (⟨12,2064,3634,1,1⟩,⟨497,[6, 11, 13, 5, 1, 12, 0, 4, 3, 8, 7, 2, 9, 10],[6, 4, 11, 8, 7, 3, 0, 10, 9, 12, 13, 1, 5, 2]⟩),
  (⟨12,48,3634,1,1⟩,⟨197,[2, 8, 9, 10, 11, 0, 13, 6, 7, 1, 12, 4, 5, 3],[5, 9, 0, 13, 11, 12, 7, 8, 1, 2, 3, 4, 10, 6]⟩),
  (⟨12,2050,3634,1,1⟩,⟨216,[2, 12, 1, 6, 7, 11, 0, 13, 9, 10, 3, 4, 5, 8],[6, 2, 0, 10, 11, 12, 3, 4, 13, 8, 9, 5, 1, 7]⟩),
  (⟨12,1026,3634,1,1⟩,⟨744,[9, 8, 4, 5, 11, 0, 6, 7, 13, 3, 12, 10, 1, 2],[5, 12, 13, 9, 2, 3, 6, 7, 1, 0, 11, 4, 10, 8]⟩),
  (⟨12,514,3634,1,1⟩,⟨744,[10, 8, 4, 5, 11, 0, 6, 7, 13, 3, 12, 9, 1, 2],[5, 12, 13, 9, 2, 3, 6, 7, 1, 11, 0, 4, 10, 8]⟩),
  (⟨11,0,3634,0,2⟩,⟨396,[6, 7, 4, 5, 9, 10, 1, 3, 0, 2, 8, 12, 13, 11],[8, 6, 9, 7, 2, 3, 0, 1, 10, 4, 5, 13, 11, 12]⟩),
  (⟨10,0,3634,0,2⟩,⟨329,[6, 7, 1, 8, 4, 5, 2, 9, 0, 12, 13, 3, 11, 10],[8, 2, 6, 11, 4, 5, 0, 1, 3, 7, 13, 12, 9, 10]⟩),
  (⟨9,0,3634,0,2⟩,⟨329,[6, 7, 1, 8, 4, 5, 2, 10, 0, 12, 13, 3, 11, 9],[8, 2, 6, 11, 4, 5, 0, 1, 3, 13, 7, 12, 9, 10]⟩)]
def path6_207 : List (Audit64.Path (Codec64.parse key6_207).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_207 : Quick64.row (Codec64.parse key6_207).rows (cert6_207.map Prod.fst) path6_207 = true := by decide
theorem pass6_207 : test key6_207 keys7 cert6_207 = true := by decide +kernel
theorem row6_207 : ready key6_207 keys7 := bundle _ _ cert6_207 path6_207 audit6_207 pass6_207
def key6_48 : Key := [0, 0, 0, 5, 1, 4, 6, 1, 5, 133, 1, 134, 0, 4, 1, 4, 134, 1, 134, 135, 1, 134, 135, 138, 0, 10, 12, 13, 0, 5, 9, 10, 1, 6]
def cert6_48 : List (Raw64.Move × Ticket) := [
  (⟨3,256,0,0,0⟩,⟨937,[4, 8, 5, 6, 1, 10, 11, 7, 0, 2, 3, 9, 12],[8, 4, 9, 10, 0, 2, 3, 7, 1, 11, 5, 6, 12]⟩),
  (⟨3,512,0,0,0⟩,⟨937,[4, 9, 5, 6, 1, 10, 11, 7, 0, 2, 3, 8, 12],[8, 4, 9, 10, 0, 2, 3, 7, 11, 1, 5, 6, 12]⟩),
  (⟨3,4096,0,0,0⟩,⟨637,[5, 6, 2, 8, 9, 4, 0, 11, 1, 10, 7, 3, 12],[6, 8, 2, 11, 5, 0, 1, 10, 3, 4, 9, 7, 12]⟩),
  (⟨3,32,0,0,0⟩,⟨142,[10, 2, 5, 11, 3, 6, 8, 9, 7, 12, 1, 4, 0],[12, 10, 1, 4, 11, 2, 5, 8, 6, 7, 0, 3, 9]⟩),
  (⟨3,128,0,0,0⟩,⟨205,[2, 0, 12, 3, 5, 6, 10, 4, 1, 8, 9, 11, 7],[1, 8, 0, 3, 7, 4, 5, 12, 9, 10, 6, 11, 2]⟩),
  (⟨3,0,0,0,1⟩,⟨685,[12, 11, 6, 7, 0, 3, 5, 4, 13, 1, 2, 10, 8, 9],[4, 9, 10, 5, 7, 6, 2, 3, 12, 13, 11, 1, 0, 8]⟩)]
def path6_48 : List (Audit64.Path (Codec64.parse key6_48).rows) := []
theorem audit6_48 : Quick64.row (Codec64.parse key6_48).rows (cert6_48.map Prod.fst) path6_48 = true := by decide
theorem pass6_48 : test key6_48 keys7 cert6_48 = true := by decide +kernel
theorem row6_48 : ready key6_48 keys7 := bundle _ _ cert6_48 path6_48 audit6_48 pass6_48
def key6_274 : Key := [0, 1, 4, 0, 4, 1, 4, 1, 6, 131, 1, 134, 1, 134, 135, 1, 134, 135, 136, 0, 6, 1, 134, 0, 9, 10, 11, 0, 12, 13, 0, 5, 12, 15]
def cert6_274 : List (Raw64.Move × Ticket) := [
  (⟨1,8,0,0,0⟩,⟨586,[10, 5, 6, 7, 0, 1, 11, 4, 8, 9, 2, 12, 3],[4, 5, 10, 12, 7, 1, 2, 3, 8, 9, 0, 6, 11]⟩),
  (⟨1,32,0,0,0⟩,⟨505,[0, 9, 3, 2, 8, 5, 4, 10, 12, 1, 6, 7, 11],[0, 9, 3, 2, 6, 5, 10, 11, 4, 1, 7, 12, 8]⟩),
  (⟨1,64,0,0,0⟩,⟨505,[0, 9, 3, 2, 8, 6, 4, 10, 12, 1, 5, 7, 11],[0, 9, 3, 2, 6, 10, 5, 11, 4, 1, 7, 12, 8]⟩),
  (⟨1,128,0,0,0⟩,⟨505,[0, 9, 3, 2, 8, 7, 4, 10, 12, 1, 5, 6, 11],[0, 9, 3, 2, 6, 10, 11, 5, 4, 1, 7, 12, 8]⟩),
  (⟨1,0,0,0,1⟩,⟨855,[9, 5, 6, 7, 1, 2, 8, 4, 11, 10, 3, 0, 12, 13],[11, 4, 5, 10, 7, 1, 2, 3, 6, 0, 9, 8, 12, 13]⟩)]
def path6_274 : List (Audit64.Path (Codec64.parse key6_274).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_274 : Quick64.row (Codec64.parse key6_274).rows (cert6_274.map Prod.fst) path6_274 = true := by decide
theorem pass6_274 : test key6_274 keys7 cert6_274 = true := by decide +kernel
theorem row6_274 : ready key6_274 keys7 := bundle _ _ cert6_274 path6_274 audit6_274 pass6_274
def key6_69 : Key := [0, 0, 1, 1, 5, 132, 0, 5, 6, 1, 4, 0, 8, 1, 10, 132, 133, 0, 4, 9, 10, 1, 137, 0, 4, 5, 13]
def cert6_69 : List (Raw64.Move × Ticket) := [
  (⟨5,8,0,0,0⟩,⟨675,[2, 0, 10, 5, 8, 1, 7, 6, 4, 9, 3],[1, 5, 0, 10, 8, 3, 7, 6, 4, 9, 2]⟩),
  (⟨5,4,0,0,0⟩,⟨457,[0, 2, 5, 10, 8, 3, 7, 6, 1, 4, 9],[0, 8, 1, 5, 9, 2, 7, 6, 4, 10, 3]⟩),
  (⟨5,0,0,0,1⟩,⟨65,[6, 5, 8, 9, 11, 2, 4, 10, 7, 3, 1, 0],[11, 10, 5, 9, 6, 1, 0, 8, 2, 3, 7, 4]⟩)]
def path6_69 : List (Audit64.Path (Codec64.parse key6_69).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_69 : Quick64.row (Codec64.parse key6_69).rows (cert6_69.map Prod.fst) path6_69 = true := by decide
theorem pass6_69 : test key6_69 keys7 cert6_69 = true := by decide +kernel
theorem row6_69 : ready key6_69 keys7 := bundle _ _ cert6_69 path6_69 audit6_69 pass6_69
def key6_318 : Key := [1, 0, 0, 5, 1, 0, 5, 6, 0, 8, 0, 4, 6, 1, 9, 0, 7, 9, 1, 5, 137, 1, 10, 12]
def cert6_318 : List (Raw64.Move × Ticket) := [
  (⟨10,512,0,0,0⟩,⟨406,[8, 0, 1, 6, 3, 7, 10, 4, 5, 9, 2],[1, 2, 10, 4, 7, 8, 3, 5, 0, 9, 6]⟩),
  (⟨10,0,0,0,1⟩,⟨255,[1, 2, 8, 5, 6, 11, 0, 7, 10, 9, 3, 4],[6, 0, 1, 10, 11, 3, 4, 7, 2, 9, 8, 5]⟩)]
def path6_318 : List (Audit64.Path (Codec64.parse key6_318).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_318 : Quick64.row (Codec64.parse key6_318).rows (cert6_318.map Prod.fst) path6_318 = true := by decide
theorem pass6_318 : test key6_318 keys7 cert6_318 = true := by decide +kernel
theorem row6_318 : ready key6_318 keys7 := bundle _ _ cert6_318 path6_318 audit6_318 pass6_318
def key6_67 : Key := [0, 0, 1, 1, 4, 1, 5, 0, 4, 5, 6, 0, 5, 1, 10, 1, 132, 133, 134, 0, 4, 8, 0, 10, 12, 13]
def cert6_67 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨815,[2, 11, 5, 8, 1, 9, 0, 3, 10, 7, 6, 4],[6, 4, 0, 7, 11, 2, 10, 9, 3, 5, 8, 1]⟩)]
def path6_67 : List (Audit64.Path (Codec64.parse key6_67).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_67 : Quick64.row (Codec64.parse key6_67).rows (cert6_67.map Prod.fst) path6_67 = true := by decide
theorem pass6_67 : test key6_67 keys7 cert6_67 = true := by decide +kernel
theorem row6_67 : ready key6_67 keys7 := bundle _ _ cert6_67 path6_67 audit6_67 pass6_67
def key6_280 : Key := [0, 1, 4, 1, 1, 131, 0, 1, 131, 0, 7, 8, 0, 4, 8, 0, 8, 9, 11, 1, 10, 131, 0, 4, 6, 7]
def cert6_280 : List (Raw64.Move × Ticket) := [
  (⟨3,32,0,0,0⟩,⟨48,[0, 3, 7, 4, 6, 2, 9, 8, 10, 5, 1],[0, 10, 5, 1, 3, 9, 4, 2, 7, 6, 8]⟩),
  (⟨3,0,0,0,1⟩,⟨493,[6, 5, 11, 8, 4, 3, 2, 9, 0, 7, 1, 10],[8, 10, 6, 5, 4, 1, 0, 9, 3, 7, 11, 2]⟩)]
def path6_280 : List (Audit64.Path (Codec64.parse key6_280).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_280 : Quick64.row (Codec64.parse key6_280).rows (cert6_280.map Prod.fst) path6_280 = true := by decide
theorem pass6_280 : test key6_280 keys7 cert6_280 = true := by decide +kernel
theorem row6_280 : ready key6_280 keys7 := bundle _ _ cert6_280 path6_280 audit6_280 pass6_280
def key6_83 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 9, 136, 137, 1, 8, 136, 137, 138, 0, 9, 10, 0, 8, 11, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_83 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨139,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨139,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨907,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_83 : List (Audit64.Path (Codec64.parse key6_83).rows) := []
theorem audit6_83 : Quick64.row (Codec64.parse key6_83).rows (cert6_83.map Prod.fst) path6_83 = true := by decide
theorem pass6_83 : test key6_83 keys7 cert6_83 = true := by decide +kernel
theorem row6_83 : ready key6_83 keys7 := bundle _ _ cert6_83 path6_83 audit6_83 pass6_83
def key6_323 : Key := [1, 0, 0, 5, 1, 6, 130, 0, 5, 1, 133, 1, 8, 0, 4, 5, 0, 11, 1, 8, 12, 130, 133, 0, 6, 9, 12]
def cert6_323 : List (Raw64.Move × Ticket) := [
  (⟨9,64,0,0,0⟩,⟨626,[0, 9, 1, 6, 8, 2, 10, 7, 3, 4, 5],[0, 2, 5, 8, 9, 10, 3, 7, 4, 1, 6]⟩),
  (⟨9,0,0,0,1⟩,⟨681,[5, 7, 8, 9, 4, 6, 0, 11, 10, 1, 2, 3],[6, 9, 10, 11, 4, 0, 5, 1, 2, 3, 8, 7]⟩)]
def path6_323 : List (Audit64.Path (Codec64.parse key6_323).rows) := [⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_323 : Quick64.row (Codec64.parse key6_323).rows (cert6_323.map Prod.fst) path6_323 = true := by decide
theorem pass6_323 : test key6_323 keys7 cert6_323 = true := by decide +kernel
theorem row6_323 : ready key6_323 keys7 := bundle _ _ cert6_323 path6_323 audit6_323 pass6_323
def key6_132 : Key := [0, 0, 4, 0, 1, 6, 1, 4, 133, 1, 5, 133, 134, 0, 0, 5, 6, 0, 4, 6, 1, 10, 1, 10, 11, 133, 134, 135, 1, 10, 12, 133, 134, 135, 140]
def cert6_132 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 1, 9, 4, 0, 3, 10, 12, 2, 8, 5, 7, 11],[4, 1, 8, 5, 3, 10, 0, 11, 9, 2, 6, 12, 7]⟩)]
def path6_132 : List (Audit64.Path (Codec64.parse key6_132).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_132 : Quick64.row (Codec64.parse key6_132).rows (cert6_132.map Prod.fst) path6_132 = true := by decide
theorem pass6_132 : test key6_132 keys7 cert6_132 = true := by decide +kernel
theorem row6_132 : ready key6_132 keys7 := bundle _ _ cert6_132 path6_132 audit6_132 pass6_132
def key6_367 : Key := [1, 0, 4, 1, 130, 1, 1, 130, 132, 0, 5, 0, 5, 1, 9, 130, 132, 134, 0, 6, 8, 9, 0, 6, 10, 0, 7, 10, 13]
def cert6_367 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨479,[8, 11, 3, 5, 6, 7, 10, 4, 2, 1, 0, 9],[10, 9, 8, 2, 7, 3, 4, 5, 0, 11, 6, 1]⟩)]
def path6_367 : List (Audit64.Path (Codec64.parse key6_367).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_367 : Quick64.row (Codec64.parse key6_367).rows (cert6_367.map Prod.fst) path6_367 = true := by decide
theorem pass6_367 : test key6_367 keys7 cert6_367 = true := by decide +kernel
theorem row6_367 : ready key6_367 keys7 := bundle _ _ cert6_367 path6_367 audit6_367 pass6_367
def key6_346 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 5, 8, 0, 4, 6, 7, 1, 130, 132, 133, 134, 0, 4, 9, 11, 1, 130, 132, 133, 134, 137, 1, 130, 132, 133, 134, 137, 139, 0, 5, 7, 14, 0, 5, 6, 13]
def cert6_346 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨283,[1, 11, 12, 0, 8, 6, 9, 10, 5, 2, 3, 13, 7, 4],[3, 0, 9, 10, 13, 8, 5, 12, 4, 6, 7, 1, 2, 11]⟩)]
def path6_346 : List (Audit64.Path (Codec64.parse key6_346).rows) := []
theorem audit6_346 : Quick64.row (Codec64.parse key6_346).rows (cert6_346.map Prod.fst) path6_346 = true := by decide
theorem pass6_346 : test key6_346 keys7 cert6_346 = true := by decide +kernel
theorem row6_346 : ready key6_346 keys7 := bundle _ _ cert6_346 path6_346 audit6_346 pass6_346
end Joined64
