import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_294 : Key := [1, 0, 0, 0, 5, 0, 6, 1, 5, 1, 130, 0, 7, 8, 10, 1, 6, 130, 136, 1, 7, 1, 8, 136, 0, 4, 5, 6]
def cert6_294 : List (Raw64.Move × Ticket) := [
  (⟨5,1280,1,0,0⟩,⟨222,[2, 3, 9, 7, 8, 1, 5, 11, 4, 0, 10, 6],[9, 5, 0, 1, 8, 6, 11, 3, 4, 2, 10, 7]⟩),
  (⟨5,1088,1,0,0⟩,⟨715,[8, 3, 10, 6, 9, 1, 11, 4, 0, 5, 2, 7],[8, 5, 10, 1, 7, 9, 3, 11, 0, 4, 2, 6]⟩),
  (⟨5,256,1,0,1⟩,⟨568,[11, 0, 7, 3, 4, 9, 6, 1, 12, 2, 8, 5, 10],[1, 7, 9, 3, 4, 11, 6, 2, 10, 5, 12, 0, 8]⟩),
  (⟨5,1024,1,0,1⟩,⟨594,[8, 3, 4, 11, 0, 12, 10, 5, 6, 2, 9, 1, 7],[4, 11, 9, 1, 2, 7, 8, 12, 0, 10, 6, 3, 5]⟩),
  (⟨5,64,1,0,1⟩,⟨617,[0, 2, 3, 7, 1, 10, 12, 8, 6, 4, 11, 9, 5],[0, 4, 1, 2, 9, 12, 8, 3, 7, 11, 5, 10, 6]⟩),
  (⟨0,512,0,0,1⟩,⟨682,[10, 1, 3, 7, 8, 4, 0, 2, 6, 12, 11, 9, 5],[6, 1, 7, 2, 5, 12, 8, 3, 4, 11, 0, 10, 9]⟩),
  (⟨0,1024,0,0,1⟩,⟨471,[3, 8, 5, 0, 1, 7, 4, 9, 12, 10, 2, 11, 6],[3, 4, 10, 0, 6, 2, 12, 5, 1, 7, 9, 11, 8]⟩),
  (⟨9,1024,353,0,1⟩,⟨427,[4, 0, 1, 5, 11, 9, 8, 12, 6, 10, 2, 3, 7],[1, 2, 10, 11, 0, 3, 8, 12, 6, 5, 9, 4, 7]⟩),
  (⟨8,512,97,0,1⟩,⟨650,[9, 1, 11, 4, 10, 12, 8, 5, 2, 0, 6, 3, 7],[9, 1, 8, 11, 3, 7, 10, 12, 6, 0, 4, 2, 5]⟩),
  (⟨6,0,1889,0,2⟩,⟨19,[1, 2, 6, 0, 9, 10, 12, 13, 7, 5, 8, 11, 3, 4],[3, 0, 1, 12, 13, 9, 2, 8, 10, 4, 5, 11, 6, 7]⟩),
  (⟨5,0,1889,0,2⟩,⟨26,[2, 7, 5, 10, 0, 9, 12, 13, 1, 6, 8, 4, 3, 11],[4, 8, 0, 12, 11, 2, 9, 1, 10, 5, 3, 13, 6, 7]⟩),
  (⟨0,0,1889,0,2⟩,⟨19,[3, 4, 0, 6, 5, 8, 12, 13, 11, 9, 10, 7, 1, 2],[2, 12, 13, 0, 1, 4, 3, 11, 5, 9, 10, 8, 6, 7]⟩),
  (⟨12,1280,1889,1,1⟩,⟨665,[13, 2, 4, 12, 8, 10, 0, 6, 7, 11, 5, 9, 1, 3],[6, 12, 1, 13, 2, 10, 7, 8, 4, 11, 5, 9, 3, 0]⟩),
  (⟨12,768,1889,1,1⟩,⟨864,[13, 0, 5, 6, 10, 8, 9, 12, 2, 3, 1, 4, 7, 11],[1, 10, 8, 9, 11, 2, 3, 12, 5, 6, 4, 13, 7, 0]⟩),
  (⟨12,1088,1889,1,1⟩,⟨667,[13, 4, 7, 12, 6, 10, 8, 9, 2, 3, 0, 5, 1, 11],[10, 12, 8, 9, 1, 11, 4, 2, 6, 7, 5, 13, 3, 0]⟩),
  (⟨12,576,1889,1,1⟩,⟨667,[13, 3, 7, 12, 6, 9, 5, 10, 1, 4, 0, 8, 2, 11],[10, 8, 12, 1, 9, 6, 4, 2, 11, 5, 7, 13, 3, 0]⟩),
  (⟨12,1056,1889,1,1⟩,⟨867,[13, 0, 6, 8, 9, 5, 10, 12, 1, 4, 2, 3, 7, 11],[1, 8, 10, 11, 9, 5, 2, 12, 3, 4, 6, 13, 7, 0]⟩),
  (⟨12,544,1889,1,1⟩,⟨665,[13, 1, 3, 12, 5, 9, 0, 6, 7, 11, 8, 10, 2, 4],[6, 1, 12, 2, 13, 4, 7, 8, 10, 5, 11, 9, 3, 0]⟩),
  (⟨12,257,1889,1,1⟩,⟨671,[13, 2, 11, 12, 0, 8, 5, 10, 1, 4, 6, 9, 3, 7],[4, 8, 1, 12, 9, 6, 10, 13, 5, 11, 7, 2, 3, 0]⟩),
  (⟨12,65,1889,1,1⟩,⟨872,[13, 5, 8, 9, 10, 0, 6, 12, 7, 11, 1, 2, 3, 4],[5, 10, 11, 12, 13, 1, 6, 8, 2, 3, 4, 9, 7, 0]⟩),
  (⟨12,33,1889,1,1⟩,⟨671,[13, 1, 11, 12, 0, 5, 8, 9, 2, 3, 6, 10, 4, 7],[4, 1, 8, 9, 12, 5, 10, 13, 6, 7, 11, 2, 3, 0]⟩),
  (⟨10,0,1889,0,2⟩,⟨26,[3, 11, 10, 5, 6, 8, 12, 13, 4, 0, 9, 1, 2, 7],[9, 11, 12, 0, 8, 3, 4, 13, 5, 10, 2, 1, 6, 7]⟩),
  (⟨9,0,1889,0,2⟩,⟨25,[4, 11, 9, 8, 5, 6, 12, 13, 3, 0, 10, 2, 1, 7],[9, 12, 11, 8, 0, 4, 5, 13, 3, 2, 10, 1, 6, 7]⟩),
  (⟨8,0,1889,0,2⟩,⟨22,[1, 7, 8, 9, 0, 10, 12, 13, 2, 5, 6, 3, 4, 11],[4, 0, 8, 11, 12, 9, 10, 1, 2, 3, 5, 13, 6, 7]⟩)]
