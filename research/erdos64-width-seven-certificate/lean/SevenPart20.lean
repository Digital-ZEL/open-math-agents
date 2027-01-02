import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_227 : Key := [0, 1, 1, 1, 132, 0, 0, 6, 0, 7, 9, 1, 8, 0, 8, 9, 10, 1, 4, 133, 1, 4, 133, 139, 0, 4, 5, 8]
def cert6_227 : List (Raw64.Move × Ticket) := [
  (⟨1,12,0,0,0⟩,⟨787,[7, 2, 6, 1, 5, 9, 10, 0, 3, 4, 11, 8],[7, 3, 1, 8, 9, 4, 2, 0, 11, 5, 6, 10]⟩),
  (⟨7,512,14,0,1⟩,⟨434,[4, 1, 7, 5, 6, 11, 2, 3, 0, 9, 10, 12, 8],[8, 1, 6, 7, 0, 3, 4, 2, 12, 9, 10, 5, 11]⟩),
  (⟨7,1024,14,0,1⟩,⟨434,[4, 1, 7, 5, 6, 11, 2, 3, 0, 10, 9, 12, 8],[8, 1, 6, 7, 0, 3, 4, 2, 12, 10, 9, 5, 11]⟩),
  (⟨3,128,6,0,1⟩,⟨442,[8, 12, 4, 5, 6, 1, 9, 10, 11, 3, 0, 2, 7],[10, 5, 11, 9, 2, 3, 4, 12, 0, 6, 7, 8, 1]⟩),
  (⟨2,128,2,0,1⟩,⟨533,[2, 9, 10, 12, 8, 11, 4, 5, 7, 6, 3, 0, 1],[11, 12, 0, 10, 6, 7, 9, 8, 4, 1, 2, 5, 3]⟩),
  (⟨1,4,0,0,1⟩,⟨930,[3, 2, 7, 12, 8, 0, 5, 6, 1, 9, 10, 4, 11],[5, 8, 1, 0, 11, 6, 7, 2, 4, 9, 10, 12, 3]⟩),
  (⟨1,8,0,0,1⟩,⟨161,[0, 8, 3, 9, 10, 7, 12, 11, 1, 6, 4, 5, 2],[0, 8, 12, 2, 10, 11, 9, 5, 1, 3, 4, 7, 6]⟩),
  (⟨12,140,1678,1,0⟩,⟨562,[12, 7, 0, 4, 11, 5, 6, 1, 9, 10, 8, 2, 3],[2, 7, 11, 12, 3, 5, 6, 1, 10, 8, 9, 4, 0]⟩),
  (⟨12,1154,1678,1,0⟩,⟨676,[1, 8, 5, 6, 12, 2, 3, 7, 10, 0, 9, 11, 4],[9, 0, 5, 6, 12, 2, 3, 7, 1, 10, 8, 11, 4]⟩),
  (⟨12,642,1678,1,0⟩,⟨676,[1, 8, 5, 6, 12, 2, 3, 7, 9, 0, 10, 11, 4],[9, 0, 5, 6, 12, 2, 3, 7, 1, 8, 10, 11, 4]⟩),
  (⟨7,0,1678,0,2⟩,⟨386,[5, 6, 2, 3, 9, 10, 1, 0, 4, 11, 8, 12, 13, 7],[7, 6, 2, 3, 8, 0, 1, 13, 10, 4, 5, 9, 11, 12]⟩),
  (⟨3,0,1678,0,2⟩,⟨745,[7, 5, 1, 9, 10, 11, 3, 4, 2, 8, 6, 0, 12, 13],[11, 2, 8, 6, 7, 1, 10, 0, 9, 3, 4, 5, 12, 13]⟩),
  (⟨2,0,1678,0,2⟩,⟨745,[7, 6, 1, 9, 10, 11, 2, 4, 3, 8, 5, 0, 12, 13],[11, 2, 6, 8, 7, 10, 1, 0, 9, 3, 4, 5, 12, 13]⟩),
  (⟨1,0,1678,0,2⟩,⟨261,[11, 4, 5, 6, 2, 3, 9, 10, 0, 1, 12, 13, 8, 7],[8, 9, 4, 5, 1, 2, 3, 13, 12, 6, 7, 0, 10, 11]⟩),
  (⟨12,1152,1678,1,1⟩,⟨545,[12, 2, 3, 1, 10, 5, 6, 4, 7, 13, 9, 8, 0, 11],[12, 3, 1, 2, 7, 5, 6, 8, 11, 10, 4, 13, 0, 9]⟩),
  (⟨12,640,1678,1,1⟩,⟨545,[12, 2, 3, 1, 9, 5, 6, 4, 7, 13, 10, 8, 0, 11],[12, 3, 1, 2, 7, 5, 6, 8, 11, 4, 10, 13, 0, 9]⟩),
  (⟨12,136,1678,1,1⟩,⟨497,[5, 7, 13, 2, 1, 12, 4, 3, 0, 8, 6, 11, 9, 10],[8, 4, 3, 7, 6, 0, 10, 1, 9, 12, 13, 11, 5, 2]⟩),
  (⟨12,132,1678,1,1⟩,⟨497,[6, 7, 13, 3, 1, 12, 4, 2, 0, 8, 5, 11, 9, 10],[8, 4, 7, 3, 6, 10, 0, 1, 9, 12, 13, 11, 5, 2]⟩),
  (⟨12,12,1678,1,1⟩,⟨196,[11, 8, 9, 10, 7, 4, 13, 5, 6, 1, 12, 2, 3, 0],[13, 9, 11, 12, 5, 7, 8, 4, 1, 2, 3, 0, 10, 6]⟩),
  (⟨12,1026,1678,1,1⟩,⟨743,[9, 8, 2, 3, 7, 4, 5, 6, 13, 0, 12, 10, 1, 11],[9, 12, 2, 3, 5, 6, 7, 4, 1, 0, 11, 13, 10, 8]⟩),
  (⟨12,514,1678,1,1⟩,⟨743,[10, 8, 2, 3, 7, 4, 5, 6, 13, 0, 12, 9, 1, 11],[9, 12, 2, 3, 5, 6, 7, 4, 1, 11, 0, 13, 10, 8]⟩),
  (⟨12,130,1678,1,1⟩,⟨215,[11, 12, 1, 5, 6, 7, 4, 13, 9, 10, 0, 2, 3, 8],[10, 2, 11, 12, 6, 3, 4, 5, 13, 8, 9, 0, 1, 7]⟩),
  (⟨10,0,1678,0,2⟩,⟨328,[5, 6, 1, 8, 2, 3, 11, 9, 4, 12, 13, 0, 7, 10],[11, 2, 4, 5, 8, 0, 1, 12, 3, 7, 13, 6, 9, 10]⟩),
  (⟨9,0,1678,0,2⟩,⟨328,[5, 6, 1, 8, 2, 3, 11, 10, 4, 12, 13, 0, 7, 9],[11, 2, 4, 5, 8, 0, 1, 12, 3, 13, 7, 6, 9, 10]⟩)]
