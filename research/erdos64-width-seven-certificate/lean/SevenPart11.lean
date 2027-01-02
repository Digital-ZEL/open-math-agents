import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_378 : Key := [1, 1, 0, 4, 1, 0, 5, 1, 8, 131, 0, 0, 10, 0, 6, 7, 8, 0, 6, 10, 11, 1, 10, 135, 1, 11, 135]
def cert6_378 : List (Raw64.Move × Ticket) := [
  (⟨3,3072,3,0,0⟩,⟨198,[3, 9, 1, 5, 0, 2, 6, 7, 10, 11, 8, 4],[4, 2, 5, 0, 11, 3, 6, 7, 10, 1, 8, 9]⟩),
  (⟨0,3072,0,0,0⟩,⟨300,[6, 7, 9, 5, 0, 4, 3, 8, 10, 11, 2, 1],[4, 11, 10, 6, 5, 3, 0, 1, 7, 2, 8, 9]⟩),
  (⟨3,1024,3,0,1⟩,⟨899,[10, 0, 8, 4, 12, 6, 7, 1, 5, 11, 9, 2, 3],[1, 7, 11, 12, 3, 8, 5, 6, 2, 10, 0, 9, 4]⟩),
  (⟨3,2048,3,0,1⟩,⟨899,[11, 0, 8, 4, 12, 7, 6, 1, 5, 10, 9, 2, 3],[1, 7, 11, 12, 3, 8, 6, 5, 2, 10, 9, 0, 4]⟩),
  (⟨0,1024,0,0,1⟩,⟨751,[12, 0, 9, 10, 3, 5, 1, 11, 7, 8, 6, 4, 2],[1, 6, 12, 4, 11, 5, 10, 8, 9, 2, 3, 7, 0]⟩),
  (⟨0,2048,0,0,1⟩,⟨751,[12, 0, 9, 11, 3, 5, 1, 10, 6, 8, 7, 4, 2],[1, 6, 12, 4, 11, 5, 8, 10, 9, 2, 7, 3, 0]⟩),
  (⟨0,2,0,0,1⟩,⟨678,[5, 9, 6, 7, 10, 11, 3, 2, 4, 12, 8, 1, 0],[12, 11, 7, 6, 8, 0, 2, 3, 10, 1, 4, 5, 9]⟩),
  (⟨0,32,0,0,1⟩,⟨477,[4, 10, 11, 0, 1, 2, 5, 3, 12, 9, 6, 7, 8],[3, 4, 5, 7, 0, 6, 10, 11, 12, 9, 1, 2, 8]⟩),
  (⟨12,3073,3115,1,0⟩,⟨562,[12, 0, 4, 2, 8, 6, 7, 3, 1, 5, 9, 10, 11],[1, 8, 3, 7, 2, 9, 5, 6, 4, 10, 11, 12, 0]⟩),
  (⟨12,41,3115,1,0⟩,⟨676,[3, 9, 6, 7, 12, 10, 11, 0, 5, 4, 1, 8, 2],[7, 10, 12, 0, 9, 8, 2, 3, 11, 1, 5, 6, 4]⟩),
  (⟨12,11,3115,1,0⟩,⟨676,[3, 9, 6, 7, 12, 10, 11, 0, 1, 4, 5, 8, 2],[7, 8, 12, 0, 9, 10, 2, 3, 11, 1, 5, 6, 4]⟩),
  (⟨5,0,3115,0,2⟩,⟨328,[6, 7, 3, 9, 10, 11, 8, 1, 2, 12, 13, 4, 0, 5],[12, 7, 8, 2, 11, 13, 0, 1, 6, 3, 4, 5, 9, 10]⟩),
  (⟨3,0,3115,0,2⟩,⟨261,[8, 2, 6, 7, 10, 11, 1, 5, 4, 3, 12, 13, 9, 0],[13, 6, 1, 9, 8, 7, 2, 3, 0, 12, 4, 5, 10, 11]⟩),
  (⟨1,0,3115,0,2⟩,⟨328,[6, 7, 3, 9, 10, 11, 8, 5, 2, 12, 13, 4, 0, 1],[12, 13, 8, 2, 11, 7, 0, 1, 6, 3, 4, 5, 9, 10]⟩),
  (⟨0,0,3115,0,2⟩,⟨386,[6, 7, 10, 11, 1, 5, 3, 4, 2, 8, 9, 12, 13, 0],[13, 4, 8, 6, 7, 5, 0, 1, 9, 10, 2, 3, 11, 12]⟩),
  (⟨12,3072,3115,1,1⟩,⟨196,[8, 9, 1, 5, 0, 2, 13, 6, 7, 3, 12, 10, 11, 4],[4, 2, 5, 9, 13, 3, 7, 8, 0, 1, 11, 12, 10, 6]⟩),
  (⟨12,40,3115,1,1⟩,⟨743,[1, 9, 10, 11, 0, 2, 6, 7, 13, 4, 12, 5, 3, 8],[4, 0, 5, 12, 9, 11, 6, 7, 13, 1, 2, 3, 10, 8]⟩),
  (⟨12,10,3115,1,1⟩,⟨743,[5, 9, 10, 11, 0, 2, 6, 7, 13, 4, 12, 1, 3, 8],[4, 11, 5, 12, 9, 0, 6, 7, 13, 1, 2, 3, 10, 8]⟩),
  (⟨12,2049,3115,1,1⟩,⟨497,[6, 0, 13, 10, 3, 12, 2, 11, 4, 9, 7, 8, 1, 5],[1, 12, 6, 4, 8, 13, 0, 10, 11, 9, 3, 7, 5, 2]⟩),
  (⟨12,1025,3115,1,1⟩,⟨497,[7, 0, 13, 11, 3, 12, 2, 10, 4, 9, 6, 8, 1, 5],[1, 12, 6, 4, 8, 13, 10, 0, 11, 9, 7, 3, 5, 2]⟩),
  (⟨12,33,3115,1,1⟩,⟨545,[12, 10, 11, 3, 5, 6, 7, 2, 0, 13, 1, 9, 4, 8],[8, 10, 7, 3, 12, 4, 5, 6, 13, 11, 1, 2, 0, 9]⟩),
  (⟨12,9,3115,1,1⟩,⟨215,[8, 12, 3, 6, 7, 0, 2, 13, 1, 5, 4, 10, 11, 9],[5, 8, 6, 2, 10, 9, 3, 4, 0, 13, 11, 12, 1, 7]⟩),
  (⟨12,3,3115,1,1⟩,⟨545,[12, 10, 11, 3, 1, 6, 7, 2, 0, 13, 5, 9, 4, 8],[8, 4, 7, 3, 12, 10, 5, 6, 13, 11, 1, 2, 0, 9]⟩),
  (⟨11,0,3115,0,2⟩,⟨745,[0, 6, 3, 1, 5, 8, 11, 2, 10, 9, 7, 4, 12, 13],[0, 3, 7, 2, 11, 4, 1, 10, 5, 9, 8, 6, 12, 13]⟩),
  (⟨10,0,3115,0,2⟩,⟨745,[0, 7, 3, 1, 5, 8, 10, 2, 11, 9, 6, 4, 12, 13],[0, 3, 7, 2, 11, 4, 10, 1, 5, 9, 6, 8, 12, 13]⟩)]
