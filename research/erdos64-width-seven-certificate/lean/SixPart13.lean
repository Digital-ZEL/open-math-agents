import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_113 : Key := [1, 0, 4, 0, 5, 0, 0, 1, 8, 1, 8, 135, 1, 7, 135, 136, 1, 7, 135, 136, 137, 0, 5, 7, 8, 1, 6, 1, 6]
def cert5_113 : List (Raw64.Move × Ticket) := [
  (⟨0,288,0,0,0⟩,⟨431,[6, 7, 3, 4, 1, 9, 5, 8, 10, 11, 0, 2],[10, 4, 11, 2, 3, 6, 0, 1, 7, 5, 8, 9]⟩),
  (⟨0,320,0,0,0⟩,⟨431,[5, 7, 3, 4, 1, 9, 6, 8, 10, 11, 0, 2],[10, 4, 11, 2, 3, 0, 6, 1, 7, 5, 8, 9]⟩),
  (⟨0,160,0,0,0⟩,⟨431,[6, 8, 3, 4, 1, 9, 5, 7, 10, 11, 0, 2],[10, 4, 11, 2, 3, 6, 0, 7, 1, 5, 8, 9]⟩),
  (⟨0,192,0,0,0⟩,⟨431,[5, 8, 3, 4, 1, 9, 6, 7, 10, 11, 0, 2],[10, 4, 11, 2, 3, 0, 6, 7, 1, 5, 8, 9]⟩),
  (⟨7,1024,97,0,1⟩,⟨190,[3, 10, 1, 4, 9, 12, 0, 8, 7, 2, 5, 6, 11],[6, 2, 9, 0, 3, 10, 11, 8, 7, 4, 1, 12, 5]⟩),
  (⟨7,2048,97,0,1⟩,⟨190,[3, 11, 1, 4, 9, 12, 0, 8, 7, 2, 5, 6, 10],[6, 2, 9, 0, 3, 10, 11, 8, 7, 4, 12, 1, 5]⟩),
  (⟨6,1024,33,0,1⟩,⟨319,[11, 9, 4, 7, 8, 6, 1, 10, 2, 5, 0, 3, 12],[10, 6, 8, 11, 2, 9, 5, 3, 4, 1, 7, 0, 12]⟩),
  (⟨6,2048,33,0,1⟩,⟨319,[10, 9, 4, 7, 8, 6, 1, 11, 2, 5, 0, 3, 12],[10, 6, 8, 11, 2, 9, 5, 3, 4, 1, 0, 7, 12]⟩),
  (⟨5,1024,1,0,1⟩,⟨113,[3, 9, 2, 4, 7, 8, 12, 11, 0, 6, 1, 10, 5],[8, 10, 2, 0, 3, 12, 9, 4, 5, 1, 11, 7, 6]⟩),
  (⟨5,2048,1,0,1⟩,⟨113,[3, 9, 2, 4, 7, 8, 12, 10, 0, 6, 1, 11, 5],[8, 10, 2, 0, 3, 12, 9, 4, 5, 1, 7, 11, 6]⟩),
  (⟨0,256,0,0,1⟩,⟨259,[9, 7, 8, 5, 6, 10, 11, 1, 4, 2, 0, 12, 3],[10, 7, 9, 12, 8, 3, 4, 1, 2, 0, 5, 6, 11]⟩),
  (⟨0,32,0,0,1⟩,⟨259,[9, 6, 5, 7, 8, 10, 11, 1, 3, 2, 0, 12, 4],[10, 7, 9, 8, 12, 2, 1, 3, 4, 0, 5, 6, 11]⟩),
  (⟨0,64,0,0,1⟩,⟨259,[9, 5, 6, 7, 8, 10, 11, 1, 3, 2, 0, 12, 4],[10, 7, 9, 8, 12, 1, 2, 3, 4, 0, 5, 6, 11]⟩),
  (⟨0,128,0,0,1⟩,⟨259,[9, 8, 7, 5, 6, 10, 11, 1, 4, 2, 0, 12, 3],[10, 7, 9, 12, 8, 3, 4, 2, 1, 0, 5, 6, 11]⟩),
  (⟨12,2368,3553,1,0⟩,⟨346,[11, 9, 6, 8, 0, 1, 12, 10, 2, 5, 7, 3, 4],[4, 5, 8, 11, 12, 9, 2, 10, 3, 1, 7, 0, 6]⟩),
  (⟨12,1344,3553,1,0⟩,⟨346,[10, 9, 6, 8, 0, 1, 12, 11, 2, 5, 7, 3, 4],[4, 5, 8, 11, 12, 9, 2, 10, 3, 1, 0, 7, 6]⟩),
  (⟨12,2240,3553,1,0⟩,⟨346,[11, 9, 6, 7, 0, 1, 12, 10, 2, 5, 8, 3, 4],[4, 5, 8, 11, 12, 9, 2, 3, 10, 1, 7, 0, 6]⟩),
  (⟨12,1216,3553,1,0⟩,⟨346,[10, 9, 6, 7, 0, 1, 12, 11, 2, 5, 8, 3, 4],[4, 5, 8, 11, 12, 9, 2, 3, 10, 1, 0, 7, 6]⟩),
  (⟨12,2336,3553,1,0⟩,⟨346,[11, 9, 5, 8, 0, 1, 12, 10, 2, 6, 7, 3, 4],[4, 5, 8, 11, 12, 2, 9, 10, 3, 1, 7, 0, 6]⟩),
  (⟨12,1312,3553,1,0⟩,⟨346,[10, 9, 5, 8, 0, 1, 12, 11, 2, 6, 7, 3, 4],[4, 5, 8, 11, 12, 2, 9, 10, 3, 1, 0, 7, 6]⟩),
  (⟨12,2208,3553,1,0⟩,⟨346,[11, 9, 5, 7, 0, 1, 12, 10, 2, 6, 8, 3, 4],[4, 5, 8, 11, 12, 2, 9, 3, 10, 1, 7, 0, 6]⟩),
  (⟨12,1184,3553,1,0⟩,⟨346,[10, 9, 5, 7, 0, 1, 12, 11, 2, 6, 8, 3, 4],[4, 5, 8, 11, 12, 2, 9, 3, 10, 1, 0, 7, 6]⟩),
  (⟨12,2305,3553,1,0⟩,⟨297,[7, 4, 2, 5, 6, 9, 3, 11, 1, 0, 12, 10, 8],[9, 8, 2, 6, 1, 3, 4, 0, 12, 5, 11, 7, 10]⟩),
  (⟨12,1281,3553,1,0⟩,⟨297,[7, 4, 2, 5, 6, 9, 3, 10, 1, 0, 12, 11, 8],[9, 8, 2, 6, 1, 3, 4, 0, 12, 5, 7, 11, 10]⟩),
  (⟨12,2177,3553,1,0⟩,⟨297,[8, 4, 2, 5, 6, 9, 3, 11, 1, 0, 12, 10, 7],[9, 8, 2, 6, 1, 3, 4, 12, 0, 5, 11, 7, 10]⟩),
  (⟨12,1153,3553,1,0⟩,⟨297,[8, 4, 2, 5, 6, 9, 3, 10, 1, 0, 12, 11, 7],[9, 8, 2, 6, 1, 3, 4, 12, 0, 5, 7, 11, 10]⟩),
  (⟨12,2113,3553,1,0⟩,⟨297,[5, 3, 2, 7, 8, 9, 4, 11, 1, 0, 12, 10, 6],[9, 8, 2, 1, 6, 0, 12, 3, 4, 5, 11, 7, 10]⟩),
  (⟨12,1089,3553,1,0⟩,⟨297,[5, 3, 2, 7, 8, 9, 4, 10, 1, 0, 12, 11, 6],[9, 8, 2, 1, 6, 0, 12, 3, 4, 5, 7, 11, 10]⟩),
  (⟨12,321,3553,1,0⟩,⟨12,[9, 2, 12, 0, 6, 8, 10, 11, 3, 4, 1, 5, 7],[3, 10, 1, 8, 9, 11, 4, 12, 5, 0, 6, 7, 2]⟩),
  (⟨12,193,3553,1,0⟩,⟨12,[9, 2, 12, 0, 6, 7, 10, 11, 3, 4, 1, 5, 8],[3, 10, 1, 8, 9, 11, 4, 5, 12, 0, 6, 7, 2]⟩),
  (⟨12,2081,3553,1,0⟩,⟨297,[6, 3, 2, 7, 8, 9, 4, 11, 1, 0, 12, 10, 5],[9, 8, 2, 1, 6, 12, 0, 3, 4, 5, 11, 7, 10]⟩),
  (⟨12,1057,3553,1,0⟩,⟨297,[6, 3, 2, 7, 8, 9, 4, 10, 1, 0, 12, 11, 5],[9, 8, 2, 1, 6, 12, 0, 3, 4, 5, 7, 11, 10]⟩),
  (⟨12,289,3553,1,0⟩,⟨12,[9, 2, 12, 0, 5, 8, 10, 11, 3, 4, 1, 6, 7],[3, 10, 1, 8, 9, 4, 11, 12, 5, 0, 6, 7, 2]⟩),
  (⟨12,161,3553,1,0⟩,⟨12,[9, 2, 12, 0, 5, 7, 10, 11, 3, 4, 1, 6, 8],[3, 10, 1, 8, 9, 4, 11, 5, 12, 0, 6, 7, 2]⟩),
  (⟨10,2048,481,0,1⟩,⟨1,[1, 3, 4, 2, 5, 6, 7, 8, 9, 11, 0, 10, 12],[10, 0, 3, 1, 2, 4, 5, 6, 7, 8, 11, 9, 12]⟩),
  (⟨8,1024,225,0,1⟩,⟨213,[2, 7, 3, 11, 1, 5, 6, 10, 4, 12, 0, 8, 9],[10, 4, 0, 2, 8, 5, 6, 1, 11, 12, 7, 3, 9]⟩),
  (⟨8,2048,225,0,1⟩,⟨213,[2, 7, 3, 10, 1, 5, 6, 11, 4, 12, 0, 8, 9],[10, 4, 0, 2, 8, 5, 6, 1, 11, 12, 3, 7, 9]⟩)]
