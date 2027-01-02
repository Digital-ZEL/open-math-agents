import DestSix
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key5_40 : Key := [0, 0, 4, 1, 1, 0, 6, 0, 7, 8, 1, 0, 8, 9, 10, 1, 4, 136, 1, 4, 136, 138, 1, 5, 136, 138, 139, 1, 5, 136, 138, 139, 140]
def cert5_40 : List (Raw64.Move × Ticket) := [
  (⟨3,1280,4,0,0⟩,⟨179,[4, 7, 8, 10, 2, 6, 5, 0, 1, 9, 11, 3],[7, 8, 4, 11, 0, 6, 5, 1, 2, 9, 3, 10]⟩),
  (⟨3,1536,4,0,0⟩,⟨179,[4, 7, 9, 10, 2, 6, 5, 0, 1, 8, 11, 3],[7, 8, 4, 11, 0, 6, 5, 1, 9, 2, 3, 10]⟩),
  (⟨3,2304,4,0,0⟩,⟨179,[4, 7, 8, 11, 2, 6, 5, 0, 1, 9, 10, 3],[7, 8, 4, 11, 0, 6, 5, 1, 2, 9, 10, 3]⟩),
  (⟨3,2560,4,0,0⟩,⟨179,[4, 7, 9, 11, 2, 6, 5, 0, 1, 8, 10, 3],[7, 8, 4, 11, 0, 6, 5, 1, 9, 2, 10, 3]⟩),
  (⟨2,1280,0,0,0⟩,⟨58,[2, 7, 3, 4, 0, 1, 6, 9, 11, 5, 8, 10],[4, 5, 0, 2, 3, 9, 6, 1, 10, 7, 11, 8]⟩),
  (⟨2,1536,0,0,0⟩,⟨58,[2, 7, 3, 4, 0, 1, 6, 8, 11, 5, 9, 10],[4, 5, 0, 2, 3, 9, 6, 1, 7, 10, 11, 8]⟩),
  (⟨2,2304,0,0,0⟩,⟨58,[2, 7, 3, 4, 0, 1, 6, 9, 10, 5, 8, 11],[4, 5, 0, 2, 3, 9, 6, 1, 10, 7, 8, 11]⟩),
  (⟨2,2560,0,0,0⟩,⟨58,[2, 7, 3, 4, 0, 1, 6, 8, 10, 5, 9, 11],[4, 5, 0, 2, 3, 9, 6, 1, 7, 10, 8, 11]⟩),
  (⟨3,256,4,0,1⟩,⟨430,[10, 11, 1, 0, 5, 9, 3, 12, 4, 7, 2, 6, 8],[3, 2, 10, 6, 8, 4, 11, 9, 12, 5, 0, 1, 7]⟩),
  (⟨3,512,4,0,1⟩,⟨430,[10, 11, 1, 0, 5, 8, 3, 12, 4, 7, 2, 6, 9],[3, 2, 10, 6, 8, 4, 11, 9, 5, 12, 0, 1, 7]⟩),
  (⟨3,1024,4,0,1⟩,⟨430,[8, 9, 0, 1, 5, 11, 3, 12, 4, 7, 2, 6, 10],[2, 3, 10, 6, 8, 4, 11, 9, 0, 1, 12, 5, 7]⟩),
  (⟨3,2048,4,0,1⟩,⟨430,[8, 9, 0, 1, 5, 10, 3, 12, 4, 7, 2, 6, 11],[2, 3, 10, 6, 8, 4, 11, 9, 0, 1, 5, 12, 7]⟩),
  (⟨2,256,0,0,1⟩,⟨42,[0, 4, 7, 3, 2, 8, 9, 12, 10, 11, 6, 5, 1],[0, 12, 4, 3, 1, 11, 10, 2, 5, 6, 8, 9, 7]⟩),
  (⟨2,512,0,0,1⟩,⟨42,[0, 4, 7, 3, 2, 9, 8, 12, 10, 11, 6, 5, 1],[0, 12, 4, 3, 1, 11, 10, 2, 6, 5, 8, 9, 7]⟩),
  (⟨2,1024,0,0,1⟩,⟨42,[1, 4, 7, 3, 2, 10, 11, 12, 8, 9, 6, 5, 0],[12, 0, 4, 3, 1, 11, 10, 2, 8, 9, 5, 6, 7]⟩),
  (⟨2,2048,0,0,1⟩,⟨42,[1, 4, 7, 3, 2, 11, 10, 12, 8, 9, 6, 5, 0],[12, 0, 4, 3, 1, 11, 10, 2, 8, 9, 6, 5, 7]⟩),
  (⟨12,2624,3916,1,0⟩,⟨421,[8, 10, 7, 6, 4, 5, 9, 11, 2, 3, 0, 1, 12],[10, 11, 8, 9, 4, 5, 3, 2, 0, 6, 1, 7, 12]⟩),
  (⟨12,1600,3916,1,0⟩,⟨421,[8, 11, 7, 6, 4, 5, 9, 10, 2, 3, 0, 1, 12],[10, 11, 8, 9, 4, 5, 3, 2, 0, 6, 7, 1, 12]⟩),
  (⟨12,2368,3916,1,0⟩,⟨421,[9, 10, 7, 6, 4, 5, 8, 11, 2, 3, 0, 1, 12],[10, 11, 8, 9, 4, 5, 3, 2, 6, 0, 1, 7, 12]⟩),
  (⟨12,1344,3916,1,0⟩,⟨421,[9, 11, 7, 6, 4, 5, 8, 10, 2, 3, 0, 1, 12],[10, 11, 8, 9, 4, 5, 3, 2, 6, 0, 7, 1, 12]⟩),
  (⟨12,2568,3916,1,0⟩,⟨421,[8, 10, 5, 3, 4, 7, 9, 11, 2, 6, 0, 1, 12],[10, 11, 8, 3, 4, 2, 9, 5, 0, 6, 1, 7, 12]⟩),
  (⟨12,1544,3916,1,0⟩,⟨421,[8, 11, 5, 3, 4, 7, 9, 10, 2, 6, 0, 1, 12],[10, 11, 8, 3, 4, 2, 9, 5, 0, 6, 7, 1, 12]⟩),
  (⟨12,2312,3916,1,0⟩,⟨421,[9, 10, 5, 3, 4, 7, 8, 11, 2, 6, 0, 1, 12],[10, 11, 8, 3, 4, 2, 9, 5, 6, 0, 1, 7, 12]⟩),
  (⟨12,1288,3916,1,0⟩,⟨421,[9, 11, 5, 3, 4, 7, 8, 10, 2, 6, 0, 1, 12],[10, 11, 8, 3, 4, 2, 9, 5, 6, 0, 7, 1, 12]⟩),
  (⟨12,2120,3916,1,0⟩,⟨447,[3, 6, 10, 0, 2, 5, 7, 8, 9, 12, 1, 4, 11],[3, 10, 4, 0, 11, 5, 1, 6, 7, 8, 2, 12, 9]⟩),
  (⟨12,1096,3916,1,0⟩,⟨447,[3, 6, 11, 0, 2, 5, 7, 8, 9, 12, 1, 4, 10],[3, 10, 4, 0, 11, 5, 1, 6, 7, 8, 12, 2, 9]⟩),
  (⟨12,584,3916,1,0⟩,⟨447,[3, 6, 8, 1, 2, 5, 7, 10, 11, 12, 0, 4, 9],[10, 3, 4, 0, 11, 5, 1, 6, 2, 12, 7, 8, 9]⟩),
  (⟨12,328,3916,1,0⟩,⟨447,[3, 6, 9, 1, 2, 5, 7, 10, 11, 12, 0, 4, 8],[10, 3, 4, 0, 11, 5, 1, 6, 12, 2, 7, 8, 9]⟩),
  (⟨12,2564,3916,1,0⟩,⟨421,[8, 10, 4, 2, 5, 7, 9, 11, 3, 6, 0, 1, 12],[10, 11, 3, 8, 2, 4, 9, 5, 0, 6, 1, 7, 12]⟩),
  (⟨12,1540,3916,1,0⟩,⟨421,[8, 11, 4, 2, 5, 7, 9, 10, 3, 6, 0, 1, 12],[10, 11, 3, 8, 2, 4, 9, 5, 0, 6, 7, 1, 12]⟩),
  (⟨12,2308,3916,1,0⟩,⟨421,[9, 10, 4, 2, 5, 7, 8, 11, 3, 6, 0, 1, 12],[10, 11, 3, 8, 2, 4, 9, 5, 6, 0, 1, 7, 12]⟩),
  (⟨12,1284,3916,1,0⟩,⟨421,[9, 11, 4, 2, 5, 7, 8, 10, 3, 6, 0, 1, 12],[10, 11, 3, 8, 2, 4, 9, 5, 6, 0, 7, 1, 12]⟩),
  (⟨12,2116,3916,1,0⟩,⟨447,[2, 6, 10, 0, 3, 4, 7, 8, 9, 12, 1, 5, 11],[3, 10, 0, 4, 5, 11, 1, 6, 7, 8, 2, 12, 9]⟩),
  (⟨12,1092,3916,1,0⟩,⟨447,[2, 6, 11, 0, 3, 4, 7, 8, 9, 12, 1, 5, 10],[3, 10, 0, 4, 5, 11, 1, 6, 7, 8, 12, 2, 9]⟩),
  (⟨12,580,3916,1,0⟩,⟨447,[2, 6, 8, 1, 3, 4, 7, 10, 11, 12, 0, 5, 9],[10, 3, 0, 4, 5, 11, 1, 6, 2, 12, 7, 8, 9]⟩),
  (⟨12,324,3916,1,0⟩,⟨447,[2, 6, 9, 1, 3, 4, 7, 10, 11, 12, 0, 5, 8],[10, 3, 0, 4, 5, 11, 1, 6, 12, 2, 7, 8, 9]⟩),
  (⟨12,2060,3916,1,0⟩,⟨447,[2, 3, 10, 0, 6, 4, 5, 8, 9, 12, 1, 7, 11],[3, 10, 0, 1, 5, 6, 4, 11, 7, 8, 2, 12, 9]⟩),
  (⟨12,1036,3916,1,0⟩,⟨447,[2, 3, 11, 0, 6, 4, 5, 8, 9, 12, 1, 7, 10],[3, 10, 0, 1, 5, 6, 4, 11, 7, 8, 12, 2, 9]⟩),
  (⟨12,524,3916,1,0⟩,⟨447,[2, 3, 8, 1, 6, 4, 5, 10, 11, 12, 0, 7, 9],[10, 3, 0, 1, 5, 6, 4, 11, 2, 12, 7, 8, 9]⟩),
  (⟨12,268,3916,1,0⟩,⟨447,[2, 3, 9, 1, 6, 4, 5, 10, 11, 12, 0, 7, 8],[10, 3, 0, 1, 5, 6, 4, 11, 12, 2, 7, 8, 9]⟩),
  (⟨12,76,3916,1,0⟩,⟨460,[2, 3, 6, 8, 9, 10, 11, 4, 5, 7, 0, 1, 12],[10, 11, 0, 1, 7, 8, 2, 9, 3, 4, 5, 6, 12]⟩)]
