import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_17 : Key := [0, 0, 1, 1, 1, 0, 4, 5, 0, 6, 7, 1, 5, 134, 1, 5, 134, 137, 1, 4, 134, 137, 138, 1, 4, 134, 137, 138, 139, 0, 8, 9, 10]
def cert5_17 : List (Raw64.Move × Ticket) := [
  (⟨3,768,4,0,0⟩,⟨432,[7, 10, 0, 1, 5, 6, 8, 9, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 0, 6, 7, 1, 10]⟩),
  (⟨3,1280,4,0,0⟩,⟨432,[7, 9, 0, 1, 5, 6, 8, 10, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 0, 6, 1, 7, 10]⟩),
  (⟨3,640,4,0,0⟩,⟨432,[8, 10, 0, 1, 5, 6, 7, 9, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 6, 0, 7, 1, 10]⟩),
  (⟨3,1152,4,0,0⟩,⟨432,[8, 9, 0, 1, 5, 6, 7, 10, 3, 4, 11, 2],[2, 3, 11, 8, 9, 4, 5, 6, 0, 1, 7, 10]⟩),
  (⟨2,768,0,0,0⟩,⟨65,[0, 1, 3, 4, 6, 11, 8, 9, 2, 7, 10, 5],[0, 1, 8, 2, 3, 11, 4, 9, 6, 7, 10, 5]⟩),
  (⟨2,1280,0,0,0⟩,⟨65,[0, 1, 3, 4, 6, 11, 8, 10, 2, 7, 9, 5],[0, 1, 8, 2, 3, 11, 4, 9, 6, 10, 7, 5]⟩),
  (⟨2,264,0,0,0⟩,⟨423,[9, 10, 5, 8, 7, 0, 11, 2, 4, 1, 3, 6],[5, 9, 7, 10, 8, 2, 11, 4, 3, 0, 1, 6]⟩),
  (⟨2,520,0,0,0⟩,⟨423,[7, 8, 5, 9, 10, 1, 11, 2, 4, 0, 3, 6],[9, 5, 7, 10, 8, 2, 11, 0, 1, 3, 4, 6]⟩),
  (⟨2,1032,0,0,0⟩,⟨423,[7, 8, 5, 10, 9, 1, 11, 2, 4, 0, 3, 6],[9, 5, 7, 10, 8, 2, 11, 0, 1, 4, 3, 6]⟩),
  (⟨2,640,0,0,0⟩,⟨65,[0, 1, 3, 4, 6, 11, 7, 9, 2, 8, 10, 5],[0, 1, 8, 2, 3, 11, 4, 6, 9, 7, 10, 5]⟩),
  (⟨2,1152,0,0,0⟩,⟨65,[0, 1, 3, 4, 6, 11, 7, 10, 2, 8, 9, 5],[0, 1, 8, 2, 3, 11, 4, 6, 9, 10, 7, 5]⟩),
  (⟨2,136,0,0,0⟩,⟨423,[9, 10, 5, 7, 8, 0, 11, 2, 4, 1, 3, 6],[5, 9, 7, 10, 8, 2, 11, 3, 4, 0, 1, 6]⟩),
  (⟨3,256,4,0,1⟩,⟨299,[4, 0, 1, 8, 3, 7, 11, 12, 5, 2, 6, 9, 10],[1, 2, 9, 4, 0, 8, 10, 5, 3, 11, 12, 6, 7]⟩),
  (⟨3,512,4,0,1⟩,⟨299,[4, 1, 0, 9, 3, 10, 11, 12, 5, 2, 6, 7, 8],[2, 1, 9, 4, 0, 8, 10, 11, 12, 3, 5, 6, 7]⟩),
  (⟨3,1024,4,0,1⟩,⟨299,[4, 1, 0, 10, 3, 9, 11, 12, 5, 2, 6, 7, 8],[2, 1, 9, 4, 0, 8, 10, 11, 12, 5, 3, 6, 7]⟩),
  (⟨3,128,4,0,1⟩,⟨299,[4, 0, 1, 7, 3, 8, 11, 12, 5, 2, 6, 9, 10],[1, 2, 9, 4, 0, 8, 10, 3, 5, 11, 12, 6, 7]⟩),
  (⟨2,256,0,0,1⟩,⟨237,[5, 8, 4, 0, 1, 3, 12, 2, 11, 6, 9, 10, 7],[3, 4, 7, 5, 2, 0, 9, 12, 1, 10, 11, 8, 6]⟩),
  (⟨2,512,0,0,1⟩,⟨237,[5, 9, 4, 1, 0, 3, 12, 2, 11, 6, 7, 8, 10],[4, 3, 7, 5, 2, 0, 9, 10, 11, 1, 12, 8, 6]⟩),
  (⟨2,1024,0,0,1⟩,⟨237,[5, 10, 4, 1, 0, 3, 12, 2, 11, 6, 7, 8, 9],[4, 3, 7, 5, 2, 0, 9, 10, 11, 12, 1, 8, 6]⟩),
  (⟨2,8,0,0,1⟩,⟨456,[7, 8, 9, 10, 5, 6, 11, 0, 1, 3, 2, 4, 12],[7, 8, 10, 9, 11, 4, 5, 0, 1, 2, 3, 6, 12]⟩),
  (⟨2,128,0,0,1⟩,⟨237,[5, 7, 4, 0, 1, 3, 12, 2, 11, 6, 9, 10, 8],[3, 4, 7, 5, 2, 0, 9, 1, 12, 10, 11, 8, 6]⟩),
  (⟨12,1296,1948,1,0⟩,⟨12,[5, 6, 12, 4, 8, 10, 2, 3, 0, 1, 11, 7, 9],[8, 9, 6, 7, 3, 0, 1, 11, 4, 12, 5, 10, 2]⟩),
  (⟨12,784,1948,1,0⟩,⟨12,[5, 6, 12, 4, 8, 9, 2, 3, 0, 1, 11, 7, 10],[8, 9, 6, 7, 3, 0, 1, 11, 4, 5, 12, 10, 2]⟩),
  (⟨12,1168,1948,1,0⟩,⟨12,[5, 6, 12, 4, 7, 10, 2, 3, 0, 1, 11, 8, 9],[8, 9, 6, 7, 3, 0, 1, 4, 11, 12, 5, 10, 2]⟩),
  (⟨12,656,1948,1,0⟩,⟨12,[5, 6, 12, 4, 7, 9, 2, 3, 0, 1, 11, 8, 10],[8, 9, 6, 7, 3, 0, 1, 4, 11, 5, 12, 10, 2]⟩),
  (⟨12,1288,1948,1,0⟩,⟨346,[3, 5, 8, 10, 4, 11, 12, 2, 6, 7, 9, 0, 1],[11, 12, 7, 0, 4, 1, 8, 9, 2, 10, 3, 5, 6]⟩),
  (⟨12,776,1948,1,0⟩,⟨346,[3, 5, 8, 9, 4, 11, 12, 2, 6, 7, 10, 0, 1],[11, 12, 7, 0, 4, 1, 8, 9, 2, 3, 10, 5, 6]⟩),
  (⟨12,1160,1948,1,0⟩,⟨346,[3, 5, 7, 10, 4, 11, 12, 2, 6, 8, 9, 0, 1],[11, 12, 7, 0, 4, 1, 8, 2, 9, 10, 3, 5, 6]⟩),
  (⟨12,648,1948,1,0⟩,⟨346,[3, 5, 7, 9, 4, 11, 12, 2, 6, 8, 10, 0, 1],[11, 12, 7, 0, 4, 1, 8, 2, 9, 3, 10, 5, 6]⟩),
  (⟨12,1048,1948,1,0⟩,⟨297,[9, 1, 6, 7, 8, 5, 0, 3, 11, 4, 12, 2, 10],[6, 1, 11, 7, 9, 5, 2, 3, 4, 0, 12, 8, 10]⟩),
  (⟨12,536,1948,1,0⟩,⟨297,[10, 1, 6, 7, 8, 5, 0, 3, 11, 4, 12, 2, 9],[6, 1, 11, 7, 9, 5, 2, 3, 4, 12, 0, 8, 10]⟩),
  (⟨12,280,1948,1,0⟩,⟨297,[7, 0, 6, 9, 10, 5, 1, 3, 11, 4, 12, 2, 8],[1, 6, 11, 7, 9, 5, 2, 0, 12, 3, 4, 8, 10]⟩),
  (⟨12,152,1948,1,0⟩,⟨297,[8, 0, 6, 9, 10, 5, 1, 3, 11, 4, 12, 2, 7],[1, 6, 11, 7, 9, 5, 2, 12, 0, 3, 4, 8, 10]⟩),
  (⟨12,1284,1948,1,0⟩,⟨346,[2, 5, 8, 10, 4, 11, 12, 3, 6, 7, 9, 0, 1],[11, 12, 0, 7, 4, 1, 8, 9, 2, 10, 3, 5, 6]⟩),
  (⟨12,772,1948,1,0⟩,⟨346,[2, 5, 8, 9, 4, 11, 12, 3, 6, 7, 10, 0, 1],[11, 12, 0, 7, 4, 1, 8, 9, 2, 3, 10, 5, 6]⟩),
  (⟨12,1156,1948,1,0⟩,⟨346,[2, 5, 7, 10, 4, 11, 12, 3, 6, 8, 9, 0, 1],[11, 12, 0, 7, 4, 1, 8, 2, 9, 10, 3, 5, 6]⟩),
  (⟨12,644,1948,1,0⟩,⟨346,[2, 5, 7, 9, 4, 11, 12, 3, 6, 8, 10, 0, 1],[11, 12, 0, 7, 4, 1, 8, 2, 9, 3, 10, 5, 6]⟩),
  (⟨12,1044,1948,1,0⟩,⟨297,[9, 1, 6, 7, 8, 5, 0, 2, 11, 4, 12, 3, 10],[6, 1, 7, 11, 9, 5, 2, 3, 4, 0, 12, 8, 10]⟩),
  (⟨12,532,1948,1,0⟩,⟨297,[10, 1, 6, 7, 8, 5, 0, 2, 11, 4, 12, 3, 9],[6, 1, 7, 11, 9, 5, 2, 3, 4, 12, 0, 8, 10]⟩),
  (⟨12,276,1948,1,0⟩,⟨297,[7, 0, 6, 9, 10, 5, 1, 2, 11, 4, 12, 3, 8],[1, 6, 7, 11, 9, 5, 2, 0, 12, 3, 4, 8, 10]⟩),
  (⟨12,148,1948,1,0⟩,⟨297,[8, 0, 6, 9, 10, 5, 1, 2, 11, 4, 12, 3, 7],[1, 6, 7, 11, 9, 5, 2, 12, 0, 3, 4, 8, 10]⟩)]