def path6_227 : List (Audit64.Path (Codec64.parse key6_227).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_227 : Quick64.row (Codec64.parse key6_227).rows (cert6_227.map Prod.fst) path6_227 = true := by decide
theorem pass6_227 : test key6_227 keys7 cert6_227 = true := by decide +kernel
theorem row6_227 : ready key6_227 keys7 := bundle _ _ cert6_227 path6_227 audit6_227 pass6_227
def key6_266 : Key := [0, 1, 4, 0, 0, 1, 7, 1, 6, 0, 6, 7, 0, 4, 7, 10, 1, 131, 0, 4, 6, 12]
def cert6_266 : List (Raw64.Move × Ticket) := [
  (⟨4,256,2,0,1⟩,⟨819,[10, 8, 5, 3, 0, 2, 9, 6, 1, 7, 4],[4, 8, 5, 3, 10, 2, 7, 9, 1, 6, 0]⟩),
  (⟨1,32,0,0,1⟩,⟨110,[2, 0, 10, 3, 7, 4, 6, 9, 8, 1, 5],[1, 9, 0, 3, 5, 10, 6, 4, 8, 7, 2]⟩),
  (⟨5,0,306,0,2⟩,⟨583,[5, 10, 11, 8, 1, 7, 3, 9, 6, 0, 2, 4],[9, 4, 10, 6, 11, 0, 8, 5, 3, 7, 1, 2]⟩),
  (⟨4,0,306,0,2⟩,⟨68,[0, 2, 9, 1, 5, 6, 7, 4, 10, 11, 3, 8],[0, 3, 1, 10, 7, 4, 5, 6, 11, 2, 8, 9]⟩),
  (⟨1,0,306,0,2⟩,⟨583,[1, 10, 11, 8, 5, 6, 3, 9, 7, 2, 0, 4],[10, 0, 9, 6, 11, 4, 5, 8, 3, 7, 1, 2]⟩),
  (⟨8,0,306,0,2⟩,⟨185,[3, 9, 1, 5, 8, 10, 11, 6, 7, 0, 2, 4],[9, 2, 10, 0, 11, 3, 7, 8, 4, 1, 5, 6]⟩),
  (⟨10,256,306,1,2⟩,⟨341,[6, 7, 11, 12, 10, 4, 8, 3, 9, 1, 5, 0, 2],[11, 9, 12, 7, 5, 10, 0, 1, 6, 8, 4, 2, 3]⟩),
  (⟨10,32,306,1,2⟩,⟨543,[7, 5, 8, 4, 2, 10, 0, 6, 9, 11, 12, 1, 3],[6, 11, 4, 12, 3, 1, 7, 0, 2, 8, 5, 9, 10]⟩),
  (⟨10,16,306,1,2⟩,⟨281,[9, 0, 2, 10, 3, 6, 7, 8, 11, 12, 4, 1, 5],[1, 11, 2, 4, 10, 12, 5, 6, 7, 0, 3, 8, 9]⟩),
  (⟨10,2,306,1,2⟩,⟨543,[6, 1, 8, 4, 0, 10, 2, 7, 9, 11, 12, 5, 3],[4, 1, 6, 12, 3, 11, 0, 7, 2, 8, 5, 9, 10]⟩),
  (⟨10,0,306,1,3⟩,⟨654,[4, 6, 7, 9, 1, 5, 0, 2, 11, 12, 13, 8, 10, 3],[6, 4, 7, 13, 0, 5, 1, 2, 11, 3, 12, 8, 9, 10]⟩)]
def path6_266 : List (Audit64.Path (Codec64.parse key6_266).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_266 : Quick64.row (Codec64.parse key6_266).rows (cert6_266.map Prod.fst) path6_266 = true := by decide
theorem pass6_266 : test key6_266 keys7 cert6_266 = true := by decide +kernel
theorem row6_266 : ready key6_266 keys7 := bundle _ _ cert6_266 path6_266 audit6_266 pass6_266
def key6_252 : Key := [0, 1, 1, 131, 1, 4, 131, 132, 1, 0, 1, 9, 0, 5, 6, 0, 4, 0, 4, 9, 11, 0, 8, 9, 10, 1, 12, 131, 132, 133, 136, 1, 12, 131, 132, 133, 136, 141]
def cert6_252 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨590,[6, 3, 1, 2, 0, 5, 9, 4, 8, 10, 11, 12, 7],[4, 2, 3, 1, 7, 5, 0, 12, 8, 6, 9, 10, 11]⟩),
  (⟨6,4,0,0,0⟩,⟨108,[10, 0, 8, 3, 9, 1, 11, 12, 5, 4, 6, 2, 7],[1, 5, 11, 3, 9, 8, 10, 12, 2, 4, 0, 6, 7]⟩),
  (⟨6,2,0,0,0⟩,⟨108,[10, 0, 8, 3, 9, 2, 11, 12, 5, 4, 6, 1, 7],[1, 11, 5, 3, 9, 8, 10, 12, 2, 4, 0, 6, 7]⟩),
  (⟨6,0,0,0,1⟩,⟨925,[1, 2, 7, 4, 13, 8, 3, 5, 6, 10, 11, 12, 9, 0],[13, 0, 1, 6, 3, 7, 8, 2, 5, 12, 9, 10, 11, 4]⟩)]