def path5_40 : List (Audit64.Path (Codec64.parse key5_40).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit5_40 : Quick64.row (Codec64.parse key5_40).rows (cert5_40.map Prod.fst) path5_40 = true := by decide
theorem pass5_40 : test key5_40 keys6 cert5_40 = true := by decide +kernel
theorem row5_40 : ready key5_40 keys6 := bundle _ _ cert5_40 path5_40 audit5_40 pass5_40
def key5_118 : Key := [1, 0, 4, 1, 1, 132, 0, 1, 8, 1, 8, 0, 5, 0, 6, 7, 11, 0, 5, 8, 11]
def cert5_118 : List (Raw64.Move × Ticket) := [
  (⟨5,64,13,0,1⟩,⟨194,[5, 0, 8, 10, 1, 7, 4, 9, 2, 3, 6],[1, 4, 8, 9, 6, 0, 10, 5, 2, 7, 3]⟩),
  (⟨3,32,5,0,1⟩,⟨386,[0, 10, 3, 1, 5, 2, 7, 9, 6, 4, 8],[0, 3, 5, 2, 9, 4, 8, 6, 10, 7, 1]⟩),
  (⟨3,64,5,0,1⟩,⟨386,[0, 10, 3, 1, 6, 2, 7, 9, 5, 4, 8],[0, 3, 5, 2, 9, 8, 4, 6, 10, 7, 1]⟩),
  (⟨2,32,1,0,1⟩,⟨275,[8, 3, 5, 9, 2, 6, 10, 4, 0, 7, 1],[8, 10, 4, 1, 7, 2, 5, 9, 0, 3, 6]⟩),
  (⟨2,64,1,0,1⟩,⟨275,[8, 3, 6, 9, 2, 5, 10, 4, 0, 7, 1],[8, 10, 4, 1, 7, 5, 2, 9, 0, 3, 6]⟩),
  (⟨0,4,0,0,1⟩,⟨125,[1, 0, 8, 10, 2, 3, 9, 4, 7, 5, 6],[1, 0, 4, 5, 7, 9, 10, 8, 2, 6, 3]⟩),
  (⟨0,8,0,0,1⟩,⟨125,[1, 0, 8, 10, 3, 2, 9, 4, 7, 5, 6],[1, 0, 5, 4, 7, 9, 10, 8, 2, 6, 3]⟩),
  (⟨0,32,0,0,1⟩,⟨401,[5, 6, 10, 2, 3, 1, 9, 8, 7, 0, 4],[9, 5, 3, 4, 10, 0, 1, 8, 7, 6, 2]⟩),
  (⟨0,64,0,0,1⟩,⟨401,[6, 5, 10, 2, 3, 1, 9, 8, 7, 0, 4],[9, 5, 3, 4, 10, 1, 0, 8, 7, 6, 2]⟩),
  (⟨6,0,109,0,2⟩,⟨395,[5, 10, 11, 9, 0, 7, 4, 2, 3, 8, 1, 6],[4, 10, 7, 8, 6, 0, 11, 5, 9, 3, 1, 2]⟩),
  (⟨5,0,109,0,2⟩,⟨395,[6, 10, 11, 9, 0, 7, 4, 2, 3, 8, 1, 5],[4, 10, 7, 8, 6, 11, 0, 5, 9, 3, 1, 2]⟩),
  (⟨3,0,109,0,2⟩,⟨395,[2, 10, 11, 7, 0, 9, 8, 5, 6, 4, 1, 3],[4, 10, 0, 11, 9, 7, 8, 3, 6, 5, 1, 2]⟩),
  (⟨2,0,109,0,2⟩,⟨395,[3, 10, 11, 7, 0, 9, 8, 5, 6, 4, 1, 2],[4, 10, 11, 0, 9, 7, 8, 3, 6, 5, 1, 2]⟩),
  (⟨0,0,109,0,2⟩,⟨258,[1, 2, 3, 5, 6, 7, 9, 4, 8, 0, 10, 11],[9, 0, 1, 2, 7, 3, 4, 5, 8, 6, 10, 11]⟩),
  (⟨10,65,109,1,1⟩,⟨47,[10, 1, 9, 6, 0, 8, 7, 2, 3, 5, 11, 4],[4, 1, 7, 8, 11, 9, 3, 6, 5, 2, 0, 10]⟩),
  (⟨10,33,109,1,1⟩,⟨47,[10, 1, 9, 5, 0, 8, 7, 2, 3, 6, 11, 4],[4, 1, 7, 8, 11, 3, 9, 6, 5, 2, 0, 10]⟩),
  (⟨10,9,109,1,1⟩,⟨47,[10, 1, 7, 3, 0, 4, 9, 5, 6, 2, 11, 8],[4, 1, 9, 3, 5, 7, 8, 2, 11, 6, 0, 10]⟩),
  (⟨10,5,109,1,1⟩,⟨47,[10, 1, 7, 2, 0, 4, 9, 5, 6, 3, 11, 8],[4, 1, 3, 9, 5, 7, 8, 2, 11, 6, 0, 10]⟩),
  (⟨10,64,109,1,2⟩,⟨316,[6, 9, 1, 4, 8, 0, 2, 3, 7, 11, 12, 10, 5],[5, 2, 6, 7, 3, 12, 0, 8, 4, 1, 11, 9, 10]⟩),
  (⟨10,32,109,1,2⟩,⟨316,[5, 9, 1, 4, 8, 0, 2, 3, 7, 11, 12, 10, 6],[5, 2, 6, 7, 3, 0, 12, 8, 4, 1, 11, 9, 10]⟩),
  (⟨10,8,109,1,2⟩,⟨316,[3, 7, 1, 8, 4, 0, 5, 6, 9, 11, 12, 10, 2],[5, 2, 12, 0, 4, 6, 7, 1, 3, 8, 11, 9, 10]⟩),
  (⟨10,4,109,1,2⟩,⟨316,[2, 7, 1, 8, 4, 0, 5, 6, 9, 11, 12, 10, 3],[5, 2, 0, 12, 4, 6, 7, 1, 3, 8, 11, 9, 10]⟩),
  (⟨10,1,109,1,2⟩,⟨150,[1, 7, 9, 10, 0, 2, 3, 5, 6, 11, 12, 4, 8],[4, 0, 5, 6, 11, 7, 8, 1, 12, 2, 3, 9, 10]⟩)]
def path5_118 : List (Audit64.Path (Codec64.parse key5_118).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_118 : Quick64.row (Codec64.parse key5_118).rows (cert5_118.map Prod.fst) path5_118 = true := by decide
theorem pass5_118 : test key5_118 keys6 cert5_118 = true := by decide +kernel
theorem row5_118 : ready key5_118 keys6 := bundle _ _ cert5_118 path5_118 audit5_118 pass5_118
def key5_122 : Key := [1, 1, 0, 1, 1, 133, 0, 5, 0, 4, 1, 9, 10, 0, 6, 8, 10, 0, 6, 7, 9, 1, 6, 133, 134]
def cert5_122 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,0,0,0⟩,⟨106,[8, 9, 3, 4, 0, 1, 10, 5, 6, 7, 2],[4, 5, 10, 2, 3, 7, 8, 9, 0, 1, 6]⟩),
  (⟨7,2,0,0,0⟩,⟨57,[9, 7, 4, 2, 8, 3, 6, 0, 5, 1, 10],[7, 9, 3, 5, 2, 8, 6, 1, 4, 0, 10]⟩),
  (⟨7,1,0,0,0⟩,⟨57,[8, 7, 3, 2, 9, 4, 5, 1, 6, 0, 10],[9, 7, 3, 2, 5, 6, 8, 1, 0, 4, 10]⟩),
  (⟨7,0,0,0,1⟩,⟨73,[5, 6, 3, 4, 0, 1, 10, 11, 8, 9, 7, 2],[4, 5, 11, 2, 3, 0, 1, 10, 8, 9, 6, 7]⟩)]
