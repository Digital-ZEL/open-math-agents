import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_16 : Key := [0, 0, 1, 1, 1, 0, 4, 5, 0, 6, 7, 1, 4, 134, 1, 4, 134, 137, 1, 5, 134, 137, 138, 1, 5, 134, 137, 138, 139, 0, 8, 9, 10]
def cert5_16 : List (Raw64.Move × Ticket) := [
  (⟨3,768,4,0,0⟩,⟨428,[7, 10, 0, 1, 5, 6, 8, 9, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 0, 6, 7, 1, 10]⟩),
  (⟨3,1280,4,0,0⟩,⟨428,[7, 9, 0, 1, 5, 6, 8, 10, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 0, 6, 1, 7, 10]⟩),
  (⟨3,640,4,0,0⟩,⟨428,[8, 10, 0, 1, 5, 6, 7, 9, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 6, 0, 7, 1, 10]⟩),
  (⟨3,1152,4,0,0⟩,⟨428,[8, 9, 0, 1, 5, 6, 7, 10, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 6, 0, 1, 7, 10]⟩),
  (⟨2,768,0,0,0⟩,⟨64,[0, 1, 3, 4, 6, 11, 8, 9, 2, 7, 10, 5],[0, 1, 8, 2, 3, 11, 4, 9, 6, 7, 10, 5]⟩),
  (⟨2,1280,0,0,0⟩,⟨64,[0, 1, 3, 4, 6, 11, 8, 10, 2, 7, 9, 5],[0, 1, 8, 2, 3, 11, 4, 9, 6, 10, 7, 5]⟩),
  (⟨2,264,0,0,0⟩,⟨423,[9, 10, 5, 8, 7, 1, 11, 2, 4, 0, 3, 6],[9, 5, 7, 10, 8, 2, 11, 4, 3, 0, 1, 6]⟩),
  (⟨2,520,0,0,0⟩,⟨423,[7, 8, 5, 9, 10, 0, 11, 2, 4, 1, 3, 6],[5, 9, 7, 10, 8, 2, 11, 0, 1, 3, 4, 6]⟩),
  (⟨2,1032,0,0,0⟩,⟨423,[7, 8, 5, 10, 9, 0, 11, 2, 4, 1, 3, 6],[5, 9, 7, 10, 8, 2, 11, 0, 1, 4, 3, 6]⟩),
  (⟨2,640,0,0,0⟩,⟨64,[0, 1, 3, 4, 6, 11, 7, 9, 2, 8, 10, 5],[0, 1, 8, 2, 3, 11, 4, 6, 9, 7, 10, 5]⟩),
  (⟨2,1152,0,0,0⟩,⟨64,[0, 1, 3, 4, 6, 11, 7, 10, 2, 8, 9, 5],[0, 1, 8, 2, 3, 11, 4, 6, 9, 10, 7, 5]⟩),
  (⟨2,136,0,0,0⟩,⟨423,[9, 10, 5, 7, 8, 1, 11, 2, 4, 0, 3, 6],[9, 5, 7, 10, 8, 2, 11, 3, 4, 0, 1, 6]⟩),
  (⟨3,256,4,0,1⟩,⟨299,[4, 1, 0, 8, 3, 7, 11, 12, 5, 2, 6, 9, 10],[2, 1, 9, 4, 0, 8, 10, 5, 3, 11, 12, 6, 7]⟩),
  (⟨3,512,4,0,1⟩,⟨299,[4, 0, 1, 9, 3, 10, 11, 12, 5, 2, 6, 7, 8],[1, 2, 9, 4, 0, 8, 10, 11, 12, 3, 5, 6, 7]⟩),
  (⟨3,1024,4,0,1⟩,⟨299,[4, 0, 1, 10, 3, 9, 11, 12, 5, 2, 6, 7, 8],[1, 2, 9, 4, 0, 8, 10, 11, 12, 5, 3, 6, 7]⟩),
  (⟨3,128,4,0,1⟩,⟨299,[4, 1, 0, 7, 3, 8, 11, 12, 5, 2, 6, 9, 10],[2, 1, 9, 4, 0, 8, 10, 3, 5, 11, 12, 6, 7]⟩),
  (⟨2,256,0,0,1⟩,⟨237,[5, 8, 4, 1, 0, 3, 12, 2, 11, 6, 9, 10, 7],[4, 3, 7, 5, 2, 0, 9, 12, 1, 10, 11, 8, 6]⟩),
  (⟨2,512,0,0,1⟩,⟨237,[5, 9, 4, 0, 1, 3, 12, 2, 11, 6, 7, 8, 10],[3, 4, 7, 5, 2, 0, 9, 10, 11, 1, 12, 8, 6]⟩),
  (⟨2,1024,0,0,1⟩,⟨237,[5, 10, 4, 0, 1, 3, 12, 2, 11, 6, 7, 8, 9],[3, 4, 7, 5, 2, 0, 9, 10, 11, 12, 1, 8, 6]⟩),
  (⟨2,8,0,0,1⟩,⟨455,[7, 8, 9, 10, 5, 6, 11, 0, 1, 3, 2, 4, 12],[7, 8, 10, 9, 11, 4, 5, 0, 1, 2, 3, 6, 12]⟩),
  (⟨2,128,0,0,1⟩,⟨237,[5, 7, 4, 1, 0, 3, 12, 2, 11, 6, 9, 10, 8],[4, 3, 7, 5, 2, 0, 9, 1, 12, 10, 11, 8, 6]⟩),
  (⟨12,1296,1948,1,0⟩,⟨11,[5, 6, 12, 4, 8, 10, 2, 3, 0, 1, 11, 7, 9],[8, 9, 6, 7, 3, 0, 1, 11, 4, 12, 5, 10, 2]⟩),
  (⟨12,784,1948,1,0⟩,⟨11,[5, 6, 12, 4, 8, 9, 2, 3, 0, 1, 11, 7, 10],[8, 9, 6, 7, 3, 0, 1, 11, 4, 5, 12, 10, 2]⟩),
  (⟨12,1168,1948,1,0⟩,⟨11,[5, 6, 12, 4, 7, 10, 2, 3, 0, 1, 11, 8, 9],[8, 9, 6, 7, 3, 0, 1, 4, 11, 12, 5, 10, 2]⟩),
  (⟨12,656,1948,1,0⟩,⟨11,[5, 6, 12, 4, 7, 9, 2, 3, 0, 1, 11, 8, 10],[8, 9, 6, 7, 3, 0, 1, 4, 11, 5, 12, 10, 2]⟩),
  (⟨12,1288,1948,1,0⟩,⟨345,[3, 5, 8, 10, 4, 11, 12, 2, 6, 7, 9, 0, 1],[11, 12, 7, 0, 4, 1, 8, 9, 2, 10, 3, 5, 6]⟩),
  (⟨12,776,1948,1,0⟩,⟨345,[3, 5, 8, 9, 4, 11, 12, 2, 6, 7, 10, 0, 1],[11, 12, 7, 0, 4, 1, 8, 9, 2, 3, 10, 5, 6]⟩),
  (⟨12,1160,1948,1,0⟩,⟨345,[3, 5, 7, 10, 4, 11, 12, 2, 6, 8, 9, 0, 1],[11, 12, 7, 0, 4, 1, 8, 2, 9, 10, 3, 5, 6]⟩),
  (⟨12,648,1948,1,0⟩,⟨345,[3, 5, 7, 9, 4, 11, 12, 2, 6, 8, 10, 0, 1],[11, 12, 7, 0, 4, 1, 8, 2, 9, 3, 10, 5, 6]⟩),
  (⟨12,1048,1948,1,0⟩,⟨297,[9, 0, 6, 7, 8, 5, 1, 3, 11, 4, 12, 2, 10],[1, 6, 11, 7, 9, 5, 2, 3, 4, 0, 12, 8, 10]⟩),
  (⟨12,536,1948,1,0⟩,⟨297,[10, 0, 6, 7, 8, 5, 1, 3, 11, 4, 12, 2, 9],[1, 6, 11, 7, 9, 5, 2, 3, 4, 12, 0, 8, 10]⟩),
  (⟨12,280,1948,1,0⟩,⟨297,[7, 1, 6, 9, 10, 5, 0, 3, 11, 4, 12, 2, 8],[6, 1, 11, 7, 9, 5, 2, 0, 12, 3, 4, 8, 10]⟩),
  (⟨12,152,1948,1,0⟩,⟨297,[8, 1, 6, 9, 10, 5, 0, 3, 11, 4, 12, 2, 7],[6, 1, 11, 7, 9, 5, 2, 12, 0, 3, 4, 8, 10]⟩),
  (⟨12,1284,1948,1,0⟩,⟨345,[2, 5, 8, 10, 4, 11, 12, 3, 6, 7, 9, 0, 1],[11, 12, 0, 7, 4, 1, 8, 9, 2, 10, 3, 5, 6]⟩),
  (⟨12,772,1948,1,0⟩,⟨345,[2, 5, 8, 9, 4, 11, 12, 3, 6, 7, 10, 0, 1],[11, 12, 0, 7, 4, 1, 8, 9, 2, 3, 10, 5, 6]⟩),
  (⟨12,1156,1948,1,0⟩,⟨345,[2, 5, 7, 10, 4, 11, 12, 3, 6, 8, 9, 0, 1],[11, 12, 0, 7, 4, 1, 8, 2, 9, 10, 3, 5, 6]⟩),
  (⟨12,644,1948,1,0⟩,⟨345,[2, 5, 7, 9, 4, 11, 12, 3, 6, 8, 10, 0, 1],[11, 12, 0, 7, 4, 1, 8, 2, 9, 3, 10, 5, 6]⟩),
  (⟨12,1044,1948,1,0⟩,⟨297,[9, 0, 6, 7, 8, 5, 1, 2, 11, 4, 12, 3, 10],[1, 6, 7, 11, 9, 5, 2, 3, 4, 0, 12, 8, 10]⟩),
  (⟨12,532,1948,1,0⟩,⟨297,[10, 0, 6, 7, 8, 5, 1, 2, 11, 4, 12, 3, 9],[1, 6, 7, 11, 9, 5, 2, 3, 4, 12, 0, 8, 10]⟩),
  (⟨12,276,1948,1,0⟩,⟨297,[7, 1, 6, 9, 10, 5, 0, 2, 11, 4, 12, 3, 8],[6, 1, 7, 11, 9, 5, 2, 0, 12, 3, 4, 8, 10]⟩),
  (⟨12,148,1948,1,0⟩,⟨297,[8, 1, 6, 9, 10, 5, 0, 2, 11, 4, 12, 3, 7],[6, 1, 7, 11, 9, 5, 2, 12, 0, 3, 4, 8, 10]⟩)]
