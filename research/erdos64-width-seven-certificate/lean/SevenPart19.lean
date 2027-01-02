import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_199 : Key := [0, 1, 0, 4, 1, 4, 0, 0, 8, 1, 6, 133, 1, 6, 133, 136, 0, 8, 9, 0, 4, 5, 12, 1, 8, 1, 9]
def cert6_199 : List (Raw64.Move × Ticket) := [
  (⟨3,3072,2,0,0⟩,⟨166,[8, 3, 1, 10, 11, 4, 5, 2, 0, 9, 6, 7],[8, 2, 7, 1, 5, 6, 10, 11, 0, 9, 3, 4]⟩),
  (⟨1,3072,0,0,0⟩,⟨106,[1, 4, 5, 6, 7, 2, 3, 0, 9, 10, 11, 8],[7, 0, 5, 6, 1, 2, 3, 4, 11, 8, 9, 10]⟩),
  (⟨3,1024,2,0,1⟩,⟨943,[6, 7, 1, 8, 10, 11, 2, 0, 3, 12, 9, 5, 4],[7, 2, 6, 8, 12, 11, 0, 1, 3, 10, 4, 5, 9]⟩),
  (⟨3,2048,2,0,1⟩,⟨943,[6, 7, 1, 8, 11, 10, 2, 0, 3, 12, 9, 4, 5],[7, 2, 6, 8, 11, 12, 0, 1, 3, 10, 5, 4, 9]⟩),
  (⟨1,1024,0,0,1⟩,⟨564,[5, 11, 0, 2, 1, 9, 6, 7, 10, 12, 4, 8, 3],[2, 4, 3, 12, 10, 0, 6, 7, 11, 5, 8, 1, 9]⟩),
  (⟨1,2048,0,0,1⟩,⟨564,[4, 10, 0, 2, 1, 9, 6, 7, 11, 12, 5, 8, 3],[2, 4, 3, 12, 0, 10, 6, 7, 11, 5, 1, 8, 9]⟩),
  (⟨1,64,0,0,1⟩,⟨604,[12, 9, 2, 8, 4, 5, 1, 0, 7, 3, 10, 11, 6],[7, 6, 2, 9, 4, 5, 12, 8, 3, 1, 10, 11, 0]⟩),
  (⟨1,128,0,0,1⟩,⟨604,[12, 9, 2, 8, 4, 5, 1, 0, 6, 3, 10, 11, 7],[7, 6, 2, 9, 4, 5, 8, 12, 3, 1, 10, 11, 0]⟩),
  (⟨12,3074,3274,1,0⟩,⟨562,[12, 1, 2, 9, 0, 4, 5, 3, 6, 7, 8, 10, 11],[4, 1, 2, 7, 5, 6, 8, 9, 10, 3, 11, 12, 0]⟩),
  (⟨12,138,3274,1,0⟩,⟨676,[3, 8, 4, 5, 12, 10, 11, 1, 7, 2, 6, 0, 9],[11, 7, 9, 0, 2, 3, 10, 8, 1, 12, 5, 6, 4]⟩),
  (⟨12,74,3274,1,0⟩,⟨676,[3, 8, 4, 5, 12, 10, 11, 1, 6, 2, 7, 0, 9],[11, 7, 9, 0, 2, 3, 8, 10, 1, 12, 5, 6, 4]⟩),
  (⟨7,0,3274,0,2⟩,⟨328,[4, 5, 3, 8, 10, 11, 0, 6, 9, 12, 13, 2, 1, 7],[6, 12, 11, 2, 0, 1, 7, 13, 3, 8, 4, 5, 9, 10]⟩),
  (⟨6,0,3274,0,2⟩,⟨328,[4, 5, 3, 8, 10, 11, 0, 7, 9, 12, 13, 2, 1, 6],[6, 12, 11, 2, 0, 1, 13, 7, 3, 8, 4, 5, 9, 10]⟩),
  (⟨3,0,3274,0,2⟩,⟨261,[0, 9, 4, 5, 10, 11, 6, 7, 2, 3, 12, 13, 8, 1],[0, 13, 8, 9, 2, 3, 6, 7, 12, 1, 4, 5, 10, 11]⟩),
  (⟨1,0,3274,0,2⟩,⟨386,[4, 5, 10, 11, 6, 7, 3, 2, 9, 0, 8, 12, 13, 1],[9, 13, 7, 6, 0, 1, 4, 5, 10, 8, 2, 3, 11, 12]⟩),
  (⟨12,3072,3274,1,1⟩,⟨196,[0, 8, 6, 7, 1, 9, 13, 4, 5, 3, 12, 10, 11, 2],[0, 4, 13, 9, 7, 8, 2, 3, 1, 5, 11, 12, 10, 6]⟩),
  (⟨12,136,3274,1,1⟩,⟨743,[6, 8, 10, 11, 1, 9, 4, 5, 13, 2, 12, 7, 3, 0],[13, 4, 9, 12, 6, 7, 0, 11, 1, 5, 2, 3, 10, 8]⟩),
  (⟨12,72,3274,1,1⟩,⟨743,[7, 8, 10, 11, 1, 9, 4, 5, 13, 2, 12, 6, 3, 0],[13, 4, 9, 12, 6, 7, 11, 0, 1, 5, 2, 3, 10, 8]⟩),
  (⟨12,2050,3274,1,1⟩,⟨497,[4, 1, 13, 10, 3, 12, 9, 11, 2, 8, 5, 0, 6, 7],[11, 1, 8, 4, 0, 10, 12, 13, 9, 6, 3, 7, 5, 2]⟩),
  (⟨12,1026,3274,1,1⟩,⟨497,[5, 1, 13, 11, 3, 12, 9, 10, 2, 8, 4, 0, 6, 7],[11, 1, 8, 4, 10, 0, 12, 13, 9, 6, 7, 3, 5, 2]⟩),
  (⟨12,130,3274,1,1⟩,⟨545,[12, 10, 11, 3, 7, 4, 5, 9, 1, 13, 6, 8, 2, 0],[13, 8, 12, 3, 5, 6, 10, 4, 11, 7, 1, 2, 0, 9]⟩),
  (⟨12,66,3274,1,1⟩,⟨545,[12, 10, 11, 3, 6, 4, 5, 9, 1, 13, 7, 8, 2, 0],[13, 8, 12, 3, 5, 6, 4, 10, 11, 7, 1, 2, 0, 9]⟩),
  (⟨12,10,3274,1,1⟩,⟨215,[0, 12, 3, 4, 5, 1, 9, 13, 6, 7, 2, 10, 11, 8],[0, 5, 10, 2, 3, 4, 8, 9, 13, 6, 11, 12, 1, 7]⟩),
  (⟨11,0,3274,0,2⟩,⟨745,[1, 4, 3, 6, 7, 0, 11, 9, 10, 8, 5, 2, 12, 13],[5, 0, 11, 2, 1, 10, 3, 4, 9, 7, 8, 6, 12, 13]⟩),
  (⟨10,0,3274,0,2⟩,⟨745,[1, 5, 3, 6, 7, 0, 10, 9, 11, 8, 4, 2, 12, 13],[5, 0, 11, 2, 10, 1, 3, 4, 9, 7, 6, 8, 12, 13]⟩)]
