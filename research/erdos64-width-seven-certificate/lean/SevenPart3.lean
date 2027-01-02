import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_206 : Key := [0, 1, 0, 4, 5, 0, 6, 1, 1, 0, 8, 0, 9, 10, 0, 4, 10, 11, 1, 7, 1, 7, 139, 1, 4]
def cert6_206 : List (Raw64.Move × Ticket) := [
  (⟨1,48,0,0,0⟩,⟨423,[3, 11, 8, 9, 10, 2, 0, 6, 7, 4, 5, 1],[6, 11, 5, 0, 9, 10, 7, 8, 2, 3, 4, 1]⟩),
  (⟨5,2048,18,0,1⟩,⟨442,[8, 12, 0, 6, 7, 1, 9, 10, 2, 5, 3, 4, 11],[2, 5, 8, 10, 11, 9, 3, 4, 0, 6, 7, 12, 1]⟩),
  (⟨4,2048,2,0,1⟩,⟨589,[2, 1, 9, 10, 7, 8, 12, 4, 5, 11, 6, 0, 3],[11, 1, 0, 12, 7, 8, 10, 4, 5, 2, 3, 9, 6]⟩),
  (⟨1,16,0,0,1⟩,⟨150,[3, 8, 4, 12, 5, 0, 11, 9, 10, 6, 2, 1, 7],[5, 11, 10, 0, 2, 4, 9, 12, 1, 7, 8, 6, 3]⟩),
  (⟨1,32,0,0,1⟩,⟨150,[3, 8, 5, 12, 4, 0, 11, 9, 10, 7, 2, 1, 6],[5, 11, 10, 0, 4, 2, 12, 9, 1, 7, 8, 6, 3]⟩),
  (⟨12,2096,3634,1,0⟩,⟨562,[12, 11, 3, 0, 2, 6, 7, 1, 9, 10, 8, 4, 5],[3, 7, 4, 2, 11, 12, 5, 6, 10, 8, 9, 1, 0]⟩),
  (⟨12,3074,3634,1,0⟩,⟨676,[1, 8, 6, 7, 12, 4, 5, 11, 10, 3, 9, 2, 0],[12, 0, 11, 9, 5, 6, 2, 3, 1, 10, 8, 7, 4]⟩),
  (⟨12,2562,3634,1,0⟩,⟨676,[1, 8, 6, 7, 12, 4, 5, 11, 9, 3, 10, 2, 0],[12, 0, 11, 9, 5, 6, 2, 3, 1, 8, 10, 7, 4]⟩),
  (⟨10,2048,562,0,1⟩,⟨408,[10, 1, 6, 7, 3, 4, 5, 2, 8, 0, 9, 12, 11],[9, 1, 7, 4, 5, 6, 2, 3, 8, 10, 0, 12, 11]⟩),
  (⟨9,2048,50,0,1⟩,⟨439,[0, 10, 2, 9, 11, 6, 7, 4, 5, 1, 12, 8, 3],[0, 9, 2, 12, 7, 8, 5, 6, 11, 3, 1, 4, 10]⟩),
  (⟨5,0,3634,0,2⟩,⟨745,[11, 6, 1, 9, 10, 2, 5, 0, 4, 8, 7, 3, 12, 13],[7, 2, 5, 11, 8, 6, 1, 10, 9, 3, 4, 0, 12, 13]⟩),
  (⟨4,0,3634,0,2⟩,⟨745,[11, 7, 1, 9, 10, 2, 4, 0, 5, 8, 6, 3, 12, 13],[7, 2, 5, 11, 6, 8, 10, 1, 9, 3, 4, 0, 12, 13]⟩),
  (⟨1,0,3634,0,2⟩,⟨261,[2, 0, 6, 7, 4, 5, 9, 10, 3, 1, 12, 13, 8, 11],[1, 9, 0, 8, 4, 5, 2, 3, 12, 6, 7, 13, 10, 11]⟩),
  (⟨12,3072,3634,1,1⟩,⟨545,[12, 4, 5, 1, 10, 6, 7, 0, 11, 13, 9, 8, 3, 2],[7, 3, 13, 12, 1, 2, 5, 6, 11, 10, 4, 8, 0, 9]⟩),
  (⟨12,2560,3634,1,1⟩,⟨545,[12, 4, 5, 1, 9, 6, 7, 0, 11, 13, 10, 8, 3, 2],[7, 3, 13, 12, 1, 2, 5, 6, 11, 4, 10, 8, 0, 9]⟩),
  (⟨12,2080,3634,1,1⟩,⟨497,[6, 11, 13, 4, 1, 12, 0, 5, 3, 8, 7, 2, 9, 10],[6, 4, 11, 8, 3, 7, 0, 10, 9, 12, 13, 1, 5, 2]⟩),
  (⟨12,2064,3634,1,1⟩,⟨497,[7, 11, 13, 5, 1, 12, 0, 4, 3, 8, 6, 2, 9, 10],[6, 4, 11, 8, 7, 3, 10, 0, 9, 12, 13, 1, 5, 2]⟩),
  (⟨12,48,3634,1,1⟩,⟨196,[2, 8, 9, 10, 11, 0, 13, 6, 7, 1, 12, 4, 5, 3],[5, 9, 0, 13, 11, 12, 7, 8, 1, 2, 3, 4, 10, 6]⟩),
  (⟨12,2050,3634,1,1⟩,⟨215,[2, 12, 1, 6, 7, 11, 0, 13, 9, 10, 3, 4, 5, 8],[6, 2, 0, 10, 11, 12, 3, 4, 13, 8, 9, 5, 1, 7]⟩),
  (⟨12,1026,3634,1,1⟩,⟨743,[9, 8, 4, 5, 11, 0, 6, 7, 13, 3, 12, 10, 1, 2],[5, 12, 13, 9, 2, 3, 6, 7, 1, 0, 11, 4, 10, 8]⟩),
  (⟨12,514,3634,1,1⟩,⟨743,[10, 8, 4, 5, 11, 0, 6, 7, 13, 3, 12, 9, 1, 2],[5, 12, 13, 9, 2, 3, 6, 7, 1, 11, 0, 4, 10, 8]⟩),
  (⟨11,0,3634,0,2⟩,⟨386,[6, 7, 4, 5, 9, 10, 1, 3, 0, 2, 8, 12, 13, 11],[8, 6, 9, 7, 2, 3, 0, 1, 10, 4, 5, 13, 11, 12]⟩),
  (⟨10,0,3634,0,2⟩,⟨328,[6, 7, 1, 8, 4, 5, 2, 9, 0, 12, 13, 3, 11, 10],[8, 2, 6, 11, 4, 5, 0, 1, 3, 7, 13, 12, 9, 10]⟩),
  (⟨9,0,3634,0,2⟩,⟨328,[6, 7, 1, 8, 4, 5, 2, 10, 0, 12, 13, 3, 11, 9],[8, 2, 6, 11, 4, 5, 0, 1, 3, 13, 7, 12, 9, 10]⟩)]
