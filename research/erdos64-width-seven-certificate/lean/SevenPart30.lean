import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_40 : Key := [0, 0, 0, 5, 0, 6, 1, 7, 1, 4, 1, 4, 135, 0, 4, 5, 1, 5, 1, 11, 135, 136, 1, 135, 136, 0, 6, 7, 14]
def cert6_40 : List (Raw64.Move × Ticket) := [
  (⟨4,768,0,0,0⟩,⟨643,[9, 1, 4, 5, 6, 10, 7, 2, 11, 3, 8, 0],[11, 1, 7, 9, 2, 3, 4, 6, 10, 0, 5, 8]⟩),
  (⟨6,256,48,0,1⟩,⟨711,[8, 3, 9, 12, 7, 11, 2, 1, 10, 0, 6, 4, 5],[9, 7, 6, 1, 11, 12, 10, 4, 0, 2, 8, 5, 3]⟩),
  (⟨5,256,16,0,1⟩,⟨620,[12, 3, 1, 6, 11, 5, 7, 10, 8, 9, 0, 2, 4],[10, 2, 11, 1, 12, 5, 3, 6, 8, 9, 7, 4, 0]⟩),
  (⟨4,256,0,0,1⟩,⟨729,[10, 7, 9, 5, 6, 1, 0, 11, 4, 3, 2, 12, 8],[6, 5, 10, 9, 8, 3, 4, 1, 12, 2, 0, 7, 11]⟩),
  (⟨4,512,0,0,1⟩,⟨903,[5, 6, 1, 12, 10, 8, 4, 11, 2, 9, 0, 7, 3],[10, 2, 8, 12, 6, 0, 1, 11, 5, 9, 4, 7, 3]⟩),
  (⟨12,832,1904,1,0⟩,⟨676,[9, 2, 3, 11, 12, 4, 10, 8, 6, 0, 5, 7, 1],[9, 12, 1, 2, 5, 10, 8, 11, 7, 0, 6, 3, 4]⟩),
  (⟨12,800,1904,1,0⟩,⟨676,[9, 2, 3, 11, 12, 4, 10, 8, 5, 0, 6, 7, 1],[9, 12, 1, 2, 5, 8, 10, 11, 7, 0, 6, 3, 4]⟩),
  (⟨12,1296,1904,1,0⟩,⟨562,[12, 8, 0, 1, 7, 3, 11, 9, 5, 6, 2, 4, 10],[2, 3, 10, 5, 11, 8, 9, 4, 1, 7, 12, 6, 0]⟩),
  (⟨9,1024,368,0,1⟩,⟨1,[11, 9, 0, 3, 5, 6, 12, 1, 2, 10, 7, 8, 4],[2, 7, 8, 3, 12, 4, 5, 10, 11, 1, 9, 0, 6]⟩),
  (⟨8,1024,112,0,1⟩,⟨843,[12, 5, 6, 7, 11, 10, 3, 1, 9, 2, 0, 8, 4],[10, 7, 9, 6, 12, 1, 2, 3, 11, 8, 5, 4, 0]⟩),
  (⟨6,0,1904,0,2⟩,⟨328,[3, 11, 9, 2, 4, 10, 7, 5, 1, 12, 13, 0, 8, 6],[11, 8, 3, 0, 4, 7, 13, 6, 12, 2, 5, 1, 9, 10]⟩),
  (⟨5,0,1904,0,2⟩,⟨328,[3, 11, 9, 2, 4, 10, 7, 6, 1, 12, 13, 0, 8, 5],[11, 8, 3, 0, 4, 13, 7, 6, 12, 2, 5, 1, 9, 10]⟩),
  (⟨4,0,1904,0,2⟩,⟨745,[8, 11, 9, 5, 6, 7, 4, 1, 10, 2, 3, 0, 12, 13],[11, 7, 9, 10, 6, 3, 4, 5, 0, 2, 8, 1, 12, 13]⟩),
  (⟨12,1280,1904,1,1⟩,⟨497,[3, 8, 13, 4, 9, 12, 1, 10, 0, 2, 11, 7, 5, 6],[8, 6, 9, 0, 3, 12, 13, 11, 1, 4, 7, 10, 5, 2]⟩),
  (⟨12,768,1904,1,1⟩,⟨215,[7, 12, 9, 3, 11, 8, 1, 13, 5, 6, 0, 4, 10, 2],[10, 6, 13, 3, 11, 8, 9, 0, 5, 2, 12, 4, 1, 7]⟩),
  (⟨12,576,1904,1,1⟩,⟨743,[5, 2, 4, 10, 8, 1, 3, 11, 13, 0, 12, 6, 9, 7],[9, 5, 1, 6, 2, 0, 11, 13, 4, 12, 3, 7, 10, 8]⟩),
  (⟨12,320,1904,1,1⟩,⟨545,[12, 4, 10, 9, 6, 3, 11, 1, 8, 13, 5, 2, 0, 7],[12, 7, 11, 5, 1, 10, 4, 13, 8, 3, 2, 6, 0, 9]⟩),
  (⟨12,544,1904,1,1⟩,⟨743,[6, 2, 4, 10, 8, 1, 3, 11, 13, 0, 12, 5, 9, 7],[9, 5, 1, 6, 2, 11, 0, 13, 4, 12, 3, 7, 10, 8]⟩),
  (⟨12,288,1904,1,1⟩,⟨545,[12, 4, 10, 9, 5, 3, 11, 1, 8, 13, 6, 2, 0, 7],[12, 7, 11, 5, 1, 4, 10, 13, 8, 3, 2, 6, 0, 9]⟩),
  (⟨12,1040,1904,1,1⟩,⟨196,[7, 2, 5, 6, 8, 1, 13, 3, 11, 9, 12, 4, 10, 0],[13, 5, 1, 7, 11, 2, 3, 0, 4, 9, 12, 8, 10, 6]⟩),
  (⟨12,272,1904,1,1⟩,⟨497,[11, 8, 13, 10, 9, 12, 1, 4, 0, 2, 3, 7, 5, 6],[8, 6, 9, 10, 7, 12, 13, 11, 1, 4, 3, 0, 5, 2]⟩),
  (⟨10,0,1904,0,2⟩,⟨745,[8, 3, 9, 5, 6, 7, 10, 1, 4, 2, 11, 0, 12, 13],[11, 7, 9, 1, 8, 3, 4, 5, 0, 2, 6, 10, 12, 13]⟩),
  (⟨9,0,1904,0,2⟩,⟨261,[7, 1, 3, 11, 4, 10, 5, 6, 0, 9, 12, 13, 2, 8],[8, 1, 12, 2, 4, 6, 7, 0, 13, 9, 5, 3, 10, 11]⟩),
  (⟨8,0,1904,0,2⟩,⟨386,[3, 11, 4, 10, 5, 6, 9, 0, 1, 7, 2, 12, 13, 8],[7, 8, 10, 0, 2, 4, 5, 9, 13, 6, 3, 1, 11, 12]⟩)]