def path6_378 : List (Audit64.Path (Codec64.parse key6_378).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_378 : Quick64.row (Codec64.parse key6_378).rows (cert6_378.map Prod.fst) path6_378 = true := by decide
theorem pass6_378 : test key6_378 keys7 cert6_378 = true := by decide +kernel
theorem row6_378 : ready key6_378 keys7 := bundle _ _ cert6_378 path6_378 audit6_378 pass6_378
def key6_120 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 6, 0, 4, 5, 0, 7, 8, 9, 1, 4, 133, 134, 135, 1, 5, 133, 134, 135, 139, 1, 6, 0, 6, 11, 15]
def cert6_120 : List (Raw64.Move × Ticket) := [
  (⟨11,1024,0,0,0⟩,⟨202,[7, 11, 9, 3, 4, 5, 1, 2, 8, 0, 10, 12, 6],[9, 6, 7, 3, 4, 5, 12, 0, 8, 2, 10, 1, 11]⟩),
  (⟨11,512,0,0,0⟩,⟨202,[7, 11, 10, 3, 4, 5, 0, 2, 8, 1, 9, 12, 6],[6, 9, 7, 3, 4, 5, 12, 0, 8, 10, 2, 1, 11]⟩),
  (⟨11,32,0,0,0⟩,⟨953,[9, 10, 5, 3, 4, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 3, 4, 2, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,16,0,0,0⟩,⟨953,[9, 10, 4, 3, 5, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 3, 2, 4, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,8,0,0,0⟩,⟨953,[9, 10, 3, 4, 5, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 2, 3, 4, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨376,[7, 12, 3, 4, 5, 2, 11, 6, 13, 0, 1, 9, 10, 8],[9, 10, 5, 2, 3, 4, 7, 0, 13, 11, 12, 6, 1, 8]⟩)]
def path6_120 : List (Audit64.Path (Codec64.parse key6_120).rows) := [⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_120 : Quick64.row (Codec64.parse key6_120).rows (cert6_120.map Prod.fst) path6_120 = true := by decide
theorem pass6_120 : test key6_120 keys7 cert6_120 = true := by decide +kernel
theorem row6_120 : ready key6_120 keys7 := bundle _ _ cert6_120 path6_120 audit6_120 pass6_120
def key6_240 : Key := [0, 1, 1, 131, 0, 4, 1, 131, 132, 1, 131, 132, 134, 0, 4, 5, 0, 4, 6, 10, 0, 8, 9, 0, 7, 1, 7, 13, 1, 12, 13, 131, 132, 134, 135]
def cert6_240 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨304,[9, 10, 3, 4, 5, 11, 6, 7, 1, 2, 0, 8],[10, 8, 9, 2, 3, 4, 6, 7, 11, 0, 1, 5]⟩),
  (⟨10,16,0,0,0⟩,⟨304,[9, 10, 3, 5, 4, 11, 6, 7, 1, 2, 0, 8],[10, 8, 9, 2, 4, 3, 6, 7, 11, 0, 1, 5]⟩),
  (⟨10,4,0,0,0⟩,⟨913,[1, 11, 10, 2, 8, 4, 5, 7, 9, 0, 3, 6],[9, 0, 3, 10, 5, 6, 11, 7, 4, 8, 2, 1]⟩),
  (⟨10,2,0,0,0⟩,⟨913,[2, 11, 10, 1, 8, 4, 5, 6, 9, 0, 3, 7],[9, 3, 0, 10, 5, 6, 7, 11, 4, 8, 2, 1]⟩),
  (⟨10,0,0,0,1⟩,⟨953,[1, 2, 11, 4, 5, 8, 10, 6, 7, 3, 0, 12, 9],[10, 0, 1, 9, 3, 4, 7, 8, 5, 12, 6, 2, 11]⟩)]
def path6_240 : List (Audit64.Path (Codec64.parse key6_240).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_240 : Quick64.row (Codec64.parse key6_240).rows (cert6_240.map Prod.fst) path6_240 = true := by decide
theorem pass6_240 : test key6_240 keys7 cert6_240 = true := by decide +kernel
theorem row6_240 : ready key6_240 keys7 := bundle _ _ cert6_240 path6_240 audit6_240 pass6_240
def key6_41 : Key := [0, 0, 0, 5, 1, 0, 4, 5, 0, 8, 1, 5, 6, 0, 6, 7, 9, 1, 9, 1, 4, 1, 4]
def cert6_41 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨49,[5, 0, 7, 2, 1, 9, 10, 3, 8, 6, 4],[1, 4, 3, 7, 10, 0, 9, 2, 8, 5, 6]⟩),
  (⟨6,0,0,0,1⟩,⟨404,[4, 8, 6, 1, 3, 2, 5, 9, 10, 7, 0, 11],[10, 3, 5, 4, 0, 6, 2, 9, 1, 7, 8, 11]⟩)]
def path6_41 : List (Audit64.Path (Codec64.parse key6_41).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_41 : Quick64.row (Codec64.parse key6_41).rows (cert6_41.map Prod.fst) path6_41 = true := by decide
theorem pass6_41 : test key6_41 keys7 cert6_41 = true := by decide +kernel
theorem row6_41 : ready key6_41 keys7 := bundle _ _ cert6_41 path6_41 audit6_41 pass6_41
def key6_281 : Key := [0, 1, 4, 1, 1, 132, 0, 4, 0, 8, 1, 4, 8, 1, 9, 0, 6, 0, 7, 12, 0, 9, 12, 13]
def cert6_281 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨781,[1, 11, 10, 0, 6, 8, 9, 7, 2, 3, 4, 5],[3, 0, 8, 9, 10, 11, 4, 7, 5, 6, 2, 1]⟩)]
def path6_281 : List (Audit64.Path (Codec64.parse key6_281).rows) := [⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_281 : Quick64.row (Codec64.parse key6_281).rows (cert6_281.map Prod.fst) path6_281 = true := by decide
theorem pass6_281 : test key6_281 keys7 cert6_281 = true := by decide +kernel
theorem row6_281 : ready key6_281 keys7 := bundle _ _ cert6_281 path6_281 audit6_281 pass6_281
def key6_446 : Key := [1, 1, 130, 1, 130, 131, 0, 1, 7, 0, 7, 8, 0, 1, 7, 130, 131, 132, 134, 1, 9, 130, 131, 132, 137, 0, 10, 12, 0, 5, 6, 10, 0, 4, 10, 13]
def cert6_446 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨212,[10, 3, 1, 2, 9, 7, 12, 0, 5, 11, 4, 8, 6],[7, 2, 3, 1, 10, 8, 12, 5, 11, 4, 0, 9, 6]⟩)]
def path6_446 : List (Audit64.Path (Codec64.parse key6_446).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_446 : Quick64.row (Codec64.parse key6_446).rows (cert6_446.map Prod.fst) path6_446 = true := by decide
theorem pass6_446 : test key6_446 keys7 cert6_446 = true := by decide +kernel
theorem row6_446 : ready key6_446 keys7 := bundle _ _ cert6_446 path6_446 audit6_446 pass6_446
def key6_218 : Key := [0, 1, 1, 0, 4, 1, 0, 5, 6, 1, 0, 4, 9, 1, 7, 136, 0, 4, 7, 10, 0, 8, 11, 12]
def cert6_218 : List (Raw64.Move × Ticket) := [
  (⟨8,16,0,0,0⟩,⟨683,[6, 10, 7, 0, 1, 2, 3, 9, 5, 4, 8],[3, 4, 5, 6, 9, 8, 0, 2, 10, 7, 1]⟩),
  (⟨8,4,0,0,0⟩,⟨110,[8, 7, 1, 9, 0, 6, 3, 10, 4, 5, 2],[4, 2, 10, 6, 8, 9, 5, 1, 0, 3, 7]⟩),
  (⟨8,2,0,0,0⟩,⟨110,[8, 7, 2, 9, 0, 6, 3, 10, 4, 5, 1],[4, 10, 2, 6, 8, 9, 5, 1, 0, 3, 7]⟩),
  (⟨8,0,0,0,1⟩,⟨404,[7, 4, 9, 0, 11, 3, 10, 1, 2, 8, 5, 6],[3, 7, 8, 5, 1, 10, 11, 0, 9, 2, 6, 4]⟩)]
def path6_218 : List (Audit64.Path (Codec64.parse key6_218).rows) := []
theorem audit6_218 : Quick64.row (Codec64.parse key6_218).rows (cert6_218.map Prod.fst) path6_218 = true := by decide
theorem pass6_218 : test key6_218 keys7 cert6_218 = true := by decide +kernel
theorem row6_218 : ready key6_218 keys7 := bundle _ _ cert6_218 path6_218 audit6_218 pass6_218
def key6_32 : Key := [0, 0, 0, 4, 5, 0, 6, 0, 1, 5, 1, 8, 1, 7, 136, 1, 7, 136, 137, 1, 4, 8, 136, 137, 138, 1, 135, 136, 137, 138, 139, 1, 4, 0, 5, 8, 14]
def cert6_32 : List (Raw64.Move × Ticket) := [
  (⟨9,2048,0,0,0⟩,⟨752,[5, 1, 4, 10, 12, 0, 6, 7, 8, 3, 9, 11, 2],[5, 1, 12, 9, 2, 0, 6, 7, 8, 10, 3, 11, 4]⟩),
  (⟨9,32,0,0,0⟩,⟨323,[2, 1, 10, 9, 11, 7, 8, 0, 3, 5, 6, 4, 12],[7, 1, 0, 8, 11, 9, 10, 5, 6, 3, 2, 4, 12]⟩),
  (⟨9,0,0,0,1⟩,⟨709,[11, 12, 13, 9, 5, 4, 7, 8, 1, 6, 0, 3, 10, 2],[10, 8, 13, 11, 5, 4, 9, 6, 7, 3, 12, 0, 1, 2]⟩)]
def path6_32 : List (Audit64.Path (Codec64.parse key6_32).rows) := []
theorem audit6_32 : Quick64.row (Codec64.parse key6_32).rows (cert6_32.map Prod.fst) path6_32 = true := by decide
theorem pass6_32 : test key6_32 keys7 cert6_32 = true := by decide +kernel
theorem row6_32 : ready key6_32 keys7 := bundle _ _ cert6_32 path6_32 audit6_32 pass6_32
def key6_213 : Key := [0, 1, 0, 5, 1, 4, 131, 0, 4, 1, 131, 133, 1, 131, 133, 135, 1, 4, 131, 135, 136, 0, 9, 10, 1, 1, 8, 131, 133, 135, 136, 137, 0, 6, 11, 13, 0, 6, 8, 12]
def cert6_213 : List (Raw64.Move × Ticket) := [
  (⟨7,512,0,0,0⟩,⟨680,[9, 12, 4, 0, 7, 11, 10, 1, 3, 5, 6, 2, 8],[3, 7, 11, 8, 2, 9, 10, 4, 12, 0, 6, 5, 1]⟩),
  (⟨7,8,0,0,0⟩,⟨321,[8, 12, 2, 5, 6, 3, 10, 7, 11, 0, 1, 9, 4],[9, 10, 2, 5, 12, 3, 4, 7, 0, 11, 6, 8, 1]⟩),
  (⟨7,0,0,0,1⟩,⟨634,[10, 7, 2, 3, 0, 9, 8, 1, 11, 4, 13, 12, 5, 6],[4, 7, 2, 3, 9, 12, 13, 1, 6, 5, 0, 8, 11, 10]⟩)]
def path6_213 : List (Audit64.Path (Codec64.parse key6_213).rows) := []
theorem audit6_213 : Quick64.row (Codec64.parse key6_213).rows (cert6_213.map Prod.fst) path6_213 = true := by decide
theorem pass6_213 : test key6_213 keys7 cert6_213 = true := by decide +kernel
theorem row6_213 : ready key6_213 keys7 := bundle _ _ cert6_213 path6_213 audit6_213 pass6_213
def key6_46 : Key := [0, 0, 0, 5, 1, 1, 133, 0, 4, 6, 7, 1, 4, 133, 134, 1, 6, 133, 134, 136, 0, 4, 5, 8, 1, 0, 5, 7, 13]
def cert6_46 : List (Raw64.Move × Ticket) := [
  (⟨3,512,0,0,0⟩,⟨254,[3, 10, 0, 8, 2, 9, 1, 5, 4, 6, 7],[2, 6, 4, 0, 8, 7, 9, 10, 3, 5, 1]⟩),
  (⟨3,0,0,0,1⟩,⟨348,[0, 8, 9, 11, 7, 2, 4, 6, 3, 10, 1, 5],[0, 10, 5, 8, 6, 11, 7, 4, 1, 2, 9, 3]⟩)]
def path6_46 : List (Audit64.Path (Codec64.parse key6_46).rows) := []
theorem audit6_46 : Quick64.row (Codec64.parse key6_46).rows (cert6_46.map Prod.fst) path6_46 = true := by decide
theorem pass6_46 : test key6_46 keys7 cert6_46 = true := by decide +kernel
theorem row6_46 : ready key6_46 keys7 := bundle _ _ cert6_46 path6_46 audit6_46 pass6_46
def key6_235 : Key := [0, 1, 1, 131, 0, 1, 7, 0, 4, 6, 7, 0, 0, 4, 5, 10, 0, 4, 1, 12, 131, 132, 1, 7, 12, 131, 132, 139, 1, 10, 131, 132, 139, 140, 1, 10, 131, 132, 139, 140, 141]
def cert6_235 : List (Raw64.Move × Ticket) := [
  (⟨10,16,0,0,0⟩,⟨618,[1, 0, 3, 10, 4, 6, 7, 11, 12, 5, 8, 2, 9],[1, 0, 11, 2, 4, 9, 5, 6, 10, 12, 3, 7, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨292,[0, 5, 8, 11, 12, 2, 9, 4, 13, 6, 7, 3, 10, 1],[0, 13, 5, 11, 7, 1, 9, 10, 2, 6, 12, 3, 4, 8]⟩)]
def path6_235 : List (Audit64.Path (Codec64.parse key6_235).rows) := []
theorem audit6_235 : Quick64.row (Codec64.parse key6_235).rows (cert6_235.map Prod.fst) path6_235 = true := by decide
theorem pass6_235 : test key6_235 keys7 cert6_235 = true := by decide +kernel
theorem row6_235 : ready key6_235 keys7 := bundle _ _ cert6_235 path6_235 audit6_235 pass6_235
def key6_13 : Key := [0, 0, 0, 4, 0, 1, 5, 7, 1, 134, 0, 6, 9, 0, 4, 6, 1, 7, 134, 135, 1, 7, 134, 135, 138, 1, 11, 134, 135, 138, 139, 1, 4, 5, 134, 135, 138, 139, 140, 1, 5, 10, 134, 135, 138, 139, 140, 141]
def cert6_13 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨942,[5, 8, 9, 7, 12, 2, 13, 1, 6, 10, 3, 4, 11, 0],[13, 7, 5, 10, 11, 0, 8, 3, 1, 2, 9, 12, 4, 6]⟩)]
def path6_13 : List (Audit64.Path (Codec64.parse key6_13).rows) := []
theorem audit6_13 : Quick64.row (Codec64.parse key6_13).rows (cert6_13.map Prod.fst) path6_13 = true := by decide
theorem pass6_13 : test key6_13 keys7 cert6_13 = true := by decide +kernel
theorem row6_13 : ready key6_13 keys7 := bundle _ _ cert6_13 path6_13 audit6_13 pass6_13
def key6_450 : Key := [1, 1, 130, 1, 130, 131, 0, 4, 5, 1, 130, 131, 132, 0, 6, 1, 130, 131, 132, 134, 1, 130, 131, 132, 134, 136, 0, 4, 9, 0, 5, 9, 12, 0, 7, 8, 0, 10, 11, 14]
def cert6_450 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨491,[8, 12, 1, 9, 0, 11, 6, 7, 2, 10, 3, 5, 4],[4, 2, 8, 10, 12, 11, 6, 7, 0, 3, 9, 5, 1]⟩)]
def path6_450 : List (Audit64.Path (Codec64.parse key6_450).rows) := []
theorem audit6_450 : Quick64.row (Codec64.parse key6_450).rows (cert6_450.map Prod.fst) path6_450 = true := by decide
theorem pass6_450 : test key6_450 keys7 cert6_450 = true := by decide +kernel
theorem row6_450 : ready key6_450 keys7 := bundle _ _ cert6_450 path6_450 audit6_450 pass6_450
end Joined64
