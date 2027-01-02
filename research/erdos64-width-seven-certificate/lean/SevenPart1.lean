import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_26 : Key := [0, 0, 0, 4, 5, 0, 0, 4, 7, 0, 5, 7, 1, 5, 1, 4, 1, 7, 1, 8, 1, 9, 1, 6]
def cert6_26 : List (Raw64.Move × Ticket) := [
  (⟨7,1280,64,0,0⟩,⟨914,[6, 11, 4, 8, 0, 7, 9, 3, 5, 1, 10, 2],[4, 9, 11, 7, 2, 8, 0, 5, 3, 6, 10, 1]⟩),
  (⟨6,768,0,0,0⟩,⟨763,[7, 0, 9, 8, 1, 10, 6, 2, 11, 5, 4, 3],[1, 4, 7, 11, 10, 9, 6, 0, 3, 2, 5, 8]⟩),
  (⟨6,640,0,0,0⟩,⟨763,[8, 3, 9, 7, 1, 11, 6, 5, 10, 2, 4, 0],[11, 4, 9, 1, 10, 7, 6, 3, 0, 2, 8, 5]⟩),
  (⟨7,256,64,0,1⟩,⟨633,[6, 7, 3, 10, 0, 8, 2, 5, 12, 1, 9, 4, 11],[4, 9, 6, 2, 11, 7, 0, 1, 5, 10, 3, 12, 8]⟩),
  (⟨7,1024,64,0,1⟩,⟨453,[2, 9, 1, 6, 11, 4, 7, 5, 8, 10, 3, 12, 0],[12, 2, 0, 10, 5, 7, 3, 6, 8, 1, 9, 4, 11]⟩),
  (⟨6,256,0,0,1⟩,⟨785,[11, 9, 1, 2, 6, 4, 0, 10, 12, 7, 3, 8, 5],[6, 2, 3, 10, 5, 12, 4, 9, 11, 1, 7, 0, 8]⟩),
  (⟨6,512,0,0,1⟩,⟨823,[12, 7, 8, 4, 10, 11, 1, 6, 2, 5, 9, 0, 3],[11, 6, 8, 12, 3, 9, 7, 1, 2, 10, 4, 5, 0]⟩),
  (⟨6,128,0,0,1⟩,⟨785,[10, 9, 1, 5, 6, 4, 3, 11, 12, 8, 0, 7, 2],[10, 2, 12, 6, 5, 3, 4, 11, 9, 1, 0, 7, 8]⟩),
  (⟨10,2048,960,0,1⟩,⟨427,[2, 9, 3, 8, 4, 10, 7, 12, 6, 11, 0, 5, 1],[10, 12, 0, 2, 4, 11, 8, 6, 3, 1, 5, 9, 7]⟩),
  (⟨9,1024,448,0,1⟩,⟨40,[0, 9, 2, 4, 10, 7, 1, 6, 11, 3, 5, 12, 8],[0, 6, 2, 9, 3, 10, 7, 5, 12, 1, 4, 8, 11]⟩),
  (⟨9,2048,448,0,1⟩,⟨40,[3, 9, 5, 4, 11, 8, 1, 6, 10, 0, 2, 12, 7],[9, 6, 10, 0, 3, 2, 7, 12, 5, 1, 8, 4, 11]⟩),
  (⟨8,2048,192,0,1⟩,⟨603,[11, 4, 5, 0, 1, 9, 10, 3, 8, 6, 7, 2, 12],[3, 4, 11, 7, 1, 2, 9, 10, 8, 5, 6, 0, 12]⟩),
  (⟨7,0,4032,0,2⟩,⟨20,[1, 3, 7, 10, 9, 11, 12, 13, 0, 6, 8, 5, 2, 4],[8, 0, 12, 1, 13, 11, 9, 2, 10, 4, 3, 5, 6, 7]⟩),
  (⟨6,0,4032,0,2⟩,⟨20,[0, 3, 6, 9, 10, 11, 12, 13, 1, 7, 8, 4, 2, 5],[0, 8, 12, 1, 11, 13, 2, 9, 10, 3, 4, 5, 6, 7]⟩),
  (⟨12,2304,4032,1,1⟩,⟨873,[13, 6, 7, 9, 10, 8, 11, 12, 2, 3, 0, 1, 4, 5],[10, 11, 8, 9, 12, 13, 1, 2, 5, 3, 4, 6, 7, 0]⟩),
  (⟨12,1280,4032,1,1⟩,⟨663,[13, 3, 5, 12, 8, 10, 6, 9, 1, 4, 7, 11, 0, 2],[12, 8, 13, 1, 9, 2, 6, 10, 4, 7, 5, 11, 3, 0]⟩),
  (⟨12,768,4032,1,1⟩,⟨663,[13, 3, 4, 12, 8, 9, 7, 10, 0, 5, 6, 11, 1, 2],[8, 12, 13, 1, 2, 9, 10, 6, 4, 5, 7, 11, 3, 0]⟩),
  (⟨12,2176,4032,1,1⟩,⟨663,[13, 0, 2, 12, 7, 11, 6, 9, 1, 4, 8, 10, 3, 5],[1, 8, 2, 12, 9, 13, 6, 4, 10, 7, 11, 5, 3, 0]⟩),
  (⟨12,1152,4032,1,1⟩,⟨861,[13, 6, 8, 9, 11, 7, 10, 12, 0, 5, 1, 2, 3, 4],[8, 10, 11, 12, 13, 9, 1, 5, 2, 3, 6, 4, 7, 0]⟩),
  (⟨12,640,4032,1,1⟩,⟨659,[13, 0, 4, 12, 7, 9, 8, 11, 2, 3, 6, 10, 1, 5],[1, 12, 8, 9, 2, 13, 10, 4, 6, 5, 11, 7, 3, 0]⟩),
  (⟨12,2112,4032,1,1⟩,⟨663,[13, 1, 2, 12, 6, 11, 7, 10, 0, 5, 8, 9, 3, 4],[8, 1, 2, 12, 13, 9, 4, 6, 10, 11, 7, 5, 3, 0]⟩),
  (⟨12,1088,4032,1,1⟩,⟨659,[13, 1, 5, 12, 6, 10, 8, 11, 2, 3, 7, 9, 0, 4],[12, 1, 8, 9, 13, 2, 4, 10, 6, 11, 5, 7, 3, 0]⟩),
  (⟨12,576,4032,1,1⟩,⟨861,[13, 7, 8, 10, 11, 6, 9, 12, 1, 4, 0, 2, 3, 5],[10, 8, 11, 12, 9, 13, 5, 1, 2, 6, 3, 4, 7, 0]⟩),
  (⟨11,0,4032,0,2⟩,⟨20,[4, 5, 11, 8, 6, 7, 12, 13, 2, 9, 10, 3, 0, 1],[12, 13, 8, 11, 0, 1, 4, 5, 3, 9, 10, 2, 6, 7]⟩),
  (⟨10,0,4032,0,2⟩,⟨23,[2, 4, 10, 7, 6, 8, 12, 13, 5, 9, 11, 0, 1, 3],[11, 12, 0, 13, 1, 8, 4, 3, 5, 9, 2, 10, 6, 7]⟩),
  (⟨9,0,4032,0,2⟩,⟨23,[2, 5, 9, 6, 7, 8, 12, 13, 4, 10, 11, 1, 0, 3],[12, 11, 0, 13, 8, 1, 3, 4, 5, 2, 9, 10, 6, 7]⟩),
  (⟨8,0,4032,0,2⟩,⟨23,[0, 1, 8, 11, 9, 10, 12, 13, 3, 6, 7, 2, 4, 5],[0, 1, 11, 8, 12, 13, 9, 10, 2, 4, 5, 3, 6, 7]⟩)]