def path6_206 : List (Audit64.Path (Codec64.parse key6_206).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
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
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_206 : Quick64.row (Codec64.parse key6_206).rows (cert6_206.map Prod.fst) path6_206 = true := by decide
theorem pass6_206 : test key6_206 keys7 cert6_206 = true := by decide +kernel
theorem row6_206 : ready key6_206 keys7 := bundle _ _ cert6_206 path6_206 audit6_206 pass6_206
def key6_456 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 0, 8, 9, 0, 6, 7, 8, 0, 4, 5, 8, 1, 9, 0, 9, 13, 1, 10, 130, 131, 132, 133, 1, 14]
def cert6_456 : List (Raw64.Move × Ticket) := [
  (⟨9,8,0,0,0⟩,⟨359,[10, 5, 11, 2, 6, 12, 0, 1, 3, 8, 4, 7, 9],[6, 7, 3, 8, 10, 1, 4, 11, 9, 12, 0, 2, 5]⟩),
  (⟨9,4,0,0,0⟩,⟨359,[10, 5, 11, 3, 6, 12, 0, 1, 2, 8, 4, 7, 9],[6, 7, 8, 3, 10, 1, 4, 11, 9, 12, 0, 2, 5]⟩),
  (⟨9,2,0,0,0⟩,⟨359,[10, 5, 11, 0, 6, 12, 2, 3, 1, 7, 4, 8, 9],[3, 8, 6, 7, 10, 1, 4, 9, 11, 12, 0, 2, 5]⟩),
  (⟨9,1,0,0,0⟩,⟨359,[10, 5, 11, 1, 6, 12, 2, 3, 0, 7, 4, 8, 9],[8, 3, 6, 7, 10, 1, 4, 9, 11, 12, 0, 2, 5]⟩),
  (⟨9,0,0,0,1⟩,⟨294,[4, 7, 8, 0, 1, 2, 3, 6, 5, 11, 12, 13, 9, 10],[3, 4, 5, 6, 0, 8, 7, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path6_456 : List (Audit64.Path (Codec64.parse key6_456).rows) := [⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_456 : Quick64.row (Codec64.parse key6_456).rows (cert6_456.map Prod.fst) path6_456 = true := by decide
theorem pass6_456 : test key6_456 keys7 cert6_456 = true := by decide +kernel
theorem row6_456 : ready key6_456 keys7 := bundle _ _ cert6_456 path6_456 audit6_456 pass6_456
def key6_424 : Key := [1, 1, 130, 0, 1, 130, 131, 1, 133, 0, 8, 1, 6, 133, 0, 4, 5, 1, 133, 0, 6, 9, 12, 1, 0, 6, 7, 11, 0, 8, 9, 14]
def cert6_424 : List (Raw64.Move × Ticket) := [
  (⟨4,64,0,0,0⟩,⟨902,[0, 1, 12, 6, 8, 10, 5, 9, 3, 4, 2, 7, 11],[0, 1, 10, 8, 9, 6, 3, 11, 4, 7, 5, 12, 2]⟩),
  (⟨4,0,0,0,1⟩,⟨73,[5, 7, 11, 4, 12, 0, 1, 8, 10, 13, 6, 3, 9, 2],[5, 6, 13, 11, 3, 0, 10, 1, 7, 12, 8, 2, 4, 9]⟩)]
def path6_424 : List (Audit64.Path (Codec64.parse key6_424).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_424 : Quick64.row (Codec64.parse key6_424).rows (cert6_424.map Prod.fst) path6_424 = true := by decide
theorem pass6_424 : test key6_424 keys7 cert6_424 = true := by decide +kernel
theorem row6_424 : ready key6_424 keys7 := bundle _ _ cert6_424 path6_424 audit6_424 pass6_424
def key6_162 : Key := [0, 0, 4, 0, 5, 0, 6, 0, 6, 7, 1, 4, 7, 1, 4, 8, 1, 5, 135, 136, 0, 1, 12, 137, 1, 12, 137, 139, 1, 12, 137, 139, 140]
def cert6_162 : List (Raw64.Move × Ticket) := [
  (⟨5,512,0,0,0⟩,⟨597,[6, 5, 1, 4, 7, 10, 11, 8, 2, 0, 3, 9],[9, 2, 8, 10, 3, 1, 0, 4, 7, 11, 5, 6]⟩),
  (⟨5,1024,0,0,0⟩,⟨597,[6, 5, 1, 4, 7, 9, 11, 8, 2, 0, 3, 10],[9, 2, 8, 10, 3, 1, 0, 4, 7, 5, 11, 6]⟩),
  (⟨5,2048,0,0,0⟩,⟨597,[6, 5, 1, 4, 7, 9, 10, 8, 2, 0, 3, 11],[9, 2, 8, 10, 3, 1, 0, 4, 7, 5, 6, 11]⟩),
  (⟨5,0,0,0,1⟩,⟨201,[1, 4, 9, 10, 11, 6, 3, 7, 0, 2, 5, 12, 8],[8, 0, 9, 6, 1, 10, 5, 7, 12, 2, 3, 4, 11]⟩)]
def path6_162 : List (Audit64.Path (Codec64.parse key6_162).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_162 : Quick64.row (Codec64.parse key6_162).rows (cert6_162.map Prod.fst) path6_162 = true := by decide
theorem pass6_162 : test key6_162 keys7 cert6_162 = true := by decide +kernel
theorem row6_162 : ready key6_162 keys7 := bundle _ _ cert6_162 path6_162 audit6_162 pass6_162
def key6_363 : Key := [1, 0, 4, 1, 1, 130, 0, 5, 7, 0, 5, 1, 9, 0, 6, 0, 9, 10, 11, 1, 0, 8, 11, 13]
def cert6_363 : List (Raw64.Move × Ticket) := [
  (⟨6,512,0,0,0⟩,⟨413,[10, 2, 6, 8, 5, 3, 4, 0, 1, 7, 9],[7, 8, 1, 5, 6, 4, 2, 9, 3, 10, 0]⟩),
  (⟨6,8,0,0,0⟩,⟨57,[8, 10, 5, 9, 0, 4, 1, 7, 2, 6, 3],[4, 6, 8, 10, 5, 2, 9, 7, 0, 3, 1]⟩),
  (⟨6,0,0,0,1⟩,⟨921,[3, 0, 4, 8, 5, 2, 11, 7, 9, 10, 6, 1],[1, 11, 5, 0, 2, 4, 10, 7, 3, 8, 9, 6]⟩)]
def path6_363 : List (Audit64.Path (Codec64.parse key6_363).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_363 : Quick64.row (Codec64.parse key6_363).rows (cert6_363.map Prod.fst) path6_363 = true := by decide
theorem pass6_363 : test key6_363 keys7 cert6_363 = true := by decide +kernel
theorem row6_363 : ready key6_363 keys7 := bundle _ _ cert6_363 path6_363 audit6_363 pass6_363
def key6_126 : Key := [0, 0, 4, 0, 1, 5, 1, 5, 133, 1, 4, 133, 134, 0, 6, 0, 6, 10, 0, 4, 9, 1, 10, 133, 134, 1, 11, 133, 134, 139, 1, 6, 12, 133, 134, 139, 140]
def cert6_126 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨284,[0, 1, 5, 8, 11, 6, 7, 3, 4, 9, 10, 2, 12],[0, 1, 11, 7, 8, 2, 5, 6, 3, 9, 10, 4, 12]⟩)]
def path6_126 : List (Audit64.Path (Codec64.parse key6_126).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_126 : Quick64.row (Codec64.parse key6_126).rows (cert6_126.map Prod.fst) path6_126 = true := by decide
theorem pass6_126 : test key6_126 keys7 cert6_126 = true := by decide +kernel
theorem row6_126 : ready key6_126 keys7 := bundle _ _ cert6_126 path6_126 audit6_126 pass6_126
def key6_338 : Key := [1, 0, 1, 130, 0, 6, 0, 4, 5, 1, 7, 1, 130, 1, 130, 0, 7, 10, 0, 5, 6, 8, 0, 5, 11, 12]
def cert6_338 : List (Raw64.Move × Ticket) := [
  (⟨2,128,0,0,0⟩,⟨441,[9, 5, 2, 4, 10, 1, 0, 3, 8, 6, 7],[6, 5, 2, 7, 3, 1, 9, 10, 8, 0, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨593,[5, 2, 8, 4, 1, 7, 6, 0, 3, 10, 11, 9],[7, 4, 1, 8, 3, 0, 6, 5, 2, 11, 9, 10]⟩)]
def path6_338 : List (Audit64.Path (Codec64.parse key6_338).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_338 : Quick64.row (Codec64.parse key6_338).rows (cert6_338.map Prod.fst) path6_338 = true := by decide
theorem pass6_338 : test key6_338 keys7 cert6_338 = true := by decide +kernel
theorem row6_338 : ready key6_338 keys7 := bundle _ _ cert6_338 path6_338 audit6_338 pass6_338
def key6_124 : Key := [0, 0, 4, 0, 1, 5, 1, 4, 133, 0, 4, 5, 6, 1, 1, 0, 7, 8, 1, 6, 133, 134, 1, 6, 133, 134, 139, 0, 10, 11, 12]
def cert6_124 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨726,[12, 2, 9, 10, 6, 7, 4, 3, 1, 5, 11, 0, 8],[11, 8, 1, 7, 6, 9, 4, 5, 12, 2, 3, 10, 0]⟩)]
def path6_124 : List (Audit64.Path (Codec64.parse key6_124).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_124 : Quick64.row (Codec64.parse key6_124).rows (cert6_124.map Prod.fst) path6_124 = true := by decide
theorem pass6_124 : test key6_124 keys7 cert6_124 = true := by decide +kernel
theorem row6_124 : ready key6_124 keys7 := bundle _ _ cert6_124 path6_124 audit6_124 pass6_124
def key6_349 : Key := [1, 0, 1, 130, 1, 132, 0, 4, 7, 1, 130, 132, 133, 0, 5, 6, 0, 8, 9, 0, 5, 10, 11, 0, 4, 5, 1, 13]
def cert6_349 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨622,[2, 4, 8, 11, 1, 10, 0, 6, 5, 3, 9, 7],[6, 4, 0, 9, 1, 8, 7, 11, 2, 10, 5, 3]⟩)]
def path6_349 : List (Audit64.Path (Codec64.parse key6_349).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_349 : Quick64.row (Codec64.parse key6_349).rows (cert6_349.map Prod.fst) path6_349 = true := by decide
theorem pass6_349 : test key6_349 keys7 cert6_349 = true := by decide +kernel
theorem row6_349 : ready key6_349 keys7 := bundle _ _ cert6_349 path6_349 audit6_349 pass6_349
def key6_173 : Key := [0, 0, 4, 1, 1, 132, 0, 6, 7, 1, 132, 133, 1, 132, 133, 135, 0, 6, 1, 4, 132, 133, 135, 136, 1, 5, 132, 133, 135, 136, 138, 0, 9, 10, 11, 0, 4, 5, 8, 1, 11]
def cert6_173 : List (Raw64.Move × Ticket) := [
  (⟨2,4096,0,0,0⟩,⟨940,[3, 8, 9, 11, 12, 4, 10, 0, 1, 7, 2, 5, 6],[7, 8, 10, 0, 5, 11, 12, 9, 1, 2, 6, 3, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨624,[12, 4, 10, 13, 3, 11, 7, 2, 8, 9, 5, 6, 0, 1],[12, 13, 7, 4, 1, 10, 11, 6, 8, 9, 2, 5, 0, 3]⟩)]
def path6_173 : List (Audit64.Path (Codec64.parse key6_173).rows) := []
theorem audit6_173 : Quick64.row (Codec64.parse key6_173).rows (cert6_173.map Prod.fst) path6_173 = true := by decide
theorem pass6_173 : test key6_173 keys7 cert6_173 = true := by decide +kernel
theorem row6_173 : ready key6_173 keys7 := bundle _ _ cert6_173 path6_173 audit6_173 pass6_173
def key6_425 : Key := [1, 1, 130, 0, 4, 0, 0, 1, 1, 7, 130, 131, 0, 5, 7, 1, 8, 130, 131, 136, 1, 8, 130, 131, 136, 138, 1, 8, 130, 131, 136, 138, 139, 0, 6, 7, 11, 0, 5, 6, 9]
def cert6_425 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨162,[4, 2, 6, 8, 9, 10, 7, 0, 1, 11, 12, 5, 3],[7, 8, 1, 12, 0, 11, 2, 6, 3, 4, 5, 9, 10]⟩),
  (⟨1,0,0,0,1⟩,⟨155,[2, 4, 5, 6, 0, 1, 7, 8, 9, 10, 13, 3, 11, 12],[4, 5, 0, 11, 1, 2, 3, 6, 7, 8, 9, 12, 13, 10]⟩)]
def path6_425 : List (Audit64.Path (Codec64.parse key6_425).rows) := []
theorem audit6_425 : Quick64.row (Codec64.parse key6_425).rows (cert6_425.map Prod.fst) path6_425 = true := by decide
theorem pass6_425 : test key6_425 keys7 cert6_425 = true := by decide +kernel
theorem row6_425 : ready key6_425 keys7 := bundle _ _ cert6_425 path6_425 audit6_425 pass6_425
def key6_447 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 130, 131, 132, 0, 4, 0, 5, 9, 1, 7, 130, 131, 132, 134, 1, 7, 130, 131, 132, 134, 137, 0, 4, 5, 0, 6, 7, 0, 8, 9, 10, 1, 13, 14, 130, 131, 132, 134, 137, 138]
def cert6_447 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨16,[9, 3, 5, 4, 12, 13, 0, 6, 1, 10, 11, 2, 7, 8],[6, 8, 11, 1, 3, 2, 7, 12, 13, 0, 9, 10, 4, 5]⟩)]
def path6_447 : List (Audit64.Path (Codec64.parse key6_447).rows) := []
theorem audit6_447 : Quick64.row (Codec64.parse key6_447).rows (cert6_447.map Prod.fst) path6_447 = true := by decide
theorem pass6_447 : test key6_447 keys7 cert6_447 = true := by decide +kernel
theorem row6_447 : ready key6_447 keys7 := bundle _ _ cert6_447 path6_447 audit6_447 pass6_447
end Joined64