def path5_17 : List (Audit64.Path (Codec64.parse key5_17).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_17 : Quick64.row (Codec64.parse key5_17).rows (cert5_17.map Prod.fst) path5_17 = true := by decide
theorem pass5_17 : test key5_17 keys6 cert5_17 = true := by decide +kernel
theorem row5_17 : ready key5_17 keys6 := bundle _ _ cert5_17 path5_17 audit5_17 pass5_17
def key5_54 : Key := [0, 1, 0, 0, 6, 1, 4, 1, 4, 134, 0, 4, 5, 0, 6, 7, 10, 1, 6, 1, 7]
def cert5_54 : List (Raw64.Move × Ticket) := [
  (⟨5,768,18,0,0⟩,⟨264,[6, 1, 5, 2, 3, 4, 7, 8, 9, 0],[9, 1, 3, 4, 5, 2, 0, 6, 7, 8]⟩),
  (⟨4,768,2,0,0⟩,⟨182,[6, 0, 1, 2, 3, 7, 5, 4, 8, 9],[1, 2, 3, 4, 7, 6, 0, 5, 8, 9]⟩),
  (⟨1,768,0,0,0⟩,⟨111,[2, 3, 1, 0, 8, 9, 6, 4, 5, 7],[3, 2, 0, 1, 7, 8, 6, 9, 4, 5]⟩),
  (⟨5,256,18,0,1⟩,⟨186,[0, 5, 10, 4, 3, 7, 8, 1, 6, 9, 2],[0, 7, 10, 4, 3, 1, 8, 5, 6, 9, 2]⟩),
  (⟨5,512,18,0,1⟩,⟨186,[0, 5, 10, 4, 2, 7, 9, 1, 6, 8, 3],[0, 7, 4, 10, 3, 1, 8, 5, 9, 6, 2]⟩),
  (⟨4,256,2,0,1⟩,⟨248,[7, 1, 5, 10, 3, 8, 4, 2, 0, 9, 6],[8, 1, 7, 4, 6, 2, 10, 0, 5, 9, 3]⟩),
  (⟨4,512,2,0,1⟩,⟨248,[7, 1, 5, 10, 2, 9, 4, 3, 0, 8, 6],[8, 1, 4, 7, 6, 2, 10, 0, 9, 5, 3]⟩),
  (⟨1,256,0,0,1⟩,⟨61,[2, 0, 10, 6, 1, 8, 7, 4, 5, 9, 3],[1, 4, 0, 10, 7, 8, 3, 6, 5, 9, 2]⟩),
  (⟨1,512,0,0,1⟩,⟨61,[3, 0, 10, 6, 1, 9, 7, 4, 5, 8, 2],[1, 4, 10, 0, 7, 8, 3, 6, 9, 5, 2]⟩),
  (⟨10,770,818,1,0⟩,⟨307,[1, 7, 10, 8, 9, 6, 0, 2, 3, 4, 5],[6, 0, 7, 8, 9, 10, 5, 1, 3, 4, 2]⟩),
  (⟨5,0,818,0,2⟩,⟨253,[0, 8, 9, 1, 7, 2, 3, 5, 6, 4, 10, 11],[0, 3, 5, 6, 9, 7, 8, 4, 1, 2, 10, 11]⟩),
  (⟨4,0,818,0,2⟩,⟨253,[0, 8, 9, 1, 7, 2, 3, 4, 6, 5, 10, 11],[0, 3, 5, 6, 7, 9, 8, 4, 1, 2, 10, 11]⟩),
  (⟨1,0,818,0,2⟩,⟨238,[6, 8, 9, 7, 10, 11, 4, 5, 2, 3, 1, 0],[11, 10, 8, 9, 6, 7, 0, 3, 1, 2, 4, 5]⟩),
  (⟨10,768,818,1,1⟩,⟨313,[11, 2, 3, 0, 1, 7, 8, 9, 10, 4, 5, 6],[3, 4, 1, 2, 9, 10, 11, 5, 6, 7, 8, 0]⟩),
  (⟨10,514,818,1,1⟩,⟨10,[0, 10, 7, 9, 6, 8, 2, 3, 4, 5, 11, 1],[0, 11, 6, 7, 8, 9, 4, 2, 5, 3, 1, 10]⟩),
  (⟨10,258,818,1,1⟩,⟨10,[0, 10, 7, 8, 6, 9, 3, 2, 4, 5, 11, 1],[0, 11, 7, 6, 8, 9, 4, 2, 3, 5, 1, 10]⟩),
  (⟨10,34,818,1,1⟩,⟨343,[1, 0, 8, 9, 4, 11, 10, 7, 5, 2, 3, 6],[1, 0, 9, 10, 4, 8, 11, 7, 2, 3, 6, 5]⟩),
  (⟨10,18,818,1,1⟩,⟨343,[1, 0, 8, 9, 5, 11, 10, 7, 4, 2, 3, 6],[1, 0, 9, 10, 8, 4, 11, 7, 2, 3, 6, 5]⟩),
  (⟨9,0,818,0,2⟩,⟨163,[9, 3, 7, 8, 6, 10, 11, 2, 1, 4, 5, 0],[11, 8, 7, 1, 9, 10, 4, 2, 3, 0, 5, 6]⟩),
  (⟨8,0,818,0,2⟩,⟨163,[8, 2, 7, 9, 6, 10, 11, 3, 1, 4, 5, 0],[11, 8, 1, 7, 9, 10, 4, 2, 0, 3, 5, 6]⟩),
  (⟨10,512,818,1,2⟩,⟨439,[4, 5, 11, 12, 3, 10, 6, 8, 0, 9, 2, 7, 1],[8, 12, 10, 4, 0, 1, 6, 11, 7, 9, 5, 2, 3]⟩),
  (⟨10,256,818,1,2⟩,⟨439,[4, 5, 11, 12, 2, 10, 6, 9, 0, 8, 3, 7, 1],[8, 12, 4, 10, 0, 1, 6, 11, 9, 7, 5, 2, 3]⟩),
  (⟨10,32,818,1,2⟩,⟨457,[8, 9, 5, 1, 7, 2, 3, 11, 12, 10, 0, 6, 4],[10, 3, 5, 6, 12, 2, 11, 4, 0, 1, 9, 7, 8]⟩),
  (⟨10,16,818,1,2⟩,⟨457,[8, 9, 4, 1, 7, 2, 3, 11, 12, 10, 0, 6, 5],[10, 3, 5, 6, 2, 12, 11, 4, 0, 1, 9, 7, 8]⟩),
  (⟨10,2,818,1,2⟩,⟨440,[4, 5, 11, 12, 7, 6, 1, 0, 2, 3, 10, 8, 9],[7, 6, 8, 9, 0, 1, 5, 4, 11, 12, 10, 2, 3]⟩)]
def path5_54 : List (Audit64.Path (Codec64.parse key5_54).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_54 : Quick64.row (Codec64.parse key5_54).rows (cert5_54.map Prod.fst) path5_54 = true := by decide
theorem pass5_54 : test key5_54 keys6 cert5_54 = true := by decide +kernel
theorem row5_54 : ready key5_54 keys6 := bundle _ _ cert5_54 path5_54 audit5_54 pass5_54
def key5_68 : Key := [0, 1, 1, 0, 4, 0, 4, 1, 131, 132, 1, 131, 132, 135, 1, 7, 135, 136, 0, 5, 6, 8, 1, 4, 8, 0, 7, 9, 10]
def cert5_68 : List (Raw64.Move × Ticket) := [
  (⟨9,64,0,0,0⟩,⟨33,[8, 0, 4, 7, 6, 10, 1, 2, 5, 3, 9],[1, 6, 7, 9, 2, 8, 4, 3, 0, 10, 5]⟩),
  (⟨9,32,0,0,0⟩,⟨33,[8, 0, 4, 7, 5, 10, 1, 2, 6, 3, 9],[1, 6, 7, 9, 2, 4, 8, 3, 0, 10, 5]⟩),
  (⟨9,0,0,0,1⟩,⟨392,[1, 2, 7, 4, 3, 9, 10, 0, 5, 6, 8, 11],[7, 0, 1, 4, 3, 8, 9, 2, 10, 5, 6, 11]⟩)]
def path5_68 : List (Audit64.Path (Codec64.parse key5_68).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_68 : Quick64.row (Codec64.parse key5_68).rows (cert5_68.map Prod.fst) path5_68 = true := by decide
theorem pass5_68 : test key5_68 keys6 cert5_68 = true := by decide +kernel
theorem row5_68 : ready key5_68 keys6 := bundle _ _ cert5_68 path5_68 audit5_68 pass5_68
def key5_132 : Key := [1, 1, 1, 1, 130, 132, 0, 4, 5, 0, 0, 9, 1, 9, 133, 1, 10, 133, 0, 6, 7, 8, 0, 4, 9, 10]
def cert5_132 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨43,[0, 5, 6, 3, 1, 4, 10, 9, 2, 7, 8],[0, 4, 8, 3, 5, 1, 2, 9, 10, 7, 6]⟩),
  (⟨0,0,0,0,1⟩,⟨378,[11, 2, 0, 1, 9, 3, 5, 6, 4, 10, 7, 8],[2, 3, 1, 5, 8, 6, 7, 10, 11, 4, 9, 0]⟩)]
def path5_132 : List (Audit64.Path (Codec64.parse key5_132).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_132 : Quick64.row (Codec64.parse key5_132).rows (cert5_132.map Prod.fst) path5_132 = true := by decide
theorem pass5_132 : test key5_132 keys6 cert5_132 = true := by decide +kernel
theorem row5_132 : ready key5_132 keys6 := bundle _ _ cert5_132 path5_132 audit5_132 pass5_132
def key5_84 : Key := [0, 1, 4, 0, 0, 4, 6, 1, 6, 7, 1, 131, 0, 4, 9, 0, 10, 1, 6, 1, 11, 131, 134, 135, 1, 11, 131, 134, 135, 139]
def cert5_84 : List (Raw64.Move × Ticket) := [
  (⟨4,32,0,0,0⟩,⟨414,[9, 10, 3, 6, 7, 8, 2, 4, 5, 1, 0],[10, 9, 6, 2, 7, 8, 3, 4, 5, 0, 1]⟩),
  (⟨4,0,0,0,1⟩,⟨426,[1, 5, 0, 7, 3, 2, 4, 9, 10, 8, 11, 6],[2, 0, 5, 4, 6, 1, 11, 3, 9, 7, 8, 10]⟩)]
def path5_84 : List (Audit64.Path (Codec64.parse key5_84).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_84 : Quick64.row (Codec64.parse key5_84).rows (cert5_84.map Prod.fst) path5_84 = true := by decide
theorem pass5_84 : test key5_84 keys6 cert5_84 = true := by decide +kernel
theorem row5_84 : ready key5_84 keys6 := bundle _ _ cert5_84 path5_84 audit5_84 pass5_84
def key5_5 : Key := [0, 0, 0, 4, 5, 0, 5, 1, 6, 0, 4, 1, 5, 9, 1, 7, 136, 1, 4, 1, 7, 9, 136, 137]
def cert5_5 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨212,[3, 4, 2, 10, 9, 7, 1, 6, 5, 8, 0],[10, 6, 2, 0, 1, 8, 7, 5, 9, 4, 3]⟩)]
def path5_5 : List (Audit64.Path (Codec64.parse key5_5).rows) := [⟨⟨6,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_5 : Quick64.row (Codec64.parse key5_5).rows (cert5_5.map Prod.fst) path5_5 = true := by decide
theorem pass5_5 : test key5_5 keys6 cert5_5 = true := by decide +kernel
theorem row5_5 : ready key5_5 keys6 := bundle _ _ cert5_5 path5_5 audit5_5 pass5_5
def key5_100 : Key := [1, 0, 0, 4, 0, 0, 7, 0, 6, 7, 8, 1, 5, 1, 5, 1, 8, 130, 1, 7, 130, 138, 1, 5, 6, 130, 138, 139]
def cert5_100 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨158,[5, 3, 4, 8, 9, 6, 1, 7, 10, 2, 0],[10, 6, 9, 1, 2, 0, 5, 7, 3, 4, 8]⟩),
  (⟨10,64,0,0,0⟩,⟨158,[5, 3, 4, 8, 9, 7, 1, 6, 10, 2, 0],[10, 6, 9, 1, 2, 0, 7, 5, 3, 4, 8]⟩),
  (⟨10,0,0,0,1⟩,⟨246,[2, 8, 9, 3, 4, 5, 0, 11, 10, 1, 6, 7],[6, 9, 0, 3, 4, 5, 10, 11, 1, 2, 8, 7]⟩)]