def path6_40 : List (Audit64.Path (Codec64.parse key6_40).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_40 : Quick64.row (Codec64.parse key6_40).rows (cert6_40.map Prod.fst) path6_40 = true := by decide
theorem pass6_40 : test key6_40 keys7 cert6_40 = true := by decide +kernel
theorem row6_40 : ready key6_40 keys7 := bundle _ _ cert6_40 path6_40 audit6_40 pass6_40
def key6_253 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 0, 5, 8, 0, 6, 8, 9, 0, 4, 0, 4, 7, 8, 1, 4, 131, 132, 133, 1, 11, 1, 11]
def cert6_253 : List (Raw64.Move × Ticket) := [
  (⟨3,1024,6,0,1⟩,⟨529,[4, 1, 2, 12, 3, 9, 7, 5, 6, 0, 8, 10, 11],[9, 1, 2, 4, 0, 7, 8, 6, 10, 5, 11, 12, 3]⟩),
  (⟨3,2048,6,0,1⟩,⟨529,[4, 1, 2, 12, 3, 9, 7, 5, 6, 0, 8, 11, 10],[9, 1, 2, 4, 0, 7, 8, 6, 10, 5, 12, 11, 3]⟩),
  (⟨12,2568,3598,1,0⟩,⟨676,[9, 4, 5, 6, 12, 1, 2, 3, 11, 7, 10, 0, 8],[11, 5, 6, 7, 1, 2, 3, 9, 12, 0, 10, 8, 4]⟩),
  (⟨12,1544,3598,1,0⟩,⟨676,[9, 4, 5, 6, 12, 1, 2, 3, 10, 7, 11, 0, 8],[11, 5, 6, 7, 1, 2, 3, 9, 12, 0, 8, 10, 4]⟩),
  (⟨12,14,3598,1,0⟩,⟨562,[12, 3, 7, 8, 0, 5, 6, 9, 10, 11, 4, 1, 2],[4, 11, 12, 1, 10, 5, 6, 2, 3, 7, 8, 9, 0]⟩),
  (⟨10,2048,526,0,1⟩,⟨129,[7, 4, 9, 8, 11, 0, 10, 1, 2, 5, 6, 12, 3],[5, 7, 8, 12, 1, 9, 10, 0, 3, 2, 6, 4, 11]⟩),
  (⟨3,0,3598,0,2⟩,⟨386,[5, 6, 1, 2, 10, 11, 9, 7, 8, 0, 4, 12, 13, 3],[9, 2, 3, 13, 10, 0, 1, 7, 8, 6, 4, 5, 11, 12]⟩),
  (⟨2,0,3598,0,2⟩,⟨745,[3, 5, 9, 10, 11, 0, 2, 8, 1, 4, 6, 7, 12, 13],[5, 8, 6, 0, 9, 1, 10, 11, 7, 2, 3, 4, 12, 13]⟩),
  (⟨1,0,3598,0,2⟩,⟨745,[3, 6, 9, 10, 11, 0, 1, 8, 2, 4, 5, 7, 12, 13],[5, 6, 8, 0, 9, 10, 1, 11, 7, 2, 3, 4, 12, 13]⟩),
  (⟨12,2560,3598,1,1⟩,⟨743,[10, 4, 1, 2, 3, 8, 5, 6, 13, 7, 12, 11, 9, 0],[13, 2, 3, 4, 1, 6, 7, 9, 5, 12, 0, 11, 10, 8]⟩),
  (⟨12,1536,3598,1,1⟩,⟨743,[11, 4, 1, 2, 3, 8, 5, 6, 13, 7, 12, 10, 9, 0],[13, 2, 3, 4, 1, 6, 7, 9, 5, 12, 11, 0, 10, 8]⟩),
  (⟨12,2056,3598,1,1⟩,⟨545,[12, 1, 2, 9, 11, 5, 6, 8, 3, 13, 10, 4, 7, 0],[13, 1, 2, 8, 11, 5, 6, 12, 7, 3, 10, 4, 0, 9]⟩),
  (⟨12,1032,3598,1,1⟩,⟨545,[12, 1, 2, 9, 10, 5, 6, 8, 3, 13, 11, 4, 7, 0],[13, 1, 2, 8, 11, 5, 6, 12, 7, 3, 4, 10, 0, 9]⟩),
  (⟨12,520,3598,1,1⟩,⟨215,[0, 12, 9, 5, 6, 3, 8, 13, 10, 11, 7, 1, 2, 4],[0, 11, 12, 5, 13, 3, 4, 10, 6, 2, 8, 9, 1, 7]⟩),
  (⟨12,12,3598,1,1⟩,⟨497,[5, 3, 13, 1, 9, 12, 8, 2, 7, 4, 6, 0, 10, 11],[11, 3, 7, 1, 9, 0, 10, 8, 6, 4, 12, 13, 5, 2]⟩),
  (⟨12,10,3598,1,1⟩,⟨497,[6, 3, 13, 2, 9, 12, 8, 1, 7, 4, 5, 0, 10, 11],[11, 7, 3, 1, 9, 10, 0, 8, 6, 4, 12, 13, 5, 2]⟩),
  (⟨12,6,3598,1,1⟩,⟨196,[0, 4, 10, 11, 3, 8, 13, 5, 6, 9, 12, 1, 2, 7],[0, 11, 12, 4, 1, 7, 8, 13, 5, 9, 2, 3, 10, 6]⟩),
  (⟨11,0,3598,0,2⟩,⟨328,[5, 6, 9, 4, 1, 2, 0, 10, 8, 12, 13, 7, 3, 11],[6, 4, 5, 12, 3, 0, 1, 11, 8, 2, 7, 13, 9, 10]⟩),
  (⟨10,0,3598,0,2⟩,⟨328,[5, 6, 9, 4, 1, 2, 0, 11, 8, 12, 13, 7, 3, 10],[6, 4, 5, 12, 3, 0, 1, 11, 8, 2, 13, 7, 9, 10]⟩),
  (⟨9,0,3598,0,2⟩,⟨261,[0, 8, 5, 6, 1, 2, 10, 11, 7, 9, 12, 13, 4, 3],[0, 4, 5, 13, 12, 2, 3, 8, 1, 9, 6, 7, 10, 11]⟩)]