def path5_122 : List (Audit64.Path (Codec64.parse key5_122).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_122 : Quick64.row (Codec64.parse key5_122).rows (cert5_122.map Prod.fst) path5_122 = true := by decide
theorem pass5_122 : test key5_122 keys6 cert5_122 = true := by decide +kernel
theorem row5_122 : ready key5_122 keys6 := bundle _ _ cert5_122 path5_122 audit5_122 pass5_122
def key5_134 : Key := [1, 1, 1, 1, 132, 0, 7, 0, 6, 8, 1, 131, 132, 133, 0, 5, 8, 0, 4, 1, 11, 12, 136, 0, 9, 10, 12]
def cert5_134 : List (Raw64.Move × Ticket) := [
  (⟨9,4,0,0,0⟩,⟨315,[0, 5, 4, 9, 6, 10, 1, 7, 3, 2, 8],[0, 6, 9, 8, 2, 1, 4, 7, 10, 3, 5]⟩),
  (⟨9,2,0,0,0⟩,⟨210,[7, 2, 5, 4, 8, 6, 1, 9, 10, 0, 3],[9, 6, 1, 10, 3, 2, 5, 0, 4, 7, 8]⟩),
  (⟨9,1,0,0,0⟩,⟨69,[9, 4, 2, 3, 5, 0, 10, 6, 8, 1, 7],[5, 9, 2, 3, 1, 4, 7, 10, 8, 0, 6]⟩),
  (⟨9,0,0,0,1⟩,⟨189,[4, 5, 2, 6, 1, 7, 11, 3, 9, 0, 8, 10],[9, 4, 2, 7, 0, 1, 3, 5, 10, 8, 11, 6]⟩)]
def path5_134 : List (Audit64.Path (Codec64.parse key5_134).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit5_134 : Quick64.row (Codec64.parse key5_134).rows (cert5_134.map Prod.fst) path5_134 = true := by decide
theorem pass5_134 : test key5_134 keys6 cert5_134 = true := by decide +kernel
theorem row5_134 : ready key5_134 keys6 := bundle _ _ cert5_134 path5_134 audit5_134 pass5_134
def key5_86 : Key := [0, 1, 4, 0, 1, 6, 131, 0, 4, 1, 4, 131, 1, 8, 131, 1, 8, 131, 0, 6, 11, 0, 6, 10, 12]
def cert5_86 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨304,[7, 2, 4, 5, 9, 6, 3, 8, 10, 1, 0],[10, 9, 1, 6, 2, 3, 5, 0, 7, 4, 8]⟩)]
def path5_86 : List (Audit64.Path (Codec64.parse key5_86).rows) := [⟨⟨6,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_86 : Quick64.row (Codec64.parse key5_86).rows (cert5_86.map Prod.fst) path5_86 = true := by decide
theorem pass5_86 : test key5_86 keys6 cert5_86 = true := by decide +kernel
theorem row5_86 : ready key5_86 keys6 := bundle _ _ cert5_86 path5_86 audit5_86 pass5_86
def key5_7 : Key := [0, 0, 0, 5, 0, 5, 6, 1, 4, 5, 1, 4, 6, 0, 4, 7, 1, 10]
def cert5_7 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨138,[0, 4, 6, 2, 1, 3, 7, 8, 5],[0, 4, 3, 5, 1, 8, 2, 6, 7]⟩)]
def path5_7 : List (Audit64.Path (Codec64.parse key5_7).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit5_7 : Quick64.row (Codec64.parse key5_7).rows (cert5_7.map Prod.fst) path5_7 = true := by decide
theorem pass5_7 : test key5_7 keys6 cert5_7 = true := by decide +kernel
theorem row5_7 : ready key5_7 keys6 := bundle _ _ cert5_7 path5_7 audit5_7 pass5_7
def key5_129 : Key := [1, 1, 0, 5, 0, 4, 1, 7, 0, 6, 7, 0, 0, 4, 6, 10, 1, 10, 130, 1, 10, 130, 138, 1, 9, 130, 131, 138, 139]
def cert5_129 : List (Raw64.Move × Ticket) := [
  (⟨0,16,0,0,0⟩,⟨142,[3, 0, 5, 7, 4, 10, 8, 9, 6, 2, 1],[1, 10, 9, 0, 4, 2, 8, 3, 6, 7, 5]⟩),
  (⟨0,0,0,0,1⟩,⟨211,[5, 11, 0, 4, 2, 10, 3, 6, 7, 8, 9, 1],[2, 11, 4, 6, 3, 0, 7, 8, 9, 10, 5, 1]⟩)]
def path5_129 : List (Audit64.Path (Codec64.parse key5_129).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit5_129 : Quick64.row (Codec64.parse key5_129).rows (cert5_129.map Prod.fst) path5_129 = true := by decide
theorem pass5_129 : test key5_129 keys6 cert5_129 = true := by decide +kernel
theorem row5_129 : ready key5_129 keys6 := bundle _ _ cert5_129 path5_129 audit5_129 pass5_129
def key5_97 : Key := [1, 0, 0, 1, 5, 130, 1, 5, 130, 0, 6, 7, 0, 6, 8, 9, 0, 4, 5, 6]
def cert5_97 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨230,[3, 0, 8, 4, 1, 5, 7, 6, 2],[1, 4, 8, 0, 3, 5, 7, 6, 2]⟩)]
def path5_97 : List (Audit64.Path (Codec64.parse key5_97).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit5_97 : Quick64.row (Codec64.parse key5_97).rows (cert5_97.map Prod.fst) path5_97 = true := by decide
theorem pass5_97 : test key5_97 keys6 cert5_97 = true := by decide +kernel
theorem row5_97 : ready key5_97 keys6 := bundle _ _ cert5_97 path5_97 audit5_97 pass5_97
def key5_161 : Key := [1, 1, 130, 1, 130, 131, 0, 4, 0, 4, 1, 7, 131, 132, 1, 130, 131, 132, 0, 5, 6, 8, 0, 7, 9, 0, 8, 10, 12]
def cert5_161 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨21,[9, 3, 4, 1, 2, 10, 7, 6, 0, 8, 5],[8, 3, 4, 1, 2, 10, 7, 6, 9, 0, 5]⟩)]
def path5_161 : List (Audit64.Path (Codec64.parse key5_161).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit5_161 : Quick64.row (Codec64.parse key5_161).rows (cert5_161.map Prod.fst) path5_161 = true := by decide
theorem pass5_161 : test key5_161 keys6 cert5_161 = true := by decide +kernel
theorem row5_161 : ready key5_161 keys6 := bundle _ _ cert5_161 path5_161 audit5_161 pass5_161
end Joined64
