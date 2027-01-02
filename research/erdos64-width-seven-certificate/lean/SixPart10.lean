import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_123 : Key := [1, 1, 0, 1, 1, 133, 1, 133, 134, 1, 133, 134, 135, 1, 133, 134, 135, 136, 0, 6, 7, 0, 6, 8, 12, 0, 4, 5, 6, 0, 9, 10, 11]
def cert5_123 : List (Raw64.Move × Ticket) := [
  (⟨1,24,1,0,0⟩,⟨282,[1, 3, 4, 10, 11, 5, 6, 7, 8, 9, 2, 0],[11, 0, 10, 1, 2, 5, 6, 7, 8, 9, 3, 4]⟩),
  (⟨1,40,1,0,0⟩,⟨351,[4, 9, 1, 8, 2, 5, 11, 3, 0, 10, 6, 7],[8, 2, 4, 7, 0, 5, 10, 11, 3, 1, 9, 6]⟩),
  (⟨1,48,1,0,0⟩,⟨351,[3, 8, 1, 9, 2, 5, 11, 4, 0, 10, 6, 7],[8, 2, 4, 0, 7, 5, 10, 11, 1, 3, 9, 6]⟩),
  (⟨1,72,1,0,0⟩,⟨351,[4, 9, 1, 8, 2, 6, 11, 3, 0, 10, 5, 7],[8, 2, 4, 7, 0, 10, 5, 11, 3, 1, 9, 6]⟩),
  (⟨1,80,1,0,0⟩,⟨351,[3, 8, 1, 9, 2, 6, 11, 4, 0, 10, 5, 7],[8, 2, 4, 0, 7, 10, 5, 11, 1, 3, 9, 6]⟩),
  (⟨1,136,1,0,0⟩,⟨351,[4, 9, 1, 8, 2, 7, 11, 3, 0, 10, 5, 6],[8, 2, 4, 7, 0, 10, 11, 5, 3, 1, 9, 6]⟩),
  (⟨1,144,1,0,0⟩,⟨351,[3, 8, 1, 9, 2, 7, 11, 4, 0, 10, 5, 6],[8, 2, 4, 0, 7, 10, 11, 5, 1, 3, 9, 6]⟩),
  (⟨0,10,0,0,0⟩,⟨184,[10, 2, 1, 3, 4, 0, 11, 5, 6, 7, 9, 8],[5, 2, 1, 3, 4, 7, 8, 9, 11, 10, 0, 6]⟩),
  (⟨0,18,0,0,0⟩,⟨184,[10, 2, 1, 4, 3, 0, 11, 5, 6, 7, 8, 9],[5, 2, 1, 4, 3, 7, 8, 9, 10, 11, 0, 6]⟩),
  (⟨0,24,0,0,0⟩,⟨364,[1, 10, 5, 6, 7, 0, 3, 4, 11, 2, 8, 9],[5, 0, 9, 6, 7, 2, 3, 4, 10, 11, 1, 8]⟩),
  (⟨0,34,0,0,0⟩,⟨240,[2, 3, 4, 10, 6, 7, 8, 9, 11, 0, 1, 5],[9, 10, 0, 1, 2, 11, 4, 5, 6, 7, 3, 8]⟩),
  (⟨0,40,0,0,0⟩,⟨175,[9, 2, 6, 7, 1, 10, 0, 8, 4, 5, 3, 11],[6, 4, 1, 10, 8, 9, 2, 3, 7, 0, 5, 11]⟩),
  (⟨0,48,0,0,0⟩,⟨175,[8, 2, 6, 7, 1, 10, 0, 9, 3, 5, 4, 11],[6, 4, 1, 8, 10, 9, 2, 3, 0, 7, 5, 11]⟩),
  (⟨0,66,0,0,0⟩,⟨240,[2, 3, 4, 10, 5, 7, 8, 9, 11, 0, 1, 6],[9, 10, 0, 1, 2, 4, 11, 5, 6, 7, 3, 8]⟩),
  (⟨0,72,0,0,0⟩,⟨175,[9, 2, 5, 7, 1, 10, 0, 8, 4, 6, 3, 11],[6, 4, 1, 10, 8, 2, 9, 3, 7, 0, 5, 11]⟩),
  (⟨0,80,0,0,0⟩,⟨175,[8, 2, 5, 7, 1, 10, 0, 9, 3, 6, 4, 11],[6, 4, 1, 8, 10, 2, 9, 3, 0, 7, 5, 11]⟩),
  (⟨0,130,0,0,0⟩,⟨240,[2, 3, 4, 10, 5, 6, 8, 9, 11, 0, 1, 7],[9, 10, 0, 1, 2, 4, 5, 11, 6, 7, 3, 8]⟩),
  (⟨0,136,0,0,0⟩,⟨175,[9, 2, 5, 6, 1, 10, 0, 8, 4, 7, 3, 11],[6, 4, 1, 10, 8, 2, 3, 9, 7, 0, 5, 11]⟩),
  (⟨0,144,0,0,0⟩,⟨175,[8, 2, 5, 6, 1, 10, 0, 9, 3, 7, 4, 11],[6, 4, 1, 8, 10, 2, 3, 9, 0, 7, 5, 11]⟩),
  (⟨1,8,1,0,1⟩,⟨425,[0, 3, 10, 9, 11, 12, 4, 8, 5, 6, 7, 2, 1],[0, 12, 11, 1, 6, 8, 9, 10, 7, 3, 2, 4, 5]⟩),
  (⟨1,16,1,0,1⟩,⟨425,[0, 4, 10, 8, 11, 12, 3, 9, 5, 6, 7, 2, 1],[0, 12, 11, 6, 1, 8, 9, 10, 3, 7, 2, 4, 5]⟩),
  (⟨1,32,1,0,1⟩,⟨244,[1, 6, 7, 11, 8, 9, 10, 0, 12, 5, 2, 3, 4],[7, 0, 10, 11, 12, 9, 1, 2, 4, 5, 6, 3, 8]⟩),
  (⟨1,64,1,0,1⟩,⟨244,[1, 5, 7, 11, 8, 9, 10, 0, 12, 6, 2, 3, 4],[7, 0, 10, 11, 12, 1, 9, 2, 4, 5, 6, 3, 8]⟩),
  (⟨1,128,1,0,1⟩,⟨244,[1, 5, 6, 11, 8, 9, 10, 0, 12, 7, 2, 3, 4],[7, 0, 10, 11, 12, 1, 2, 9, 4, 5, 6, 3, 8]⟩),
  (⟨0,2,0,0,1⟩,⟨120,[8, 9, 0, 5, 6, 7, 12, 2, 11, 3, 4, 1, 10],[2, 11, 7, 9, 10, 3, 4, 5, 0, 1, 12, 8, 6]⟩),
  (⟨0,8,0,0,1⟩,⟨180,[0, 10, 5, 6, 7, 12, 11, 4, 1, 9, 2, 3, 8],[0, 8, 10, 11, 7, 2, 3, 4, 12, 9, 1, 6, 5]⟩),
  (⟨0,16,0,0,1⟩,⟨180,[0, 10, 5, 6, 7, 12, 11, 3, 1, 8, 2, 4, 9],[0, 8, 10, 7, 11, 2, 3, 4, 9, 12, 1, 6, 5]⟩),
  (⟨0,32,0,0,1⟩,⟨276,[11, 5, 1, 8, 9, 12, 6, 7, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 1, 6, 7, 3, 4, 11, 0, 5]⟩),
  (⟨0,64,0,0,1⟩,⟨276,[11, 6, 1, 8, 9, 12, 5, 7, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 6, 1, 7, 3, 4, 11, 0, 5]⟩),
  (⟨0,128,0,0,1⟩,⟨276,[11, 7, 1, 8, 9, 12, 5, 6, 3, 4, 0, 10, 2],[10, 2, 12, 8, 9, 6, 7, 1, 3, 4, 11, 0, 5]⟩),
  (⟨12,152,251,1,0⟩,⟨140,[2, 10, 8, 9, 5, 6, 3, 4, 0, 1, 12, 11, 7],[8, 9, 0, 6, 7, 4, 5, 12, 2, 3, 1, 11, 10]⟩),
  (⟨12,88,251,1,0⟩,⟨140,[2, 10, 8, 9, 5, 7, 3, 4, 0, 1, 12, 11, 6],[8, 9, 0, 6, 7, 4, 12, 5, 2, 3, 1, 11, 10]⟩),
  (⟨12,56,251,1,0⟩,⟨140,[2, 10, 8, 9, 6, 7, 3, 4, 0, 1, 12, 11, 5],[8, 9, 0, 6, 7, 12, 4, 5, 2, 3, 1, 11, 10]⟩),
  (⟨12,146,251,1,0⟩,⟨13,[9, 12, 2, 11, 7, 0, 10, 8, 5, 6, 3, 4, 1],[5, 12, 2, 10, 11, 8, 9, 4, 7, 0, 6, 3, 1]⟩),
  (⟨12,82,251,1,0⟩,⟨13,[9, 12, 2, 11, 6, 0, 10, 8, 5, 7, 3, 4, 1],[5, 12, 2, 10, 11, 8, 4, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,50,251,1,0⟩,⟨13,[9, 12, 2, 11, 5, 0, 10, 8, 6, 7, 3, 4, 1],[5, 12, 2, 10, 11, 4, 8, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,138,251,1,0⟩,⟨13,[8, 12, 2, 11, 7, 0, 10, 9, 5, 6, 4, 3, 1],[5, 12, 2, 11, 10, 8, 9, 4, 0, 7, 6, 3, 1]⟩),
  (⟨12,74,251,1,0⟩,⟨13,[8, 12, 2, 11, 6, 0, 10, 9, 5, 7, 4, 3, 1],[5, 12, 2, 11, 10, 8, 4, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,42,251,1,0⟩,⟨13,[8, 12, 2, 11, 5, 0, 10, 9, 6, 7, 4, 3, 1],[5, 12, 2, 11, 10, 4, 8, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,26,251,1,0⟩,⟨289,[12, 3, 4, 0, 5, 6, 7, 11, 8, 9, 1, 2, 10],[3, 10, 11, 1, 2, 4, 5, 6, 8, 9, 12, 7, 0]⟩),
  (⟨12,145,251,1,0⟩,⟨13,[9, 12, 2, 11, 7, 1, 10, 8, 5, 6, 3, 4, 0],[12, 5, 2, 10, 11, 8, 9, 4, 7, 0, 6, 3, 1]⟩),
  (⟨12,81,251,1,0⟩,⟨13,[9, 12, 2, 11, 6, 1, 10, 8, 5, 7, 3, 4, 0],[12, 5, 2, 10, 11, 8, 4, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,49,251,1,0⟩,⟨13,[9, 12, 2, 11, 5, 1, 10, 8, 6, 7, 3, 4, 0],[12, 5, 2, 10, 11, 4, 8, 9, 7, 0, 6, 3, 1]⟩),
  (⟨12,137,251,1,0⟩,⟨13,[8, 12, 2, 11, 7, 1, 10, 9, 5, 6, 4, 3, 0],[12, 5, 2, 11, 10, 8, 9, 4, 0, 7, 6, 3, 1]⟩),
  (⟨12,73,251,1,0⟩,⟨13,[8, 12, 2, 11, 6, 1, 10, 9, 5, 7, 4, 3, 0],[12, 5, 2, 11, 10, 8, 4, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,41,251,1,0⟩,⟨13,[8, 12, 2, 11, 5, 1, 10, 9, 6, 7, 4, 3, 0],[12, 5, 2, 11, 10, 4, 8, 9, 0, 7, 6, 3, 1]⟩),
  (⟨12,25,251,1,0⟩,⟨289,[12, 3, 4, 1, 5, 6, 7, 11, 8, 9, 0, 2, 10],[10, 3, 11, 1, 2, 4, 5, 6, 8, 9, 12, 7, 0]⟩)]
def path5_123 : List (Audit64.Path (Codec64.parse key5_123).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩]⟩,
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
theorem audit5_123 : Quick64.row (Codec64.parse key5_123).rows (cert5_123.map Prod.fst) path5_123 = true := by decide
theorem pass5_123 : test key5_123 keys6 cert5_123 = true := by decide +kernel
theorem row5_123 : ready key5_123 keys6 := bundle _ _ cert5_123 path5_123 audit5_123 pass5_123
def key5_19 : Key := [0, 0, 1, 1, 132, 0, 4, 5, 1, 5, 1, 5, 1, 8, 132, 133, 0, 4, 6, 0, 4, 7, 12]
def cert5_19 : List (Raw64.Move × Ticket) := [
  (⟨5,64,12,0,1⟩,⟨176,[4, 1, 2, 3, 10, 8, 9, 7, 6, 5, 0],[10, 1, 2, 3, 0, 9, 8, 7, 5, 6, 4]⟩),
  (⟨3,32,4,0,1⟩,⟨387,[5, 7, 4, 0, 9, 6, 8, 2, 3, 1, 10],[3, 9, 7, 8, 2, 0, 5, 1, 6, 4, 10]⟩),
  (⟨3,64,4,0,1⟩,⟨387,[6, 7, 4, 0, 9, 5, 8, 2, 3, 1, 10],[3, 9, 7, 8, 2, 5, 0, 1, 6, 4, 10]⟩),
  (⟨2,32,0,0,1⟩,⟨318,[10, 9, 8, 6, 0, 4, 2, 7, 1, 3, 5],[4, 8, 6, 9, 5, 10, 3, 7, 2, 1, 0]⟩),
  (⟨2,64,0,0,1⟩,⟨318,[10, 9, 8, 5, 0, 4, 2, 7, 1, 3, 6],[4, 8, 6, 9, 5, 3, 10, 7, 2, 1, 0]⟩),
  (⟨10,140,236,1,0⟩,⟨307,[7, 0, 10, 2, 3, 4, 1, 8, 9, 5, 6],[1, 6, 3, 4, 5, 9, 10, 0, 7, 8, 2]⟩),
  (⟨7,0,236,0,2⟩,⟨238,[4, 2, 3, 0, 10, 11, 5, 6, 8, 9, 7, 1],[3, 11, 1, 2, 0, 6, 7, 10, 8, 9, 4, 5]⟩),
  (⟨6,0,236,0,2⟩,⟨253,[1, 2, 3, 7, 0, 8, 9, 6, 4, 5, 10, 11],[4, 0, 1, 2, 8, 9, 7, 3, 5, 6, 10, 11]⟩),
  (⟨5,0,236,0,2⟩,⟨253,[1, 2, 3, 7, 0, 8, 9, 5, 4, 6, 10, 11],[4, 0, 1, 2, 8, 7, 9, 3, 5, 6, 10, 11]⟩),
  (⟨3,0,236,0,2⟩,⟨163,[3, 9, 0, 2, 4, 10, 11, 8, 7, 5, 6, 1],[2, 11, 3, 0, 4, 9, 10, 8, 7, 1, 5, 6]⟩),
  (⟨2,0,236,0,2⟩,⟨163,[2, 8, 0, 3, 4, 10, 11, 9, 7, 5, 6, 1],[2, 11, 0, 3, 4, 9, 10, 8, 1, 7, 5, 6]⟩),
  (⟨10,192,236,1,1⟩,⟨343,[7, 1, 2, 3, 5, 11, 10, 0, 6, 8, 9, 4],[7, 1, 2, 3, 11, 4, 8, 0, 9, 10, 6, 5]⟩),
  (⟨10,160,236,1,1⟩,⟨343,[7, 1, 2, 3, 6, 11, 10, 0, 5, 8, 9, 4],[7, 1, 2, 3, 11, 8, 4, 0, 9, 10, 6, 5]⟩),
  (⟨10,136,236,1,1⟩,⟨10,[1, 10, 0, 3, 4, 2, 8, 9, 5, 6, 11, 7],[2, 0, 5, 3, 4, 8, 9, 11, 6, 7, 1, 10]⟩),
  (⟨10,132,236,1,1⟩,⟨10,[1, 10, 0, 2, 4, 3, 9, 8, 5, 6, 11, 7],[2, 0, 3, 5, 4, 8, 9, 11, 7, 6, 1, 10]⟩),
  (⟨10,12,236,1,1⟩,⟨313,[11, 8, 9, 1, 7, 0, 2, 3, 10, 5, 6, 4],[5, 3, 6, 7, 11, 9, 10, 4, 1, 2, 8, 0]⟩),
  (⟨10,128,236,1,2⟩,⟨440,[5, 6, 11, 12, 0, 4, 7, 1, 8, 9, 10, 2, 3],[4, 7, 11, 12, 5, 0, 1, 6, 8, 9, 10, 2, 3]⟩),
  (⟨10,64,236,1,2⟩,⟨457,[2, 3, 6, 7, 0, 8, 9, 11, 12, 10, 1, 4, 5],[4, 10, 0, 1, 11, 12, 2, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,32,236,1,2⟩,⟨457,[2, 3, 5, 7, 0, 8, 9, 11, 12, 10, 1, 4, 6],[4, 10, 0, 1, 11, 2, 12, 3, 5, 6, 9, 7, 8]⟩),
  (⟨10,8,236,1,2⟩,⟨439,[5, 6, 11, 12, 9, 10, 4, 2, 1, 3, 8, 0, 7],[11, 8, 7, 9, 6, 0, 1, 12, 10, 4, 5, 2, 3]⟩),
  (⟨10,4,236,1,2⟩,⟨439,[5, 6, 11, 12, 8, 10, 4, 3, 1, 2, 9, 0, 7],[11, 8, 9, 7, 6, 0, 1, 12, 4, 10, 5, 2, 3]⟩)]
def path5_19 : List (Audit64.Path (Codec64.parse key5_19).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_19 : Quick64.row (Codec64.parse key5_19).rows (cert5_19.map Prod.fst) path5_19 = true := by decide
theorem pass5_19 : test key5_19 keys6 cert5_19 = true := by decide +kernel
theorem row5_19 : ready key5_19 keys6 := bundle _ _ cert5_19 path5_19 audit5_19 pass5_19
def key5_15 : Key := [0, 0, 1, 1, 0, 5, 7, 0, 5, 6, 8, 1, 4, 5, 1, 1, 137, 0, 4, 11, 12, 1, 4]
def cert5_15 : List (Raw64.Move × Ticket) := [
  (⟨6,1024,0,0,0⟩,⟨38,[1, 0, 9, 4, 5, 10, 2, 3, 6, 7, 8],[1, 0, 6, 7, 3, 4, 8, 9, 10, 2, 5]⟩),
  (⟨6,0,0,0,1⟩,⟨207,[6, 10, 0, 9, 2, 3, 4, 5, 1, 7, 8, 11],[2, 8, 4, 5, 6, 7, 0, 9, 10, 3, 1, 11]⟩)]
def path5_15 : List (Audit64.Path (Codec64.parse key5_15).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_15 : Quick64.row (Codec64.parse key5_15).rows (cert5_15.map Prod.fst) path5_15 = true := by decide
theorem pass5_15 : test key5_15 keys6 cert5_15 = true := by decide +kernel
theorem row5_15 : ready key5_15 keys6 := bundle _ _ cert5_15 path5_15 audit5_15 pass5_15
def key5_152 : Key := [1, 1, 130, 1, 0, 6, 0, 6, 7, 1, 1, 1, 130, 131, 0, 4, 5, 0, 8, 9, 10, 0, 7, 11, 12]
def cert5_152 : List (Raw64.Move × Ticket) := [
  (⟨2,2,0,0,0⟩,⟨417,[0, 1, 3, 8, 5, 6, 2, 9, 10, 4, 7],[0, 1, 6, 2, 9, 4, 5, 10, 3, 7, 8]⟩),
  (⟨2,1,0,0,0⟩,⟨417,[1, 0, 3, 8, 5, 6, 2, 9, 10, 4, 7],[1, 0, 6, 2, 9, 4, 5, 10, 3, 7, 8]⟩),
  (⟨2,0,0,0,1⟩,⟨393,[11, 5, 6, 4, 0, 1, 7, 2, 3, 10, 8, 9],[4, 5, 7, 8, 3, 1, 2, 6, 10, 11, 9, 0]⟩)]
def path5_152 : List (Audit64.Path (Codec64.parse key5_152).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_152 : Quick64.row (Codec64.parse key5_152).rows (cert5_152.map Prod.fst) path5_152 = true := by decide
theorem pass5_152 : test key5_152 keys6 cert5_152 = true := by decide +kernel
theorem row5_152 : ready key5_152 keys6 := bundle _ _ cert5_152 path5_152 audit5_152 pass5_152
def key5_23 : Key := [0, 0, 1, 4, 1, 5, 0, 4, 0, 5, 8, 0, 4, 5, 1, 10, 132, 133, 1, 8, 9]
def cert5_23 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨220,[8, 2, 3, 0, 1, 6, 4, 5, 7],[3, 4, 1, 2, 6, 7, 5, 8, 0]⟩),
  (⟨8,0,0,0,1⟩,⟨19,[0, 1, 4, 5, 6, 8, 2, 3, 7, 9],[0, 1, 6, 7, 2, 3, 4, 8, 5, 9]⟩)]
def path5_23 : List (Audit64.Path (Codec64.parse key5_23).rows) := [⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_23 : Quick64.row (Codec64.parse key5_23).rows (cert5_23.map Prod.fst) path5_23 = true := by decide
theorem pass5_23 : test key5_23 keys6 cert5_23 = true := by decide +kernel
theorem row5_23 : ready key5_23 keys6 := bundle _ _ cert5_23 path5_23 audit5_23 pass5_23
def key5_102 : Key := [1, 0, 0, 4, 0, 5, 0, 5, 7, 1, 8, 1, 7, 135, 1, 6, 0, 4, 5, 6]
def cert5_102 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨171,[0, 2, 6, 5, 7, 8, 1, 4, 3],[0, 6, 1, 8, 7, 3, 2, 4, 5]⟩),
  (⟨0,64,0,0,0⟩,⟨171,[0, 2, 5, 6, 7, 8, 1, 3, 4],[0, 6, 1, 7, 8, 2, 3, 4, 5]⟩),
  (⟨0,0,0,0,1⟩,⟨146,[8, 0, 2, 3, 4, 1, 5, 6, 7, 9],[1, 5, 2, 3, 4, 6, 7, 8, 0, 9]⟩)]
def path5_102 : List (Audit64.Path (Codec64.parse key5_102).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_102 : Quick64.row (Codec64.parse key5_102).rows (cert5_102.map Prod.fst) path5_102 = true := by decide
theorem pass5_102 : test key5_102 keys6 cert5_102 = true := by decide +kernel
theorem row5_102 : ready key5_102 keys6 := bundle _ _ cert5_102 path5_102 audit5_102 pass5_102
def key5_45 : Key := [0, 0, 4, 1, 4, 0, 5, 1, 4, 1, 1, 7, 132, 134, 1, 7, 132, 134, 136, 1, 132, 134, 136, 137, 0, 6, 9, 0, 5, 12, 13]
def cert5_45 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨332,[5, 3, 4, 0, 8, 9, 2, 6, 7, 1, 10],[3, 9, 6, 1, 2, 0, 7, 8, 4, 5, 10]⟩),
  (⟨2,32,0,0,0⟩,⟨420,[6, 7, 2, 9, 4, 8, 3, 5, 0, 10, 1],[8, 10, 2, 6, 4, 7, 0, 1, 5, 3, 9]⟩),
  (⟨2,0,0,0,1⟩,⟨242,[1, 6, 7, 3, 2, 9, 4, 8, 5, 11, 0, 10],[10, 0, 4, 3, 6, 8, 1, 2, 7, 5, 11, 9]⟩)]
def path5_45 : List (Audit64.Path (Codec64.parse key5_45).rows) := []
theorem audit5_45 : Quick64.row (Codec64.parse key5_45).rows (cert5_45.map Prod.fst) path5_45 = true := by decide
theorem pass5_45 : test key5_45 keys6 cert5_45 = true := by decide +kernel
theorem row5_45 : ready key5_45 keys6 := bundle _ _ cert5_45 path5_45 audit5_45 pass5_45
def key5_48 : Key := [0, 0, 4, 1, 4, 1, 5, 132, 1, 0, 6, 7, 8, 0, 5, 0, 4, 1, 11, 132, 133, 1, 11, 132, 133, 138, 1, 10, 132, 133, 138, 139, 1, 10, 132, 133, 138, 139, 140]
def cert5_48 : List (Raw64.Move × Ticket) := [
  (⟨2,16,0,0,0⟩,⟨249,[1, 8, 9, 4, 2, 10, 11, 5, 3, 0, 6, 7],[9, 0, 4, 8, 3, 7, 10, 11, 1, 2, 5, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨247,[7, 10, 11, 4, 1, 3, 0, 6, 12, 5, 8, 9, 2],[6, 4, 12, 5, 3, 9, 7, 0, 10, 11, 1, 2, 8]⟩)]
def path5_48 : List (Audit64.Path (Codec64.parse key5_48).rows) := []
theorem audit5_48 : Quick64.row (Codec64.parse key5_48).rows (cert5_48.map Prod.fst) path5_48 = true := by decide
theorem pass5_48 : test key5_48 keys6 cert5_48 = true := by decide +kernel
theorem row5_48 : ready key5_48 keys6 := bundle _ _ cert5_48 path5_48 audit5_48 pass5_48
def key5_109 : Key := [1, 0, 1, 130, 0, 5, 6, 1, 130, 132, 1, 1, 130, 132, 134, 0, 4, 6, 9, 0, 4, 10, 1, 5, 130, 132, 134, 136, 1, 5, 130, 132, 134, 136, 139, 0, 7, 8, 12]
def cert5_109 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨214,[1, 4, 11, 6, 7, 3, 5, 9, 10, 0, 8, 2],[9, 0, 11, 5, 1, 6, 3, 4, 10, 7, 8, 2]⟩),
  (⟨0,0,0,0,1⟩,⟨9,[7, 1, 8, 12, 2, 4, 9, 10, 3, 11, 6, 0, 5],[11, 1, 4, 8, 5, 12, 10, 0, 2, 6, 7, 9, 3]⟩)]
def path5_109 : List (Audit64.Path (Codec64.parse key5_109).rows) := []
theorem audit5_109 : Quick64.row (Codec64.parse key5_109).rows (cert5_109.map Prod.fst) path5_109 = true := by decide
theorem pass5_109 : test key5_109 keys6 cert5_109 = true := by decide +kernel
theorem row5_109 : ready key5_109 keys6 := bundle _ _ cert5_109 path5_109 audit5_109 pass5_109
def key5_164 : Key := [1, 1, 130, 1, 130, 131, 0, 6, 0, 5, 7, 1, 1, 130, 131, 132, 1, 130, 131, 132, 136, 1, 130, 131, 132, 136, 137, 0, 4, 7, 8, 0, 5, 6, 9, 0, 10, 11, 12]
def cert5_164 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨184,[1, 4, 5, 2, 0, 10, 11, 6, 7, 8, 9, 3],[4, 0, 3, 11, 1, 2, 7, 8, 9, 10, 5, 6]⟩),
  (⟨1,0,0,0,1⟩,⟨180,[10, 1, 6, 7, 8, 5, 11, 0, 12, 9, 4, 2, 3],[7, 1, 11, 12, 10, 5, 2, 3, 4, 9, 0, 6, 8]⟩)]
def path5_164 : List (Audit64.Path (Codec64.parse key5_164).rows) := []
theorem audit5_164 : Quick64.row (Codec64.parse key5_164).rows (cert5_164.map Prod.fst) path5_164 = true := by decide
theorem pass5_164 : test key5_164 keys6 cert5_164 = true := by decide +kernel
theorem row5_164 : ready key5_164 keys6 := bundle _ _ cert5_164 path5_164 audit5_164 pass5_164
end Joined64
