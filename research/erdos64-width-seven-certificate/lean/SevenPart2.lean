import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_50 : Key := [0, 0, 0, 5, 1, 6, 1, 6, 1, 5, 1, 1, 1, 137, 0, 4, 5, 10, 0, 4, 11, 0, 4, 12, 14]
def cert6_50 : List (Raw64.Move × Ticket) := [
  (⟨6,384,56,0,0⟩,⟨385,[10, 11, 7, 8, 3, 4, 6, 1, 9, 0, 2, 5],[9, 7, 10, 4, 5, 11, 6, 2, 3, 8, 0, 1]⟩),
  (⟨5,384,24,0,0⟩,⟨912,[7, 8, 9, 6, 2, 0, 10, 11, 1, 3, 4, 5],[5, 8, 4, 9, 10, 11, 3, 0, 1, 2, 6, 7]⟩),
  (⟨3,80,0,0,0⟩,⟨713,[5, 9, 4, 7, 8, 1, 0, 6, 2, 3, 10, 11],[6, 5, 8, 9, 2, 0, 7, 3, 4, 1, 10, 11]⟩),
  (⟨6,256,56,0,1⟩,⟨635,[7, 11, 6, 3, 4, 10, 9, 1, 12, 5, 0, 8, 2],[10, 7, 12, 3, 4, 9, 2, 0, 11, 6, 5, 1, 8]⟩),
  (⟨6,128,56,0,1⟩,⟨635,[8, 10, 6, 3, 4, 11, 9, 1, 12, 5, 0, 7, 2],[10, 7, 12, 3, 4, 9, 2, 11, 0, 6, 1, 5, 8]⟩),
  (⟨5,256,24,0,1⟩,⟨519,[11, 3, 4, 0, 1, 10, 7, 5, 6, 2, 9, 12, 8],[3, 4, 9, 1, 2, 7, 8, 6, 12, 10, 5, 0, 11]⟩),
  (⟨5,128,24,0,1⟩,⟨519,[10, 3, 4, 0, 1, 11, 8, 5, 6, 2, 9, 12, 7],[3, 4, 9, 1, 2, 7, 8, 12, 6, 10, 0, 5, 11]⟩),
  (⟨4,64,8,0,1⟩,⟨703,[12, 1, 6, 2, 0, 10, 11, 5, 4, 9, 3, 7, 8],[4, 1, 3, 10, 8, 7, 2, 11, 12, 9, 5, 6, 0]⟩),
  (⟨3,16,0,0,1⟩,⟨299,[0, 10, 11, 9, 5, 6, 3, 1, 2, 12, 7, 8, 4],[0, 7, 8, 6, 12, 4, 5, 10, 11, 3, 1, 2, 9]⟩),
  (⟨3,64,0,0,1⟩,⟨384,[10, 11, 7, 8, 6, 5, 1, 9, 12, 0, 2, 4, 3],[9, 6, 10, 12, 11, 5, 4, 2, 3, 7, 0, 1, 8]⟩),
  (⟨12,448,504,1,0⟩,⟨562,[12, 6, 2, 9, 1, 10, 11, 5, 3, 4, 0, 7, 8],[10, 4, 2, 8, 9, 7, 1, 11, 12, 3, 5, 6, 0]⟩),
  (⟨12,112,504,1,0⟩,⟨676,[5, 0, 10, 11, 12, 7, 8, 6, 4, 2, 3, 1, 9],[1, 11, 9, 10, 8, 0, 7, 5, 6, 12, 2, 3, 4]⟩),
  (⟨12,104,504,1,0⟩,⟨676,[5, 0, 10, 11, 12, 7, 8, 6, 3, 2, 4, 1, 9],[1, 11, 9, 8, 10, 0, 7, 5, 6, 12, 2, 3, 4]⟩),
  (⟨7,0,504,0,2⟩,⟨745,[6, 11, 5, 3, 4, 1, 7, 9, 8, 0, 10, 2, 12, 13],[9, 5, 11, 3, 4, 2, 0, 6, 8, 7, 10, 1, 12, 13]⟩),
  (⟨6,0,504,0,2⟩,⟨386,[10, 11, 7, 8, 3, 4, 5, 2, 9, 1, 0, 12, 13, 6],[10, 9, 7, 4, 5, 6, 13, 2, 3, 8, 0, 1, 11, 12]⟩),
  (⟨5,0,504,0,2⟩,⟨261,[1, 9, 10, 11, 7, 8, 3, 4, 2, 5, 12, 13, 0, 6],[12, 0, 8, 6, 7, 9, 13, 4, 5, 1, 2, 3, 10, 11]⟩),
  (⟨4,0,504,0,2⟩,⟨328,[10, 11, 5, 0, 7, 8, 1, 3, 9, 12, 13, 2, 6, 4],[3, 6, 11, 7, 13, 2, 12, 4, 5, 8, 0, 1, 9, 10]⟩),
  (⟨3,0,504,0,2⟩,⟨328,[10, 11, 5, 0, 7, 8, 1, 4, 9, 12, 13, 2, 6, 3],[3, 6, 11, 13, 7, 2, 12, 4, 5, 8, 0, 1, 9, 10]⟩),
  (⟨12,384,504,1,1⟩,⟨196,[1, 0, 3, 4, 6, 9, 13, 10, 11, 5, 12, 7, 8, 2],[1, 0, 13, 2, 3, 9, 4, 11, 12, 5, 7, 8, 10, 6]⟩),
  (⟨12,320,504,1,1⟩,⟨497,[10, 6, 13, 7, 5, 12, 9, 8, 2, 0, 11, 1, 3, 4],[9, 11, 8, 12, 13, 4, 1, 3, 7, 6, 0, 10, 5, 2]⟩),
  (⟨12,192,504,1,1⟩,⟨497,[11, 6, 13, 8, 5, 12, 9, 7, 2, 0, 10, 1, 3, 4],[9, 11, 8, 12, 13, 4, 1, 7, 3, 6, 10, 0, 5, 2]⟩),
  (⟨12,96,504,1,1⟩,⟨215,[1, 12, 5, 10, 11, 6, 9, 13, 3, 4, 2, 7, 8, 0],[13, 0, 10, 8, 9, 2, 5, 11, 12, 6, 3, 4, 1, 7]⟩),
  (⟨12,80,504,1,1⟩,⟨545,[12, 7, 8, 5, 4, 10, 11, 9, 6, 13, 3, 0, 2, 1],[11, 13, 12, 10, 4, 3, 8, 1, 2, 7, 5, 6, 0, 9]⟩),
  (⟨12,48,504,1,1⟩,⟨743,[3, 0, 7, 8, 6, 9, 10, 11, 13, 2, 12, 4, 5, 1],[1, 13, 9, 0, 11, 12, 4, 2, 3, 5, 6, 7, 10, 8]⟩),
  (⟨12,72,504,1,1⟩,⟨545,[12, 7, 8, 5, 3, 10, 11, 9, 6, 13, 4, 0, 2, 1],[11, 13, 12, 4, 10, 3, 8, 1, 2, 7, 5, 6, 0, 9]⟩),
  (⟨12,40,504,1,1⟩,⟨743,[4, 0, 7, 8, 6, 9, 10, 11, 13, 2, 12, 3, 5, 1],[1, 13, 9, 11, 0, 12, 4, 2, 3, 5, 6, 7, 10, 8]⟩),
  (⟨8,0,504,0,2⟩,⟨745,[6, 10, 5, 3, 4, 1, 8, 9, 7, 0, 11, 2, 12, 13],[9, 5, 11, 3, 4, 2, 0, 8, 6, 7, 1, 10, 12, 13]⟩)]
