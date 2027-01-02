import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_156 : Key := [1, 1, 130, 1, 1, 1, 130, 131, 1, 130, 131, 134, 1, 130, 131, 134, 135, 0, 4, 5, 0, 9, 0, 8, 12, 0, 10, 12, 13, 0, 6, 7, 11]
def cert5_156 : List (Raw64.Move × Ticket) := [
  (⟨3,48,7,0,0⟩,⟨451,[4, 5, 6, 3, 2, 10, 0, 1, 8, 9, 11, 7],[6, 7, 4, 3, 0, 1, 2, 11, 8, 9, 5, 10]⟩),
  (⟨3,80,7,0,0⟩,⟨450,[4, 6, 5, 3, 2, 8, 0, 1, 9, 10, 11, 7],[6, 7, 4, 3, 0, 2, 1, 11, 5, 8, 9, 10]⟩),
  (⟨3,96,7,0,0⟩,⟨450,[5, 6, 4, 3, 2, 9, 0, 1, 8, 10, 11, 7],[6, 7, 4, 3, 2, 0, 1, 11, 8, 5, 9, 10]⟩),
  (⟨2,24,3,0,0⟩,⟨126,[11, 7, 9, 0, 1, 3, 8, 10, 2, 5, 6, 4],[3, 4, 8, 5, 11, 9, 10, 1, 6, 2, 7, 0]⟩),
  (⟨2,40,3,0,0⟩,⟨126,[11, 7, 8, 0, 1, 3, 9, 10, 2, 4, 6, 5],[3, 4, 8, 5, 9, 11, 10, 1, 2, 6, 7, 0]⟩),
  (⟨2,48,3,0,0⟩,⟨348,[6, 11, 0, 1, 4, 5, 8, 9, 10, 3, 7, 2],[2, 3, 11, 9, 4, 5, 0, 10, 6, 7, 8, 1]⟩),
  (⟨2,72,3,0,0⟩,⟨127,[11, 7, 10, 0, 1, 3, 8, 9, 2, 4, 5, 6],[3, 4, 8, 5, 9, 10, 11, 1, 6, 7, 2, 0]⟩),
  (⟨2,80,3,0,0⟩,⟨347,[5, 11, 0, 1, 4, 6, 9, 10, 8, 3, 7, 2],[2, 3, 11, 9, 4, 0, 5, 10, 8, 6, 7, 1]⟩),
  (⟨2,96,3,0,0⟩,⟨347,[4, 11, 0, 1, 5, 6, 8, 10, 9, 3, 7, 2],[2, 3, 11, 9, 0, 4, 5, 10, 6, 8, 7, 1]⟩),
  (⟨3,16,7,0,1⟩,⟨434,[2, 4, 9, 5, 6, 12, 8, 10, 3, 0, 1, 7, 11],[9, 10, 0, 8, 1, 3, 4, 11, 6, 2, 7, 12, 5]⟩),
  (⟨3,32,7,0,1⟩,⟨434,[2, 5, 8, 4, 6, 12, 9, 10, 3, 0, 1, 7, 11],[9, 10, 0, 8, 3, 1, 4, 11, 2, 6, 7, 12, 5]⟩),
  (⟨3,64,7,0,1⟩,⟨435,[2, 6, 10, 4, 5, 12, 8, 9, 3, 0, 1, 7, 11],[9, 10, 0, 8, 3, 4, 1, 11, 6, 7, 2, 12, 5]⟩),
  (⟨2,8,3,0,1⟩,⟨273,[11, 3, 7, 12, 2, 8, 9, 10, 0, 1, 4, 5, 6],[8, 9, 4, 1, 10, 11, 12, 2, 5, 6, 7, 0, 3]⟩),
  (⟨2,16,3,0,1⟩,⟨228,[2, 3, 4, 11, 12, 9, 8, 10, 7, 5, 6, 0, 1],[11, 12, 0, 1, 2, 9, 10, 8, 6, 5, 7, 3, 4]⟩),
  (⟨2,32,3,0,1⟩,⟨228,[2, 3, 5, 11, 12, 8, 9, 10, 7, 4, 6, 0, 1],[11, 12, 0, 1, 9, 2, 10, 8, 5, 6, 7, 3, 4]⟩),
  (⟨2,64,3,0,1⟩,⟨229,[2, 3, 6, 11, 12, 10, 8, 9, 7, 4, 5, 0, 1],[11, 12, 0, 1, 9, 10, 2, 8, 6, 7, 5, 3, 4]⟩),
  (⟨12,112,127,1,0⟩,⟨461,[4, 5, 6, 0, 1, 2, 3, 8, 9, 10, 7, 11, 12],[3, 4, 5, 6, 0, 1, 2, 10, 7, 8, 9, 11, 12]⟩),
  (⟨12,104,127,1,0⟩,⟨447,[5, 6, 2, 7, 4, 8, 10, 0, 1, 12, 11, 9, 3],[7, 8, 2, 12, 4, 0, 1, 3, 5, 11, 6, 10, 9]⟩),
  (⟨12,88,127,1,0⟩,⟨447,[4, 6, 2, 7, 5, 9, 10, 0, 1, 12, 11, 8, 3],[7, 8, 2, 12, 0, 4, 1, 3, 11, 5, 6, 10, 9]⟩),
  (⟨12,56,127,1,0⟩,⟨448,[4, 5, 2, 7, 6, 8, 9, 0, 1, 12, 11, 10, 3],[7, 8, 2, 12, 0, 1, 4, 3, 5, 6, 11, 10, 9]⟩),
  (⟨12,100,127,1,0⟩,⟨447,[5, 6, 3, 7, 4, 8, 10, 0, 1, 12, 11, 9, 2],[7, 8, 12, 2, 4, 0, 1, 3, 5, 11, 6, 10, 9]⟩),
  (⟨12,84,127,1,0⟩,⟨447,[4, 6, 3, 7, 5, 9, 10, 0, 1, 12, 11, 8, 2],[7, 8, 12, 2, 0, 4, 1, 3, 11, 5, 6, 10, 9]⟩),
  (⟨12,52,127,1,0⟩,⟨448,[4, 5, 3, 7, 6, 8, 9, 0, 1, 12, 11, 10, 2],[7, 8, 12, 2, 0, 1, 4, 3, 5, 6, 11, 10, 9]⟩),
  (⟨12,98,127,1,0⟩,⟨447,[5, 6, 0, 11, 4, 8, 10, 2, 3, 12, 7, 9, 1],[2, 12, 7, 8, 4, 0, 1, 10, 5, 11, 6, 3, 9]⟩),
  (⟨12,82,127,1,0⟩,⟨447,[4, 6, 0, 11, 5, 9, 10, 2, 3, 12, 7, 8, 1],[2, 12, 7, 8, 0, 4, 1, 10, 11, 5, 6, 3, 9]⟩),
  (⟨12,50,127,1,0⟩,⟨448,[4, 5, 0, 11, 6, 8, 9, 2, 3, 12, 7, 10, 1],[2, 12, 7, 8, 0, 1, 4, 10, 5, 6, 11, 3, 9]⟩),
  (⟨12,74,127,1,0⟩,⟨422,[0, 2, 10, 6, 8, 9, 1, 3, 4, 5, 7, 11, 12],[0, 6, 1, 7, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,42,127,1,0⟩,⟨421,[0, 2, 8, 5, 9, 10, 1, 3, 4, 6, 7, 11, 12],[0, 6, 1, 7, 8, 3, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,26,127,1,0⟩,⟨421,[0, 2, 9, 4, 8, 10, 1, 3, 5, 6, 7, 11, 12],[0, 6, 1, 7, 3, 8, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,70,127,1,0⟩,⟨422,[0, 3, 10, 6, 8, 9, 1, 2, 4, 5, 7, 11, 12],[0, 6, 7, 1, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,38,127,1,0⟩,⟨421,[0, 3, 8, 5, 9, 10, 1, 2, 4, 6, 7, 11, 12],[0, 6, 7, 1, 8, 3, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,22,127,1,0⟩,⟨421,[0, 3, 9, 4, 8, 10, 1, 2, 5, 6, 7, 11, 12],[0, 6, 7, 1, 3, 8, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,97,127,1,0⟩,⟨447,[5, 6, 1, 11, 4, 8, 10, 2, 3, 12, 7, 9, 0],[12, 2, 7, 8, 4, 0, 1, 10, 5, 11, 6, 3, 9]⟩),
  (⟨12,81,127,1,0⟩,⟨447,[4, 6, 1, 11, 5, 9, 10, 2, 3, 12, 7, 8, 0],[12, 2, 7, 8, 0, 4, 1, 10, 11, 5, 6, 3, 9]⟩),
  (⟨12,49,127,1,0⟩,⟨448,[4, 5, 1, 11, 6, 8, 9, 2, 3, 12, 7, 10, 0],[12, 2, 7, 8, 0, 1, 4, 10, 5, 6, 11, 3, 9]⟩),
  (⟨12,73,127,1,0⟩,⟨422,[1, 2, 10, 6, 8, 9, 0, 3, 4, 5, 7, 11, 12],[6, 0, 1, 7, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,41,127,1,0⟩,⟨421,[1, 2, 8, 5, 9, 10, 0, 3, 4, 6, 7, 11, 12],[6, 0, 1, 7, 8, 3, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,25,127,1,0⟩,⟨421,[1, 2, 9, 4, 8, 10, 0, 3, 5, 6, 7, 11, 12],[6, 0, 1, 7, 3, 8, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,69,127,1,0⟩,⟨422,[1, 3, 10, 6, 8, 9, 0, 2, 4, 5, 7, 11, 12],[6, 0, 7, 1, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,37,127,1,0⟩,⟨421,[1, 3, 8, 5, 9, 10, 0, 2, 4, 6, 7, 11, 12],[6, 0, 7, 1, 8, 3, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,21,127,1,0⟩,⟨421,[1, 3, 9, 4, 8, 10, 0, 2, 5, 6, 7, 11, 12],[6, 0, 7, 1, 3, 8, 9, 10, 4, 2, 5, 11, 12]⟩)]
def path5_156 : List (Audit64.Path (Codec64.parse key5_156).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_156 : Quick64.row (Codec64.parse key5_156).rows (cert5_156.map Prod.fst) path5_156 = true := by decide
theorem pass5_156 : test key5_156 keys6 cert5_156 = true := by decide +kernel
theorem row5_156 : ready key5_156 keys6 := bundle _ _ cert5_156 path5_156 audit5_156 pass5_156
def key5_41 : Key := [0, 0, 4, 1, 1, 1, 0, 5, 7, 0, 4, 8, 0, 6, 9, 10, 1, 4, 1, 5, 138]
def cert5_41 : List (Raw64.Move × Ticket) := [
  (⟨4,512,12,0,1⟩,⟨46,[5, 6, 0, 9, 2, 1, 3, 8, 7, 10, 4],[2, 5, 4, 6, 10, 0, 1, 8, 7, 3, 9]⟩),
  (⟨3,256,4,0,1⟩,⟨323,[9, 5, 7, 2, 3, 4, 10, 1, 0, 8, 6],[8, 7, 3, 4, 5, 1, 10, 2, 9, 0, 6]⟩),
  (⟨3,16,4,0,1⟩,⟨359,[4, 3, 5, 9, 1, 0, 6, 2, 8, 10, 7],[5, 4, 7, 1, 0, 2, 6, 10, 8, 3, 9]⟩),
  (⟨2,256,0,0,1⟩,⟨93,[2, 5, 8, 9, 10, 3, 0, 7, 4, 6, 1],[6, 10, 0, 5, 8, 1, 9, 7, 2, 3, 4]⟩),
  (⟨2,512,0,0,1⟩,⟨93,[2, 6, 9, 8, 10, 4, 1, 7, 3, 5, 0],[10, 6, 0, 8, 5, 9, 1, 7, 3, 2, 4]⟩),
  (⟨4,0,796,0,2⟩,⟨103,[0, 7, 2, 8, 1, 5, 3, 9, 4, 6, 10, 11],[0, 4, 2, 6, 8, 5, 9, 1, 3, 7, 10, 11]⟩),
  (⟨3,0,796,0,2⟩,⟨103,[1, 7, 2, 9, 0, 6, 4, 8, 3, 5, 10, 11],[4, 0, 2, 8, 6, 9, 5, 1, 7, 3, 10, 11]⟩),
  (⟨2,0,796,0,2⟩,⟨91,[5, 6, 3, 4, 0, 1, 8, 9, 2, 7, 10, 11],[4, 5, 8, 2, 3, 0, 1, 9, 6, 7, 10, 11]⟩),
  (⟨10,528,796,1,1⟩,⟨135,[5, 7, 0, 8, 2, 3, 10, 1, 6, 11, 4, 9],[2, 7, 4, 5, 10, 0, 8, 1, 3, 11, 6, 9]⟩),
  (⟨10,264,796,1,1⟩,⟨135,[6, 7, 1, 9, 2, 4, 10, 0, 5, 11, 3, 8],[7, 2, 4, 10, 5, 8, 0, 1, 11, 3, 6, 9]⟩),
  (⟨10,24,796,1,1⟩,⟨132,[0, 1, 7, 2, 8, 9, 10, 5, 6, 11, 3, 4],[0, 1, 3, 10, 11, 7, 8, 2, 4, 5, 6, 9]⟩),
  (⟨10,516,796,1,1⟩,⟨135,[0, 6, 5, 3, 4, 8, 10, 1, 7, 11, 2, 9],[0, 7, 10, 3, 4, 2, 1, 8, 5, 11, 6, 9]⟩),
  (⟨10,260,796,1,1⟩,⟨135,[1, 5, 6, 4, 3, 9, 10, 0, 7, 11, 2, 8],[7, 0, 10, 4, 3, 1, 2, 8, 11, 5, 6, 9]⟩),
  (⟨9,0,796,0,2⟩,⟨103,[0, 5, 3, 8, 6, 7, 2, 4, 9, 1, 10, 11],[0, 9, 6, 2, 7, 1, 4, 5, 3, 8, 10, 11]⟩),
  (⟨8,0,796,0,2⟩,⟨103,[1, 6, 4, 9, 5, 7, 2, 3, 8, 0, 10, 11],[9, 0, 6, 7, 2, 4, 1, 5, 8, 3, 10, 11]⟩),
  (⟨10,512,796,1,2⟩,⟨82,[10, 1, 11, 12, 0, 5, 2, 4, 3, 8, 6, 7, 9],[4, 1, 6, 8, 7, 5, 10, 11, 9, 12, 0, 2, 3]⟩),
  (⟨10,256,796,1,2⟩,⟨82,[10, 0, 11, 12, 1, 6, 2, 3, 4, 9, 5, 7, 8],[1, 4, 6, 7, 8, 10, 5, 11, 12, 9, 0, 2, 3]⟩),
  (⟨10,16,796,1,2⟩,⟨82,[10, 6, 11, 12, 0, 7, 3, 9, 2, 8, 1, 5, 4],[4, 10, 8, 6, 12, 11, 1, 5, 9, 7, 0, 2, 3]⟩),
  (⟨10,8,796,1,2⟩,⟨82,[10, 5, 11, 12, 1, 7, 4, 8, 2, 9, 0, 6, 3],[10, 4, 8, 12, 6, 1, 11, 5, 7, 9, 0, 2, 3]⟩),
  (⟨10,4,796,1,2⟩,⟨79,[10, 7, 11, 12, 5, 6, 8, 9, 3, 4, 0, 1, 2],[10, 11, 12, 8, 9, 4, 5, 1, 6, 7, 0, 2, 3]⟩)]
def path5_41 : List (Audit64.Path (Codec64.parse key5_41).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_41 : Quick64.row (Codec64.parse key5_41).rows (cert5_41.map Prod.fst) path5_41 = true := by decide
theorem pass5_41 : test key5_41 keys6 cert5_41 = true := by decide +kernel
theorem row5_41 : ready key5_41 keys6 := bundle _ _ cert5_41 path5_41 audit5_41 pass5_41
def key5_168 : Key := [1, 1, 130, 1, 131, 1, 131, 132, 1, 0, 4, 5, 0, 9, 0, 10, 0, 6, 7, 11, 0, 8, 10, 11]
def cert5_168 : List (Raw64.Move × Ticket) := [
  (⟨0,20,0,0,0⟩,⟨159,[6, 7, 8, 0, 4, 3, 5, 9, 2, 1],[3, 9, 8, 5, 4, 6, 0, 1, 2, 7]⟩),
  (⟨0,24,0,0,0⟩,⟨159,[6, 7, 8, 0, 4, 2, 5, 9, 3, 1],[3, 9, 5, 8, 4, 6, 0, 1, 2, 7]⟩),
  (⟨3,16,7,0,1⟩,⟨232,[9, 0, 1, 3, 6, 10, 4, 7, 2, 8, 5],[1, 2, 8, 3, 6, 10, 4, 7, 9, 0, 5]⟩),
  (⟨2,16,3,0,1⟩,⟨66,[9, 5, 10, 3, 0, 1, 6, 2, 7, 8, 4],[4, 5, 7, 3, 10, 1, 6, 8, 9, 0, 2]⟩),
  (⟨1,16,1,0,1⟩,⟨407,[0, 10, 4, 1, 5, 9, 7, 6, 8, 2, 3],[0, 3, 9, 10, 2, 4, 7, 6, 8, 5, 1]⟩),
  (⟨0,4,0,0,1⟩,⟨172,[7, 8, 4, 3, 5, 6, 1, 2, 10, 0, 9],[9, 6, 7, 3, 2, 4, 5, 0, 1, 10, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨172,[7, 8, 4, 2, 5, 6, 1, 3, 10, 0, 9],[9, 6, 3, 7, 2, 4, 5, 0, 1, 10, 8]⟩),
  (⟨0,16,0,0,1⟩,⟨198,[7, 4, 8, 9, 10, 2, 3, 1, 0, 5, 6],[8, 7, 5, 6, 1, 9, 10, 0, 2, 3, 4]⟩),
  (⟨4,0,31,0,2⟩,⟨256,[9, 0, 1, 2, 3, 6, 7, 5, 8, 4, 10, 11],[1, 2, 3, 4, 9, 7, 5, 6, 8, 0, 10, 11]⟩),
  (⟨3,0,31,0,2⟩,⟨395,[2, 10, 11, 7, 4, 6, 8, 0, 1, 5, 9, 3],[7, 8, 0, 11, 4, 9, 5, 3, 6, 10, 1, 2]⟩),
  (⟨2,0,31,0,2⟩,⟨395,[3, 10, 11, 7, 4, 6, 8, 0, 1, 5, 9, 2],[7, 8, 11, 0, 4, 9, 5, 3, 6, 10, 1, 2]⟩),
  (⟨1,0,31,0,2⟩,⟨395,[0, 10, 11, 6, 4, 7, 5, 2, 3, 8, 9, 1],[0, 11, 7, 8, 4, 6, 3, 5, 9, 10, 1, 2]⟩),
  (⟨0,0,31,0,2⟩,⟨395,[1, 10, 11, 6, 4, 7, 5, 2, 3, 8, 9, 0],[11, 0, 7, 8, 4, 6, 3, 5, 9, 10, 1, 2]⟩),
  (⟨10,24,31,1,1⟩,⟨47,[10, 9, 7, 3, 4, 5, 6, 0, 1, 2, 11, 8],[7, 8, 9, 3, 4, 5, 6, 2, 11, 1, 0, 10]⟩),
  (⟨10,20,31,1,1⟩,⟨47,[10, 9, 7, 2, 4, 5, 6, 0, 1, 3, 11, 8],[7, 8, 3, 9, 4, 5, 6, 2, 11, 1, 0, 10]⟩),
  (⟨10,18,31,1,1⟩,⟨47,[10, 9, 6, 1, 4, 8, 7, 2, 3, 0, 11, 5],[9, 3, 7, 8, 4, 11, 2, 6, 5, 1, 0, 10]⟩),
  (⟨10,17,31,1,1⟩,⟨47,[10, 9, 6, 0, 4, 8, 7, 2, 3, 1, 11, 5],[3, 9, 7, 8, 4, 11, 2, 6, 5, 1, 0, 10]⟩),
  (⟨10,16,31,1,2⟩,⟨148,[9, 6, 7, 10, 4, 0, 1, 2, 3, 11, 12, 5, 8],[5, 6, 7, 8, 4, 11, 1, 2, 12, 0, 3, 9, 10]⟩),
  (⟨10,8,31,1,2⟩,⟨316,[3, 7, 9, 8, 5, 4, 0, 1, 6, 11, 12, 10, 2],[6, 7, 12, 0, 5, 4, 8, 1, 3, 2, 11, 9, 10]⟩),
  (⟨10,4,31,1,2⟩,⟨316,[2, 7, 9, 8, 5, 4, 0, 1, 6, 11, 12, 10, 3],[6, 7, 0, 12, 5, 4, 8, 1, 3, 2, 11, 9, 10]⟩),
  (⟨10,2,31,1,2⟩,⟨316,[1, 6, 9, 5, 8, 4, 2, 3, 7, 11, 12, 10, 0],[12, 0, 6, 7, 5, 3, 1, 8, 4, 2, 11, 9, 10]⟩),
  (⟨10,1,31,1,2⟩,⟨316,[0, 6, 9, 5, 8, 4, 2, 3, 7, 11, 12, 10, 1],[0, 12, 6, 7, 5, 3, 1, 8, 4, 2, 11, 9, 10]⟩)]
def path5_168 : List (Audit64.Path (Codec64.parse key5_168).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_168 : Quick64.row (Codec64.parse key5_168).rows (cert5_168.map Prod.fst) path5_168 = true := by decide
theorem pass5_168 : test key5_168 keys6 cert5_168 = true := by decide +kernel
theorem row5_168 : ready key5_168 keys6 := bundle _ _ cert5_168 path5_168 audit5_168 pass5_168
def key5_159 : Key := [1, 1, 130, 1, 130, 131, 0, 0, 7, 0, 4, 7, 8, 0, 0, 5, 6, 10, 1, 7, 10, 131, 132, 1, 8, 10, 131, 132]
def cert5_159 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨71,[5, 8, 1, 2, 0, 9, 7, 10, 3, 6, 4],[4, 2, 3, 8, 10, 0, 9, 6, 1, 5, 7]⟩)]
def path5_159 : List (Audit64.Path (Codec64.parse key5_159).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_159 : Quick64.row (Codec64.parse key5_159).rows (cert5_159.map Prod.fst) path5_159 = true := by decide
theorem pass5_159 : test key5_159 keys6 cert5_159 = true := by decide +kernel
theorem row5_159 : ready key5_159 keys6 := bundle _ _ cert5_159 path5_159 audit5_159 pass5_159
def key5_116 : Key := [1, 0, 4, 0, 5, 1, 6, 130, 0, 0, 5, 8, 0, 9, 1, 10, 1, 8, 130, 133, 1, 8, 130, 133, 138, 1, 6, 10, 130, 133, 138, 139]
def cert5_116 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨202,[5, 3, 4, 0, 7, 1, 10, 8, 9, 2, 6],[3, 5, 9, 1, 2, 0, 10, 4, 7, 8, 6]⟩),
  (⟨10,0,0,0,1⟩,⟨98,[6, 1, 0, 11, 10, 5, 7, 8, 9, 2, 3, 4],[2, 1, 9, 10, 11, 5, 0, 6, 7, 8, 4, 3]⟩)]
def path5_116 : List (Audit64.Path (Codec64.parse key5_116).rows) := []
theorem audit5_116 : Quick64.row (Codec64.parse key5_116).rows (cert5_116.map Prod.fst) path5_116 = true := by decide
theorem pass5_116 : test key5_116 keys6 cert5_116 = true := by decide +kernel
theorem row5_116 : ready key5_116 keys6 := bundle _ _ cert5_116 path5_116 audit5_116 pass5_116
def key5_33 : Key := [0, 0, 4, 0, 4, 5, 0, 0, 6, 1, 8, 1, 8, 135, 1, 7, 135, 136, 1, 5, 7, 135, 136, 137, 1, 4, 7, 135, 136, 137, 138]
def cert5_33 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨443,[5, 6, 10, 9, 0, 3, 7, 1, 8, 2, 4],[4, 7, 9, 5, 10, 0, 1, 6, 8, 3, 2]⟩)]
def path5_33 : List (Audit64.Path (Codec64.parse key5_33).rows) := []
theorem audit5_33 : Quick64.row (Codec64.parse key5_33).rows (cert5_33.map Prod.fst) path5_33 = true := by decide
theorem pass5_33 : test key5_33 keys6 cert5_33 = true := by decide +kernel
theorem row5_33 : ready key5_33 keys6 := bundle _ _ cert5_33 path5_33 audit5_33 pass5_33
def key5_90 : Key := [0, 1, 4, 1, 4, 131, 1, 4, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 8, 9, 10, 0, 8, 0, 9, 12, 0, 10, 12, 13]
def cert5_90 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨364,[11, 4, 1, 2, 3, 7, 5, 6, 0, 8, 9, 10],[8, 2, 3, 4, 1, 6, 7, 5, 9, 10, 11, 0]⟩)]
def path5_90 : List (Audit64.Path (Codec64.parse key5_90).rows) := []
theorem audit5_90 : Quick64.row (Codec64.parse key5_90).rows (cert5_90.map Prod.fst) path5_90 = true := by decide
theorem pass5_90 : test key5_90 keys6 cert5_90 = true := by decide +kernel
theorem row5_90 : ready key5_90 keys6 := bundle _ _ cert5_90 path5_90 audit5_90 pass5_90
end Joined64
