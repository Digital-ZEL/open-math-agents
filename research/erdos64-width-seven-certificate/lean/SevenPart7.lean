import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_405 : Key := [1, 1, 1, 1, 132, 1, 1, 0, 9, 0, 8, 0, 4, 10, 0, 5, 11, 12, 0, 6, 11, 0, 7, 10, 14]
def cert6_405 : List (Raw64.Move × Ticket) := [
  (⟨1,12,1,0,0⟩,⟨419,[11, 5, 8, 2, 9, 10, 1, 4, 6, 0, 3, 7],[9, 6, 3, 10, 7, 1, 8, 11, 2, 4, 5, 0]⟩),
  (⟨1,40,1,0,0⟩,⟨735,[3, 6, 2, 7, 1, 8, 9, 0, 5, 11, 4, 10],[7, 4, 2, 0, 10, 8, 1, 3, 5, 6, 11, 9]⟩),
  (⟨0,12,0,0,0⟩,⟨351,[8, 9, 2, 1, 11, 7, 4, 6, 3, 0, 5, 10],[9, 3, 2, 8, 6, 10, 7, 5, 0, 1, 11, 4]⟩),
  (⟨0,20,0,0,0⟩,⟨576,[9, 1, 3, 11, 2, 4, 0, 7, 10, 8, 6, 5],[6, 1, 4, 2, 5, 11, 10, 7, 9, 0, 8, 3]⟩),
  (⟨4,32,15,0,1⟩,⟨187,[9, 10, 0, 3, 12, 8, 11, 5, 6, 1, 2, 4, 7],[2, 9, 10, 3, 11, 7, 8, 12, 5, 0, 1, 6, 4]⟩),
  (⟨3,16,7,0,1⟩,⟨574,[6, 5, 12, 10, 7, 11, 0, 4, 3, 1, 9, 2, 8],[6, 9, 11, 8, 7, 1, 0, 4, 12, 10, 3, 5, 2]⟩),
  (⟨2,32,3,0,1⟩,⟨741,[0, 10, 3, 5, 6, 12, 11, 9, 2, 4, 7, 8, 1],[0, 12, 8, 2, 9, 3, 4, 10, 11, 7, 1, 6, 5]⟩),
  (⟨1,4,1,0,1⟩,⟨447,[8, 3, 9, 11, 6, 4, 12, 7, 0, 10, 2, 5, 1],[8, 12, 10, 1, 5, 11, 4, 7, 0, 2, 9, 3, 6]⟩),
  (⟨1,8,1,0,1⟩,⟨560,[8, 0, 1, 11, 4, 7, 12, 6, 3, 10, 9, 5, 2],[1, 2, 12, 8, 4, 11, 7, 5, 0, 10, 9, 3, 6]⟩),
  (⟨1,32,1,0,1⟩,⟨820,[4, 12, 2, 9, 1, 8, 3, 11, 0, 7, 10, 6, 5],[8, 4, 2, 6, 0, 12, 11, 9, 5, 3, 10, 7, 1]⟩),
  (⟨0,4,0,0,1⟩,⟨437,[9, 3, 7, 6, 12, 2, 0, 4, 11, 1, 8, 10, 5],[6, 9, 5, 1, 7, 12, 3, 2, 10, 0, 11, 8, 4]⟩),
  (⟨0,8,0,0,1⟩,⟨527,[7, 2, 3, 0, 8, 4, 12, 5, 6, 1, 11, 10, 9],[3, 9, 1, 2, 5, 7, 8, 0, 4, 12, 11, 10, 6]⟩),
  (⟨0,16,0,0,1⟩,⟨732,[2, 11, 3, 12, 9, 7, 6, 5, 8, 4, 0, 1, 10],[10, 11, 0, 2, 9, 7, 6, 5, 8, 4, 12, 1, 3]⟩),
  (⟨5,0,63,0,2⟩,⟨19,[9, 10, 5, 4, 0, 3, 12, 13, 6, 1, 2, 7, 8, 11],[4, 9, 10, 5, 3, 2, 8, 11, 12, 0, 1, 13, 6, 7]⟩),
  (⟨4,0,63,0,2⟩,⟨19,[8, 11, 4, 5, 1, 2, 12, 13, 7, 0, 3, 6, 9, 10],[9, 4, 5, 10, 2, 3, 11, 8, 0, 12, 13, 1, 6, 7]⟩),
  (⟨3,0,63,0,2⟩,⟨26,[7, 8, 3, 1, 2, 5, 12, 13, 11, 0, 4, 9, 6, 10],[9, 3, 4, 2, 10, 5, 12, 0, 1, 11, 13, 8, 6, 7]⟩),
  (⟨2,0,63,0,2⟩,⟨26,[6, 9, 2, 0, 3, 4, 12, 13, 10, 1, 5, 8, 7, 11],[3, 9, 2, 4, 5, 10, 0, 12, 11, 1, 8, 13, 6, 7]⟩),
  (⟨1,0,63,0,2⟩,⟨26,[6, 10, 1, 3, 0, 4, 12, 13, 9, 2, 5, 11, 7, 8],[4, 2, 9, 3, 5, 10, 0, 12, 13, 8, 1, 11, 6, 7]⟩),
  (⟨0,0,63,0,2⟩,⟨26,[7, 11, 0, 2, 1, 5, 12, 13, 8, 3, 4, 10, 6, 9],[2, 4, 3, 9, 10, 5, 12, 0, 8, 13, 11, 1, 6, 7]⟩),
  (⟨12,48,63,1,1⟩,⟨871,[13, 0, 1, 2, 3, 4, 5, 12, 6, 7, 8, 9, 10, 11],[1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 7, 0]⟩),
  (⟨12,40,63,1,1⟩,⟨667,[13, 6, 11, 12, 3, 5, 0, 2, 8, 10, 1, 4, 7, 9],[6, 10, 7, 4, 11, 5, 1, 12, 8, 13, 9, 2, 3, 0]⟩),
  (⟨12,20,63,1,1⟩,⟨667,[13, 7, 10, 12, 2, 4, 1, 3, 9, 11, 0, 5, 6, 8],[10, 6, 4, 7, 5, 11, 12, 1, 13, 8, 2, 9, 3, 0]⟩),
  (⟨12,12,63,1,1⟩,⟨664,[13, 10, 11, 12, 2, 3, 4, 5, 6, 7, 0, 1, 8, 9],[10, 11, 4, 5, 6, 7, 8, 9, 12, 13, 1, 2, 3, 0]⟩),
  (⟨12,18,63,1,1⟩,⟨671,[13, 7, 9, 12, 1, 4, 0, 2, 8, 10, 3, 5, 6, 11],[6, 4, 7, 10, 5, 11, 12, 1, 8, 2, 9, 13, 3, 0]⟩),
  (⟨12,10,63,1,1⟩,⟨870,[13, 0, 2, 4, 5, 1, 3, 12, 9, 11, 6, 7, 8, 10],[1, 5, 2, 6, 3, 4, 10, 11, 12, 8, 13, 9, 7, 0]⟩),
  (⟨12,33,63,1,1⟩,⟨671,[13, 6, 8, 12, 0, 5, 1, 3, 9, 11, 2, 4, 7, 10],[4, 6, 10, 7, 11, 5, 1, 12, 2, 8, 13, 9, 3, 0]⟩),
  (⟨12,5,63,1,1⟩,⟨868,[13, 1, 3, 4, 5, 0, 2, 12, 8, 10, 6, 7, 9, 11],[5, 1, 6, 2, 3, 4, 10, 11, 8, 12, 9, 13, 7, 0]⟩),
  (⟨12,3,63,1,1⟩,⟨661,[13, 8, 9, 12, 0, 1, 4, 5, 6, 7, 2, 3, 10, 11],[4, 5, 10, 11, 6, 7, 8, 9, 1, 2, 12, 13, 3, 0]⟩)]