def path6_26 : List (Audit64.Path (Codec64.parse key6_26).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_26 : Quick64.row (Codec64.parse key6_26).rows (cert6_26.map Prod.fst) path6_26 = true := by decide
theorem pass6_26 : test key6_26 keys7 cert6_26 = true := by decide +kernel
theorem row6_26 : ready key6_26 keys7 := bundle _ _ cert6_26 path6_26 audit6_26 pass6_26
def key6_114 : Key := [0, 0, 4, 0, 0, 6, 0, 1, 8, 1, 8, 135, 1, 8, 135, 136, 1, 4, 135, 136, 137, 0, 4, 6, 7, 1, 5, 6, 1, 5, 7]
def cert6_114 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨446,[3, 7, 2, 4, 1, 8, 0, 10, 11, 9, 5, 6],[6, 4, 2, 0, 3, 10, 11, 1, 5, 9, 7, 8]⟩),
  (⟨10,64,0,0,0⟩,⟨446,[3, 6, 2, 4, 1, 8, 0, 10, 11, 9, 5, 7],[6, 4, 2, 0, 3, 10, 1, 11, 5, 9, 7, 8]⟩),
  (⟨10,32,0,0,0⟩,⟨446,[3, 5, 2, 4, 1, 8, 0, 10, 11, 9, 6, 7],[6, 4, 2, 0, 3, 1, 10, 11, 5, 9, 7, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨760,[8, 0, 11, 2, 5, 6, 7, 4, 12, 3, 10, 9, 1],[1, 12, 3, 9, 7, 4, 5, 6, 0, 11, 10, 2, 8]⟩)]
