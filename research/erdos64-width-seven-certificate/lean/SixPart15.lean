import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_155 : Key := [1, 1, 130, 1, 1, 1, 130, 131, 1, 130, 131, 134, 1, 130, 131, 134, 135, 0, 4, 5, 0, 8, 0, 9, 12, 0, 10, 12, 13, 0, 6, 7, 11]
def cert5_155 : List (Raw64.Move × Ticket) := [
  (⟨3,48,7,0,0⟩,⟨450,[4, 5, 6, 3, 2, 10, 0, 1, 8, 9, 11, 7],[6, 7, 4, 3, 0, 1, 2, 11, 8, 9, 5, 10]⟩),
  (⟨3,80,7,0,0⟩,⟨450,[4, 6, 5, 3, 2, 9, 0, 1, 8, 10, 11, 7],[6, 7, 4, 3, 0, 2, 1, 11, 8, 5, 9, 10]⟩),
  (⟨3,96,7,0,0⟩,⟨450,[5, 6, 4, 3, 2, 8, 0, 1, 9, 10, 11, 7],[6, 7, 4, 3, 2, 0, 1, 11, 5, 8, 9, 10]⟩),
  (⟨2,24,3,0,0⟩,⟨126,[11, 7, 8, 0, 1, 3, 9, 10, 2, 5, 6, 4],[3, 4, 8, 5, 11, 9, 10, 1, 2, 6, 7, 0]⟩),
  (⟨2,40,3,0,0⟩,⟨126,[11, 7, 9, 0, 1, 3, 8, 10, 2, 4, 6, 5],[3, 4, 8, 5, 9, 11, 10, 1, 6, 2, 7, 0]⟩),
  (⟨2,48,3,0,0⟩,⟨347,[6, 11, 0, 1, 4, 5, 8, 9, 10, 3, 7, 2],[2, 3, 11, 9, 4, 5, 0, 10, 6, 7, 8, 1]⟩),
  (⟨2,72,3,0,0⟩,⟨126,[11, 7, 10, 0, 1, 3, 8, 9, 2, 4, 5, 6],[3, 4, 8, 5, 9, 10, 11, 1, 6, 7, 2, 0]⟩),
  (⟨2,80,3,0,0⟩,⟨347,[5, 11, 0, 1, 4, 6, 8, 10, 9, 3, 7, 2],[2, 3, 11, 9, 4, 0, 5, 10, 6, 8, 7, 1]⟩),
  (⟨2,96,3,0,0⟩,⟨347,[4, 11, 0, 1, 5, 6, 9, 10, 8, 3, 7, 2],[2, 3, 11, 9, 0, 4, 5, 10, 8, 6, 7, 1]⟩),
  (⟨3,16,7,0,1⟩,⟨434,[2, 4, 8, 5, 6, 12, 9, 10, 3, 0, 1, 7, 11],[9, 10, 0, 8, 1, 3, 4, 11, 2, 6, 7, 12, 5]⟩),
  (⟨3,32,7,0,1⟩,⟨434,[2, 5, 9, 4, 6, 12, 8, 10, 3, 0, 1, 7, 11],[9, 10, 0, 8, 3, 1, 4, 11, 6, 2, 7, 12, 5]⟩),
  (⟨3,64,7,0,1⟩,⟨434,[2, 6, 10, 4, 5, 12, 8, 9, 3, 0, 1, 7, 11],[9, 10, 0, 8, 3, 4, 1, 11, 6, 7, 2, 12, 5]⟩),
  (⟨2,8,3,0,1⟩,⟨272,[11, 3, 7, 12, 2, 8, 9, 10, 0, 1, 4, 5, 6],[8, 9, 4, 1, 10, 11, 12, 2, 5, 6, 7, 0, 3]⟩),
  (⟨2,16,3,0,1⟩,⟨228,[2, 3, 4, 11, 12, 8, 9, 10, 7, 5, 6, 0, 1],[11, 12, 0, 1, 2, 9, 10, 8, 5, 6, 7, 3, 4]⟩),
  (⟨2,32,3,0,1⟩,⟨228,[2, 3, 5, 11, 12, 9, 8, 10, 7, 4, 6, 0, 1],[11, 12, 0, 1, 9, 2, 10, 8, 6, 5, 7, 3, 4]⟩),
  (⟨2,64,3,0,1⟩,⟨228,[2, 3, 6, 11, 12, 10, 8, 9, 7, 4, 5, 0, 1],[11, 12, 0, 1, 9, 10, 2, 8, 6, 7, 5, 3, 4]⟩),
  (⟨12,112,127,1,0⟩,⟨460,[4, 5, 6, 0, 1, 2, 3, 8, 9, 10, 7, 11, 12],[3, 4, 5, 6, 0, 1, 2, 10, 7, 8, 9, 11, 12]⟩),
  (⟨12,104,127,1,0⟩,⟨447,[5, 6, 2, 7, 4, 9, 10, 0, 1, 12, 11, 8, 3],[7, 8, 2, 12, 4, 0, 1, 3, 11, 5, 6, 10, 9]⟩),
  (⟨12,88,127,1,0⟩,⟨447,[4, 6, 2, 7, 5, 8, 10, 0, 1, 12, 11, 9, 3],[7, 8, 2, 12, 0, 4, 1, 3, 5, 11, 6, 10, 9]⟩),
  (⟨12,56,127,1,0⟩,⟨447,[4, 5, 2, 7, 6, 8, 9, 0, 1, 12, 11, 10, 3],[7, 8, 2, 12, 0, 1, 4, 3, 5, 6, 11, 10, 9]⟩),
  (⟨12,100,127,1,0⟩,⟨447,[5, 6, 3, 7, 4, 9, 10, 0, 1, 12, 11, 8, 2],[7, 8, 12, 2, 4, 0, 1, 3, 11, 5, 6, 10, 9]⟩),
  (⟨12,84,127,1,0⟩,⟨447,[4, 6, 3, 7, 5, 8, 10, 0, 1, 12, 11, 9, 2],[7, 8, 12, 2, 0, 4, 1, 3, 5, 11, 6, 10, 9]⟩),
  (⟨12,52,127,1,0⟩,⟨447,[4, 5, 3, 7, 6, 8, 9, 0, 1, 12, 11, 10, 2],[7, 8, 12, 2, 0, 1, 4, 3, 5, 6, 11, 10, 9]⟩),
  (⟨12,98,127,1,0⟩,⟨447,[5, 6, 0, 11, 4, 9, 10, 2, 3, 12, 7, 8, 1],[2, 12, 7, 8, 4, 0, 1, 10, 11, 5, 6, 3, 9]⟩),
  (⟨12,82,127,1,0⟩,⟨447,[4, 6, 0, 11, 5, 8, 10, 2, 3, 12, 7, 9, 1],[2, 12, 7, 8, 0, 4, 1, 10, 5, 11, 6, 3, 9]⟩),
  (⟨12,50,127,1,0⟩,⟨447,[4, 5, 0, 11, 6, 8, 9, 2, 3, 12, 7, 10, 1],[2, 12, 7, 8, 0, 1, 4, 10, 5, 6, 11, 3, 9]⟩),
  (⟨12,74,127,1,0⟩,⟨421,[0, 2, 10, 6, 8, 9, 1, 3, 4, 5, 7, 11, 12],[0, 6, 1, 7, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,42,127,1,0⟩,⟨421,[0, 2, 9, 5, 8, 10, 1, 3, 4, 6, 7, 11, 12],[0, 6, 1, 7, 8, 3, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,26,127,1,0⟩,⟨421,[0, 2, 8, 4, 9, 10, 1, 3, 5, 6, 7, 11, 12],[0, 6, 1, 7, 3, 8, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,70,127,1,0⟩,⟨421,[0, 3, 10, 6, 8, 9, 1, 2, 4, 5, 7, 11, 12],[0, 6, 7, 1, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,38,127,1,0⟩,⟨421,[0, 3, 9, 5, 8, 10, 1, 2, 4, 6, 7, 11, 12],[0, 6, 7, 1, 8, 3, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,22,127,1,0⟩,⟨421,[0, 3, 8, 4, 9, 10, 1, 2, 5, 6, 7, 11, 12],[0, 6, 7, 1, 3, 8, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,97,127,1,0⟩,⟨447,[5, 6, 1, 11, 4, 9, 10, 2, 3, 12, 7, 8, 0],[12, 2, 7, 8, 4, 0, 1, 10, 11, 5, 6, 3, 9]⟩),
  (⟨12,81,127,1,0⟩,⟨447,[4, 6, 1, 11, 5, 8, 10, 2, 3, 12, 7, 9, 0],[12, 2, 7, 8, 0, 4, 1, 10, 5, 11, 6, 3, 9]⟩),
  (⟨12,49,127,1,0⟩,⟨447,[4, 5, 1, 11, 6, 8, 9, 2, 3, 12, 7, 10, 0],[12, 2, 7, 8, 0, 1, 4, 10, 5, 6, 11, 3, 9]⟩),
  (⟨12,73,127,1,0⟩,⟨421,[1, 2, 10, 6, 8, 9, 0, 3, 4, 5, 7, 11, 12],[6, 0, 1, 7, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,41,127,1,0⟩,⟨421,[1, 2, 9, 5, 8, 10, 0, 3, 4, 6, 7, 11, 12],[6, 0, 1, 7, 8, 3, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,25,127,1,0⟩,⟨421,[1, 2, 8, 4, 9, 10, 0, 3, 5, 6, 7, 11, 12],[6, 0, 1, 7, 3, 8, 9, 10, 2, 4, 5, 11, 12]⟩),
  (⟨12,69,127,1,0⟩,⟨421,[1, 3, 10, 6, 8, 9, 0, 2, 4, 5, 7, 11, 12],[6, 0, 7, 1, 8, 9, 3, 10, 4, 5, 2, 11, 12]⟩),
  (⟨12,37,127,1,0⟩,⟨421,[1, 3, 9, 5, 8, 10, 0, 2, 4, 6, 7, 11, 12],[6, 0, 7, 1, 8, 3, 9, 10, 4, 2, 5, 11, 12]⟩),
  (⟨12,21,127,1,0⟩,⟨421,[1, 3, 8, 4, 9, 10, 0, 2, 5, 6, 7, 11, 12],[6, 0, 7, 1, 3, 8, 9, 10, 2, 4, 5, 11, 12]⟩)]
def path5_155 : List (Audit64.Path (Codec64.parse key5_155).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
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
theorem audit5_155 : Quick64.row (Codec64.parse key5_155).rows (cert5_155.map Prod.fst) path5_155 = true := by decide
theorem pass5_155 : test key5_155 keys6 cert5_155 = true := by decide +kernel
theorem row5_155 : ready key5_155 keys6 := bundle _ _ cert5_155 path5_155 audit5_155 pass5_155
def key5_4 : Key := [0, 0, 0, 4, 5, 0, 4, 0, 5, 7, 1, 5, 1, 4, 1, 6, 1, 7, 1, 8]
def cert5_4 : List (Raw64.Move × Ticket) := [
  (⟨7,256,96,0,1⟩,⟨300,[8, 2, 4, 5, 10, 9, 0, 6, 7, 3, 1],[6, 10, 1, 9, 2, 3, 7, 8, 0, 5, 4]⟩),
  (⟨7,512,96,0,1⟩,⟨300,[9, 2, 3, 6, 10, 8, 1, 5, 7, 4, 0],[10, 6, 1, 2, 9, 7, 3, 8, 5, 0, 4]⟩),
  (⟨6,512,32,0,1⟩,⟨29,[0, 4, 3, 2, 9, 7, 1, 8, 6, 5, 10],[0, 6, 3, 2, 1, 9, 8, 5, 7, 4, 10]⟩),
  (⟨5,256,0,0,1⟩,⟨397,[10, 9, 8, 6, 4, 7, 1, 5, 0, 2, 3],[8, 6, 9, 10, 4, 7, 3, 5, 2, 1, 0]⟩),
  (⟨5,64,0,0,1⟩,⟨397,[10, 7, 6, 8, 2, 9, 1, 5, 3, 4, 0],[10, 6, 4, 8, 9, 7, 2, 1, 3, 5, 0]⟩),
  (⟨7,0,992,0,2⟩,⟨102,[0, 1, 5, 6, 3, 4, 8, 9, 7, 2, 10, 11],[0, 1, 9, 4, 5, 2, 3, 8, 6, 7, 10, 11]⟩),
  (⟨6,0,992,0,2⟩,⟨89,[2, 3, 7, 8, 1, 4, 5, 9, 6, 0, 10, 11],[9, 4, 0, 1, 5, 6, 8, 2, 3, 7, 10, 11]⟩),
  (⟨5,0,992,0,2⟩,⟨89,[2, 4, 7, 9, 0, 3, 6, 8, 5, 1, 10, 11],[4, 9, 0, 5, 1, 8, 6, 2, 7, 3, 10, 11]⟩),
  (⟨10,640,992,1,1⟩,⟨130,[0, 3, 1, 5, 6, 8, 10, 2, 4, 11, 7, 9],[0, 2, 7, 1, 8, 3, 4, 10, 5, 11, 6, 9]⟩),
  (⟨10,384,992,1,1⟩,⟨130,[1, 4, 0, 6, 5, 9, 10, 2, 3, 11, 7, 8],[2, 0, 7, 8, 1, 4, 3, 10, 11, 5, 6, 9]⟩),
  (⟨10,576,992,1,1⟩,⟨132,[1, 2, 3, 8, 5, 7, 10, 0, 4, 11, 6, 9],[7, 0, 1, 2, 8, 4, 10, 5, 3, 11, 6, 9]⟩),
  (⟨10,288,992,1,1⟩,⟨132,[0, 2, 4, 9, 6, 7, 10, 1, 3, 11, 5, 8],[0, 7, 1, 8, 2, 10, 4, 5, 11, 3, 6, 9]⟩),
  (⟨10,96,992,1,1⟩,⟨131,[3, 4, 2, 7, 8, 9, 10, 0, 1, 11, 5, 6],[7, 8, 2, 0, 1, 10, 11, 3, 4, 5, 6, 9]⟩),
  (⟨9,0,992,0,2⟩,⟨91,[1, 3, 5, 8, 0, 2, 6, 7, 9, 4, 10, 11],[4, 0, 5, 1, 9, 2, 6, 7, 3, 8, 10, 11]⟩),
  (⟨8,0,992,0,2⟩,⟨91,[0, 4, 6, 9, 1, 2, 5, 7, 8, 3, 10, 11],[0, 4, 5, 9, 1, 6, 2, 7, 8, 3, 10, 11]⟩),
  (⟨10,512,992,1,2⟩,⟨79,[10, 4, 11, 12, 1, 3, 6, 7, 5, 8, 0, 2, 9],[10, 4, 11, 5, 1, 8, 6, 7, 9, 12, 0, 2, 3]⟩),
  (⟨10,256,992,1,2⟩,⟨79,[10, 3, 11, 12, 0, 4, 5, 7, 6, 9, 1, 2, 8],[4, 10, 11, 1, 5, 6, 8, 7, 12, 9, 0, 2, 3]⟩),
  (⟨10,128,992,1,2⟩,⟨81,[10, 2, 11, 12, 0, 1, 8, 9, 5, 6, 3, 4, 7],[4, 5, 1, 10, 11, 8, 9, 12, 6, 7, 0, 2, 3]⟩),
  (⟨10,64,992,1,2⟩,⟨77,[10, 0, 11, 12, 2, 3, 5, 9, 7, 8, 1, 4, 6],[1, 10, 4, 5, 11, 6, 12, 8, 9, 7, 0, 2, 3]⟩),
  (⟨10,32,992,1,2⟩,⟨77,[10, 1, 11, 12, 2, 4, 6, 8, 7, 9, 0, 3, 5],[10, 1, 4, 11, 5, 12, 6, 8, 7, 9, 0, 2, 3]⟩)]
def path5_4 : List (Audit64.Path (Codec64.parse key5_4).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit5_4 : Quick64.row (Codec64.parse key5_4).rows (cert5_4.map Prod.fst) path5_4 = true := by decide
theorem pass5_4 : test key5_4 keys6 cert5_4 = true := by decide +kernel
theorem row5_4 : ready key5_4 keys6 := bundle _ _ cert5_4 path5_4 audit5_4 pass5_4
def key5_0 : Key := [0, 0, 0, 1, 1, 4, 133, 1, 4, 133, 0, 5, 6, 7, 1, 5, 1, 6, 133, 134, 135, 1, 6, 133, 134, 135, 138, 0, 4, 5, 11]
def cert5_0 : List (Raw64.Move × Ticket) := [
  (⟨7,256,0,0,0⟩,⟨336,[9, 10, 3, 1, 7, 4, 5, 8, 2, 6, 0],[10, 3, 8, 2, 5, 6, 9, 4, 7, 0, 1]⟩),
  (⟨7,512,0,0,0⟩,⟨336,[8, 10, 3, 1, 7, 4, 5, 9, 2, 6, 0],[10, 3, 8, 2, 5, 6, 9, 4, 0, 7, 1]⟩),
  (⟨7,0,0,0,1⟩,⟨152,[10, 1, 7, 0, 2, 8, 9, 11, 6, 4, 5, 3],[3, 1, 4, 11, 9, 10, 8, 2, 5, 6, 0, 7]⟩)]
def path5_0 : List (Audit64.Path (Codec64.parse key5_0).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_0 : Quick64.row (Codec64.parse key5_0).rows (cert5_0.map Prod.fst) path5_0 = true := by decide
theorem pass5_0 : test key5_0 keys6 cert5_0 = true := by decide +kernel
theorem row5_0 : ready key5_0 keys6 := bundle _ _ cert5_0 path5_0 audit5_0 pass5_0
def key5_31 : Key := [0, 0, 4, 0, 1, 4, 5, 1, 4, 1, 1, 135, 0, 5, 6, 1, 6, 135, 136, 0, 6, 9, 10, 1, 11]
def cert5_31 : List (Raw64.Move × Ticket) := [
  (⟨3,256,0,0,0⟩,⟨388,[10, 4, 0, 5, 6, 2, 8, 3, 9, 7, 1],[2, 10, 5, 7, 1, 3, 4, 9, 6, 8, 0]⟩),
  (⟨3,32,0,0,0⟩,⟨350,[4, 0, 7, 3, 9, 8, 1, 10, 2, 6, 5],[1, 6, 8, 3, 0, 10, 9, 2, 5, 4, 7]⟩),
  (⟨3,64,0,0,0⟩,⟨350,[4, 0, 7, 3, 9, 8, 1, 10, 2, 5, 6],[1, 6, 8, 3, 0, 9, 10, 2, 5, 4, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨199,[2, 10, 9, 8, 0, 3, 5, 6, 1, 7, 4, 11],[4, 8, 0, 5, 10, 6, 7, 9, 3, 2, 1, 11]⟩)]
def path5_31 : List (Audit64.Path (Codec64.parse key5_31).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit5_31 : Quick64.row (Codec64.parse key5_31).rows (cert5_31.map Prod.fst) path5_31 = true := by decide
theorem pass5_31 : test key5_31 keys6 cert5_31 = true := by decide +kernel
theorem row5_31 : ready key5_31 keys6 := bundle _ _ cert5_31 path5_31 audit5_31 pass5_31
def key5_69 : Key := [0, 1, 1, 0, 4, 1, 132, 0, 5, 7, 1, 7, 132, 134, 1, 4, 132, 134, 136, 0, 4, 6, 8, 0, 5, 8, 9]
def cert5_69 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨325,[6, 1, 9, 7, 5, 2, 4, 8, 0, 3],[8, 1, 5, 9, 6, 4, 0, 3, 7, 2]⟩),
  (⟨1,128,0,0,0⟩,⟨356,[4, 8, 0, 1, 9, 3, 5, 6, 7, 2],[2, 3, 9, 5, 0, 6, 7, 8, 1, 4]⟩),
  (⟨1,0,0,0,1⟩,⟨367,[6, 3, 4, 10, 2, 0, 5, 7, 8, 9, 1],[5, 10, 4, 1, 2, 6, 0, 7, 8, 9, 3]⟩)]
def path5_69 : List (Audit64.Path (Codec64.parse key5_69).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit5_69 : Quick64.row (Codec64.parse key5_69).rows (cert5_69.map Prod.fst) path5_69 = true := by decide
theorem pass5_69 : test key5_69 keys6 cert5_69 = true := by decide +kernel
theorem row5_69 : ready key5_69 keys6 := bundle _ _ cert5_69 path5_69 audit5_69 pass5_69
def key5_49 : Key := [0, 0, 4, 1, 5, 1, 0, 6, 7, 0, 8, 0, 4, 5, 9, 1, 9, 1, 4]
def cert5_49 : List (Raw64.Move × Ticket) := [
  (⟨2,8,0,0,0⟩,⟨54,[2, 6, 7, 4, 0, 1, 3, 8, 5],[4, 5, 0, 6, 3, 8, 1, 2, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨56,[2, 5, 8, 1, 6, 3, 0, 7, 9, 4],[6, 3, 0, 5, 9, 1, 4, 7, 2, 8]⟩)]
def path5_49 : List (Audit64.Path (Codec64.parse key5_49).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit5_49 : Quick64.row (Codec64.parse key5_49).rows (cert5_49.map Prod.fst) path5_49 = true := by decide
theorem pass5_49 : test key5_49 keys6 cert5_49 = true := by decide +kernel
theorem row5_49 : ready key5_49 keys6 := bundle _ _ cert5_49 path5_49 audit5_49 pass5_49
def key5_127 : Key := [1, 1, 0, 5, 0, 0, 7, 1, 1, 8, 130, 135, 1, 8, 130, 135, 136, 0, 6, 9, 0, 4, 7, 12, 1, 6, 7, 136, 137]
def cert5_127 : List (Raw64.Move × Ticket) := [
  (⟨10,2,0,0,0⟩,⟨236,[9, 6, 7, 2, 5, 8, 10, 3, 4, 1, 0],[10, 9, 3, 7, 8, 4, 1, 2, 5, 0, 6]⟩),
  (⟨10,0,0,0,1⟩,⟨384,[11, 0, 9, 4, 5, 10, 6, 7, 1, 2, 8, 3],[1, 8, 9, 11, 3, 4, 6, 7, 10, 2, 5, 0]⟩)]
def path5_127 : List (Audit64.Path (Codec64.parse key5_127).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_127 : Quick64.row (Codec64.parse key5_127).rows (cert5_127.map Prod.fst) path5_127 = true := by decide
theorem pass5_127 : test key5_127 keys6 cert5_127 = true := by decide +kernel
theorem row5_127 : ready key5_127 keys6 := bundle _ _ cert5_127 path5_127 audit5_127 pass5_127
def key5_88 : Key := [0, 1, 4, 1, 0, 0, 4, 7, 0, 4, 8, 0, 5, 6, 7, 1, 9, 1, 7, 131, 137]
def cert5_88 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨30,[4, 1, 0, 6, 5, 8, 7, 3, 2],[2, 1, 8, 7, 0, 4, 3, 6, 5]⟩),
  (⟨1,0,0,0,1⟩,⟨334,[2, 3, 8, 4, 0, 9, 5, 6, 7, 1],[4, 9, 0, 1, 3, 6, 7, 8, 2, 5]⟩)]
def path5_88 : List (Audit64.Path (Codec64.parse key5_88).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_88 : Quick64.row (Codec64.parse key5_88).rows (cert5_88.map Prod.fst) path5_88 = true := by decide
theorem pass5_88 : test key5_88 keys6 cert5_88 = true := by decide +kernel
theorem row5_88 : ready key5_88 keys6 := bundle _ _ cert5_88 path5_88 audit5_88 pass5_88
def key5_72 : Key := [0, 1, 1, 1, 132, 0, 5, 6, 7, 1, 132, 133, 1, 132, 133, 135, 0, 4, 6, 0, 4, 7, 11, 0, 4, 9, 10]
def cert5_72 : List (Raw64.Move × Ticket) := [
  (⟨2,2,0,0,0⟩,⟨312,[3, 0, 8, 5, 6, 4, 9, 7, 1, 2],[1, 8, 9, 0, 5, 3, 4, 7, 2, 6]⟩),
  (⟨2,0,0,0,1⟩,⟨330,[10, 0, 1, 7, 5, 6, 3, 2, 8, 4, 9],[1, 2, 7, 6, 9, 4, 5, 3, 8, 10, 0]⟩)]
def path5_72 : List (Audit64.Path (Codec64.parse key5_72).rows) := []
theorem audit5_72 : Quick64.row (Codec64.parse key5_72).rows (cert5_72.map Prod.fst) path5_72 = true := by decide
theorem pass5_72 : test key5_72 keys6 cert5_72 = true := by decide +kernel
theorem row5_72 : ready key5_72 keys6 := bundle _ _ cert5_72 path5_72 audit5_72 pass5_72
def key5_138 : Key := [1, 1, 130, 0, 0, 1, 7, 130, 131, 1, 7, 130, 131, 134, 0, 4, 6, 0, 5, 6, 10, 1, 7, 130, 131, 134, 135, 0, 6, 12, 1, 13]
def cert5_138 : List (Raw64.Move × Ticket) := [
  (⟨8,1024,0,0,0⟩,⟨36,[8, 6, 7, 3, 9, 0, 1, 2, 10, 4, 5],[5, 6, 7, 3, 9, 10, 1, 2, 0, 4, 8]⟩),
  (⟨8,0,0,0,1⟩,⟨178,[6, 7, 4, 5, 0, 1, 9, 10, 11, 3, 8, 2],[4, 5, 11, 9, 2, 3, 0, 1, 10, 6, 7, 8]⟩)]
def path5_138 : List (Audit64.Path (Codec64.parse key5_138).rows) := []
theorem audit5_138 : Quick64.row (Codec64.parse key5_138).rows (cert5_138.map Prod.fst) path5_138 = true := by decide
theorem pass5_138 : test key5_138 keys6 cert5_138 = true := by decide +kernel
theorem row5_138 : ready key5_138 keys6 := bundle _ _ cert5_138 path5_138 audit5_138 pass5_138
def key5_82 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 4, 131, 132, 133, 1, 4, 131, 132, 133, 134, 1, 4, 131, 132, 133, 134, 135, 0, 0, 6, 9, 11, 0, 5, 8, 11, 0, 7, 10, 11]
def cert5_82 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨64,[8, 10, 11, 1, 4, 9, 5, 6, 0, 2, 3, 7],[8, 3, 9, 10, 4, 6, 7, 11, 0, 5, 1, 2]⟩)]
def path5_82 : List (Audit64.Path (Codec64.parse key5_82).rows) := []
theorem audit5_82 : Quick64.row (Codec64.parse key5_82).rows (cert5_82.map Prod.fst) path5_82 = true := by decide
theorem pass5_82 : test key5_82 keys6 cert5_82 = true := by decide +kernel
theorem row5_82 : ready key5_82 keys6 := bundle _ _ cert5_82 path5_82 audit5_82 pass5_82
end Joined64