def path5_100 : List (Audit64.Path (Codec64.parse key5_100).rows) := []
theorem audit5_100 : Quick64.row (Codec64.parse key5_100).rows (cert5_100.map Prod.fst) path5_100 = true := by decide
theorem pass5_100 : test key5_100 keys6 cert5_100 = true := by decide +kernel
theorem row5_100 : ready key5_100 keys6 := bundle _ _ cert5_100 path5_100 audit5_100 pass5_100
def key5_77 : Key := [0, 1, 1, 4, 131, 1, 131, 0, 4, 0, 0, 4, 5, 9, 0, 7, 8, 1, 9, 11, 131, 133, 1, 8, 9, 131, 133, 138]
def cert5_77 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨209,[4, 10, 8, 0, 6, 1, 2, 5, 9, 3, 7],[3, 5, 6, 9, 0, 7, 4, 10, 2, 8, 1]⟩)]
def path5_77 : List (Audit64.Path (Codec64.parse key5_77).rows) := [⟨⟨8,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit5_77 : Quick64.row (Codec64.parse key5_77).rows (cert5_77.map Prod.fst) path5_77 = true := by decide
theorem pass5_77 : test key5_77 keys6 cert5_77 = true := by decide +kernel
theorem row5_77 : ready key5_77 keys6 := bundle _ _ cert5_77 path5_77 audit5_77 pass5_77
def key5_150 : Key := [1, 1, 130, 0, 5, 0, 4, 0, 7, 0, 6, 8, 1, 8, 130, 131, 1, 9, 130, 131, 136, 0, 4, 5, 1, 12, 1, 7, 130, 131, 136, 137, 1, 6, 130, 131, 136, 137, 140]
def cert5_150 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨52,[8, 3, 12, 5, 10, 0, 2, 7, 11, 9, 6, 1, 4],[5, 11, 6, 1, 12, 3, 10, 7, 0, 9, 4, 8, 2]⟩)]
def path5_150 : List (Audit64.Path (Codec64.parse key5_150).rows) := [⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_150 : Quick64.row (Codec64.parse key5_150).rows (cert5_150.map Prod.fst) path5_150 = true := by decide
theorem pass5_150 : test key5_150 keys6 cert5_150 = true := by decide +kernel
theorem row5_150 : ready key5_150 keys6 := bundle _ _ cert5_150 path5_150 audit5_150 pass5_150
end Joined64