def path6_199 : List (Audit64.Path (Codec64.parse key6_199).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_199 : Quick64.row (Codec64.parse key6_199).rows (cert6_199.map Prod.fst) path6_199 = true := by decide
theorem pass6_199 : test key6_199 keys7 cert6_199 = true := by decide +kernel
theorem row6_199 : ready key6_199 keys7 := bundle _ _ cert6_199 path6_199 audit6_199 pass6_199
def key6_146 : Key := [0, 0, 4, 0, 4, 5, 0, 0, 7, 0, 4, 7, 8, 1, 8, 1, 7, 136, 1, 6, 1, 5]
def cert6_146 : List (Raw64.Move × Ticket) := [
  (⟨7,0,960,0,2⟩,⟨327,[1, 2, 6, 7, 8, 9, 0, 10, 11, 5, 3, 4],[6, 0, 1, 10, 11, 9, 2, 3, 4, 5, 7, 8]⟩),
  (⟨6,0,960,0,2⟩,⟨327,[1, 2, 7, 6, 8, 9, 0, 10, 11, 5, 4, 3],[6, 0, 1, 11, 10, 9, 3, 2, 4, 5, 7, 8]⟩),
  (⟨10,768,960,1,1⟩,⟨235,[1, 2, 5, 10, 3, 4, 6, 7, 8, 9, 0, 11],[10, 0, 1, 4, 5, 2, 6, 7, 8, 9, 3, 11]⟩),
  (⟨10,192,960,1,1⟩,⟨235,[3, 4, 0, 10, 1, 2, 8, 9, 6, 7, 5, 11],[2, 4, 5, 0, 1, 10, 8, 9, 6, 7, 3, 11]⟩),
  (⟨9,0,960,0,2⟩,⟨327,[3, 4, 8, 9, 6, 7, 5, 10, 11, 0, 1, 2],[9, 10, 11, 0, 1, 6, 4, 5, 2, 3, 7, 8]⟩),
  (⟨8,0,960,0,2⟩,⟨327,[3, 4, 9, 8, 6, 7, 5, 10, 11, 0, 2, 1],[9, 11, 10, 0, 1, 6, 4, 5, 3, 2, 7, 8]⟩),
  (⟨10,512,960,1,2⟩,⟨889,[6, 7, 2, 10, 8, 1, 3, 4, 0, 11, 12, 9, 5],[8, 5, 2, 6, 7, 12, 0, 1, 4, 11, 3, 9, 10]⟩),
  (⟨10,256,960,1,2⟩,⟨889,[6, 7, 1, 10, 9, 2, 3, 4, 0, 11, 12, 8, 5],[8, 2, 5, 6, 7, 12, 0, 1, 11, 4, 3, 9, 10]⟩),
  (⟨10,128,960,1,2⟩,⟨889,[8, 9, 4, 10, 6, 3, 1, 2, 5, 11, 12, 7, 0],[12, 6, 7, 5, 2, 8, 4, 11, 0, 1, 3, 9, 10]⟩),
  (⟨10,64,960,1,2⟩,⟨889,[8, 9, 3, 10, 7, 4, 1, 2, 5, 11, 12, 6, 0],[12, 6, 7, 2, 5, 8, 11, 4, 0, 1, 3, 9, 10]⟩),
  (⟨10,0,960,1,3⟩,⟨260,[1, 2, 3, 4, 11, 12, 13, 0, 5, 10, 6, 7, 8, 9],[7, 0, 1, 2, 3, 8, 10, 11, 12, 13, 9, 4, 5, 6]⟩)]
def path6_146 : List (Audit64.Path (Codec64.parse key6_146).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_146 : Quick64.row (Codec64.parse key6_146).rows (cert6_146.map Prod.fst) path6_146 = true := by decide
theorem pass6_146 : test key6_146 keys7 cert6_146 = true := by decide +kernel
theorem row6_146 : ready key6_146 keys7 := bundle _ _ cert6_146 path6_146 audit6_146 pass6_146
def key6_236 : Key := [0, 1, 1, 131, 0, 1, 131, 132, 0, 4, 7, 8, 0, 7, 0, 4, 10, 0, 5, 6, 11, 1, 7, 10, 1, 4, 131, 132]
def cert6_236 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,0,0,0⟩,⟨936,[4, 1, 2, 3, 7, 0, 6, 8, 5, 10, 9],[5, 1, 2, 3, 0, 8, 6, 4, 7, 10, 9]⟩),
  (⟨9,0,0,0,1⟩,⟨955,[4, 1, 2, 10, 7, 11, 3, 6, 0, 5, 9, 8],[8, 1, 2, 6, 0, 9, 7, 4, 11, 10, 3, 5]⟩)]
