import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_22 : Key := [0, 0, 0, 4, 1, 4, 0, 4, 5, 6, 0, 1, 9, 1, 9, 136, 1, 1, 5, 136, 137, 1, 5, 136, 137, 139, 0, 6, 9, 12]
def cert6_22 : List (Raw64.Move × Ticket) := [
  (⟨3,320,0,0,0⟩,⟨461,[0, 6, 3, 7, 11, 8, 9, 10, 5, 1, 4, 2],[0, 9, 11, 2, 10, 8, 1, 3, 5, 6, 7, 4]⟩),
  (⟨3,384,0,0,0⟩,⟨461,[0, 7, 3, 6, 11, 8, 9, 10, 5, 1, 4, 2],[0, 9, 11, 2, 10, 8, 3, 1, 5, 6, 7, 4]⟩),
  (⟨3,256,0,0,1⟩,⟨884,[9, 10, 4, 3, 0, 12, 11, 5, 2, 8, 6, 7, 1],[4, 12, 8, 3, 2, 7, 10, 11, 9, 0, 1, 6, 5]⟩),
  (⟨3,512,0,0,1⟩,⟨397,[4, 1, 9, 10, 11, 5, 6, 7, 0, 8, 3, 2, 12],[8, 1, 11, 10, 0, 5, 6, 7, 9, 2, 3, 4, 12]⟩),
  (⟨3,1024,0,0,1⟩,⟨397,[4, 1, 10, 9, 11, 5, 6, 7, 0, 8, 3, 2, 12],[8, 1, 11, 10, 0, 5, 6, 7, 9, 3, 2, 4, 12]⟩),
  (⟨3,64,0,0,1⟩,⟨200,[0, 11, 9, 10, 7, 1, 5, 3, 2, 4, 8, 6, 12],[0, 5, 8, 7, 9, 6, 11, 4, 10, 2, 3, 1, 12]⟩),
  (⟨3,128,0,0,1⟩,⟨200,[0, 11, 9, 10, 6, 1, 5, 3, 2, 4, 8, 7, 12],[0, 5, 8, 7, 9, 6, 4, 11, 10, 2, 3, 1, 12]⟩),
  (⟨8,512,200,0,1⟩,⟨550,[11, 6, 7, 3, 9, 8, 0, 2, 12, 10, 5, 1, 4],[6, 11, 7, 3, 12, 10, 1, 2, 5, 4, 9, 0, 8]⟩),
  (⟨8,1024,200,0,1⟩,⟨550,[11, 6, 7, 3, 10, 8, 0, 2, 12, 9, 5, 1, 4],[6, 11, 7, 3, 12, 10, 1, 2, 5, 9, 4, 0, 8]⟩),
  (⟨7,0,1992,0,2⟩,⟨882,[9, 10, 11, 0, 7, 3, 2, 4, 1, 8, 6, 5, 12, 13],[3, 8, 6, 5, 7, 11, 10, 4, 9, 0, 1, 2, 12, 13]⟩),
  (⟨6,0,1992,0,2⟩,⟨882,[9, 10, 11, 0, 6, 3, 2, 4, 1, 8, 7, 5, 12, 13],[3, 8, 6, 5, 7, 11, 4, 10, 9, 0, 1, 2, 12, 13]⟩),
  (⟨3,0,1992,0,2⟩,⟨432,[3, 8, 4, 6, 7, 9, 10, 11, 0, 2, 12, 13, 1, 5],[8, 12, 9, 0, 2, 13, 3, 4, 1, 5, 6, 7, 10, 11]⟩),
  (⟨12,384,1992,1,1⟩,⟨220,[4, 12, 8, 1, 11, 9, 10, 2, 7, 5, 13, 0, 6, 3],[11, 3, 7, 13, 0, 9, 12, 8, 2, 5, 6, 4, 1, 10]⟩),
  (⟨12,320,1992,1,1⟩,⟨220,[4, 12, 8, 1, 11, 9, 10, 2, 6, 5, 13, 0, 7, 3],[11, 3, 7, 13, 0, 9, 8, 12, 2, 5, 6, 4, 1, 10]⟩),
  (⟨12,1032,1992,1,1⟩,⟨700,[3, 5, 13, 0, 9, 4, 6, 7, 8, 12, 10, 11, 2, 1],[3, 13, 12, 0, 5, 1, 6, 7, 8, 4, 10, 11, 9, 2]⟩),
  (⟨12,520,1992,1,1⟩,⟨700,[3, 5, 13, 0, 10, 4, 6, 7, 8, 12, 9, 11, 2, 1],[3, 13, 12, 0, 5, 1, 6, 7, 8, 10, 4, 11, 9, 2]⟩),
  (⟨12,264,1992,1,1⟩,⟨932,[9, 10, 13, 3, 4, 6, 7, 1, 8, 0, 2, 11, 12, 5],[9, 7, 10, 3, 4, 13, 5, 6, 8, 0, 1, 11, 12, 2]⟩),
  (⟨10,0,1992,0,2⟩,⟨163,[5, 0, 8, 6, 7, 3, 11, 1, 12, 13, 2, 4, 10, 9],[1, 7, 10, 5, 11, 0, 3, 4, 2, 13, 12, 6, 8, 9]⟩),
  (⟨9,0,1992,0,2⟩,⟨163,[5, 0, 8, 6, 7, 3, 11, 1, 12, 13, 2, 4, 9, 10],[1, 7, 10, 5, 11, 0, 3, 4, 2, 12, 13, 6, 8, 9]⟩),
  (⟨8,0,1992,0,2⟩,⟨213,[5, 2, 6, 7, 0, 9, 10, 12, 13, 3, 8, 11, 4, 1],[4, 13, 1, 9, 12, 0, 2, 3, 10, 5, 6, 11, 7, 8]⟩)]