def path6_294 : List (Audit64.Path (Codec64.parse key6_294).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_294 : Quick64.row (Codec64.parse key6_294).rows (cert6_294.map Prod.fst) path6_294 = true := by decide
theorem pass6_294 : test key6_294 keys7 cert6_294 = true := by decide +kernel
theorem row6_294 : ready key6_294 keys7 := bundle _ _ cert6_294 path6_294 audit6_294 pass6_294
def key6_257 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 0, 4, 0, 4, 9, 0, 7, 8, 9, 0, 5, 6, 10, 0, 4, 1, 13, 1, 13]
def cert6_257 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,14,0,1⟩,⟨702,[10, 7, 12, 4, 0, 11, 6, 9, 1, 2, 3, 5, 8],[4, 8, 9, 10, 3, 11, 6, 1, 12, 7, 0, 5, 2]⟩),
  (⟨4,2048,14,0,1⟩,⟨702,[11, 7, 12, 4, 0, 10, 6, 9, 1, 2, 3, 5, 8],[4, 8, 9, 10, 3, 11, 6, 1, 12, 7, 5, 0, 2]⟩),
  (⟨3,1024,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 5, 10, 8, 6, 11, 4, 0, 7],[11, 0, 1, 3, 10, 5, 8, 12, 7, 4, 6, 9, 2]⟩),
  (⟨3,2048,6,0,1⟩,⟨929,[1, 2, 12, 3, 9, 5, 11, 8, 6, 10, 4, 0, 7],[11, 0, 1, 3, 10, 5, 8, 12, 7, 4, 9, 6, 2]⟩),
  (⟨2,1024,2,0,1⟩,⟨933,[1, 11, 10, 7, 0, 12, 9, 8, 6, 2, 5, 3, 4],[4, 0, 9, 11, 12, 10, 8, 3, 7, 6, 2, 1, 5]⟩),
  (⟨2,2048,2,0,1⟩,⟨933,[1, 10, 11, 7, 0, 12, 9, 8, 6, 2, 5, 3, 4],[4, 0, 9, 11, 12, 10, 8, 3, 7, 6, 1, 2, 5]⟩),
  (⟨1,1024,0,0,1⟩,⟨156,[1, 0, 2, 11, 3, 4, 9, 8, 12, 5, 7, 10, 6],[1, 0, 2, 4, 5, 9, 12, 10, 7, 6, 11, 3, 8]⟩),
  (⟨1,2048,0,0,1⟩,⟨156,[1, 0, 2, 10, 3, 4, 9, 8, 12, 5, 7, 11, 6],[1, 0, 2, 4, 5, 9, 12, 10, 7, 6, 3, 11, 8]⟩),
  (⟨10,2048,30,0,1⟩,⟨144,[7, 8, 11, 12, 0, 9, 10, 1, 2, 3, 4, 5, 6],[4, 7, 8, 9, 10, 11, 12, 0, 1, 5, 6, 2, 3]⟩),
  (⟨4,0,3102,0,2⟩,⟨77,[4, 0, 6, 7, 1, 2, 10, 11, 12, 13, 3, 8, 9, 5],[1, 4, 5, 10, 0, 13, 2, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨3,0,3102,0,2⟩,⟨77,[3, 0, 6, 7, 1, 2, 10, 11, 12, 13, 4, 8, 9, 5],[1, 4, 5, 0, 10, 13, 2, 3, 11, 12, 6, 7, 8, 9]⟩),
  (⟨2,0,3102,0,2⟩,⟨77,[2, 0, 5, 8, 3, 4, 10, 11, 12, 13, 1, 7, 9, 6],[1, 10, 0, 4, 5, 2, 13, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨1,0,3102,0,2⟩,⟨77,[1, 0, 5, 8, 3, 4, 10, 11, 12, 13, 2, 7, 9, 6],[1, 0, 10, 4, 5, 2, 13, 11, 3, 12, 6, 7, 8, 9]⟩),
  (⟨11,0,3102,0,2⟩,⟨76,[11, 5, 6, 9, 1, 2, 3, 4, 12, 13, 10, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 10, 0, 8, 9]⟩),
  (⟨10,0,3102,0,2⟩,⟨76,[10, 5, 6, 9, 1, 2, 3, 4, 12, 13, 11, 7, 8, 0],[13, 4, 5, 6, 7, 1, 2, 11, 12, 3, 0, 10, 8, 9]⟩)]
def path6_257 : List (Audit64.Path (Codec64.parse key6_257).rows) := [⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_257 : Quick64.row (Codec64.parse key6_257).rows (cert6_257.map Prod.fst) path6_257 = true := by decide
theorem pass6_257 : test key6_257 keys7 cert6_257 = true := by decide +kernel
theorem row6_257 : ready key6_257 keys7 := bundle _ _ cert6_257 path6_257 audit6_257 pass6_257
def key6_66 : Key := [0, 0, 1, 1, 1, 5, 133, 1, 5, 133, 134, 0, 4, 5, 0, 6, 0, 4, 10, 0, 7, 11, 12, 1, 4, 11, 134, 135]
def cert6_66 : List (Raw64.Move × Ticket) := [
  (⟨10,4,0,0,0⟩,⟨610,[3, 10, 6, 8, 9, 1, 4, 5, 7, 2, 0],[10, 5, 9, 0, 6, 7, 2, 8, 3, 4, 1]⟩),
  (⟨10,0,0,0,1⟩,⟨926,[4, 5, 1, 3, 9, 2, 0, 7, 10, 11, 6, 8],[6, 2, 5, 3, 0, 1, 10, 7, 11, 4, 8, 9]⟩)]
def path6_66 : List (Audit64.Path (Codec64.parse key6_66).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_66 : Quick64.row (Codec64.parse key6_66).rows (cert6_66.map Prod.fst) path6_66 = true := by decide
theorem pass6_66 : test key6_66 keys7 cert6_66 = true := by decide +kernel
theorem row6_66 : ready key6_66 keys7 := bundle _ _ cert6_66 path6_66 audit6_66 pass6_66
def key6_276 : Key := [0, 1, 4, 1, 0, 0, 7, 1, 1, 4, 131, 1, 4, 131, 136, 1, 7, 131, 136, 137, 1, 8, 131, 136, 137, 138, 0, 5, 9, 0, 6, 14, 0, 7, 8, 15]
def cert6_276 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨297,[3, 4, 12, 1, 5, 11, 0, 2, 6, 7, 8, 9, 10],[6, 3, 7, 0, 1, 4, 8, 9, 10, 11, 12, 5, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨353,[3, 4, 6, 7, 10, 0, 5, 8, 9, 13, 2, 11, 1, 12],[5, 12, 10, 0, 1, 6, 2, 3, 7, 8, 4, 11, 13, 9]⟩)]
def path6_276 : List (Audit64.Path (Codec64.parse key6_276).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_276 : Quick64.row (Codec64.parse key6_276).rows (cert6_276.map Prod.fst) path6_276 = true := by decide
theorem pass6_276 : test key6_276 keys7 cert6_276 = true := by decide +kernel
theorem row6_276 : ready key6_276 keys7 := bundle _ _ cert6_276 path6_276 audit6_276 pass6_276
def key6_74 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 6, 7, 0, 4, 9, 1, 0, 4, 8, 11, 0, 5, 8, 10, 1, 4, 132, 133, 134, 1, 5, 132, 133, 134, 140, 1, 5, 132, 133, 134, 140, 141]
def cert6_74 : List (Raw64.Move × Ticket) := [
  (⟨4,128,0,0,0⟩,⟨466,[5, 7, 8, 10, 1, 6, 0, 4, 11, 12, 2, 3, 9],[6, 4, 10, 11, 7, 0, 5, 1, 2, 12, 3, 8, 9]⟩),
  (⟨4,0,0,0,1⟩,⟨503,[1, 7, 2, 3, 11, 12, 8, 10, 0, 5, 4, 9, 13, 6],[8, 0, 2, 3, 10, 9, 13, 1, 6, 11, 7, 4, 5, 12]⟩)]
def path6_74 : List (Audit64.Path (Codec64.parse key6_74).rows) := []
theorem audit6_74 : Quick64.row (Codec64.parse key6_74).rows (cert6_74.map Prod.fst) path6_74 = true := by decide
theorem pass6_74 : test key6_74 keys7 cert6_74 = true := by decide +kernel
theorem row6_74 : ready key6_74 keys7 := bundle _ _ cert6_74 path6_74 audit6_74 pass6_74
def key6_317 : Key := [1, 0, 0, 5, 0, 5, 6, 1, 6, 1, 7, 134, 0, 8, 9, 0, 4, 5, 1, 134, 135, 0, 10, 11, 12]
def cert6_317 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨528,[4, 8, 5, 0, 7, 9, 3, 2, 10, 1, 6],[3, 9, 7, 6, 0, 2, 10, 4, 1, 5, 8]⟩)]
def path6_317 : List (Audit64.Path (Codec64.parse key6_317).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_317 : Quick64.row (Codec64.parse key6_317).rows (cert6_317.map Prod.fst) path6_317 = true := by decide
theorem pass6_317 : test key6_317 keys7 cert6_317 = true := by decide +kernel
theorem row6_317 : ready key6_317 keys7 := bundle _ _ cert6_317 path6_317 audit6_317 pass6_317
def key6_282 : Key := [0, 1, 4, 1, 4, 131, 0, 4, 0, 1, 8, 131, 132, 1, 8, 131, 132, 135, 1, 8, 131, 132, 135, 136, 0, 5, 0, 6, 12, 0, 7, 12, 13, 1, 7, 131, 132, 135, 136, 137]
def cert6_282 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨451,[10, 12, 9, 2, 1, 3, 5, 6, 7, 0, 8, 11, 4],[9, 4, 3, 5, 12, 6, 7, 8, 10, 2, 0, 11, 1]⟩)]
def path6_282 : List (Audit64.Path (Codec64.parse key6_282).rows) := []
theorem audit6_282 : Quick64.row (Codec64.parse key6_282).rows (cert6_282.map Prod.fst) path6_282 = true := by decide
theorem pass6_282 : test key6_282 keys7 cert6_282 = true := by decide +kernel
theorem row6_282 : ready key6_282 keys7 := bundle _ _ cert6_282 path6_282 audit6_282 pass6_282
end Joined64