def path5_113 : List (Audit64.Path (Codec64.parse key5_113).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit5_113 : Quick64.row (Codec64.parse key5_113).rows (cert5_113.map Prod.fst) path5_113 = true := by decide
theorem pass5_113 : test key5_113 keys6 cert5_113 = true := by decide +kernel
theorem row5_113 : ready key5_113 keys6 := bundle _ _ cert5_113 path5_113 audit5_113 pass5_113
def key5_8 : Key := [0, 0, 0, 5, 1, 1, 5, 1, 6, 134, 1, 4, 1, 4, 0, 4, 7, 0, 5, 6, 12]
def cert5_8 : List (Raw64.Move × Ticket) := [
  (⟨3,48,0,0,0⟩,⟨115,[1, 2, 0, 8, 9, 3, 6, 7, 4, 5],[2, 0, 1, 5, 8, 9, 6, 7, 3, 4]⟩),
  (⟨6,128,56,0,1⟩,⟨340,[3, 0, 4, 5, 10, 8, 1, 2, 9, 6, 7],[1, 6, 7, 0, 2, 3, 9, 10, 5, 8, 4]⟩),
  (⟨5,64,24,0,1⟩,⟨349,[6, 2, 4, 7, 0, 3, 1, 8, 9, 5, 10],[4, 6, 1, 5, 2, 9, 0, 3, 7, 8, 10]⟩),
  (⟨5,128,24,0,1⟩,⟨349,[7, 2, 4, 6, 0, 3, 1, 8, 9, 5, 10],[4, 6, 1, 5, 2, 9, 3, 0, 7, 8, 10]⟩),
  (⟨4,64,8,0,1⟩,⟨306,[6, 2, 4, 10, 0, 3, 7, 1, 5, 9, 8],[4, 7, 1, 5, 2, 8, 0, 6, 10, 9, 3]⟩),
  (⟨4,128,8,0,1⟩,⟨306,[7, 2, 4, 10, 0, 3, 6, 1, 5, 9, 8],[4, 7, 1, 5, 2, 8, 6, 0, 10, 9, 3]⟩),
  (⟨3,16,0,0,1⟩,⟨218,[9, 6, 7, 1, 10, 0, 5, 8, 4, 2, 3],[5, 3, 9, 10, 8, 6, 1, 2, 7, 0, 4]⟩),
  (⟨3,32,0,0,1⟩,⟨218,[9, 6, 7, 2, 10, 0, 4, 8, 5, 1, 3],[5, 9, 3, 10, 6, 8, 1, 2, 7, 0, 4]⟩),
  (⟨10,56,248,1,0⟩,⟨307,[3, 9, 10, 4, 5, 8, 0, 1, 2, 6, 7],[6, 7, 8, 0, 3, 4, 9, 10, 5, 1, 2]⟩),
  (⟨7,0,248,0,2⟩,⟨253,[0, 4, 5, 3, 9, 1, 2, 7, 8, 6, 10, 11],[0, 5, 6, 3, 1, 2, 9, 7, 8, 4, 10, 11]⟩),
  (⟨6,0,248,0,2⟩,⟨253,[0, 4, 5, 3, 9, 1, 2, 6, 8, 7, 10, 11],[0, 5, 6, 3, 1, 2, 7, 9, 8, 4, 10, 11]⟩),
  (⟨5,0,248,0,2⟩,⟨163,[5, 2, 9, 4, 8, 10, 11, 1, 3, 6, 7, 0],[11, 7, 1, 8, 3, 0, 9, 10, 4, 2, 5, 6]⟩),
  (⟨4,0,248,0,2⟩,⟨163,[4, 1, 9, 5, 8, 10, 11, 2, 3, 6, 7, 0],[11, 1, 7, 8, 0, 3, 9, 10, 4, 2, 5, 6]⟩),
  (⟨3,0,248,0,2⟩,⟨238,[8, 4, 5, 9, 10, 11, 6, 7, 1, 2, 3, 0],[11, 8, 9, 10, 1, 2, 6, 7, 0, 3, 4, 5]⟩),
  (⟨10,48,248,1,1⟩,⟨313,[11, 1, 2, 0, 3, 9, 4, 5, 10, 6, 7, 8],[3, 1, 2, 4, 6, 7, 9, 10, 11, 5, 8, 0]⟩),
  (⟨10,136,248,1,1⟩,⟨343,[3, 0, 4, 5, 6, 11, 10, 9, 7, 1, 2, 8],[1, 9, 10, 0, 2, 3, 4, 8, 11, 7, 6, 5]⟩),
  (⟨10,72,248,1,1⟩,⟨343,[3, 0, 4, 5, 7, 11, 10, 9, 6, 1, 2, 8],[1, 9, 10, 0, 2, 3, 8, 4, 11, 7, 6, 5]⟩),
  (⟨10,40,248,1,1⟩,⟨10,[0, 10, 9, 5, 8, 4, 1, 2, 6, 7, 11, 3],[0, 6, 7, 11, 5, 3, 8, 9, 4, 2, 1, 10]⟩),
  (⟨10,24,248,1,1⟩,⟨10,[0, 10, 9, 4, 8, 5, 2, 1, 6, 7, 11, 3],[0, 7, 6, 11, 3, 5, 8, 9, 4, 2, 1, 10]⟩),
  (⟨10,128,248,1,2⟩,⟨457,[4, 5, 7, 3, 9, 1, 2, 11, 12, 10, 0, 8, 6],[10, 5, 6, 3, 0, 1, 12, 2, 11, 4, 9, 7, 8]⟩),
  (⟨10,64,248,1,2⟩,⟨457,[4, 5, 6, 3, 9, 1, 2, 11, 12, 10, 0, 8, 7],[10, 5, 6, 3, 0, 1, 2, 12, 11, 4, 9, 7, 8]⟩),
  (⟨10,32,248,1,2⟩,⟨439,[6, 7, 11, 12, 2, 10, 8, 4, 0, 5, 1, 9, 3],[8, 10, 4, 12, 7, 9, 0, 1, 6, 11, 5, 2, 3]⟩),
  (⟨10,16,248,1,2⟩,⟨439,[6, 7, 11, 12, 1, 10, 8, 5, 0, 4, 2, 9, 3],[8, 4, 10, 12, 9, 7, 0, 1, 6, 11, 5, 2, 3]⟩),
  (⟨10,8,248,1,2⟩,⟨440,[6, 7, 11, 12, 9, 8, 3, 0, 1, 2, 10, 4, 5],[7, 8, 9, 6, 11, 12, 0, 1, 5, 4, 10, 2, 3]⟩)]
def path5_8 : List (Audit64.Path (Codec64.parse key5_8).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_8 : Quick64.row (Codec64.parse key5_8).rows (cert5_8.map Prod.fst) path5_8 = true := by decide
theorem pass5_8 : test key5_8 keys6 cert5_8 = true := by decide +kernel
theorem row5_8 : ready key5_8 keys6 := bundle _ _ cert5_8 path5_8 audit5_8 pass5_8
def key5_28 : Key := [0, 0, 4, 0, 0, 1, 6, 1, 6, 1, 4, 1, 5, 136, 1, 6, 7, 0, 4, 5, 7, 1, 7]
def cert5_28 : List (Raw64.Move × Ticket) := [
  (⟨8,1024,0,0,0⟩,⟨219,[9, 4, 5, 3, 10, 0, 1, 8, 2, 6, 7],[5, 6, 8, 3, 1, 2, 9, 10, 7, 0, 4]⟩),
  (⟨8,128,0,0,0⟩,⟨201,[9, 6, 3, 10, 4, 5, 8, 1, 7, 0, 2],[9, 7, 10, 2, 4, 5, 1, 8, 6, 0, 3]⟩),
  (⟨8,64,0,0,0⟩,⟨201,[9, 7, 3, 10, 4, 5, 8, 0, 6, 1, 2],[7, 9, 10, 2, 4, 5, 8, 1, 6, 0, 3]⟩),
  (⟨8,32,0,0,0⟩,⟨281,[2, 4, 6, 7, 8, 3, 5, 10, 0, 1, 9],[8, 9, 0, 5, 1, 6, 2, 3, 4, 10, 7]⟩),
  (⟨8,16,0,0,0⟩,⟨281,[2, 5, 6, 7, 8, 3, 4, 10, 0, 1, 9],[8, 9, 0, 5, 6, 1, 2, 3, 4, 10, 7]⟩),
  (⟨8,0,0,0,1⟩,⟨50,[9, 8, 2, 4, 5, 11, 10, 6, 7, 3, 0, 1],[10, 11, 2, 9, 3, 4, 7, 8, 1, 0, 6, 5]⟩)]
def path5_28 : List (Audit64.Path (Codec64.parse key5_28).rows) := []
theorem audit5_28 : Quick64.row (Codec64.parse key5_28).rows (cert5_28.map Prod.fst) path5_28 = true := by decide
theorem pass5_28 : test key5_28 keys6 cert5_28 = true := by decide +kernel
theorem row5_28 : ready key5_28 keys6 := bundle _ _ cert5_28 path5_28 audit5_28 pass5_28
def key5_37 : Key := [0, 0, 4, 0, 5, 1, 1, 4, 1, 6, 0, 6, 7, 1, 1, 4, 0, 10, 11, 12, 1, 5, 133, 135, 137, 138]
def cert5_37 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨322,[10, 2, 6, 5, 3, 7, 8, 1, 9, 0, 4],[9, 7, 1, 4, 10, 3, 2, 5, 6, 8, 0]⟩),
  (⟨8,32,0,0,0⟩,⟨67,[6, 8, 7, 3, 5, 9, 0, 4, 10, 2, 1],[6, 10, 9, 3, 7, 4, 0, 2, 1, 5, 8]⟩),
  (⟨8,16,0,0,0⟩,⟨28,[0, 9, 8, 1, 5, 4, 7, 2, 3, 10, 6],[0, 3, 7, 8, 5, 4, 10, 6, 2, 1, 9]⟩),
  (⟨8,0,0,0,1⟩,⟨394,[4, 11, 5, 6, 3, 0, 10, 7, 1, 2, 8, 9],[5, 8, 9, 4, 0, 2, 3, 7, 10, 11, 6, 1]⟩)]