def path5_16 : List (Audit64.Path (Codec64.parse key5_16).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_16 : Quick64.row (Codec64.parse key5_16).rows (cert5_16.map Prod.fst) path5_16 = true := by decide
theorem pass5_16 : test key5_16 keys6 cert5_16 = true := by decide +kernel
theorem row5_16 : ready key5_16 keys6 := bundle _ _ cert5_16 path5_16 audit5_16 pass5_16
def key5_9 : Key := [0, 0, 0, 5, 1, 1, 6, 1, 5, 134, 1, 4, 1, 4, 0, 4, 7, 0, 5, 6, 12]
def cert5_9 : List (Raw64.Move × Ticket) := [
  (⟨3,48,0,0,0⟩,⟨116,[1, 2, 0, 8, 9, 3, 6, 7, 4, 5],[2, 0, 1, 5, 8, 9, 6, 7, 3, 4]⟩),
  (⟨6,128,56,0,1⟩,⟨341,[3, 0, 4, 5, 10, 8, 1, 2, 9, 6, 7],[1, 6, 7, 0, 2, 3, 9, 10, 5, 8, 4]⟩),
  (⟨5,64,24,0,1⟩,⟨349,[6, 1, 4, 7, 0, 3, 2, 8, 9, 5, 10],[4, 1, 6, 5, 2, 9, 0, 3, 7, 8, 10]⟩),
  (⟨5,128,24,0,1⟩,⟨349,[7, 1, 4, 6, 0, 3, 2, 8, 9, 5, 10],[4, 1, 6, 5, 2, 9, 3, 0, 7, 8, 10]⟩),
  (⟨4,64,8,0,1⟩,⟨306,[6, 1, 4, 10, 0, 3, 7, 2, 5, 9, 8],[4, 1, 7, 5, 2, 8, 0, 6, 10, 9, 3]⟩),
  (⟨4,128,8,0,1⟩,⟨306,[7, 1, 4, 10, 0, 3, 6, 2, 5, 9, 8],[4, 1, 7, 5, 2, 8, 6, 0, 10, 9, 3]⟩),
  (⟨3,16,0,0,1⟩,⟨218,[9, 6, 7, 2, 10, 0, 5, 8, 4, 1, 3],[5, 9, 3, 10, 8, 6, 1, 2, 7, 0, 4]⟩),
  (⟨3,32,0,0,1⟩,⟨218,[9, 6, 7, 1, 10, 0, 4, 8, 5, 2, 3],[5, 3, 9, 10, 6, 8, 1, 2, 7, 0, 4]⟩),
  (⟨10,56,248,1,0⟩,⟨308,[3, 9, 10, 4, 5, 8, 0, 1, 2, 6, 7],[6, 7, 8, 0, 3, 4, 9, 10, 5, 1, 2]⟩),
  (⟨7,0,248,0,2⟩,⟨254,[0, 4, 5, 3, 9, 1, 2, 7, 8, 6, 10, 11],[0, 5, 6, 3, 1, 2, 9, 7, 8, 4, 10, 11]⟩),
  (⟨6,0,248,0,2⟩,⟨254,[0, 4, 5, 3, 9, 1, 2, 6, 8, 7, 10, 11],[0, 5, 6, 3, 1, 2, 7, 9, 8, 4, 10, 11]⟩),
  (⟨5,0,248,0,2⟩,⟨163,[5, 1, 9, 4, 8, 10, 11, 2, 3, 6, 7, 0],[11, 1, 7, 8, 3, 0, 9, 10, 4, 2, 5, 6]⟩),
  (⟨4,0,248,0,2⟩,⟨163,[4, 2, 9, 5, 8, 10, 11, 1, 3, 6, 7, 0],[11, 7, 1, 8, 0, 3, 9, 10, 4, 2, 5, 6]⟩),
  (⟨3,0,248,0,2⟩,⟨239,[8, 4, 5, 9, 10, 11, 6, 7, 1, 2, 3, 0],[11, 8, 9, 10, 1, 2, 6, 7, 0, 3, 4, 5]⟩),
  (⟨10,48,248,1,1⟩,⟨314,[11, 1, 2, 0, 3, 9, 4, 5, 10, 6, 7, 8],[3, 1, 2, 4, 6, 7, 9, 10, 11, 5, 8, 0]⟩),
  (⟨10,136,248,1,1⟩,⟨344,[3, 0, 4, 5, 6, 11, 10, 9, 7, 1, 2, 8],[1, 9, 10, 0, 2, 3, 4, 8, 11, 7, 6, 5]⟩),
  (⟨10,72,248,1,1⟩,⟨344,[3, 0, 4, 5, 7, 11, 10, 9, 6, 1, 2, 8],[1, 9, 10, 0, 2, 3, 8, 4, 11, 7, 6, 5]⟩),
  (⟨10,40,248,1,1⟩,⟨10,[0, 10, 9, 5, 8, 4, 2, 1, 6, 7, 11, 3],[0, 7, 6, 11, 5, 3, 8, 9, 4, 2, 1, 10]⟩),
  (⟨10,24,248,1,1⟩,⟨10,[0, 10, 9, 4, 8, 5, 1, 2, 6, 7, 11, 3],[0, 6, 7, 11, 3, 5, 8, 9, 4, 2, 1, 10]⟩),
  (⟨10,128,248,1,2⟩,⟨458,[4, 5, 7, 3, 9, 1, 2, 11, 12, 10, 0, 8, 6],[10, 5, 6, 3, 0, 1, 12, 2, 11, 4, 9, 7, 8]⟩),
  (⟨10,64,248,1,2⟩,⟨458,[4, 5, 6, 3, 9, 1, 2, 11, 12, 10, 0, 8, 7],[10, 5, 6, 3, 0, 1, 2, 12, 11, 4, 9, 7, 8]⟩),
  (⟨10,32,248,1,2⟩,⟨439,[6, 7, 11, 12, 1, 10, 8, 4, 0, 5, 2, 9, 3],[8, 4, 10, 12, 7, 9, 0, 1, 6, 11, 5, 2, 3]⟩),
  (⟨10,16,248,1,2⟩,⟨439,[6, 7, 11, 12, 2, 10, 8, 5, 0, 4, 1, 9, 3],[8, 10, 4, 12, 9, 7, 0, 1, 6, 11, 5, 2, 3]⟩),
  (⟨10,8,248,1,2⟩,⟨441,[6, 7, 11, 12, 9, 8, 3, 0, 1, 2, 10, 4, 5],[7, 8, 9, 6, 11, 12, 0, 1, 5, 4, 10, 2, 3]⟩)]
def path5_9 : List (Audit64.Path (Codec64.parse key5_9).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_9 : Quick64.row (Codec64.parse key5_9).rows (cert5_9.map Prod.fst) path5_9 = true := by decide
theorem pass5_9 : test key5_9 keys6 cert5_9 = true := by decide +kernel
theorem row5_9 : ready key5_9 keys6 := bundle _ _ cert5_9 path5_9 audit5_9 pass5_9
def key5_61 : Key := [0, 1, 0, 4, 1, 1, 4, 133, 1, 4, 133, 134, 0, 5, 0, 7, 10, 0, 6, 11, 1, 6, 10, 1, 12]
def cert5_61 : List (Raw64.Move × Ticket) := [
  (⟨9,2,0,0,0⟩,⟨301,[3, 6, 8, 4, 5, 2, 7, 10, 0, 1, 9],[8, 9, 5, 0, 3, 4, 1, 6, 2, 10, 7]⟩),
  (⟨9,0,0,0,1⟩,⟨410,[11, 4, 5, 2, 9, 7, 0, 10, 1, 3, 6, 8],[6, 8, 3, 9, 1, 2, 10, 5, 11, 4, 7, 0]⟩)]
def path5_61 : List (Audit64.Path (Codec64.parse key5_61).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_61 : Quick64.row (Codec64.parse key5_61).rows (cert5_61.map Prod.fst) path5_61 = true := by decide
theorem pass5_61 : test key5_61 keys6 cert5_61 = true := by decide +kernel
theorem row5_61 : ready key5_61 keys6 := bundle _ _ cert5_61 path5_61 audit5_61 pass5_61
def key5_125 : Key := [1, 1, 0, 4, 1, 0, 5, 0, 6, 7, 0, 6, 1, 8, 10, 0, 8, 9, 1, 10, 12]
def cert5_125 : List (Raw64.Move × Ticket) := [
  (⟨7,2,0,0,0⟩,⟨320,[9, 4, 7, 1, 0, 3, 2, 5, 6, 8],[4, 3, 6, 5, 1, 7, 8, 2, 9, 0]⟩),
  (⟨7,0,0,0,1⟩,⟨399,[0, 1, 3, 10, 9, 6, 8, 2, 4, 5, 7],[0, 1, 7, 2, 8, 9, 5, 10, 6, 4, 3]⟩)]
def path5_125 : List (Audit64.Path (Codec64.parse key5_125).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_125 : Quick64.row (Codec64.parse key5_125).rows (cert5_125.map Prod.fst) path5_125 = true := by decide
theorem pass5_125 : test key5_125 keys6 cert5_125 = true := by decide +kernel
theorem row5_125 : ready key5_125 keys6 := bundle _ _ cert5_125 path5_125 audit5_125 pass5_125
def key5_66 : Key := [0, 1, 1, 0, 0, 7, 1, 4, 0, 5, 6, 1, 8, 131, 132, 1, 7, 131, 132, 137, 0, 4, 7, 8, 1, 4, 10, 137, 138]
def cert5_66 : List (Raw64.Move × Ticket) := [
  (⟨10,32,0,0,0⟩,⟨357,[5, 10, 6, 0, 9, 7, 8, 1, 2, 3, 4],[3, 7, 8, 9, 10, 0, 2, 5, 6, 4, 1]⟩),
  (⟨10,4,0,0,0⟩,⟨373,[1, 2, 9, 3, 4, 6, 7, 8, 10, 5, 0],[10, 0, 1, 3, 4, 9, 5, 6, 7, 2, 8]⟩),
  (⟨10,2,0,0,0⟩,⟨373,[2, 1, 9, 3, 4, 6, 7, 8, 10, 5, 0],[10, 1, 0, 3, 4, 9, 5, 6, 7, 2, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨49,[6, 9, 0, 5, 1, 2, 3, 4, 7, 8, 11, 10],[2, 4, 5, 6, 7, 3, 0, 8, 9, 1, 11, 10]⟩)]
def path5_66 : List (Audit64.Path (Codec64.parse key5_66).rows) := []
theorem audit5_66 : Quick64.row (Codec64.parse key5_66).rows (cert5_66.map Prod.fst) path5_66 = true := by decide
theorem pass5_66 : test key5_66 keys6 cert5_66 = true := by decide +kernel
theorem row5_66 : ready key5_66 keys6 := bundle _ _ cert5_66 path5_66 audit5_66 pass5_66
def key5_2 : Key := [0, 0, 0, 1, 6, 1, 6, 1, 6, 0, 5, 9, 1, 5, 135, 0, 4, 5, 10, 1, 4, 135, 137, 1, 4, 135, 137, 139]
def cert5_2 : List (Raw64.Move × Ticket) := [
  (⟨5,16,0,0,0⟩,⟨360,[4, 2, 7, 8, 3, 6, 9, 10, 1, 0, 5],[9, 8, 1, 4, 0, 10, 5, 2, 3, 6, 7]⟩),
  (⟨5,8,0,0,0⟩,⟨360,[3, 2, 7, 8, 4, 6, 9, 10, 1, 0, 5],[9, 8, 1, 0, 4, 10, 5, 2, 3, 6, 7]⟩),
  (⟨5,0,0,0,1⟩,⟨369,[3, 4, 8, 5, 2, 0, 11, 7, 6, 1, 9, 10],[5, 9, 4, 0, 1, 3, 8, 7, 2, 10, 11, 6]⟩)]
def path5_2 : List (Audit64.Path (Codec64.parse key5_2).rows) := []
theorem audit5_2 : Quick64.row (Codec64.parse key5_2).rows (cert5_2.map Prod.fst) path5_2 = true := by decide
theorem pass5_2 : test key5_2 keys6 cert5_2 = true := by decide +kernel
theorem row5_2 : ready key5_2 keys6 := bundle _ _ cert5_2 path5_2 audit5_2 pass5_2
def key5_99 : Key := [1, 0, 0, 4, 0, 0, 7, 0, 6, 7, 8, 1, 5, 1, 5, 1, 7, 130, 1, 8, 130, 138, 1, 5, 6, 130, 138, 139]
def cert5_99 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨157,[5, 3, 4, 8, 9, 6, 1, 7, 10, 2, 0],[10, 6, 9, 1, 2, 0, 5, 7, 3, 4, 8]⟩),
  (⟨10,64,0,0,0⟩,⟨157,[5, 3, 4, 8, 9, 7, 1, 6, 10, 2, 0],[10, 6, 9, 1, 2, 0, 7, 5, 3, 4, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨243,[2, 8, 9, 3, 4, 5, 0, 11, 10, 1, 6, 7],[6, 9, 0, 3, 4, 5, 10, 11, 1, 2, 8, 7]⟩)]
def path5_99 : List (Audit64.Path (Codec64.parse key5_99).rows) := []
theorem audit5_99 : Quick64.row (Codec64.parse key5_99).rows (cert5_99.map Prod.fst) path5_99 = true := by decide
theorem pass5_99 : test key5_99 keys6 cert5_99 = true := by decide +kernel
theorem row5_99 : ready key5_99 keys6 := bundle _ _ cert5_99 path5_99 audit5_99 pass5_99
def key5_76 : Key := [0, 1, 1, 4, 131, 0, 4, 0, 5, 0, 7, 8, 0, 6, 8, 9, 1, 4, 7]
def cert5_76 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨54,[3, 6, 8, 0, 4, 5, 7, 1, 2],[3, 7, 8, 0, 4, 5, 1, 6, 2]⟩)]
def path5_76 : List (Audit64.Path (Codec64.parse key5_76).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_76 : Quick64.row (Codec64.parse key5_76).rows (cert5_76.map Prod.fst) path5_76 = true := by decide
theorem pass5_76 : test key5_76 keys6 cert5_76 = true := by decide +kernel
theorem row5_76 : ready key5_76 keys6 := bundle _ _ cert5_76 path5_76 audit5_76 pass5_76
def key5_149 : Key := [1, 1, 130, 0, 5, 0, 4, 0, 6, 0, 7, 8, 1, 8, 130, 131, 1, 9, 130, 131, 136, 0, 4, 5, 1, 12, 1, 7, 130, 131, 136, 137, 1, 6, 130, 131, 136, 137, 140]
def cert5_149 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨52,[8, 3, 12, 4, 10, 0, 2, 6, 11, 9, 7, 1, 5],[5, 11, 6, 1, 3, 12, 7, 10, 0, 9, 4, 8, 2]⟩)]
def path5_149 : List (Audit64.Path (Codec64.parse key5_149).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_149 : Quick64.row (Codec64.parse key5_149).rows (cert5_149.map Prod.fst) path5_149 = true := by decide
theorem pass5_149 : test key5_149 keys6 cert5_149 = true := by decide +kernel
theorem row5_149 : ready key5_149 keys6 := bundle _ _ cert5_149 path5_149 audit5_149 pass5_149
end Joined64
