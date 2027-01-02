import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_379 : Key := [1, 1, 0, 4, 1, 0, 5, 1, 8, 131, 0, 0, 10, 0, 6, 7, 8, 0, 6, 10, 11, 1, 11, 135, 1, 10, 135]
def cert6_379 : List (Raw64.Move × Ticket) := [
  (⟨3,3072,3,0,0⟩,⟨199,[3, 9, 1, 5, 0, 2, 6, 7, 10, 11, 8, 4],[4, 2, 5, 0, 11, 3, 6, 7, 10, 1, 8, 9]⟩),
  (⟨0,3072,0,0,0⟩,⟨301,[6, 7, 9, 5, 0, 4, 3, 8, 10, 11, 2, 1],[4, 11, 10, 6, 5, 3, 0, 1, 7, 2, 8, 9]⟩),
  (⟨3,1024,3,0,1⟩,⟨899,[10, 0, 8, 4, 12, 7, 6, 1, 5, 11, 9, 2, 3],[1, 7, 11, 12, 3, 8, 6, 5, 2, 10, 0, 9, 4]⟩),
  (⟨3,2048,3,0,1⟩,⟨899,[11, 0, 8, 4, 12, 6, 7, 1, 5, 10, 9, 2, 3],[1, 7, 11, 12, 3, 8, 5, 6, 2, 10, 9, 0, 4]⟩),
  (⟨0,1024,0,0,1⟩,⟨751,[12, 0, 9, 10, 3, 5, 1, 11, 6, 8, 7, 4, 2],[1, 6, 12, 4, 11, 5, 8, 10, 9, 2, 3, 7, 0]⟩),
  (⟨0,2048,0,0,1⟩,⟨751,[12, 0, 9, 11, 3, 5, 1, 10, 7, 8, 6, 4, 2],[1, 6, 12, 4, 11, 5, 10, 8, 9, 2, 7, 3, 0]⟩),
  (⟨0,2,0,0,1⟩,⟨679,[5, 9, 6, 7, 10, 11, 3, 2, 4, 12, 8, 1, 0],[12, 11, 7, 6, 8, 0, 2, 3, 10, 1, 4, 5, 9]⟩),
  (⟨0,32,0,0,1⟩,⟨478,[4, 10, 11, 0, 1, 2, 5, 3, 12, 9, 6, 7, 8],[3, 4, 5, 7, 0, 6, 10, 11, 12, 9, 1, 2, 8]⟩),
  (⟨12,3073,3115,1,0⟩,⟨563,[12, 0, 4, 2, 8, 6, 7, 3, 1, 5, 9, 10, 11],[1, 8, 3, 7, 2, 9, 5, 6, 4, 10, 11, 12, 0]⟩),
  (⟨12,41,3115,1,0⟩,⟨677,[3, 9, 6, 7, 12, 10, 11, 0, 5, 4, 1, 8, 2],[7, 10, 12, 0, 9, 8, 2, 3, 11, 1, 5, 6, 4]⟩),
  (⟨12,11,3115,1,0⟩,⟨677,[3, 9, 6, 7, 12, 10, 11, 0, 1, 4, 5, 8, 2],[7, 8, 12, 0, 9, 10, 2, 3, 11, 1, 5, 6, 4]⟩),
  (⟨5,0,3115,0,2⟩,⟨329,[6, 7, 3, 9, 10, 11, 8, 1, 2, 12, 13, 4, 0, 5],[12, 7, 8, 2, 11, 13, 0, 1, 6, 3, 4, 5, 9, 10]⟩),
  (⟨3,0,3115,0,2⟩,⟨266,[8, 2, 6, 7, 10, 11, 1, 5, 4, 3, 12, 13, 9, 0],[13, 6, 1, 9, 8, 7, 2, 3, 0, 12, 4, 5, 10, 11]⟩),
  (⟨1,0,3115,0,2⟩,⟨329,[6, 7, 3, 9, 10, 11, 8, 5, 2, 12, 13, 4, 0, 1],[12, 13, 8, 2, 11, 7, 0, 1, 6, 3, 4, 5, 9, 10]⟩),
  (⟨0,0,3115,0,2⟩,⟨396,[6, 7, 10, 11, 1, 5, 3, 4, 2, 8, 9, 12, 13, 0],[13, 4, 8, 6, 7, 5, 0, 1, 9, 10, 2, 3, 11, 12]⟩),
  (⟨12,3072,3115,1,1⟩,⟨197,[8, 9, 1, 5, 0, 2, 13, 6, 7, 3, 12, 10, 11, 4],[4, 2, 5, 9, 13, 3, 7, 8, 0, 1, 11, 12, 10, 6]⟩),
  (⟨12,40,3115,1,1⟩,⟨744,[1, 9, 10, 11, 0, 2, 6, 7, 13, 4, 12, 5, 3, 8],[4, 0, 5, 12, 9, 11, 6, 7, 13, 1, 2, 3, 10, 8]⟩),
  (⟨12,10,3115,1,1⟩,⟨744,[5, 9, 10, 11, 0, 2, 6, 7, 13, 4, 12, 1, 3, 8],[4, 11, 5, 12, 9, 0, 6, 7, 13, 1, 2, 3, 10, 8]⟩),
  (⟨12,2049,3115,1,1⟩,⟨497,[7, 0, 13, 10, 3, 12, 2, 11, 4, 9, 6, 8, 1, 5],[1, 12, 6, 4, 8, 13, 10, 0, 11, 9, 3, 7, 5, 2]⟩),
  (⟨12,1025,3115,1,1⟩,⟨497,[6, 0, 13, 11, 3, 12, 2, 10, 4, 9, 7, 8, 1, 5],[1, 12, 6, 4, 8, 13, 0, 10, 11, 9, 7, 3, 5, 2]⟩),
  (⟨12,33,3115,1,1⟩,⟨546,[12, 10, 11, 3, 5, 6, 7, 2, 0, 13, 1, 9, 4, 8],[8, 10, 7, 3, 12, 4, 5, 6, 13, 11, 1, 2, 0, 9]⟩),
  (⟨12,9,3115,1,1⟩,⟨216,[8, 12, 3, 6, 7, 0, 2, 13, 1, 5, 4, 10, 11, 9],[5, 8, 6, 2, 10, 9, 3, 4, 0, 13, 11, 12, 1, 7]⟩),
  (⟨12,3,3115,1,1⟩,⟨546,[12, 10, 11, 3, 1, 6, 7, 2, 0, 13, 5, 9, 4, 8],[8, 4, 7, 3, 12, 10, 5, 6, 13, 11, 1, 2, 0, 9]⟩),
  (⟨11,0,3115,0,2⟩,⟨745,[0, 7, 3, 1, 5, 8, 11, 2, 10, 9, 6, 4, 12, 13],[0, 3, 7, 2, 11, 4, 10, 1, 5, 9, 8, 6, 12, 13]⟩),
  (⟨10,0,3115,0,2⟩,⟨745,[0, 6, 3, 1, 5, 8, 10, 2, 11, 9, 7, 4, 12, 13],[0, 3, 7, 2, 11, 4, 1, 10, 5, 9, 6, 8, 12, 13]⟩)]