def path6_405 : List (Audit64.Path (Codec64.parse key6_405).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_405 : Quick64.row (Codec64.parse key6_405).rows (cert6_405.map Prod.fst) path6_405 = true := by decide
theorem pass6_405 : test key6_405 keys7 cert6_405 = true := by decide +kernel
theorem row6_405 : ready key6_405 keys7 := bundle _ _ cert6_405 path6_405 audit6_405 pass6_405
def key6_455 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 0, 8, 9, 0, 4, 5, 8, 0, 6, 7, 8, 1, 9, 0, 9, 13, 1, 10, 130, 131, 132, 133, 1, 14]
def cert6_455 : List (Raw64.Move × Ticket) := [
  (⟨9,8,0,0,0⟩,⟨359,[10, 5, 11, 2, 6, 12, 0, 1, 3, 7, 4, 8, 9],[6, 7, 3, 8, 10, 1, 4, 9, 11, 12, 0, 2, 5]⟩),
  (⟨9,4,0,0,0⟩,⟨359,[10, 5, 11, 3, 6, 12, 0, 1, 2, 7, 4, 8, 9],[6, 7, 8, 3, 10, 1, 4, 9, 11, 12, 0, 2, 5]⟩),
  (⟨9,2,0,0,0⟩,⟨359,[10, 5, 11, 0, 6, 12, 2, 3, 1, 8, 4, 7, 9],[3, 8, 6, 7, 10, 1, 4, 11, 9, 12, 0, 2, 5]⟩),
  (⟨9,1,0,0,0⟩,⟨359,[10, 5, 11, 1, 6, 12, 2, 3, 0, 8, 4, 7, 9],[8, 3, 6, 7, 10, 1, 4, 11, 9, 12, 0, 2, 5]⟩),
  (⟨9,0,0,0,1⟩,⟨293,[4, 7, 8, 0, 1, 2, 3, 6, 5, 11, 12, 13, 9, 10],[3, 4, 5, 6, 0, 8, 7, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path6_455 : List (Audit64.Path (Codec64.parse key6_455).rows) := [⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨5,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_455 : Quick64.row (Codec64.parse key6_455).rows (cert6_455.map Prod.fst) path6_455 = true := by decide
theorem pass6_455 : test key6_455 keys7 cert6_455 = true := by decide +kernel
theorem row6_455 : ready key6_455 keys7 := bundle _ _ cert6_455 path6_455 audit6_455 pass6_455
def key6_362 : Key := [1, 0, 4, 1, 0, 4, 0, 7, 0, 5, 8, 0, 5, 6, 1, 7, 10, 1, 9, 0, 8, 1, 13, 132, 137, 1, 13, 132, 137, 140]
def cert6_362 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨103,[0, 9, 4, 7, 2, 12, 5, 3, 10, 11, 1, 6, 8],[0, 10, 4, 7, 2, 6, 11, 3, 12, 1, 8, 9, 5]⟩)]
def path6_362 : List (Audit64.Path (Codec64.parse key6_362).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_362 : Quick64.row (Codec64.parse key6_362).rows (cert6_362.map Prod.fst) path6_362 = true := by decide
theorem pass6_362 : test key6_362 keys7 cert6_362 = true := by decide +kernel
theorem row6_362 : ready key6_362 keys7 := bundle _ _ cert6_362 path6_362 audit6_362 pass6_362
def key6_119 : Key := [0, 0, 4, 0, 0, 6, 1, 1, 1, 6, 1, 7, 1, 4, 5, 0, 5, 7, 8, 0, 4, 6, 9]
def cert6_119 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨118,[10, 9, 7, 0, 3, 5, 1, 4, 6, 8, 2],[3, 6, 10, 4, 7, 5, 8, 2, 9, 1, 0]⟩),
  (⟨8,64,0,0,0⟩,⟨118,[9, 10, 6, 1, 2, 4, 0, 5, 7, 8, 3],[6, 3, 4, 10, 5, 7, 2, 8, 9, 0, 1]⟩),
  (⟨8,0,0,0,1⟩,⟨616,[11, 9, 10, 0, 1, 4, 5, 2, 3, 8, 6, 7],[3, 4, 7, 8, 5, 6, 10, 11, 9, 1, 2, 0]⟩)]
def path6_119 : List (Audit64.Path (Codec64.parse key6_119).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_119 : Quick64.row (Codec64.parse key6_119).rows (cert6_119.map Prod.fst) path6_119 = true := by decide
theorem pass6_119 : test key6_119 keys7 cert6_119 = true := by decide +kernel
theorem row6_119 : ready key6_119 keys7 := bundle _ _ cert6_119 path6_119 audit6_119 pass6_119
def key6_339 : Key := [1, 0, 1, 130, 0, 6, 1, 5, 0, 7, 0, 9, 0, 7, 1, 10, 130, 132, 1, 11, 130, 132, 1, 11, 130, 132, 139, 0, 4, 5, 10, 1, 5, 9, 130, 132]
def cert6_339 : List (Raw64.Move × Ticket) := [
  (⟨12,16,0,0,0⟩,⟨727,[2, 1, 4, 0, 7, 5, 6, 11, 12, 3, 8, 9, 10],[3, 1, 0, 9, 2, 5, 6, 4, 10, 11, 12, 7, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨537,[12, 9, 10, 0, 1, 4, 3, 8, 2, 5, 13, 7, 6, 11],[3, 4, 8, 6, 5, 9, 12, 11, 7, 1, 2, 13, 0, 10]⟩)]
def path6_339 : List (Audit64.Path (Codec64.parse key6_339).rows) := [⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_339 : Quick64.row (Codec64.parse key6_339).rows (cert6_339.map Prod.fst) path6_339 = true := by decide
theorem pass6_339 : test key6_339 keys7 cert6_339 = true := by decide +kernel
theorem row6_339 : ready key6_339 keys7 := bundle _ _ cert6_339 path6_339 audit6_339 pass6_339
def key6_99 : Key := [0, 0, 1, 5, 1, 0, 7, 0, 4, 5, 1, 133, 1, 9, 0, 4, 6, 8, 1, 4, 132, 133, 136, 0, 5, 8, 10]
def cert6_99 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨623,[3, 10, 2, 7, 5, 8, 1, 6, 9, 11, 0, 4],[10, 6, 2, 0, 11, 4, 7, 3, 5, 8, 1, 9]⟩)]
def path6_99 : List (Audit64.Path (Codec64.parse key6_99).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_99 : Quick64.row (Codec64.parse key6_99).rows (cert6_99.map Prod.fst) path6_99 = true := by decide
theorem pass6_99 : test key6_99 keys7 cert6_99 = true := by decide +kernel
theorem row6_99 : ready key6_99 keys7 := bundle _ _ cert6_99 path6_99 audit6_99 pass6_99
def key6_306 : Key := [1, 0, 0, 4, 1, 6, 0, 4, 1, 130, 1, 8, 135, 0, 5, 6, 1, 5, 135, 0, 5, 11, 0, 8, 9, 13]
def cert6_306 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨217,[0, 1, 8, 6, 4, 2, 7, 5, 3, 9, 10],[0, 1, 5, 8, 4, 7, 3, 6, 2, 9, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨558,[10, 5, 7, 0, 3, 2, 6, 1, 11, 8, 9, 4],[3, 7, 5, 4, 11, 1, 6, 2, 9, 10, 0, 8]⟩)]
def path6_306 : List (Audit64.Path (Codec64.parse key6_306).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_306 : Quick64.row (Codec64.parse key6_306).rows (cert6_306.map Prod.fst) path6_306 = true := by decide
theorem pass6_306 : test key6_306 keys7 cert6_306 = true := by decide +kernel
theorem row6_306 : ready key6_306 keys7 := bundle _ _ cert6_306 path6_306 audit6_306 pass6_306
def key6_115 : Key := [0, 0, 4, 0, 0, 6, 0, 4, 5, 7, 0, 7, 1, 6, 1, 6, 1, 4, 9, 1, 5, 9, 138]
def cert6_115 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨49,[5, 2, 8, 0, 4, 6, 7, 10, 9, 1, 3],[3, 9, 1, 10, 4, 0, 5, 6, 2, 8, 7]⟩)]
def path6_115 : List (Audit64.Path (Codec64.parse key6_115).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_115 : Quick64.row (Codec64.parse key6_115).rows (cert6_115.map Prod.fst) path6_115 = true := by decide
theorem pass6_115 : test key6_115 keys7 cert6_115 = true := by decide +kernel
theorem row6_115 : ready key6_115 keys7 := bundle _ _ cert6_115 path6_115 audit6_115 pass6_115
def key6_330 : Key := [1, 0, 1, 0, 5, 1, 1, 134, 1, 134, 135, 0, 4, 7, 0, 5, 7, 10, 0, 6, 10, 11, 0, 5, 8, 9]
def cert6_330 : List (Raw64.Move × Ticket) := [
  (⟨6,4,0,0,0⟩,⟨630,[0, 1, 6, 2, 9, 7, 8, 3, 10, 4, 5],[0, 1, 3, 7, 9, 10, 2, 5, 6, 4, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨313,[3, 8, 6, 7, 0, 11, 4, 5, 1, 2, 9, 10],[4, 8, 9, 0, 6, 7, 2, 3, 1, 10, 11, 5]⟩)]
def path6_330 : List (Audit64.Path (Codec64.parse key6_330).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_330 : Quick64.row (Codec64.parse key6_330).rows (cert6_330.map Prod.fst) path6_330 = true := by decide
theorem pass6_330 : test key6_330 keys7 cert6_330 = true := by decide +kernel
theorem row6_330 : ready key6_330 keys7 := bundle _ _ cert6_330 path6_330 audit6_330 pass6_330
def key6_135 : Key := [0, 0, 4, 0, 1, 6, 1, 5, 133, 1, 4, 133, 134, 0, 0, 4, 6, 0, 5, 6, 1, 10, 1, 10, 12, 133, 134, 135, 1, 10, 11, 133, 134, 135, 140]
def cert6_135 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 1, 9, 5, 0, 3, 10, 12, 2, 7, 4, 8, 11],[4, 1, 8, 5, 10, 3, 0, 9, 11, 2, 6, 12, 7]⟩)]
def path6_135 : List (Audit64.Path (Codec64.parse key6_135).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_135 : Quick64.row (Codec64.parse key6_135).rows (cert6_135.map Prod.fst) path6_135 = true := by decide
theorem pass6_135 : test key6_135 keys7 cert6_135 = true := by decide +kernel
theorem row6_135 : ready key6_135 keys7 := bundle _ _ cert6_135 path6_135 audit6_135 pass6_135
def key6_415 : Key := [1, 1, 130, 0, 0, 4, 5, 0, 6, 7, 0, 0, 9, 1, 6, 9, 130, 131, 1, 6, 10, 130, 131, 0, 8, 9, 10]
def cert6_415 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨62,[9, 2, 4, 10, 7, 6, 8, 3, 0, 1, 5],[8, 9, 1, 7, 2, 10, 5, 4, 6, 0, 3]⟩)]
def path6_415 : List (Audit64.Path (Codec64.parse key6_415).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_415 : Quick64.row (Codec64.parse key6_415).rows (cert6_415.map Prod.fst) path6_415 = true := by decide
theorem pass6_415 : test key6_415 keys7 cert6_415 = true := by decide +kernel
theorem row6_415 : ready key6_415 keys7 := bundle _ _ cert6_415 path6_415 audit6_415 pass6_415
def key6_358 : Key := [1, 0, 4, 0, 5, 0, 5, 1, 130, 1, 130, 134, 1, 7, 130, 134, 135, 0, 7, 1, 6, 130, 134, 135, 136, 0, 8, 9, 11, 0, 4, 1, 6, 14, 130, 134, 135, 136, 138, 1, 11, 14, 130, 134, 135, 136, 138, 141]
def cert6_358 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨131,[9, 0, 6, 10, 12, 4, 5, 1, 2, 13, 8, 11, 3, 7],[1, 7, 8, 12, 5, 6, 2, 13, 10, 0, 3, 11, 4, 9]⟩)]
def path6_358 : List (Audit64.Path (Codec64.parse key6_358).rows) := []
theorem audit6_358 : Quick64.row (Codec64.parse key6_358).rows (cert6_358.map Prod.fst) path6_358 = true := by decide
theorem pass6_358 : test key6_358 keys7 cert6_358 = true := by decide +kernel
theorem row6_358 : ready key6_358 keys7 := bundle _ _ cert6_358 path6_358 audit6_358 pass6_358
end Joined64