def path6_236 : List (Audit64.Path (Codec64.parse key6_236).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_236 : Quick64.row (Codec64.parse key6_236).rows (cert6_236.map Prod.fst) path6_236 = true := by decide
theorem pass6_236 : test key6_236 keys7 cert6_236 = true := by decide +kernel
theorem row6_236 : ready key6_236 keys7 := bundle _ _ cert6_236 path6_236 audit6_236 pass6_236
def key6_420 : Key := [1, 1, 130, 0, 0, 6, 1, 130, 131, 1, 130, 131, 134, 0, 4, 5, 1, 6, 7, 0, 6, 8, 0, 7, 9, 0, 10, 12, 13]
def cert6_420 : List (Raw64.Move × Ticket) := [
  (⟨7,2,0,0,0⟩,⟨895,[4, 5, 10, 6, 2, 3, 0, 1, 8, 9, 7],[6, 7, 4, 5, 0, 1, 3, 10, 8, 9, 2]⟩),
  (⟨7,1,0,0,0⟩,⟨895,[4, 5, 10, 6, 2, 3, 1, 0, 8, 9, 7],[7, 6, 4, 5, 0, 1, 3, 10, 8, 9, 2]⟩),
  (⟨7,0,0,0,1⟩,⟨849,[11, 0, 1, 6, 2, 3, 7, 8, 9, 4, 5, 10],[1, 2, 4, 5, 9, 10, 3, 6, 7, 8, 11, 0]⟩)]
def path6_420 : List (Audit64.Path (Codec64.parse key6_420).rows) := [⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_420 : Quick64.row (Codec64.parse key6_420).rows (cert6_420.map Prod.fst) path6_420 = true := by decide
theorem pass6_420 : test key6_420 keys7 cert6_420 = true := by decide +kernel
theorem row6_420 : ready key6_420 keys7 := bundle _ _ cert6_420 path6_420 audit6_420 pass6_420
def key6_191 : Key := [0, 1, 0, 0, 5, 0, 4, 7, 0, 6, 7, 1, 8, 131, 1, 4, 131, 136, 0, 4, 1, 6, 1, 12, 131, 136, 137, 1, 12, 131, 136, 137, 140, 1, 6, 9, 131, 140, 141]
def cert6_191 : List (Raw64.Move × Ticket) := [
  (⟨12,128,0,0,0⟩,⟨80,[4, 5, 2, 3, 9, 12, 10, 11, 8, 1, 6, 0, 7],[11, 9, 2, 3, 0, 1, 10, 12, 8, 4, 6, 7, 5]⟩),
  (⟨12,64,0,0,0⟩,⟨192,[3, 0, 10, 11, 7, 2, 5, 6, 12, 9, 8, 4, 1],[1, 12, 5, 0, 11, 6, 7, 4, 10, 9, 2, 3, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨802,[9, 13, 3, 1, 6, 4, 8, 7, 5, 2, 12, 10, 11, 0],[13, 3, 9, 2, 5, 8, 4, 7, 6, 0, 11, 12, 10, 1]⟩)]
def path6_191 : List (Audit64.Path (Codec64.parse key6_191).rows) := [⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_191 : Quick64.row (Codec64.parse key6_191).rows (cert6_191.map Prod.fst) path6_191 = true := by decide
theorem pass6_191 : test key6_191 keys7 cert6_191 = true := by decide +kernel
theorem row6_191 : ready key6_191 keys7 := bundle _ _ cert6_191 path6_191 audit6_191 pass6_191
def key6_4 : Key := [0, 0, 0, 0, 6, 1, 0, 4, 8, 1, 5, 134, 1, 4, 6, 134, 136, 1, 5, 6, 134, 136, 137, 1, 7, 1, 7, 0, 4, 5, 9]
def cert6_4 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨312,[5, 0, 7, 3, 12, 1, 4, 11, 8, 9, 10, 2, 6],[1, 5, 11, 3, 6, 0, 12, 2, 8, 9, 10, 7, 4]⟩)]
def path6_4 : List (Audit64.Path (Codec64.parse key6_4).rows) := [⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_4 : Quick64.row (Codec64.parse key6_4).rows (cert6_4.map Prod.fst) path6_4 = true := by decide
theorem pass6_4 : test key6_4 keys7 cert6_4 = true := by decide +kernel
theorem row6_4 : ready key6_4 keys7 := bundle _ _ cert6_4 path6_4 audit6_4 pass6_4
def key6_169 : Key := [0, 0, 4, 1, 0, 6, 1, 5, 132, 1, 4, 132, 134, 1, 7, 132, 1, 132, 134, 135, 1, 0, 7, 12, 0, 11, 0, 4, 5, 14, 1, 13, 14, 132, 134, 135, 137]
def cert6_169 : List (Raw64.Move × Ticket) := [
  (⟨12,256,0,0,0⟩,⟨482,[11, 7, 6, 0, 1, 12, 2, 9, 3, 10, 4, 5, 8],[3, 4, 6, 8, 10, 11, 2, 1, 12, 7, 9, 0, 5]⟩),
  (⟨12,0,0,0,1⟩,⟨887,[4, 5, 9, 10, 13, 8, 7, 2, 12, 0, 1, 6, 11, 3],[9, 10, 7, 13, 0, 1, 11, 6, 5, 2, 3, 12, 8, 4]⟩)]
def path6_169 : List (Audit64.Path (Codec64.parse key6_169).rows) := [⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_169 : Quick64.row (Codec64.parse key6_169).rows (cert6_169.map Prod.fst) path6_169 = true := by decide
theorem pass6_169 : test key6_169 keys7 cert6_169 = true := by decide +kernel
theorem row6_169 : ready key6_169 keys7 := bundle _ _ cert6_169 path6_169 audit6_169 pass6_169
def key6_417 : Key := [1, 1, 130, 0, 0, 4, 5, 1, 1, 0, 5, 6, 0, 8, 9, 0, 6, 7, 0, 6, 10, 11, 1, 12, 130, 131]
def cert6_417 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨436,[2, 10, 9, 1, 4, 5, 0, 3, 8, 11, 6, 7],[6, 3, 0, 7, 4, 5, 10, 11, 8, 2, 1, 9]⟩)]
def path6_417 : List (Audit64.Path (Codec64.parse key6_417).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_417 : Quick64.row (Codec64.parse key6_417).rows (cert6_417.map Prod.fst) path6_417 = true := by decide
theorem pass6_417 : test key6_417 keys7 cert6_417 = true := by decide +kernel
theorem row6_417 : ready key6_417 keys7 := bundle _ _ cert6_417 path6_417 audit6_417 pass6_417
def key6_271 : Key := [0, 1, 4, 0, 1, 4, 1, 6, 133, 1, 6, 133, 134, 0, 1, 133, 134, 135, 0, 6, 10, 0, 7, 10, 11, 0, 4, 10, 12]
def cert6_271 : List (Raw64.Move × Ticket) := [
  (⟨3,2,0,0,0⟩,⟨610,[7, 0, 8, 6, 9, 2, 4, 5, 3, 1, 10],[1, 9, 5, 8, 6, 7, 3, 0, 2, 4, 10]⟩),
  (⟨3,0,0,0,1⟩,⟨926,[4, 5, 2, 7, 9, 11, 10, 3, 0, 1, 8, 6],[8, 9, 2, 7, 0, 1, 11, 3, 10, 4, 6, 5]⟩)]
def path6_271 : List (Audit64.Path (Codec64.parse key6_271).rows) := []
theorem audit6_271 : Quick64.row (Codec64.parse key6_271).rows (cert6_271.map Prod.fst) path6_271 = true := by decide
theorem pass6_271 : test key6_271 keys7 cert6_271 = true := by decide +kernel
theorem row6_271 : ready key6_271 keys7 := bundle _ _ cert6_271 path6_271 audit6_271 pass6_271
def key6_87 : Key := [0, 0, 1, 4, 1, 4, 132, 1, 5, 132, 133, 1, 5, 132, 133, 134, 1, 132, 133, 134, 135, 1, 132, 133, 134, 135, 136, 1, 132, 133, 134, 135, 136, 137, 0, 10, 0, 10, 11, 12, 0, 5, 12, 13, 0, 4, 11, 13]
def cert6_87 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨30,[6, 11, 12, 13, 0, 1, 2, 3, 4, 5, 10, 7, 8, 9],[4, 5, 6, 7, 8, 9, 0, 11, 12, 13, 10, 1, 2, 3]⟩)]
def path6_87 : List (Audit64.Path (Codec64.parse key6_87).rows) := []
theorem audit6_87 : Quick64.row (Codec64.parse key6_87).rows (cert6_87.map Prod.fst) path6_87 = true := by decide
theorem pass6_87 : test key6_87 keys7 cert6_87 = true := by decide +kernel
theorem row6_87 : ready key6_87 keys7 := bundle _ _ cert6_87 path6_87 audit6_87 pass6_87
end Joined64