def path6_379 : List (Audit64.Path (Codec64.parse key6_379).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_379 : Quick64.row (Codec64.parse key6_379).rows (cert6_379.map Prod.fst) path6_379 = true := by decide
theorem pass6_379 : test key6_379 keys7 cert6_379 = true := by decide +kernel
theorem row6_379 : ready key6_379 keys7 := bundle _ _ cert6_379 path6_379 audit6_379 pass6_379
def key6_121 : Key := [0, 0, 4, 0, 1, 1, 133, 1, 133, 134, 1, 6, 0, 4, 5, 0, 7, 8, 9, 1, 5, 133, 134, 135, 1, 4, 133, 134, 135, 139, 1, 6, 0, 6, 11, 15]
def cert6_121 : List (Raw64.Move × Ticket) := [
  (⟨11,1024,0,0,0⟩,⟨202,[7, 11, 9, 3, 4, 5, 0, 2, 8, 1, 10, 12, 6],[6, 9, 7, 3, 4, 5, 12, 0, 8, 2, 10, 1, 11]⟩),
  (⟨11,512,0,0,0⟩,⟨202,[7, 11, 10, 3, 4, 5, 1, 2, 8, 0, 9, 12, 6],[9, 6, 7, 3, 4, 5, 12, 0, 8, 10, 2, 1, 11]⟩),
  (⟨11,32,0,0,0⟩,⟨954,[9, 10, 5, 3, 4, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 3, 4, 2, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,16,0,0,0⟩,⟨954,[9, 10, 4, 3, 5, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 3, 2, 4, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,8,0,0,0⟩,⟨954,[9, 10, 3, 4, 5, 8, 2, 0, 1, 12, 7, 6, 11],[7, 8, 6, 2, 3, 4, 11, 10, 5, 0, 1, 12, 9]⟩),
  (⟨11,0,0,0,1⟩,⟨377,[7, 12, 3, 4, 5, 2, 11, 6, 13, 0, 1, 9, 10, 8],[9, 10, 5, 2, 3, 4, 7, 0, 13, 11, 12, 6, 1, 8]⟩)]
def path6_121 : List (Audit64.Path (Codec64.parse key6_121).rows) := [⟨⟨11,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_121 : Quick64.row (Codec64.parse key6_121).rows (cert6_121.map Prod.fst) path6_121 = true := by decide
theorem pass6_121 : test key6_121 keys7 cert6_121 = true := by decide +kernel
theorem row6_121 : ready key6_121 keys7 := bundle _ _ cert6_121 path6_121 audit6_121 pass6_121
def key6_241 : Key := [0, 1, 1, 131, 0, 4, 1, 131, 132, 1, 131, 132, 134, 0, 4, 6, 0, 4, 5, 10, 0, 8, 9, 0, 7, 1, 7, 13, 1, 12, 13, 131, 132, 134, 135]
def cert6_241 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨305,[9, 10, 3, 4, 5, 11, 6, 7, 1, 2, 0, 8],[10, 8, 9, 2, 3, 4, 6, 7, 11, 0, 1, 5]⟩),
  (⟨10,16,0,0,0⟩,⟨305,[9, 10, 3, 5, 4, 11, 6, 7, 1, 2, 0, 8],[10, 8, 9, 2, 4, 3, 6, 7, 11, 0, 1, 5]⟩),
  (⟨10,4,0,0,0⟩,⟨913,[1, 11, 10, 2, 8, 4, 5, 6, 9, 0, 3, 7],[9, 0, 3, 10, 5, 6, 7, 11, 4, 8, 2, 1]⟩),
  (⟨10,2,0,0,0⟩,⟨913,[2, 11, 10, 1, 8, 4, 5, 7, 9, 0, 3, 6],[9, 3, 0, 10, 5, 6, 11, 7, 4, 8, 2, 1]⟩),
  (⟨10,0,0,0,1⟩,⟨954,[1, 2, 11, 4, 5, 8, 10, 6, 7, 3, 0, 12, 9],[10, 0, 1, 9, 3, 4, 7, 8, 5, 12, 6, 2, 11]⟩)]
def path6_241 : List (Audit64.Path (Codec64.parse key6_241).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_241 : Quick64.row (Codec64.parse key6_241).rows (cert6_241.map Prod.fst) path6_241 = true := by decide
theorem pass6_241 : test key6_241 keys7 cert6_241 = true := by decide +kernel
theorem row6_241 : ready key6_241 keys7 := bundle _ _ cert6_241 path6_241 audit6_241 pass6_241
def key6_43 : Key := [0, 0, 0, 5, 1, 1, 4, 0, 4, 8, 0, 4, 5, 6, 0, 7, 9, 1, 11, 133, 1, 5, 133, 1, 6, 133]
def cert6_43 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨445,[5, 9, 7, 0, 8, 10, 2, 6, 4, 1, 3],[3, 9, 6, 10, 8, 0, 7, 2, 4, 1, 5]⟩),
  (⟨4,1024,0,0,0⟩,⟨445,[5, 10, 7, 0, 8, 9, 1, 6, 4, 2, 3],[3, 6, 9, 10, 8, 0, 7, 2, 4, 5, 1]⟩),
  (⟨4,0,0,0,1⟩,⟨473,[6, 11, 8, 5, 7, 9, 10, 3, 4, 1, 2, 0],[11, 9, 10, 7, 8, 3, 0, 4, 2, 5, 6, 1]⟩)]
def path6_43 : List (Audit64.Path (Codec64.parse key6_43).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_43 : Quick64.row (Codec64.parse key6_43).rows (cert6_43.map Prod.fst) path6_43 = true := by decide
theorem pass6_43 : test key6_43 keys7 cert6_43 = true := by decide +kernel
theorem row6_43 : ready key6_43 keys7 := bundle _ _ cert6_43 path6_43 audit6_43 pass6_43
def key6_286 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 131, 132, 0, 0, 9, 0, 7, 10, 0, 8, 9, 0, 4, 11, 12, 1, 9, 10]
def cert6_286 : List (Raw64.Move × Ticket) := [
  (⟨10,4,0,0,0⟩,⟨934,[2, 3, 4, 0, 5, 6, 7, 8, 1, 9, 10],[3, 8, 0, 1, 2, 4, 5, 6, 7, 9, 10]⟩),
  (⟨10,2,0,0,0⟩,⟨934,[1, 3, 4, 0, 5, 6, 7, 8, 2, 9, 10],[3, 0, 8, 1, 2, 4, 5, 6, 7, 9, 10]⟩),
  (⟨10,0,0,0,1⟩,⟨210,[10, 9, 11, 1, 2, 0, 3, 4, 7, 8, 5, 6],[5, 3, 4, 6, 7, 10, 11, 8, 9, 1, 0, 2]⟩)]
def path6_286 : List (Audit64.Path (Codec64.parse key6_286).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_286 : Quick64.row (Codec64.parse key6_286).rows (cert6_286.map Prod.fst) path6_286 = true := by decide
theorem pass6_286 : test key6_286 keys7 cert6_286 = true := by decide +kernel
theorem row6_286 : ready key6_286 keys7 := bundle _ _ cert6_286 path6_286 audit6_286 pass6_286
def key6_459 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 1, 8, 132, 133, 0, 1, 132, 133, 0, 4, 5, 8, 0, 10, 11, 1, 8, 0, 6, 7, 10, 0, 9, 10, 13]
def cert6_459 : List (Raw64.Move × Ticket) := [
  (⟨5,1024,0,0,0⟩,⟨226,[9, 8, 0, 1, 10, 6, 2, 3, 4, 5, 7, 12, 11],[2, 3, 6, 7, 8, 9, 5, 10, 1, 0, 4, 12, 11]⟩),
  (⟨5,0,0,0,1⟩,⟨606,[7, 12, 4, 5, 9, 6, 2, 3, 10, 11, 0, 1, 8, 13],[10, 11, 6, 7, 2, 3, 5, 0, 12, 4, 8, 9, 1, 13]⟩)]
def path6_459 : List (Audit64.Path (Codec64.parse key6_459).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_459 : Quick64.row (Codec64.parse key6_459).rows (cert6_459.map Prod.fst) path6_459 = true := by decide
theorem pass6_459 : test key6_459 keys7 cert6_459 = true := by decide +kernel
theorem row6_459 : ready key6_459 keys7 := bundle _ _ cert6_459 path6_459 audit6_459 pass6_459
def key6_231 : Key := [0, 1, 1, 4, 131, 0, 0, 1, 8, 131, 1, 8, 131, 0, 7, 8, 10, 0, 4, 7, 0, 4, 5, 12, 1, 7]
def cert6_231 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨438,[0, 10, 8, 7, 2, 4, 11, 6, 1, 9, 5, 3],[0, 8, 4, 11, 5, 10, 7, 3, 2, 9, 1, 6]⟩)]
def path6_231 : List (Audit64.Path (Codec64.parse key6_231).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_231 : Quick64.row (Codec64.parse key6_231).rows (cert6_231.map Prod.fst) path6_231 = true := by decide
theorem pass6_231 : test key6_231 keys7 cert6_231 = true := by decide +kernel
theorem row6_231 : ready key6_231 keys7 := bundle _ _ cert6_231 path6_231 audit6_231 pass6_231
def key6_42 : Key := [0, 0, 0, 5, 1, 0, 5, 1, 4, 8, 1, 4, 135, 1, 8, 1, 135, 136, 1, 135, 136, 138, 1, 6, 135, 136, 138, 139, 0, 5, 6, 7, 0, 4, 12, 13]
def cert6_42 : List (Raw64.Move × Ticket) := [
  (⟨5,128,0,0,0⟩,⟨551,[1, 10, 6, 8, 9, 7, 3, 11, 5, 12, 0, 4, 2],[10, 0, 12, 6, 11, 8, 2, 5, 3, 4, 1, 7, 9]⟩),
  (⟨5,8,0,0,0⟩,⟨426,[2, 7, 0, 6, 10, 12, 3, 1, 5, 11, 8, 9, 4],[2, 7, 0, 6, 12, 8, 3, 1, 10, 11, 4, 9, 5]⟩),
  (⟨5,0,0,0,1⟩,⟨596,[3, 12, 4, 11, 8, 9, 10, 7, 0, 13, 6, 2, 1, 5],[8, 12, 11, 0, 2, 13, 10, 7, 4, 5, 6, 3, 1, 9]⟩)]
def path6_42 : List (Audit64.Path (Codec64.parse key6_42).rows) := []
theorem audit6_42 : Quick64.row (Codec64.parse key6_42).rows (cert6_42.map Prod.fst) path6_42 = true := by decide
theorem pass6_42 : test key6_42 keys7 cert6_42 = true := by decide +kernel
theorem row6_42 : ready key6_42 keys7 := bundle _ _ cert6_42 path6_42 audit6_42 pass6_42
def key6_228 : Key := [0, 1, 1, 4, 0, 4, 5, 1, 4, 0, 6, 0, 9, 0, 9, 10, 0, 7, 1, 10, 132, 1, 11, 132, 139, 1, 12, 131, 132, 139, 140, 1, 12, 131, 132, 139, 140, 141]
def cert6_228 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨919,[11, 12, 5, 1, 3, 4, 9, 10, 6, 7, 8, 0, 2],[11, 3, 12, 4, 5, 2, 8, 9, 10, 6, 7, 0, 1]⟩),
  (⟨2,0,0,0,1⟩,⟨844,[1, 9, 10, 8, 6, 7, 4, 0, 3, 11, 12, 5, 2, 13],[7, 0, 12, 8, 6, 11, 4, 5, 3, 1, 2, 9, 10, 13]⟩)]