def path6_253 : List (Audit64.Path (Codec64.parse key6_253).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_253 : Quick64.row (Codec64.parse key6_253).rows (cert6_253.map Prod.fst) path6_253 = true := by decide
theorem pass6_253 : test key6_253 keys7 cert6_253 = true := by decide +kernel
theorem row6_253 : ready key6_253 keys7 := bundle _ _ cert6_253 path6_253 audit6_253 pass6_253
def key6_52 : Key := [0, 0, 1, 0, 1, 5, 0, 4, 5, 6, 0, 7, 1, 7, 134, 1, 10, 134, 137, 1, 4, 1, 134, 137, 138, 1, 4, 10, 134, 137, 138, 140, 0, 5, 7, 14]
def cert6_52 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨799,[2, 13, 0, 4, 8, 1, 6, 5, 11, 7, 10, 9, 3, 12],[2, 5, 0, 12, 3, 7, 6, 9, 4, 11, 10, 8, 13, 1]⟩)]
def path6_52 : List (Audit64.Path (Codec64.parse key6_52).rows) := [⟨⟨11,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_52 : Quick64.row (Codec64.parse key6_52).rows (cert6_52.map Prod.fst) path6_52 = true := by decide
theorem pass6_52 : test key6_52 keys7 cert6_52 = true := by decide +kernel
theorem row6_52 : ready key6_52 keys7 := bundle _ _ cert6_52 path6_52 audit6_52 pass6_52
def key6_247 : Key := [0, 1, 1, 131, 1, 0, 1, 8, 131, 132, 0, 4, 8, 0, 5, 6, 8, 1, 0, 7, 9, 1, 4, 131, 132, 135, 1, 4, 131, 132, 135, 140, 0, 10, 12, 13]
def cert6_247 : List (Raw64.Move × Ticket) := [
  (⟨5,8,0,0,0⟩,⟨116,[9, 4, 8, 0, 10, 11, 6, 1, 2, 12, 3, 7, 5],[3, 7, 8, 10, 1, 12, 6, 11, 2, 0, 4, 5, 9]⟩),
  (⟨5,0,0,0,1⟩,⟨89,[0, 7, 4, 6, 1, 2, 10, 11, 3, 5, 12, 9, 8, 13],[0, 4, 5, 8, 2, 9, 3, 1, 12, 11, 6, 7, 10, 13]⟩)]
def path6_247 : List (Audit64.Path (Codec64.parse key6_247).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_247 : Quick64.row (Codec64.parse key6_247).rows (cert6_247.map Prod.fst) path6_247 = true := by decide
theorem pass6_247 : test key6_247 keys7 cert6_247 = true := by decide +kernel
theorem row6_247 : ready key6_247 keys7 := bundle _ _ cert6_247 path6_247 audit6_247 pass6_247
def key6_60 : Key := [0, 0, 1, 0, 5, 0, 5, 7, 1, 4, 5, 132, 0, 4, 6, 8, 0, 4, 7, 1, 11, 132]
def cert6_60 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨362,[3, 4, 2, 8, 9, 5, 0, 1, 6, 7],[6, 7, 2, 0, 1, 5, 8, 9, 3, 4]⟩)]
def path6_60 : List (Audit64.Path (Codec64.parse key6_60).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_60 : Quick64.row (Codec64.parse key6_60).rows (cert6_60.map Prod.fst) path6_60 = true := by decide
theorem pass6_60 : test key6_60 keys7 cert6_60 = true := by decide +kernel
theorem row6_60 : ready key6_60 keys7 := bundle _ _ cert6_60 path6_60 audit6_60 pass6_60
def key6_312 : Key := [1, 0, 0, 4, 5, 1, 130, 1, 130, 133, 0, 4, 0, 5, 7, 8, 0, 5, 6, 1, 9, 0, 9, 11, 12]
def cert6_312 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨630,[10, 1, 9, 8, 5, 0, 7, 2, 6, 3, 4],[5, 1, 7, 9, 10, 4, 8, 6, 3, 2, 0]⟩)]
def path6_312 : List (Audit64.Path (Codec64.parse key6_312).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_312 : Quick64.row (Codec64.parse key6_312).rows (cert6_312.map Prod.fst) path6_312 = true := by decide
theorem pass6_312 : test key6_312 keys7 cert6_312 = true := by decide +kernel
theorem row6_312 : ready key6_312 keys7 := bundle _ _ cert6_312 path6_312 audit6_312 pass6_312
def key6_233 : Key := [0, 1, 1, 131, 0, 0, 5, 6, 0, 4, 8, 0, 4, 9, 1, 131, 132, 1, 7, 10, 131, 132, 137, 1, 7, 131, 132, 137, 138, 0, 4, 7, 11]
def cert6_233 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨498,[4, 11, 7, 1, 2, 3, 0, 8, 10, 9, 6, 5],[6, 3, 4, 5, 0, 11, 10, 2, 7, 9, 8, 1]⟩)]
def path6_233 : List (Audit64.Path (Codec64.parse key6_233).rows) := []
theorem audit6_233 : Quick64.row (Codec64.parse key6_233).rows (cert6_233.map Prod.fst) path6_233 = true := by decide
theorem pass6_233 : test key6_233 keys7 cert6_233 = true := by decide +kernel
theorem row6_233 : ready key6_233 keys7 := bundle _ _ cert6_233 path6_233 audit6_233 pass6_233
end Joined64
