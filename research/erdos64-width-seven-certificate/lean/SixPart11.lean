import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_124 : Key := [1, 1, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 133, 134, 135, 136, 0, 6, 8, 0, 6, 7, 12, 0, 4, 5, 6, 0, 9, 10, 11]
def cert5_124 : List (Raw64.Move × Ticket) := [
  (⟨1,24,1,0,0⟩,⟨283,[1, 3, 4, 10, 11, 5, 6, 7, 8, 9, 2, 0],[11, 0, 10, 1, 2, 5, 6, 7, 8, 9, 3, 4]⟩),
  (⟨1,40,1,0,0⟩,⟨351,[4, 8, 1, 9, 2, 5, 11, 3, 0, 10, 6, 7],[8, 2, 4, 7, 0, 5, 10, 11, 1, 3, 9, 6]⟩),
  (⟨1,48,1,0,0⟩,⟨351,[3, 9, 1, 8, 2, 5, 11, 4, 0, 10, 6, 7],[8, 2, 4, 0, 7, 5, 10, 11, 3, 1, 9, 6]⟩),
  (⟨1,72,1,0,0⟩,⟨351,[4, 8, 1, 9, 2, 6, 11, 3, 0, 10, 5, 7],[8, 2, 4, 7, 0, 10, 5, 11, 1, 3, 9, 6]⟩),
  (⟨1,80,1,0,0⟩,⟨351,[3, 9, 1, 8, 2, 6, 11, 4, 0, 10, 5, 7],[8, 2, 4, 0, 7, 10, 5, 11, 3, 1, 9, 6]⟩),
  (⟨1,136,1,0,0⟩,⟨351,[4, 8, 1, 9, 2, 7, 11, 3, 0, 10, 5, 6],[8, 2, 4, 7, 0, 10, 11, 5, 1, 3, 9, 6]⟩),
  (⟨1,144,1,0,0⟩,⟨351,[3, 9, 1, 8, 2, 7, 11, 4, 0, 10, 5, 6],[8, 2, 4, 0, 7, 10, 11, 5, 3, 1, 9, 6]⟩),
  (⟨0,10,0,0,0⟩,⟨184,[10, 2, 1, 3, 4, 0, 11, 5, 6, 7, 8, 9],[5, 2, 1, 3, 4, 7, 8, 9, 10, 11, 0, 6]⟩),
  (⟨0,18,0,0,0⟩,⟨184,[10, 2, 1, 4, 3, 0, 11, 5, 6, 7, 9, 8],[5, 2, 1, 4, 3, 7, 8, 9, 11, 10, 0, 6]⟩),
  (⟨0,24,0,0,0⟩,⟨365,[1, 10, 5, 6, 7, 0, 3, 4, 11, 2, 8, 9],[5, 0, 9, 6, 7, 2, 3, 4, 10, 11, 1, 8]⟩),
  (⟨0,34,0,0,0⟩,⟨241,[2, 3, 4, 10, 6, 7, 8, 9, 11, 0, 1, 5],[9, 10, 0, 1, 2, 11, 4, 5, 6, 7, 3, 8]⟩),
  (⟨0,40,0,0,0⟩,⟨175,[8, 2, 6, 7, 1, 10, 0, 9, 4, 5, 3, 11],[6, 4, 1, 10, 8, 9, 2, 3, 0, 7, 5, 11]⟩),
  (⟨0,48,0,0,0⟩,⟨175,[9, 2, 6, 7, 1, 10, 0, 8, 3, 5, 4, 11],[6, 4, 1, 8, 10, 9, 2, 3, 7, 0, 5, 11]⟩),
  (⟨0,66,0,0,0⟩,⟨241,[2, 3, 4, 10, 5, 7, 8, 9, 11, 0, 1, 6],[9, 10, 0, 1, 2, 4, 11, 5, 6, 7, 3, 8]⟩),
  (⟨0,72,0,0,0⟩,⟨175,[8, 2, 5, 7, 1, 10, 0, 9, 4, 6, 3, 11],[6, 4, 1, 10, 8, 2, 9, 3, 0, 7, 5, 11]⟩),
  (⟨0,80,0,0,0⟩,⟨175,[9, 2, 5, 7, 1, 10, 0, 8, 3, 6, 4, 11],[6, 4, 1, 8, 10, 2, 9, 3, 7, 0, 5, 11]⟩),
  (⟨0,130,0,0,0⟩,⟨241,[2, 3, 4, 10, 5, 6, 8, 9, 11, 0, 1, 7],[9, 10, 0, 1, 2, 4, 5, 11, 6, 7, 3, 8]⟩),
  (⟨0,136,0,0,0⟩,⟨175,[8, 2, 5, 6, 1, 10, 0, 9, 4, 7, 3, 11],[6, 4, 1, 10, 8, 2, 3, 9, 0, 7, 5, 11]⟩),
  (⟨0,144,0,0,0⟩,⟨175,[9, 2, 5, 6, 1, 10, 0, 8, 3, 7, 4, 11],[6, 4, 1, 8, 10, 2, 3, 9, 7, 0, 5, 11]⟩),
  (⟨1,8,1,0,1⟩,⟨425,[0, 3, 10, 8, 11, 12, 4, 9, 5, 6, 7, 2, 1],[0, 12, 11, 1, 6, 8, 9, 10, 3, 7, 2, 4, 5]⟩),
  (⟨1,16,1,0,1⟩,⟨425,[0, 4, 10, 9, 11, 12, 3, 8, 5, 6, 7, 2, 1],[0, 12, 11, 6, 1, 8, 9, 10, 7, 3, 2, 4, 5]⟩),
  (⟨1,32,1,0,1⟩,⟨245,[1, 6, 7, 11, 8, 9, 10, 0, 12, 5, 2, 3, 4],[7, 0, 10, 11, 12, 9, 1, 2, 4, 5, 6, 3, 8]⟩),
  (⟨1,64,1,0,1⟩,⟨245,[1, 5, 7, 11, 8, 9, 10, 0, 12, 6, 2, 3, 4],[7, 0, 10, 11, 12, 1, 9, 2, 4, 5, 6, 3, 8]⟩),
  (⟨1,128,1,0,1⟩,⟨245,[1, 5, 6, 11, 8, 9, 10, 0, 12, 7, 2, 3, 4],[7, 0, 10, 11, 12, 1, 2, 9, 4, 5, 6, 3, 8]⟩),
  (⟨0,2,0,0,1⟩,⟨121,[8, 9, 0, 5, 6, 7, 12, 2, 11, 3, 4, 1, 10],[2, 11, 7, 9, 10, 3, 4, 5, 0, 1, 12, 8, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨180,[0, 10, 5, 6, 7, 12, 11, 4, 1, 8, 2, 3, 9],[0, 8, 10, 11, 7, 2, 3, 4, 9, 12, 1, 6, 5]⟩),
  (⟨0,16,0,0,1⟩,⟨180,[0, 10, 5, 6, 7, 12, 11, 3, 1, 9, 2, 4, 8],[0, 8, 10, 7, 11, 2, 3, 4, 12, 9, 1, 6, 5]⟩),
  (⟨0,32,0,0,1⟩,⟨277,[11, 5, 1, 8, 9, 12, 6, 7, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 1, 6, 7, 3, 4, 11, 0, 5]⟩),
  (⟨0,64,0,0,1⟩,⟨277,[11, 6, 1, 8, 9, 12, 5, 7, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 6, 1, 7, 3, 4, 11, 0, 5]⟩),
  (⟨0,128,0,0,1⟩,⟨277,[11, 7, 1, 8, 9, 12, 5, 6, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 6, 7, 1, 3, 4, 11, 0, 5]⟩),
  (⟨12,152,251,1,0⟩,⟨141,[2, 10, 8, 9, 5, 6, 3, 4, 0, 1, 12, 11, 7],[8, 9, 0, 6, 7, 4, 5, 12, 2, 3, 1, 11, 10]⟩),
  (⟨12,88,251,1,0⟩,⟨141,[2, 10, 8, 9, 5, 7, 3, 4, 0, 1, 12, 11, 6],[8, 9, 0, 6, 7, 4, 12, 5, 2, 3, 1, 11, 10]⟩),
  (⟨12,56,251,1,0⟩,⟨141,[2, 10, 8, 9, 6, 7, 3, 4, 0, 1, 12, 11, 5],[8, 9, 0, 6, 7, 12, 4, 5, 2, 3, 1, 11, 10]⟩),
  (⟨12,146,251,1,0⟩,⟨13,[8, 12, 2, 11, 7, 0, 10, 9, 5, 6, 3, 4, 1],[5, 12, 2, 10, 11, 8, 9, 4, 0, 7, 6, 3, 1]⟩),
  (⟨12,82,251,1,0⟩,⟨13,[8, 12, 2, 11, 6, 0, 10, 9, 5, 7, 3, 4, 1],[5, 12, 2, 10, 11, 8, 4, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,50,251,1,0⟩,⟨13,[8, 12, 2, 11, 5, 0, 10, 9, 6, 7, 3, 4, 1],[5, 12, 2, 10, 11, 4, 8, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,138,251,1,0⟩,⟨13,[9, 12, 2, 11, 7, 0, 10, 8, 5, 6, 4, 3, 1],[5, 12, 2, 11, 10, 8, 9, 4, 7, 0, 6, 3, 1]⟩),
  (⟨12,74,251,1,0⟩,⟨13,[9, 12, 2, 11, 6, 0, 10, 8, 5, 7, 4, 3, 1],[5, 12, 2, 11, 10, 8, 4, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,42,251,1,0⟩,⟨13,[9, 12, 2, 11, 5, 0, 10, 8, 6, 7, 4, 3, 1],[5, 12, 2, 11, 10, 4, 8, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,26,251,1,0⟩,⟨290,[12, 3, 4, 0, 5, 6, 7, 11, 8, 9, 1, 2, 10],[3, 10, 11, 1, 2, 4, 5, 6, 8, 9, 12, 7, 0]⟩),
  (⟨12,145,251,1,0⟩,⟨13,[8, 12, 2, 11, 7, 1, 10, 9, 5, 6, 3, 4, 0],[12, 5, 2, 10, 11, 8, 9, 4, 0, 7, 6, 3, 1]⟩),
  (⟨12,81,251,1,0⟩,⟨13,[8, 12, 2, 11, 6, 1, 10, 9, 5, 7, 3, 4, 0],[12, 5, 2, 10, 11, 8, 4, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,49,251,1,0⟩,⟨13,[8, 12, 2, 11, 5, 1, 10, 9, 6, 7, 3, 4, 0],[12, 5, 2, 10, 11, 4, 8, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,137,251,1,0⟩,⟨13,[9, 12, 2, 11, 7, 1, 10, 8, 5, 6, 4, 3, 0],[12, 5, 2, 11, 10, 8, 9, 4, 7, 0, 6, 3, 1]⟩),
  (⟨12,73,251,1,0⟩,⟨13,[9, 12, 2, 11, 6, 1, 10, 8, 5, 7, 4, 3, 0],[12, 5, 2, 11, 10, 8, 4, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,41,251,1,0⟩,⟨13,[9, 12, 2, 11, 5, 1, 10, 8, 6, 7, 4, 3, 0],[12, 5, 2, 11, 10, 4, 8, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,25,251,1,0⟩,⟨290,[12, 3, 4, 1, 5, 6, 7, 11, 8, 9, 0, 2, 10],[10, 3, 11, 1, 2, 4, 5, 6, 8, 9, 12, 7, 0]⟩)]
def path5_124 : List (Audit64.Path (Codec64.parse key5_124).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_124 : Quick64.row (Codec64.parse key5_124).rows (cert5_124.map Prod.fst) path5_124 = true := by decide
theorem pass5_124 : test key5_124 keys6 cert5_124 = true := by decide +kernel
theorem row5_124 : ready key5_124 keys6 := bundle _ _ cert5_124 path5_124 audit5_124 pass5_124
def key5_20 : Key := [0, 0, 1, 1, 132, 0, 4, 5, 1, 5, 1, 5, 1, 8, 132, 133, 0, 4, 7, 0, 4, 6, 12]
def cert5_20 : List (Raw64.Move × Ticket) := [
  (⟨5,64,12,0,1⟩,⟨177,[4, 1, 2, 3, 10, 8, 9, 7, 6, 5, 0],[10, 1, 2, 3, 0, 9, 8, 7, 5, 6, 4]⟩),
  (⟨3,32,4,0,1⟩,⟨387,[5, 7, 4, 0, 8, 6, 9, 2, 3, 1, 10],[3, 9, 7, 8, 2, 0, 5, 1, 4, 6, 10]⟩),
  (⟨3,64,4,0,1⟩,⟨387,[6, 7, 4, 0, 8, 5, 9, 2, 3, 1, 10],[3, 9, 7, 8, 2, 5, 0, 1, 4, 6, 10]⟩),
  (⟨2,32,0,0,1⟩,⟨318,[10, 8, 9, 6, 0, 4, 2, 7, 1, 3, 5],[4, 8, 6, 9, 5, 10, 3, 7, 1, 2, 0]⟩),
  (⟨2,64,0,0,1⟩,⟨318,[10, 8, 9, 5, 0, 4, 2, 7, 1, 3, 6],[4, 8, 6, 9, 5, 3, 10, 7, 1, 2, 0]⟩),
  (⟨10,140,236,1,0⟩,⟨308,[7, 0, 10, 2, 3, 4, 1, 8, 9, 5, 6],[1, 6, 3, 4, 5, 9, 10, 0, 7, 8, 2]⟩),
  (⟨7,0,236,0,2⟩,⟨239,[4, 2, 3, 0, 10, 11, 5, 6, 8, 9, 7, 1],[3, 11, 1, 2, 0, 6, 7, 10, 8, 9, 4, 5]⟩),
  (⟨6,0,236,0,2⟩,⟨254,[1, 2, 3, 7, 0, 8, 9, 6, 4, 5, 10, 11],[4, 0, 1, 2, 8, 9, 7, 3, 5, 6, 10, 11]⟩),
  (⟨5,0,236,0,2⟩,⟨254,[1, 2, 3, 7, 0, 8, 9, 5, 4, 6, 10, 11],[4, 0, 1, 2, 8, 7, 9, 3, 5, 6, 10, 11]⟩),
  (⟨3,0,236,0,2⟩,⟨163,[3, 8, 0, 2, 4, 10, 11, 9, 7, 5, 6, 1],[2, 11, 3, 0, 4, 9, 10, 8, 1, 7, 5, 6]⟩),
  (⟨2,0,236,0,2⟩,⟨163,[2, 9, 0, 3, 4, 10, 11, 8, 7, 5, 6, 1],[2, 11, 0, 3, 4, 9, 10, 8, 7, 1, 5, 6]⟩),
  (⟨10,192,236,1,1⟩,⟨344,[7, 1, 2, 3, 5, 11, 10, 0, 6, 8, 9, 4],[7, 1, 2, 3, 11, 4, 8, 0, 9, 10, 6, 5]⟩),
  (⟨10,160,236,1,1⟩,⟨344,[7, 1, 2, 3, 6, 11, 10, 0, 5, 8, 9, 4],[7, 1, 2, 3, 11, 8, 4, 0, 9, 10, 6, 5]⟩),
  (⟨10,136,236,1,1⟩,⟨10,[1, 10, 0, 3, 4, 2, 9, 8, 5, 6, 11, 7],[2, 0, 5, 3, 4, 8, 9, 11, 7, 6, 1, 10]⟩),
  (⟨10,132,236,1,1⟩,⟨10,[1, 10, 0, 2, 4, 3, 8, 9, 5, 6, 11, 7],[2, 0, 3, 5, 4, 8, 9, 11, 6, 7, 1, 10]⟩),
  (⟨10,12,236,1,1⟩,⟨314,[11, 8, 9, 1, 7, 0, 2, 3, 10, 5, 6, 4],[5, 3, 6, 7, 11, 9, 10, 4, 1, 2, 8, 0]⟩),
  (⟨10,128,236,1,2⟩,⟨441,[5, 6, 11, 12, 0, 4, 7, 1, 8, 9, 10, 2, 3],[4, 7, 11, 12, 5, 0, 1, 6, 8, 9, 10, 2, 3]⟩),
  (⟨10,64,236,1,2⟩,⟨458,[2, 3, 6, 7, 0, 8, 9, 11, 12, 10, 1, 4, 5],[4, 10, 0, 1, 11, 12, 2, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,32,236,1,2⟩,⟨458,[2, 3, 5, 7, 0, 8, 9, 11, 12, 10, 1, 4, 6],[4, 10, 0, 1, 11, 2, 12, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,8,236,1,2⟩,⟨439,[5, 6, 11, 12, 8, 10, 4, 2, 1, 3, 9, 0, 7],[11, 8, 7, 9, 6, 0, 1, 12, 4, 10, 5, 2, 3]⟩),
  (⟨10,4,236,1,2⟩,⟨439,[5, 6, 11, 12, 9, 10, 4, 3, 1, 2, 8, 0, 7],[11, 8, 9, 7, 6, 0, 1, 12, 10, 4, 5, 2, 3]⟩)]
def path5_20 : List (Audit64.Path (Codec64.parse key5_20).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_20 : Quick64.row (Codec64.parse key5_20).rows (cert5_20.map Prod.fst) path5_20 = true := by decide
theorem pass5_20 : test key5_20 keys6 cert5_20 = true := by decide +kernel
theorem row5_20 : ready key5_20 keys6 := bundle _ _ cert5_20 path5_20 audit5_20 pass5_20
def key5_22 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 7, 1, 0, 8, 1, 5, 1, 5, 1, 10, 0, 4, 9, 10]
def cert5_22 : List (Raw64.Move × Ticket) := [
  (⟨3,4,0,0,0⟩,⟨41,[1, 3, 0, 5, 4, 6, 2, 10, 9, 7, 8],[2, 0, 6, 1, 4, 3, 5, 9, 10, 8, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨20,[3, 6, 0, 10, 4, 2, 5, 7, 8, 1, 9, 11],[2, 9, 5, 0, 4, 6, 1, 7, 8, 10, 3, 11]⟩)]
def path5_22 : List (Audit64.Path (Codec64.parse key5_22).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_22 : Quick64.row (Codec64.parse key5_22).rows (cert5_22.map Prod.fst) path5_22 = true := by decide
theorem pass5_22 : test key5_22 keys6 cert5_22 = true := by decide +kernel
theorem row5_22 : ready key5_22 keys6 := bundle _ _ cert5_22 path5_22 audit5_22 pass5_22
def key5_167 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 0, 5, 6, 0, 1, 10, 0, 4, 10, 0, 9, 10, 11, 0, 7, 8, 12]
def cert5_167 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨233,[6, 1, 2, 10, 5, 9, 7, 0, 4, 3, 8],[7, 1, 2, 9, 8, 4, 0, 6, 10, 5, 3]⟩),
  (⟨7,8,0,0,0⟩,⟨233,[6, 1, 2, 10, 5, 9, 7, 0, 3, 4, 8],[7, 1, 2, 8, 9, 4, 0, 6, 10, 5, 3]⟩),
  (⟨7,0,0,0,1⟩,⟨39,[5, 6, 8, 9, 7, 11, 0, 1, 2, 10, 3, 4],[6, 7, 8, 10, 11, 0, 1, 4, 2, 3, 9, 5]⟩)]
def path5_167 : List (Audit64.Path (Codec64.parse key5_167).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit5_167 : Quick64.row (Codec64.parse key5_167).rows (cert5_167.map Prod.fst) path5_167 = true := by decide
theorem pass5_167 : test key5_167 keys6 cert5_167 = true := by decide +kernel
theorem row5_167 : ready key5_167 keys6 := bundle _ _ cert5_167 path5_167 audit5_167 pass5_167
def key5_24 : Key := [0, 0, 1, 4, 1, 5, 1, 0, 5, 8, 1, 1, 132, 1, 5, 132, 137, 0, 4, 11, 12, 0, 4, 9, 10]
def cert5_24 : List (Raw64.Move × Ticket) := [
  (⟨8,64,0,0,0⟩,⟨442,[2, 7, 6, 3, 4, 0, 9, 8, 10, 1, 5],[5, 9, 0, 3, 4, 10, 2, 1, 7, 6, 8]⟩),
  (⟨8,8,0,0,0⟩,⟨363,[7, 9, 4, 2, 0, 8, 3, 5, 1, 6, 10],[4, 8, 3, 6, 2, 7, 9, 0, 5, 1, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨405,[3, 4, 2, 7, 6, 11, 8, 10, 1, 5, 0, 9],[10, 8, 2, 0, 1, 9, 4, 3, 6, 11, 7, 5]⟩)]
def path5_24 : List (Audit64.Path (Codec64.parse key5_24).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_24 : Quick64.row (Codec64.parse key5_24).rows (cert5_24.map Prod.fst) path5_24 = true := by decide
theorem pass5_24 : test key5_24 keys6 cert5_24 = true := by decide +kernel
theorem row5_24 : ready key5_24 keys6 := bundle _ _ cert5_24 path5_24 audit5_24 pass5_24
def key5_103 : Key := [1, 0, 0, 4, 1, 130, 1, 130, 133, 0, 6, 7, 8, 0, 5, 6, 0, 5, 1, 5, 11, 133, 134, 1, 11, 1, 10, 133, 134]
def cert5_103 : List (Raw64.Move × Ticket) := [
  (⟨8,1,0,0,0⟩,⟨165,[7, 8, 10, 5, 2, 1, 3, 4, 6, 9, 0],[10, 5, 4, 6, 7, 3, 8, 0, 1, 9, 2]⟩),
  (⟨8,0,0,0,1⟩,⟨329,[10, 1, 0, 7, 8, 2, 9, 11, 6, 3, 4, 5],[2, 1, 5, 9, 10, 11, 8, 3, 4, 6, 0, 7]⟩)]
def path5_103 : List (Audit64.Path (Codec64.parse key5_103).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_103 : Quick64.row (Codec64.parse key5_103).rows (cert5_103.map Prod.fst) path5_103 = true := by decide
theorem pass5_103 : test key5_103 keys6 cert5_103 = true := by decide +kernel
theorem row5_103 : ready key5_103 keys6 := bundle _ _ cert5_103 path5_103 audit5_103 pass5_103
def key5_59 : Key := [0, 1, 0, 4, 0, 4, 1, 7, 0, 4, 7, 1, 6, 1, 9, 134, 0, 5, 6, 8]
def cert5_59 : List (Raw64.Move × Ticket) := [
  (⟨4,2,0,0,0⟩,⟨54,[4, 0, 6, 8, 5, 3, 1, 7, 2],[1, 6, 8, 5, 0, 4, 2, 7, 3]⟩),
  (⟨4,0,0,0,1⟩,⟨55,[2, 4, 7, 0, 3, 1, 5, 6, 9, 8],[3, 5, 0, 4, 1, 6, 7, 2, 9, 8]⟩)]
def path5_59 : List (Audit64.Path (Codec64.parse key5_59).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_59 : Quick64.row (Codec64.parse key5_59).rows (cert5_59.map Prod.fst) path5_59 = true := by decide
theorem pass5_59 : test key5_59 keys6 cert5_59 = true := by decide +kernel
theorem row5_59 : ready key5_59 keys6 := bundle _ _ cert5_59 path5_59 audit5_59 pass5_59
def key5_50 : Key := [0, 0, 4, 1, 5, 1, 4, 132, 1, 0, 6, 7, 8, 0, 5, 0, 4, 1, 10, 132, 133, 1, 10, 132, 133, 138, 1, 11, 132, 133, 138, 139, 1, 11, 132, 133, 138, 139, 140]
def cert5_50 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨249,[0, 8, 9, 4, 2, 10, 11, 5, 3, 1, 7, 6],[0, 9, 4, 8, 3, 7, 11, 10, 1, 2, 5, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨247,[6, 10, 11, 4, 0, 3, 1, 7, 12, 5, 8, 9, 2],[4, 6, 12, 5, 3, 9, 0, 7, 10, 11, 1, 2, 8]⟩)]
def path5_50 : List (Audit64.Path (Codec64.parse key5_50).rows) := []
theorem audit5_50 : Quick64.row (Codec64.parse key5_50).rows (cert5_50.map Prod.fst) path5_50 = true := by decide
theorem pass5_50 : test key5_50 keys6 cert5_50 = true := by decide +kernel
theorem row5_50 : ready key5_50 keys6 := bundle _ _ cert5_50 path5_50 audit5_50 pass5_50
def key5_111 : Key := [1, 0, 4, 0, 1, 130, 1, 0, 5, 8, 1, 6, 130, 133, 0, 5, 6, 9, 0, 4, 6, 7]
def cert5_111 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨266,[2, 6, 0, 5, 4, 9, 1, 7, 3, 8],[2, 6, 0, 8, 4, 3, 1, 7, 9, 5]⟩)]
def path5_111 : List (Audit64.Path (Codec64.parse key5_111).rows) := [⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_111 : Quick64.row (Codec64.parse key5_111).rows (cert5_111.map Prod.fst) path5_111 = true := by decide
theorem pass5_111 : test key5_111 keys6 cert5_111 = true := by decide +kernel
theorem row5_111 : ready key5_111 keys6 := bundle _ _ cert5_111 path5_111 audit5_111 pass5_111
def key5_165 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 0, 0, 6, 7, 0, 4, 5, 0, 9, 10, 1, 8, 130, 131, 132, 133, 0, 8, 11, 12, 1, 8]
def cert5_165 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨6,[5, 6, 4, 8, 0, 1, 2, 3, 7, 10, 11, 9],[4, 5, 6, 7, 2, 0, 1, 8, 3, 11, 9, 10]⟩)]
def path5_165 : List (Audit64.Path (Codec64.parse key5_165).rows) := [⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_165 : Quick64.row (Codec64.parse key5_165).rows (cert5_165.map Prod.fst) path5_165 = true := by decide
theorem pass5_165 : test key5_165 keys6 cert5_165 = true := by decide +kernel
theorem row5_165 : ready key5_165 keys6 := bundle _ _ cert5_165 path5_165 audit5_165 pass5_165
end Joined64