def path6_228 : List (Audit64.Path (Codec64.parse key6_228).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_228 : Quick64.row (Codec64.parse key6_228).rows (cert6_228.map Prod.fst) path6_228 = true := by decide
theorem pass6_228 : test key6_228 keys7 cert6_228 = true := by decide +kernel
theorem row6_228 : ready key6_228 keys7 := bundle _ _ cert6_228 path6_228 audit6_228 pass6_228
def key6_47 : Key := [0, 0, 0, 5, 1, 4, 1, 4, 5, 133, 0, 0, 5, 6, 9, 1, 9, 133, 134, 1, 9, 133, 134, 137, 1, 133, 134, 137, 138, 1, 4, 0, 6, 7, 13]
def cert6_47 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨378,[3, 0, 12, 1, 7, 8, 11, 6, 10, 9, 5, 4, 2],[1, 3, 12, 0, 11, 10, 7, 4, 5, 9, 8, 6, 2]⟩)]
def path6_47 : List (Audit64.Path (Codec64.parse key6_47).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_47 : Quick64.row (Codec64.parse key6_47).rows (cert6_47.map Prod.fst) path6_47 = true := by decide
theorem pass6_47 : test key6_47 keys7 cert6_47 = true := by decide +kernel
theorem row6_47 : ready key6_47 keys7 := bundle _ _ cert6_47 path6_47 audit6_47 pass6_47
def key6_244 : Key := [0, 1, 1, 131, 0, 5, 6, 0, 0, 8, 0, 4, 1, 10, 131, 132, 1, 4, 1, 4, 7, 131, 132, 137, 0, 8, 9, 10, 1, 8, 131, 132, 137, 139, 1, 9, 131, 132, 137, 139, 141]
def cert6_244 : List (Raw64.Move × Ticket) := [
  (⟨9,256,0,0,0⟩,⟨940,[7, 11, 12, 10, 8, 6, 3, 4, 5, 9, 0, 1, 2],[10, 11, 12, 6, 7, 8, 5, 0, 4, 9, 3, 1, 2]⟩),
  (⟨9,0,0,0,1⟩,⟨624,[13, 6, 3, 8, 7, 10, 9, 0, 11, 12, 1, 2, 4, 5],[7, 10, 11, 2, 12, 13, 1, 4, 3, 6, 5, 8, 9, 0]⟩)]
def path6_244 : List (Audit64.Path (Codec64.parse key6_244).rows) := []
theorem audit6_244 : Quick64.row (Codec64.parse key6_244).rows (cert6_244.map Prod.fst) path6_244 = true := by decide
theorem pass6_244 : test key6_244 keys7 cert6_244 = true := by decide +kernel
theorem row6_244 : ready key6_244 keys7 := bundle _ _ cert6_244 path6_244 audit6_244 pass6_244
def key6_33 : Key := [0, 0, 0, 4, 5, 1, 1, 133, 0, 8, 1, 4, 134, 1, 4, 134, 1, 9, 133, 134, 136, 137, 0, 5, 7, 9, 0, 5, 6, 8]
def cert6_33 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨151,[5, 10, 6, 7, 3, 11, 0, 1, 2, 9, 4, 8],[6, 7, 8, 4, 10, 0, 2, 3, 11, 9, 1, 5]⟩)]
def path6_33 : List (Audit64.Path (Codec64.parse key6_33).rows) := []
theorem audit6_33 : Quick64.row (Codec64.parse key6_33).rows (cert6_33.map Prod.fst) path6_33 = true := by decide
theorem pass6_33 : test key6_33 keys7 cert6_33 = true := by decide +kernel
theorem row6_33 : ready key6_33 keys7 := bundle _ _ cert6_33 path6_33 audit6_33 pass6_33
def key6_451 : Key := [1, 1, 130, 1, 130, 131, 0, 4, 5, 1, 130, 131, 132, 0, 6, 1, 130, 131, 132, 134, 1, 130, 131, 132, 134, 136, 0, 5, 9, 0, 4, 9, 12, 0, 7, 8, 0, 10, 11, 14]
def cert6_451 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨491,[9, 12, 1, 8, 0, 11, 6, 7, 2, 10, 3, 5, 4],[4, 2, 8, 10, 12, 11, 6, 7, 3, 0, 9, 5, 1]⟩)]
def path6_451 : List (Audit64.Path (Codec64.parse key6_451).rows) := []
theorem audit6_451 : Quick64.row (Codec64.parse key6_451).rows (cert6_451.map Prod.fst) path6_451 = true := by decide
theorem pass6_451 : test key6_451 keys7 cert6_451 = true := by decide +kernel
theorem row6_451 : ready key6_451 keys7 := bundle _ _ cert6_451 path6_451 audit6_451 pass6_451
end Joined64