def path6_50 : List (Audit64.Path (Codec64.parse key6_50).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_50 : Quick64.row (Codec64.parse key6_50).rows (cert6_50.map Prod.fst) path6_50 = true := by decide
theorem pass6_50 : test key6_50 keys7 cert6_50 = true := by decide +kernel
theorem row6_50 : ready key6_50 keys7 := bundle _ _ cert6_50 path6_50 audit6_50 pass6_50
def key6_88 : Key := [0, 0, 1, 4, 1, 5, 132, 0, 0, 4, 5, 1, 9, 132, 133, 1, 132, 133, 136, 1, 8, 132, 0, 4, 12, 0, 5, 8, 11, 1, 13, 132, 1, 8]
def cert6_88 : List (Raw64.Move × Ticket) := [
  (⟨8,64,0,0,0⟩,⟨798,[11, 3, 10, 12, 7, 4, 8, 2, 6, 1, 0, 9, 5],[10, 9, 7, 1, 5, 12, 8, 4, 6, 11, 2, 0, 3]⟩),
  (⟨8,8,0,0,0⟩,⟨422,[0, 12, 1, 11, 2, 8, 10, 3, 7, 5, 6, 9, 4],[0, 2, 4, 7, 12, 9, 10, 8, 5, 11, 6, 3, 1]⟩),
  (⟨8,0,0,0,1⟩,⟨534,[8, 3, 6, 13, 7, 10, 9, 11, 5, 2, 1, 0, 12, 4],[11, 10, 9, 1, 13, 8, 2, 4, 0, 6, 5, 7, 12, 3]⟩)]
def path6_88 : List (Audit64.Path (Codec64.parse key6_88).rows) := [⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_88 : Quick64.row (Codec64.parse key6_88).rows (cert6_88.map Prod.fst) path6_88 = true := by decide
theorem pass6_88 : test key6_88 keys7 cert6_88 = true := by decide +kernel
theorem row6_88 : ready key6_88 keys7 := bundle _ _ cert6_88 path6_88 audit6_88 pass6_88
def key6_366 : Key := [1, 0, 4, 1, 5, 1, 0, 5, 0, 0, 7, 8, 0, 4, 9, 10, 0, 9, 1, 12, 1, 12, 139, 1, 8, 1, 9, 130, 133, 139, 140, 141]
def cert6_366 : List (Raw64.Move × Ticket) := [
  (⟨0,4,0,0,0⟩,⟨611,[3, 5, 1, 4, 6, 2, 8, 9, 10, 7, 11, 12, 0],[12, 2, 5, 0, 3, 1, 4, 9, 6, 7, 8, 10, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨9,[1, 8, 6, 11, 4, 13, 0, 7, 2, 3, 12, 5, 9, 10],[6, 0, 8, 9, 4, 11, 2, 7, 1, 12, 13, 3, 10, 5]⟩)]
def path6_366 : List (Audit64.Path (Codec64.parse key6_366).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_366 : Quick64.row (Codec64.parse key6_366).rows (cert6_366.map Prod.fst) path6_366 = true := by decide
theorem pass6_366 : test key6_366 keys7 cert6_366 = true := by decide +kernel
theorem row6_366 : ready key6_366 keys7 := bundle _ _ cert6_366 path6_366 audit6_366 pass6_366
def key6_158 : Key := [0, 0, 4, 0, 4, 5, 1, 6, 1, 5, 133, 1, 0, 9, 1, 10, 0, 10, 11, 0, 4, 12, 1, 13, 133, 134]
def cert6_158 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨338,[0, 9, 5, 11, 6, 7, 3, 4, 10, 1, 2, 8],[0, 9, 10, 6, 7, 2, 4, 5, 11, 1, 8, 3]⟩)]
def path6_158 : List (Audit64.Path (Codec64.parse key6_158).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_158 : Quick64.row (Codec64.parse key6_158).rows (cert6_158.map Prod.fst) path6_158 = true := by decide
theorem pass6_158 : test key6_158 keys7 cert6_158 = true := by decide +kernel
theorem row6_158 : ready key6_158 keys7 := bundle _ _ cert6_158 path6_158 audit6_158 pass6_158
def key6_361 : Key := [1, 0, 4, 1, 0, 4, 0, 1, 1, 7, 130, 0, 6, 8, 0, 7, 8, 0, 5, 9, 11, 1, 8, 1, 12, 130, 132, 135, 136, 140, 1, 5]
def cert6_361 : List (Raw64.Move × Ticket) := [
  (⟨0,1024,0,0,0⟩,⟨311,[7, 4, 8, 0, 3, 1, 2, 5, 6, 11, 9, 12, 10],[3, 5, 6, 4, 1, 7, 8, 0, 2, 10, 12, 9, 11]⟩),
  (⟨0,4,0,0,0⟩,⟨853,[12, 11, 10, 2, 4, 6, 5, 8, 7, 0, 3, 1, 9],[9, 11, 3, 10, 4, 6, 5, 8, 7, 12, 2, 1, 0]⟩),
  (⟨0,0,0,0,1⟩,⟨695,[11, 1, 13, 7, 8, 5, 10, 2, 9, 4, 12, 6, 0, 3],[12, 1, 7, 13, 9, 5, 11, 3, 4, 8, 6, 0, 10, 2]⟩)]
def path6_361 : List (Audit64.Path (Codec64.parse key6_361).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_361 : Quick64.row (Codec64.parse key6_361).rows (cert6_361.map Prod.fst) path6_361 = true := by decide
theorem pass6_361 : test key6_361 keys7 cert6_361 = true := by decide +kernel
theorem row6_361 : ready key6_361 keys7 := bundle _ _ cert6_361 path6_361 audit6_361 pass6_361
def key6_125 : Key := [0, 0, 4, 0, 1, 5, 1, 5, 6, 1, 6, 134, 0, 4, 0, 10, 0, 4, 6, 10, 1, 11, 1, 11]
def cert6_125 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨64,[1, 2, 4, 10, 3, 5, 0, 8, 6, 9, 7],[6, 0, 1, 4, 2, 5, 8, 10, 7, 9, 3]⟩),
  (⟨4,1024,0,0,0⟩,⟨64,[1, 2, 4, 9, 3, 5, 0, 8, 6, 10, 7],[6, 0, 1, 4, 2, 5, 8, 10, 7, 3, 9]⟩),
  (⟨4,8,0,0,0⟩,⟨794,[9, 10, 0, 5, 4, 6, 2, 1, 7, 8, 3],[2, 7, 6, 10, 4, 3, 5, 8, 9, 0, 1]⟩),
  (⟨4,0,0,0,1⟩,⟨480,[4, 9, 10, 1, 2, 0, 8, 3, 5, 7, 11, 6],[5, 3, 4, 7, 0, 8, 11, 9, 6, 1, 2, 10]⟩)]
def path6_125 : List (Audit64.Path (Codec64.parse key6_125).rows) := []
theorem audit6_125 : Quick64.row (Codec64.parse key6_125).rows (cert6_125.map Prod.fst) path6_125 = true := by decide
theorem pass6_125 : test key6_125 keys7 cert6_125 = true := by decide +kernel
theorem row6_125 : ready key6_125 keys7 := bundle _ _ cert6_125 path6_125 audit6_125 pass6_125
def key6_322 : Key := [1, 0, 0, 5, 1, 5, 130, 1, 6, 130, 1, 130, 0, 9, 0, 4, 5, 0, 6, 9, 10, 0, 10, 11, 1, 13]
def cert6_322 : List (Raw64.Move × Ticket) := [
  (⟨5,8,0,0,0⟩,⟨761,[3, 1, 4, 5, 8, 9, 2, 6, 0, 7, 10],[8, 1, 6, 0, 2, 3, 7, 9, 4, 5, 10]⟩),
  (⟨5,0,0,0,1⟩,⟨122,[8, 9, 11, 5, 7, 1, 10, 4, 2, 0, 6, 3],[9, 5, 8, 11, 7, 3, 10, 4, 0, 1, 6, 2]⟩)]
def path6_322 : List (Audit64.Path (Codec64.parse key6_322).rows) := [⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_322 : Quick64.row (Codec64.parse key6_322).rows (cert6_322.map Prod.fst) path6_322 = true := by decide
theorem pass6_322 : test key6_322 keys7 cert6_322 = true := by decide +kernel
theorem row6_322 : ready key6_322 keys7 := bundle _ _ cert6_322 path6_322 audit6_322 pass6_322
def key6_123 : Key := [0, 0, 4, 0, 1, 5, 0, 4, 1, 6, 1, 8, 0, 4, 6, 1, 11, 0, 5, 6, 1, 8, 13, 133, 135]
def cert6_123 : List (Raw64.Move × Ticket) := [
  (⟨10,64,0,0,0⟩,⟨243,[4, 10, 1, 0, 9, 5, 8, 2, 7, 3, 6],[3, 2, 7, 9, 0, 5, 10, 8, 6, 4, 1]⟩),
  (⟨10,0,0,0,1⟩,⟨578,[1, 3, 5, 6, 8, 11, 0, 9, 2, 4, 7, 10],[6, 0, 8, 1, 9, 2, 3, 10, 4, 7, 11, 5]⟩)]
def path6_123 : List (Audit64.Path (Codec64.parse key6_123).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_123 : Quick64.row (Codec64.parse key6_123).rows (cert6_123.map Prod.fst) path6_123 = true := by decide
theorem pass6_123 : test key6_123 keys7 cert6_123 = true := by decide +kernel
theorem row6_123 : ready key6_123 keys7 := bundle _ _ cert6_123 path6_123 audit6_123 pass6_123
def key6_342 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 0, 5, 0, 5, 9, 1, 5, 132, 133, 0, 4, 8, 0, 6, 7, 10, 0, 4, 9, 12]
def cert6_342 : List (Raw64.Move × Ticket) := [
  (⟨0,128,0,0,0⟩,⟨204,[8, 5, 4, 9, 6, 10, 0, 1, 2, 3, 7],[6, 7, 8, 9, 2, 1, 4, 10, 0, 3, 5]⟩),
  (⟨0,0,0,0,1⟩,⟨296,[0, 8, 10, 1, 2, 3, 4, 11, 9, 6, 5, 7],[0, 3, 4, 5, 6, 10, 9, 11, 1, 8, 2, 7]⟩)]
def path6_342 : List (Audit64.Path (Codec64.parse key6_342).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_342 : Quick64.row (Codec64.parse key6_342).rows (cert6_342.map Prod.fst) path6_342 = true := by decide
theorem pass6_342 : test key6_342 keys7 cert6_342 = true := by decide +kernel
theorem row6_342 : ready key6_342 keys7 := bundle _ _ cert6_342 path6_342 audit6_342 pass6_342
def key6_171 : Key := [0, 0, 4, 1, 1, 4, 132, 1, 5, 0, 4, 5, 0, 9, 0, 7, 10, 0, 6, 10, 11]
def cert6_171 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨242,[5, 6, 3, 0, 7, 1, 8, 2, 4, 9],[3, 5, 7, 2, 8, 0, 1, 4, 6, 9]⟩)]
def path6_171 : List (Audit64.Path (Codec64.parse key6_171).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_171 : Quick64.row (Codec64.parse key6_171).rows (cert6_171.map Prod.fst) path6_171 = true := by decide
theorem pass6_171 : test key6_171 keys7 cert6_171 = true := by decide +kernel
theorem row6_171 : ready key6_171 keys7 := bundle _ _ cert6_171 path6_171 audit6_171 pass6_171
def key6_423 : Key := [1, 1, 130, 0, 1, 130, 131, 1, 130, 131, 133, 0, 4, 5, 6, 0, 6, 0, 7, 1, 10, 130, 131, 133, 134, 0, 6, 7, 8, 1, 11, 0, 10, 11, 14]
def cert6_423 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨515,[11, 0, 1, 3, 10, 8, 4, 5, 2, 7, 12, 6, 9],[1, 2, 8, 3, 6, 7, 11, 9, 5, 12, 4, 0, 10]⟩)]
def path6_423 : List (Audit64.Path (Codec64.parse key6_423).rows) := [⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_423 : Quick64.row (Codec64.parse key6_423).rows (cert6_423.map Prod.fst) path6_423 = true := by decide
theorem pass6_423 : test key6_423 keys7 cert6_423 = true := by decide +kernel
theorem row6_423 : ready key6_423 keys7 := bundle _ _ cert6_423 path6_423 audit6_423 pass6_423
def key6_432 : Key := [1, 1, 130, 0, 5, 0, 4, 0, 6, 7, 0, 1, 7, 130, 131, 1, 6, 130, 131, 136, 0, 9, 10, 11, 1, 130, 131, 136, 137, 0, 8, 9, 13, 1, 9, 130, 131, 136, 137, 139]
def cert6_432 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨922,[7, 1, 2, 6, 11, 10, 5, 8, 0, 3, 4, 9, 12],[8, 1, 2, 9, 10, 6, 3, 0, 7, 11, 5, 4, 12]⟩)]
def path6_432 : List (Audit64.Path (Codec64.parse key6_432).rows) := []
theorem audit6_432 : Quick64.row (Codec64.parse key6_432).rows (cert6_432.map Prod.fst) path6_432 = true := by decide
theorem pass6_432 : test key6_432 keys7 cert6_432 = true := by decide +kernel
theorem row6_432 : ready key6_432 keys7 := bundle _ _ cert6_432 path6_432 audit6_432 pass6_432
end Joined64