def path5_37 : List (Audit64.Path (Codec64.parse key5_37).rows) := [⟨⟨8,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_37 : Quick64.row (Codec64.parse key5_37).rows (cert5_37.map Prod.fst) path5_37 = true := by decide
theorem pass5_37 : test key5_37 keys6 cert5_37 = true := by decide +kernel
theorem row5_37 : ready key5_37 keys6 := bundle _ _ cert5_37 path5_37 audit5_37 pass5_37
def key5_32 : Key := [0, 0, 4, 0, 1, 4, 6, 1, 0, 6, 8, 1, 4, 9, 134, 0, 5, 6, 1, 11, 133, 134, 136, 1, 5, 134, 136, 138]
def cert5_32 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨75,[5, 3, 6, 7, 2, 9, 8, 0, 4, 10, 1],[7, 10, 4, 1, 8, 0, 2, 3, 6, 5, 9]⟩)]
def path5_32 : List (Audit64.Path (Codec64.parse key5_32).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_32 : Quick64.row (Codec64.parse key5_32).rows (cert5_32.map Prod.fst) path5_32 = true := by decide
theorem pass5_32 : test key5_32 keys6 cert5_32 = true := by decide +kernel
theorem row5_32 : ready key5_32 keys6 := bundle _ _ cert5_32 path5_32 audit5_32 pass5_32
def key5_121 : Key := [1, 1, 0, 0, 5, 6, 0, 4, 6, 0, 1, 7, 9, 1, 6, 130, 131, 136, 0, 5, 8, 9, 1, 9, 137]
def cert5_121 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨193,[4, 10, 3, 9, 7, 1, 0, 8, 2, 5, 6],[6, 5, 8, 2, 0, 9, 10, 4, 7, 3, 1]⟩)]
def path5_121 : List (Audit64.Path (Codec64.parse key5_121).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_121 : Quick64.row (Codec64.parse key5_121).rows (cert5_121.map Prod.fst) path5_121 = true := by decide
theorem pass5_121 : test key5_121 keys6 cert5_121 = true := by decide +kernel
theorem row5_121 : ready key5_121 keys6 := bundle _ _ cert5_121 path5_121 audit5_121 pass5_121
def key5_71 : Key := [0, 1, 1, 1, 131, 1, 131, 133, 0, 4, 0, 6, 0, 7, 8, 9, 0, 4, 5, 10, 1, 9, 10, 133, 134, 1, 4, 133, 134, 139]
def cert5_71 : List (Raw64.Move × Ticket) := [
  (⟨9,4,0,0,0⟩,⟨236,[0, 3, 4, 6, 1, 8, 9, 5, 7, 2, 10],[0, 4, 9, 1, 2, 7, 3, 8, 5, 6, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨384,[11, 10, 0, 7, 1, 9, 3, 4, 2, 6, 8, 5],[2, 4, 8, 6, 7, 11, 9, 3, 10, 5, 1, 0]⟩)]
def path5_71 : List (Audit64.Path (Codec64.parse key5_71).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit5_71 : Quick64.row (Codec64.parse key5_71).rows (cert5_71.map Prod.fst) path5_71 = true := by decide
theorem pass5_71 : test key5_71 keys6 cert5_71 = true := by decide +kernel
theorem row5_71 : ready key5_71 keys6 := bundle _ _ cert5_71 path5_71 audit5_71 pass5_71
def key5_53 : Key := [0, 0, 4, 1, 5, 1, 5, 132, 0, 7, 0, 6, 8, 0, 4, 8, 9, 1, 4]
def cert5_53 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨139,[1, 0, 2, 4, 5, 6, 7, 8, 3],[1, 0, 2, 8, 3, 4, 5, 6, 7]⟩)]
def path5_53 : List (Audit64.Path (Codec64.parse key5_53).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_53 : Quick64.row (Codec64.parse key5_53).rows (cert5_53.map Prod.fst) path5_53 = true := by decide
theorem pass5_53 : test key5_53 keys6 cert5_53 = true := by decide +kernel
theorem row5_53 : ready key5_53 keys6 := bundle _ _ cert5_53 path5_53 audit5_53 pass5_53
def key5_137 : Key := [1, 1, 1, 131, 0, 5, 6, 0, 1, 8, 131, 132, 1, 8, 131, 132, 135, 0, 4, 0, 11, 1, 7, 12, 131, 132, 135, 136, 0, 8, 11, 12]
def cert5_137 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨22,[7, 4, 8, 0, 10, 3, 1, 2, 11, 5, 6, 9],[3, 6, 7, 5, 1, 9, 10, 0, 2, 11, 4, 8]⟩)]
def path5_137 : List (Audit64.Path (Codec64.parse key5_137).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit5_137 : Quick64.row (Codec64.parse key5_137).rows (cert5_137.map Prod.fst) path5_137 = true := by decide
theorem pass5_137 : test key5_137 keys6 cert5_137 = true := by decide +kernel
theorem row5_137 : ready key5_137 keys6 := bundle _ _ cert5_137 path5_137 audit5_137 pass5_137
def key5_64 : Key := [0, 1, 0, 5, 1, 6, 131, 1, 6, 131, 133, 0, 4, 7, 0, 4, 8, 9, 1, 4, 131, 133, 134, 0, 5, 1, 12, 131, 133, 134, 137, 1, 12, 131, 133, 134, 137, 139]
def cert5_64 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨287,[2, 3, 4, 9, 10, 0, 1, 11, 5, 6, 7, 8],[5, 6, 0, 1, 2, 8, 9, 10, 11, 3, 4, 7]⟩)]
def path5_64 : List (Audit64.Path (Codec64.parse key5_64).rows) := []
theorem audit5_64 : Quick64.row (Codec64.parse key5_64).rows (cert5_64.map Prod.fst) path5_64 = true := by decide
theorem pass5_64 : test key5_64 keys6 cert5_64 = true := by decide +kernel
theorem row5_64 : ready key5_64 keys6 := bundle _ _ cert5_64 path5_64 audit5_64 pass5_64
end Joined64