def path6_252 : List (Audit64.Path (Codec64.parse key6_252).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_252 : Quick64.row (Codec64.parse key6_252).rows (cert6_252.map Prod.fst) path6_252 = true := by decide
theorem pass6_252 : test key6_252 keys7 cert6_252 = true := by decide +kernel
theorem row6_252 : ready key6_252 keys7 := bundle _ _ cert6_252 path6_252 audit6_252 pass6_252
def key6_436 : Key := [1, 1, 130, 1, 0, 1, 130, 1, 130, 134, 0, 8, 9, 0, 6, 7, 0, 4, 7, 0, 6, 10, 11, 0, 5, 7, 12]
def cert6_436 : List (Raw64.Move × Ticket) := [
  (⟨2,2,0,0,0⟩,⟨569,[8, 0, 6, 9, 2, 4, 5, 10, 1, 3, 7],[1, 8, 4, 9, 5, 6, 2, 10, 0, 3, 7]⟩),
  (⟨2,1,0,0,0⟩,⟨117,[7, 10, 0, 9, 2, 1, 8, 4, 5, 3, 6],[2, 5, 4, 9, 7, 8, 10, 0, 6, 3, 1]⟩),
  (⟨2,0,0,0,1⟩,⟨520,[8, 4, 5, 3, 7, 1, 10, 0, 9, 11, 2, 6],[7, 5, 10, 3, 1, 2, 11, 4, 0, 8, 6, 9]⟩)]
def path6_436 : List (Audit64.Path (Codec64.parse key6_436).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_436 : Quick64.row (Codec64.parse key6_436).rows (cert6_436.map Prod.fst) path6_436 = true := by decide
theorem pass6_436 : test key6_436 keys7 cert6_436 = true := by decide +kernel
theorem row6_436 : ready key6_436 keys7 := bundle _ _ cert6_436 path6_436 audit6_436 pass6_436
def key6_193 : Key := [0, 1, 0, 1, 1, 133, 0, 5, 6, 1, 4, 134, 0, 4, 9, 0, 4, 6, 8, 0, 7, 11, 1, 6, 13, 134]
def cert6_193 : List (Raw64.Move × Ticket) := [
  (⟨10,8,0,0,0⟩,⟨148,[2, 0, 1, 4, 10, 6, 9, 5, 3, 7, 8],[1, 2, 0, 8, 3, 7, 5, 9, 10, 6, 4]⟩),
  (⟨10,0,0,0,1⟩,⟨492,[0, 11, 3, 10, 5, 4, 1, 8, 2, 6, 7, 9],[0, 6, 8, 2, 5, 4, 9, 10, 7, 11, 3, 1]⟩)]
def path6_193 : List (Audit64.Path (Codec64.parse key6_193).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_193 : Quick64.row (Codec64.parse key6_193).rows (cert6_193.map Prod.fst) path6_193 = true := by decide
theorem pass6_193 : test key6_193 keys7 cert6_193 = true := by decide +kernel
theorem row6_193 : ready key6_193 keys7 := bundle _ _ cert6_193 path6_193 audit6_193 pass6_193
def key6_9 : Key := [0, 0, 0, 1, 1, 4, 1, 134, 1, 5, 134, 135, 1, 5, 134, 135, 136, 0, 5, 8, 0, 6, 9, 12, 1, 6, 134, 135, 136, 137, 0, 4, 6, 7, 1, 4]
def cert6_9 : List (Raw64.Move × Ticket) := [
  (⟨4,4096,0,0,0⟩,⟨486,[9, 10, 12, 8, 1, 3, 11, 0, 2, 4, 6, 7, 5],[7, 4, 8, 5, 9, 12, 10, 11, 3, 0, 1, 6, 2]⟩),
  (⟨4,0,0,0,1⟩,⟨739,[10, 8, 5, 12, 0, 11, 1, 4, 3, 6, 7, 2, 13, 9],[4, 6, 11, 8, 7, 2, 9, 10, 1, 13, 0, 5, 3, 12]⟩)]
def path6_9 : List (Audit64.Path (Codec64.parse key6_9).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_9 : Quick64.row (Codec64.parse key6_9).rows (cert6_9.map Prod.fst) path6_9 = true := by decide
theorem pass6_9 : test key6_9 keys7 cert6_9 = true := by decide +kernel
theorem row6_9 : ready key6_9 keys7 := bundle _ _ cert6_9 path6_9 audit6_9 pass6_9
def key6_170 : Key := [0, 0, 4, 1, 1, 0, 5, 1, 133, 0, 5, 7, 8, 1, 8, 133, 135, 0, 6, 7, 0, 4, 9, 12, 1, 4, 135, 137]
def cert6_170 : List (Raw64.Move × Ticket) := [
  (⟨3,1024,0,0,0⟩,⟨561,[3, 10, 9, 8, 4, 1, 7, 5, 2, 6, 0],[10, 5, 8, 0, 4, 7, 9, 6, 3, 2, 1]⟩),
  (⟨3,0,0,0,1⟩,⟨622,[7, 9, 1, 2, 6, 11, 8, 4, 10, 5, 3, 0],[11, 2, 3, 10, 7, 9, 4, 0, 6, 1, 8, 5]⟩)]
def path6_170 : List (Audit64.Path (Codec64.parse key6_170).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_170 : Quick64.row (Codec64.parse key6_170).rows (cert6_170.map Prod.fst) path6_170 = true := by decide
theorem pass6_170 : test key6_170 keys7 cert6_170 = true := by decide +kernel
theorem row6_170 : ready key6_170 keys7 := bundle _ _ cert6_170 path6_170 audit6_170 pass6_170
def key6_431 : Key := [1, 1, 130, 0, 5, 0, 4, 0, 0, 6, 7, 8, 1, 7, 130, 131, 1, 6, 130, 131, 136, 1, 1, 0, 8, 10, 11, 0, 8, 12, 13]
def cert6_431 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨765,[7, 2, 1, 6, 0, 4, 10, 11, 8, 9, 12, 5, 3],[4, 2, 1, 12, 5, 11, 3, 0, 8, 9, 6, 7, 10]⟩)]
def path6_431 : List (Audit64.Path (Codec64.parse key6_431).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_431 : Quick64.row (Codec64.parse key6_431).rows (cert6_431.map Prod.fst) path6_431 = true := by decide
theorem pass6_431 : test key6_431 keys7 cert6_431 = true := by decide +kernel
theorem row6_431 : ready key6_431 keys7 := bundle _ _ cert6_431 path6_431 audit6_431 pass6_431
def key6_285 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 1, 131, 132, 133, 0, 7, 0, 7, 8, 1, 131, 132, 133, 135, 0, 11, 12, 0, 10, 13, 1, 14, 131, 132, 133, 135, 138, 0, 4, 9, 10]
def cert6_285 : List (Raw64.Move × Ticket) := [
  (⟨3,16,0,0,0⟩,⟨719,[5, 7, 4, 6, 11, 0, 8, 12, 10, 1, 2, 9, 3],[5, 9, 10, 12, 2, 0, 3, 1, 6, 11, 8, 4, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨893,[8, 5, 7, 12, 4, 3, 0, 11, 1, 2, 6, 10, 13, 9],[6, 8, 9, 5, 4, 1, 10, 2, 0, 13, 11, 7, 3, 12]⟩)]
def path6_285 : List (Audit64.Path (Codec64.parse key6_285).rows) := []
theorem audit6_285 : Quick64.row (Codec64.parse key6_285).rows (cert6_285.map Prod.fst) path6_285 = true := by decide
theorem pass6_285 : test key6_285 keys7 cert6_285 = true := by decide +kernel
theorem row6_285 : ready key6_285 keys7 := bundle _ _ cert6_285 path6_285 audit6_285 pass6_285
def key6_108 : Key := [0, 0, 1, 5, 1, 5, 132, 1, 4, 132, 133, 1, 4, 132, 133, 134, 1, 132, 133, 134, 135, 1, 132, 133, 134, 135, 136, 1, 132, 133, 134, 135, 136, 137, 0, 10, 0, 10, 11, 12, 0, 4, 11, 13, 0, 5, 12, 13]
def cert6_108 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨28,[6, 11, 12, 13, 0, 1, 2, 3, 4, 5, 10, 7, 8, 9],[4, 5, 6, 7, 8, 9, 0, 11, 12, 13, 10, 1, 2, 3]⟩)]
def path6_108 : List (Audit64.Path (Codec64.parse key6_108).rows) := []
theorem audit6_108 : Quick64.row (Codec64.parse key6_108).rows (cert6_108.map Prod.fst) path6_108 = true := by decide
theorem pass6_108 : test key6_108 keys7 cert6_108 = true := by decide +kernel
theorem row6_108 : ready key6_108 keys7 := bundle _ _ cert6_108 path6_108 audit6_108 pass6_108
end Joined64