def path6_114 : List (Audit64.Path (Codec64.parse key6_114).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_114 : Quick64.row (Codec64.parse key6_114).rows (cert6_114.map Prod.fst) path6_114 = true := by decide
theorem pass6_114 : test key6_114 keys7 cert6_114 = true := by decide +kernel
theorem row6_114 : ready key6_114 keys7 := bundle _ _ cert6_114 path6_114 audit6_114 pass6_114
def key6_14 : Key := [0, 0, 0, 4, 0, 1, 7, 1, 7, 134, 1, 5, 0, 4, 5, 6, 1, 5, 0, 4, 7, 10, 1, 6]
def cert6_14 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨127,[7, 3, 8, 9, 6, 1, 2, 0, 10, 4, 5],[7, 5, 6, 1, 9, 10, 4, 0, 2, 3, 8]⟩),
  (⟨6,1024,0,0,0⟩,⟨90,[9, 7, 2, 1, 0, 4, 5, 6, 10, 3, 8],[4, 3, 2, 9, 5, 6, 7, 1, 10, 0, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨712,[8, 7, 11, 4, 5, 9, 3, 10, 1, 6, 0, 2],[10, 8, 11, 6, 3, 4, 9, 1, 0, 5, 7, 2]⟩)]
def path6_14 : List (Audit64.Path (Codec64.parse key6_14).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_14 : Quick64.row (Codec64.parse key6_14).rows (cert6_14.map Prod.fst) path6_14 = true := by decide
theorem pass6_14 : test key6_14 keys7 cert6_14 = true := by decide +kernel
theorem row6_14 : ready key6_14 keys7 := bundle _ _ cert6_14 path6_14 audit6_14 pass6_14
def key6_157 : Key := [0, 0, 4, 0, 4, 5, 1, 5, 1, 6, 133, 1, 0, 9, 1, 10, 0, 10, 11, 0, 4, 12, 1, 13, 133, 134]
def cert6_157 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨337,[0, 9, 5, 11, 6, 7, 3, 4, 10, 1, 2, 8],[0, 9, 10, 6, 7, 2, 4, 5, 11, 1, 8, 3]⟩)]
def path6_157 : List (Audit64.Path (Codec64.parse key6_157).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_157 : Quick64.row (Codec64.parse key6_157).rows (cert6_157.map Prod.fst) path6_157 = true := by decide
theorem pass6_157 : test key6_157 keys7 cert6_157 = true := by decide +kernel
theorem row6_157 : ready key6_157 keys7 := bundle _ _ cert6_157 path6_157 audit6_157 pass6_157
def key6_360 : Key := [1, 0, 4, 1, 0, 1, 5, 0, 7, 1, 132, 1, 132, 136, 0, 6, 7, 9, 0, 7, 10, 11, 0, 4, 5, 9]
def cert6_360 : List (Raw64.Move × Ticket) := [
  (⟨0,4,0,0,0⟩,⟨204,[1, 5, 4, 9, 3, 10, 0, 8, 6, 7, 2],[6, 0, 10, 4, 2, 1, 8, 9, 7, 3, 5]⟩),
  (⟨0,0,0,0,1⟩,⟨296,[0, 1, 10, 8, 6, 7, 4, 11, 9, 3, 5, 2],[0, 1, 11, 9, 6, 10, 4, 5, 3, 8, 2, 7]⟩)]
def path6_360 : List (Audit64.Path (Codec64.parse key6_360).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_360 : Quick64.row (Codec64.parse key6_360).rows (cert6_360.map Prod.fst) path6_360 = true := by decide
theorem pass6_360 : test key6_360 keys7 cert6_360 = true := by decide +kernel
theorem row6_360 : ready key6_360 keys7 := bundle _ _ cert6_360 path6_360 audit6_360 pass6_360
def key6_112 : Key := [0, 0, 4, 0, 0, 1, 5, 6, 1, 4, 6, 0, 6, 7, 1, 7, 1, 7, 137, 0, 4, 5, 10]
def cert6_112 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨90,[6, 1, 0, 4, 9, 7, 8, 2, 5, 3, 10],[2, 1, 7, 9, 3, 8, 0, 5, 6, 4, 10]⟩)]
def path6_112 : List (Audit64.Path (Codec64.parse key6_112).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_112 : Quick64.row (Codec64.parse key6_112).rows (cert6_112.map Prod.fst) path6_112 = true := by decide
theorem pass6_112 : test key6_112 keys7 cert6_112 = true := by decide +kernel
theorem row6_112 : ready key6_112 keys7 := bundle _ _ cert6_112 path6_112 audit6_112 pass6_112
def key6_320 : Key := [1, 0, 0, 5, 1, 5, 6, 1, 1, 0, 8, 0, 9, 10, 0, 4, 6, 10, 0, 4, 5, 11]
def cert6_320 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨247,[1, 2, 0, 8, 9, 4, 5, 6, 7, 10, 3],[2, 0, 1, 10, 5, 6, 7, 8, 3, 4, 9]⟩)]
def path6_320 : List (Audit64.Path (Codec64.parse key6_320).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_320 : Quick64.row (Codec64.parse key6_320).rows (cert6_320.map Prod.fst) path6_320 = true := by decide
theorem pass6_320 : test key6_320 keys7 cert6_320 = true := by decide +kernel
theorem row6_320 : ready key6_320 keys7 := bundle _ _ cert6_320 path6_320 audit6_320 pass6_320
def key6_122 : Key := [0, 0, 4, 0, 1, 4, 1, 5, 133, 0, 4, 5, 6, 1, 1, 0, 7, 8, 1, 6, 133, 134, 1, 6, 133, 134, 139, 0, 10, 11, 12]
def cert6_122 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨726,[12, 2, 9, 10, 6, 7, 4, 3, 0, 5, 11, 1, 8],[8, 11, 1, 7, 6, 9, 4, 5, 12, 2, 3, 10, 0]⟩)]
def path6_122 : List (Audit64.Path (Codec64.parse key6_122).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_122 : Quick64.row (Codec64.parse key6_122).rows (cert6_122.map Prod.fst) path6_122 = true := by decide
theorem pass6_122 : test key6_122 keys7 cert6_122 = true := by decide +kernel
theorem row6_122 : ready key6_122 keys7 := bundle _ _ cert6_122 path6_122 audit6_122 pass6_122
def key6_337 : Key := [1, 0, 1, 130, 0, 5, 6, 0, 4, 0, 7, 0, 8, 0, 8, 9, 10, 1, 5, 10, 132, 1, 9, 1, 5, 132, 138]
def cert6_337 : List (Raw64.Move × Ticket) := [
  (⟨8,512,0,0,0⟩,⟨123,[1, 6, 2, 3, 5, 4, 0, 9, 8, 7, 10],[6, 0, 2, 3, 5, 4, 1, 9, 8, 7, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨286,[6, 8, 7, 1, 4, 9, 11, 0, 10, 5, 2, 3],[7, 3, 10, 11, 4, 9, 0, 2, 1, 5, 8, 6]⟩)]
def path6_337 : List (Audit64.Path (Codec64.parse key6_337).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_337 : Quick64.row (Codec64.parse key6_337).rows (cert6_337.map Prod.fst) path6_337 = true := by decide
theorem pass6_337 : test key6_337 keys7 cert6_337 = true := by decide +kernel
theorem row6_337 : ready key6_337 keys7 := bundle _ _ cert6_337 path6_337 audit6_337 pass6_337
def key6_137 : Key := [0, 0, 4, 0, 1, 6, 1, 5, 133, 1, 4, 133, 134, 0, 0, 5, 6, 0, 4, 6, 1, 10, 1, 10, 12, 133, 134, 135, 1, 10, 11, 133, 134, 135, 140]
def cert6_137 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 0, 9, 4, 1, 3, 10, 12, 2, 7, 5, 8, 11],[1, 4, 8, 5, 3, 10, 0, 9, 11, 2, 6, 12, 7]⟩)]
def path6_137 : List (Audit64.Path (Codec64.parse key6_137).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_137 : Quick64.row (Codec64.parse key6_137).rows (cert6_137.map Prod.fst) path6_137 = true := by decide
theorem pass6_137 : test key6_137 keys7 cert6_137 = true := by decide +kernel
theorem row6_137 : ready key6_137 keys7 := bundle _ _ cert6_137 path6_137 audit6_137 pass6_137
def key6_419 : Key := [1, 1, 130, 0, 0, 6, 0, 4, 5, 6, 0, 0, 9, 1, 130, 131, 1, 7, 9, 130, 131, 137, 1, 9, 10, 1, 6, 130, 131, 137, 138, 0, 7, 10, 11]
def cert6_419 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨513,[5, 0, 1, 11, 12, 7, 9, 10, 4, 2, 3, 6, 8],[1, 2, 9, 10, 8, 0, 11, 5, 12, 6, 7, 3, 4]⟩)]
def path6_419 : List (Audit64.Path (Codec64.parse key6_419).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_419 : Quick64.row (Codec64.parse key6_419).rows (cert6_419.map Prod.fst) path6_419 = true := by decide
theorem pass6_419 : test key6_419 keys7 cert6_419 = true := by decide +kernel
theorem row6_419 : ready key6_419 keys7 := bundle _ _ cert6_419 path6_419 audit6_419 pass6_419
def key6_428 : Key := [1, 1, 130, 0, 4, 0, 5, 0, 6, 7, 0, 1, 6, 130, 131, 1, 7, 130, 131, 136, 0, 9, 10, 11, 1, 130, 131, 136, 137, 0, 8, 9, 13, 1, 9, 130, 131, 136, 137, 139]
def cert6_428 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨922,[7, 1, 3, 6, 11, 10, 5, 8, 0, 2, 4, 9, 12],[8, 1, 9, 2, 10, 6, 3, 0, 7, 11, 5, 4, 12]⟩)]
def path6_428 : List (Audit64.Path (Codec64.parse key6_428).rows) := []
theorem audit6_428 : Quick64.row (Codec64.parse key6_428).rows (cert6_428.map Prod.fst) path6_428 = true := by decide
theorem pass6_428 : test key6_428 keys7 cert6_428 = true := by decide +kernel
theorem row6_428 : ready key6_428 keys7 := bundle _ _ cert6_428 path6_428 audit6_428 pass6_428
end Joined64