def path6_22 : List (Audit64.Path (Codec64.parse key6_22).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_22 : Quick64.row (Codec64.parse key6_22).rows (cert6_22.map Prod.fst) path6_22 = true := by decide
theorem pass6_22 : test key6_22 keys7 cert6_22 = true := by decide +kernel
theorem row6_22 : ready key6_22 keys7 := bundle _ _ cert6_22 path6_22 audit6_22 pass6_22
def key6_156 : Key := [0, 0, 4, 0, 4, 5, 1, 5, 1, 4, 133, 1, 6, 133, 134, 1, 1, 1, 133, 134, 135, 0, 11, 0, 10, 13, 0, 12, 13, 14]
def cert6_156 : List (Raw64.Move × Ticket) := [
  (⟨5,192,24,0,0⟩,⟨258,[9, 10, 2, 0, 1, 8, 6, 7, 5, 11, 3, 4],[3, 4, 2, 10, 11, 8, 6, 7, 5, 0, 1, 9]⟩),
  (⟨4,192,8,0,0⟩,⟨180,[11, 0, 5, 3, 4, 9, 10, 2, 8, 1, 6, 7],[1, 9, 7, 3, 4, 2, 10, 11, 8, 5, 6, 0]⟩),
  (⟨3,192,0,0,0⟩,⟨183,[3, 11, 4, 5, 9, 10, 6, 7, 8, 0, 2, 1],[9, 11, 10, 0, 2, 3, 6, 7, 8, 4, 5, 1]⟩),
  (⟨5,64,24,0,1⟩,⟨352,[0, 1, 6, 3, 4, 2, 12, 5, 10, 7, 8, 9, 11],[0, 1, 5, 3, 4, 7, 2, 9, 10, 11, 8, 12, 6]⟩),
  (⟨5,128,24,0,1⟩,⟨352,[0, 1, 7, 3, 4, 2, 12, 5, 9, 6, 8, 10, 11],[0, 1, 5, 3, 4, 7, 9, 2, 10, 8, 11, 12, 6]⟩),
  (⟨4,64,8,0,1⟩,⟨795,[6, 12, 1, 7, 0, 10, 5, 9, 4, 11, 2, 3, 8],[4, 2, 10, 11, 8, 6, 0, 3, 12, 7, 5, 9, 1]⟩),
  (⟨4,128,8,0,1⟩,⟨795,[7, 12, 1, 6, 0, 9, 5, 10, 4, 11, 2, 3, 8],[4, 2, 10, 11, 8, 6, 3, 0, 12, 5, 7, 9, 1]⟩),
  (⟨3,64,0,0,1⟩,⟨656,[12, 0, 2, 3, 8, 7, 9, 1, 4, 5, 11, 6, 10],[1, 7, 2, 3, 8, 9, 11, 5, 4, 6, 12, 10, 0]⟩),
  (⟨3,128,0,0,1⟩,⟨656,[12, 0, 2, 3, 8, 6, 10, 1, 4, 5, 11, 7, 9],[1, 7, 2, 3, 8, 9, 5, 11, 4, 12, 6, 10, 0]⟩),
  (⟨12,448,504,1,0⟩,⟨94,[12, 0, 1, 2, 9, 10, 11, 3, 4, 5, 6, 7, 8],[1, 2, 3, 7, 8, 9, 10, 11, 12, 4, 5, 6, 0]⟩),
  (⟨12,416,504,1,0⟩,⟨768,[5, 12, 7, 8, 6, 3, 4, 0, 1, 10, 9, 11, 2],[7, 8, 12, 5, 6, 0, 4, 2, 3, 10, 9, 11, 1]⟩),
  (⟨12,352,504,1,0⟩,⟨768,[5, 12, 6, 8, 7, 3, 4, 0, 1, 9, 10, 11, 2],[7, 8, 12, 5, 6, 0, 2, 4, 3, 9, 10, 11, 1]⟩),
  (⟨12,224,504,1,0⟩,⟨769,[5, 12, 6, 7, 8, 3, 4, 0, 1, 11, 9, 10, 2],[7, 8, 12, 5, 6, 0, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,400,504,1,0⟩,⟨766,[4, 12, 7, 8, 6, 3, 5, 1, 2, 10, 9, 11, 0],[12, 7, 8, 5, 0, 6, 4, 2, 3, 10, 9, 11, 1]⟩),
  (⟨12,336,504,1,0⟩,⟨766,[4, 12, 6, 8, 7, 3, 5, 1, 2, 9, 10, 11, 0],[12, 7, 8, 5, 0, 6, 2, 4, 3, 9, 10, 11, 1]⟩),
  (⟨12,208,504,1,0⟩,⟨767,[4, 12, 6, 7, 8, 3, 5, 1, 2, 11, 9, 10, 0],[12, 7, 8, 5, 0, 6, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,304,504,1,0⟩,⟨768,[8, 12, 4, 5, 3, 6, 7, 9, 10, 1, 0, 2, 11],[10, 9, 11, 4, 2, 3, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,176,504,1,0⟩,⟨766,[7, 12, 4, 5, 3, 6, 8, 10, 11, 1, 0, 2, 9],[10, 9, 11, 4, 2, 3, 5, 0, 6, 12, 7, 8, 1]⟩),
  (⟨12,112,504,1,0⟩,⟨766,[6, 12, 4, 5, 3, 7, 8, 9, 11, 1, 0, 2, 10],[10, 9, 11, 4, 2, 3, 0, 5, 6, 7, 12, 8, 1]⟩),
  (⟨12,392,504,1,0⟩,⟨766,[3, 12, 7, 8, 6, 4, 5, 0, 2, 10, 9, 11, 1],[7, 12, 8, 0, 5, 6, 4, 2, 3, 10, 9, 11, 1]⟩),
  (⟨12,328,504,1,0⟩,⟨766,[3, 12, 6, 8, 7, 4, 5, 0, 2, 9, 10, 11, 1],[7, 12, 8, 0, 5, 6, 2, 4, 3, 9, 10, 11, 1]⟩),
  (⟨12,200,504,1,0⟩,⟨767,[3, 12, 6, 7, 8, 4, 5, 0, 2, 11, 9, 10, 1],[7, 12, 8, 0, 5, 6, 2, 3, 4, 10, 11, 9, 1]⟩),
  (⟨12,296,504,1,0⟩,⟨768,[8, 12, 3, 5, 4, 6, 7, 9, 10, 0, 1, 2, 11],[9, 10, 11, 2, 4, 3, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,168,504,1,0⟩,⟨766,[7, 12, 3, 5, 4, 6, 8, 10, 11, 0, 1, 2, 9],[9, 10, 11, 2, 4, 3, 5, 0, 6, 12, 7, 8, 1]⟩),
  (⟨12,104,504,1,0⟩,⟨766,[6, 12, 3, 5, 4, 7, 8, 9, 11, 0, 1, 2, 10],[9, 10, 11, 2, 4, 3, 0, 5, 6, 7, 12, 8, 1]⟩),
  (⟨12,280,504,1,0⟩,⟨769,[8, 12, 3, 4, 5, 6, 7, 9, 10, 2, 0, 1, 11],[10, 11, 9, 2, 3, 4, 5, 6, 0, 7, 8, 12, 1]⟩),
  (⟨12,152,504,1,0⟩,⟨767,[7, 12, 3, 4, 5, 6, 8, 10, 11, 2, 0, 1, 9],[10, 11, 9, 2, 3, 4, 5, 0, 6, 12, 7, 8, 1]⟩),
  (⟨12,88,504,1,0⟩,⟨767,[6, 12, 3, 4, 5, 7, 8, 9, 11, 2, 0, 1, 10],[10, 11, 9, 2, 3, 4, 0, 5, 6, 7, 12, 8, 1]⟩),
  (⟨12,56,504,1,0⟩,⟨94,[12, 9, 10, 11, 0, 1, 2, 6, 7, 8, 3, 4, 5],[4, 5, 6, 10, 11, 12, 7, 8, 9, 1, 2, 3, 0]⟩),
  (⟨7,0,504,0,2⟩,⟨374,[10, 11, 3, 4, 5, 9, 12, 13, 7, 0, 1, 2, 6, 8],[9, 10, 11, 2, 3, 4, 12, 8, 13, 5, 0, 1, 6, 7]⟩),
  (⟨6,0,504,0,2⟩,⟨374,[9, 11, 3, 4, 5, 10, 12, 13, 6, 0, 1, 2, 7, 8],[9, 10, 11, 2, 3, 4, 8, 12, 13, 0, 5, 1, 6, 7]⟩),
  (⟨5,0,504,0,2⟩,⟨375,[0, 1, 6, 7, 8, 2, 12, 13, 5, 9, 10, 11, 3, 4],[0, 1, 5, 12, 13, 8, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨4,0,504,0,2⟩,⟨374,[1, 2, 6, 7, 8, 0, 12, 13, 4, 9, 10, 11, 3, 5],[5, 0, 1, 12, 8, 13, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨3,0,504,0,2⟩,⟨374,[0, 2, 6, 7, 8, 1, 12, 13, 3, 9, 10, 11, 4, 5],[0, 5, 1, 8, 12, 13, 2, 3, 4, 9, 10, 11, 6, 7]⟩),
  (⟨12,384,504,1,1⟩,⟨307,[10, 9, 11, 6, 13, 0, 1, 2, 12, 7, 8, 3, 4, 5],[5, 6, 7, 11, 12, 13, 3, 9, 10, 1, 0, 2, 8, 4]⟩),
  (⟨12,320,504,1,1⟩,⟨307,[9, 10, 11, 7, 13, 0, 1, 2, 12, 6, 8, 3, 4, 5],[5, 6, 7, 11, 12, 13, 9, 3, 10, 0, 1, 2, 8, 4]⟩),
  (⟨12,192,504,1,1⟩,⟨309,[11, 9, 10, 8, 13, 0, 1, 2, 12, 6, 7, 3, 4, 5],[5, 6, 7, 11, 12, 13, 9, 10, 3, 1, 2, 0, 8, 4]⟩),
  (⟨12,288,504,1,1⟩,⟨863,[13, 3, 4, 6, 7, 5, 8, 12, 2, 11, 0, 1, 9, 10],[10, 11, 8, 1, 2, 5, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,160,504,1,1⟩,⟨862,[13, 3, 4, 6, 8, 5, 7, 12, 2, 9, 0, 1, 10, 11],[10, 11, 8, 1, 2, 5, 3, 6, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,96,504,1,1⟩,⟨862,[13, 3, 4, 7, 8, 5, 6, 12, 2, 10, 0, 1, 9, 11],[10, 11, 8, 1, 2, 5, 6, 3, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,272,504,1,1⟩,⟨859,[13, 3, 5, 6, 7, 4, 8, 12, 0, 11, 1, 2, 9, 10],[8, 10, 11, 1, 5, 2, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,144,504,1,1⟩,⟨858,[13, 3, 5, 6, 8, 4, 7, 12, 0, 9, 1, 2, 10, 11],[8, 10, 11, 1, 5, 2, 3, 6, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,80,504,1,1⟩,⟨858,[13, 3, 5, 7, 8, 4, 6, 12, 0, 10, 1, 2, 9, 11],[8, 10, 11, 1, 5, 2, 6, 3, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,48,504,1,1⟩,⟨307,[1, 0, 2, 3, 13, 9, 10, 11, 12, 4, 5, 6, 7, 8],[1, 0, 2, 3, 9, 10, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨12,264,504,1,1⟩,⟨859,[13, 4, 5, 6, 7, 3, 8, 12, 1, 11, 0, 2, 9, 10],[10, 8, 11, 5, 1, 2, 3, 4, 6, 12, 13, 9, 7, 0]⟩),
  (⟨12,136,504,1,1⟩,⟨858,[13, 4, 5, 6, 8, 3, 7, 12, 1, 9, 0, 2, 10, 11],[10, 8, 11, 5, 1, 2, 3, 6, 4, 9, 12, 13, 7, 0]⟩),
  (⟨12,72,504,1,1⟩,⟨858,[13, 4, 5, 7, 8, 3, 6, 12, 1, 10, 0, 2, 9, 11],[10, 8, 11, 5, 1, 2, 6, 3, 4, 12, 9, 13, 7, 0]⟩),
  (⟨12,40,504,1,1⟩,⟨307,[0, 1, 2, 4, 13, 9, 10, 11, 12, 3, 5, 6, 7, 8],[0, 1, 2, 9, 3, 10, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨12,24,504,1,1⟩,⟨309,[2, 0, 1, 5, 13, 9, 10, 11, 12, 3, 4, 6, 7, 8],[1, 2, 0, 9, 10, 3, 11, 12, 13, 5, 6, 7, 8, 4]⟩),
  (⟨8,0,504,0,2⟩,⟨375,[9, 10, 3, 4, 5, 11, 12, 13, 8, 0, 1, 2, 6, 7],[9, 10, 11, 2, 3, 4, 12, 13, 8, 0, 1, 5, 6, 7]⟩)]
def path6_156 : List (Audit64.Path (Codec64.parse key6_156).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_156 : Quick64.row (Codec64.parse key6_156).rows (cert6_156.map Prod.fst) path6_156 = true := by decide
theorem pass6_156 : test key6_156 keys7 cert6_156 = true := by decide +kernel
theorem row6_156 : ready key6_156 keys7 := bundle _ _ cert6_156 path6_156 audit6_156 pass6_156
def key6_24 : Key := [0, 0, 0, 4, 1, 5, 1, 5, 1, 0, 6, 9, 0, 4, 9, 1, 10, 135, 0, 4, 5, 11, 1, 6, 133, 134, 135, 138]
def cert6_24 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨686,[11, 0, 9, 8, 6, 7, 2, 3, 4, 1, 10, 5],[1, 9, 6, 7, 8, 11, 4, 5, 3, 2, 10, 0]⟩)]
def path6_24 : List (Audit64.Path (Codec64.parse key6_24).rows) := [⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_24 : Quick64.row (Codec64.parse key6_24).rows (cert6_24.map Prod.fst) path6_24 = true := by decide
theorem pass6_24 : test key6_24 keys7 cert6_24 = true := by decide +kernel
theorem row6_24 : ready key6_24 keys7 := bundle _ _ cert6_24 path6_24 audit6_24 pass6_24
def key6_182 : Key := [0, 0, 4, 1, 4, 0, 0, 7, 0, 4, 7, 8, 1, 5, 132, 0, 5, 1, 7, 11, 132, 1, 8, 11, 132]
def cert6_182 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨217,[7, 4, 9, 6, 1, 8, 3, 2, 10, 5, 0],[10, 4, 7, 6, 1, 9, 3, 0, 5, 2, 8]⟩)]
def path6_182 : List (Audit64.Path (Codec64.parse key6_182).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_182 : Quick64.row (Codec64.parse key6_182).rows (cert6_182.map Prod.fst) path6_182 = true := by decide
theorem pass6_182 : test key6_182 keys7 cert6_182 = true := by decide +kernel
theorem row6_182 : ready key6_182 keys7 := bundle _ _ cert6_182 path6_182 audit6_182 pass6_182
def key6_453 : Key := [1, 1, 130, 1, 130, 131, 1, 0, 4, 0, 5, 8, 0, 8, 9, 0, 6, 10, 1, 1, 11, 130, 131, 132, 0, 7, 12, 0, 6, 12, 14]
def cert6_453 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨856,[8, 9, 0, 1, 4, 5, 11, 3, 10, 6, 7, 12, 2],[2, 3, 12, 7, 4, 5, 9, 10, 0, 1, 8, 6, 11]⟩)]
def path6_453 : List (Audit64.Path (Codec64.parse key6_453).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_453 : Quick64.row (Codec64.parse key6_453).rows (cert6_453.map Prod.fst) path6_453 = true := by decide
theorem pass6_453 : test key6_453 keys7 cert6_453 = true := by decide +kernel
theorem row6_453 : ready key6_453 keys7 := bundle _ _ cert6_453 path6_453 audit6_453 pass6_453
def key6_332 : Key := [1, 0, 1, 0, 6, 1, 132, 0, 4, 0, 6, 7, 9, 1, 5, 132, 134, 1, 5, 132, 134, 137, 0, 5, 7, 0, 8, 9, 13]
def cert6_332 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨435,[1, 0, 9, 2, 6, 5, 4, 7, 8, 10, 11, 3],[1, 0, 3, 11, 6, 5, 4, 7, 8, 2, 9, 10]⟩)]
def path6_332 : List (Audit64.Path (Codec64.parse key6_332).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_332 : Quick64.row (Codec64.parse key6_332).rows (cert6_332.map Prod.fst) path6_332 = true := by decide
theorem pass6_332 : test key6_332 keys7 cert6_332 = true := by decide +kernel
theorem row6_332 : ready key6_332 keys7 := bundle _ _ cert6_332 path6_332 audit6_332 pass6_332
def key6_289 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 8, 9, 10, 0, 5, 0, 6, 12, 1, 4, 131, 132, 133, 134, 135, 136, 0, 12, 13, 0, 7, 14, 15]
def cert6_289 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨488,[9, 10, 13, 8, 2, 11, 1, 0, 4, 5, 6, 12, 7, 3],[7, 6, 4, 13, 8, 9, 10, 12, 3, 0, 1, 5, 11, 2]⟩)]
def path6_289 : List (Audit64.Path (Codec64.parse key6_289).rows) := []
theorem audit6_289 : Quick64.row (Codec64.parse key6_289).rows (cert6_289.map Prod.fst) path6_289 = true := by decide
theorem pass6_289 : test key6_289 keys7 cert6_289 = true := by decide +kernel
theorem row6_289 : ready key6_289 keys7 := bundle _ _ cert6_289 path6_289 audit6_289 pass6_289
end Joined64
