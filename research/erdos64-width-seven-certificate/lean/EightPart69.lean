import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_96 : Key := [0, 0, 0, 5, 0, 5, 6, 0, 4, 0, 8, 0, 8, 9, 1, 4, 1, 4, 137, 1, 10, 137, 138, 1, 9, 137, 138, 139, 1, 6, 1, 5, 1, 7]
def cert7_96 : List (Raw64.Move × Ticket) := [
  (⟨7,6144,0,0,0⟩,⟨979,[3, 9, 10, 11, 12, 4, 0, 13, 1, 2, 5, 6, 8, 7],[6, 8, 9, 0, 5, 10, 11, 13, 12, 1, 2, 3, 4, 7]⟩),
  (⟨7,10240,0,0,0⟩,⟨977,[1, 9, 10, 11, 13, 4, 0, 12, 2, 3, 5, 6, 8, 7],[6, 0, 8, 9, 5, 10, 11, 13, 12, 1, 2, 3, 7, 4]⟩),
  (⟨7,12288,0,0,0⟩,⟨977,[2, 9, 10, 12, 13, 4, 0, 11, 1, 3, 5, 6, 8, 7],[6, 8, 0, 9, 5, 10, 11, 13, 12, 1, 2, 7, 3, 4]⟩),
  (⟨10,6144,896,0,0⟩,⟨235,[4, 1, 2, 13, 7, 8, 9, 11, 12, 6, 10, 5, 0, 3],[12, 1, 2, 13, 0, 11, 9, 4, 5, 6, 10, 7, 8, 3]⟩),
  (⟨10,10240,896,0,0⟩,⟨234,[4, 2, 3, 12, 7, 8, 9, 11, 13, 6, 10, 5, 0, 1],[12, 13, 1, 2, 0, 11, 9, 4, 5, 6, 10, 7, 3, 8]⟩),
  (⟨10,12288,896,0,0⟩,⟨234,[4, 1, 3, 11, 7, 8, 9, 12, 13, 6, 10, 5, 0, 2],[12, 1, 13, 2, 0, 11, 9, 4, 5, 6, 10, 3, 7, 8]⟩),
  (⟨9,6144,384,0,0⟩,⟨495,[0, 4, 3, 13, 5, 10, 9, 6, 7, 8, 1, 2, 11, 12],[0, 10, 11, 2, 1, 4, 7, 8, 9, 6, 5, 12, 13, 3]⟩),
  (⟨9,10240,384,0,0⟩,⟨494,[0, 4, 1, 12, 5, 10, 9, 6, 7, 8, 2, 3, 11, 13],[0, 2, 10, 11, 1, 4, 7, 8, 9, 6, 5, 12, 3, 13]⟩),
  (⟨9,12288,384,0,0⟩,⟨494,[0, 4, 2, 11, 5, 10, 9, 6, 7, 8, 1, 3, 12, 13],[0, 10, 2, 11, 1, 4, 7, 8, 9, 6, 5, 3, 12, 13]⟩),
  (⟨8,6144,128,0,0⟩,⟨1649,[9, 10, 0, 3, 7, 11, 12, 13, 4, 8, 5, 6, 1, 2],[2, 12, 13, 3, 8, 10, 11, 4, 9, 0, 1, 5, 6, 7]⟩),
  (⟨8,10240,128,0,0⟩,⟨1648,[9, 10, 0, 1, 7, 11, 13, 12, 4, 8, 5, 6, 2, 3],[2, 3, 12, 13, 8, 10, 11, 4, 9, 0, 1, 5, 7, 6]⟩),
  (⟨8,12288,128,0,0⟩,⟨1648,[9, 10, 0, 2, 7, 12, 13, 11, 4, 8, 5, 6, 1, 3],[2, 12, 3, 13, 8, 10, 11, 4, 9, 0, 1, 7, 5, 6]⟩),
  (⟨7,2048,0,0,1⟩,⟨1569,[12, 13, 11, 4, 7, 0, 5, 6, 14, 1, 3, 9, 10, 2, 8],[5, 9, 13, 10, 3, 6, 7, 4, 14, 11, 12, 2, 0, 1, 8]⟩),
  (⟨7,4096,0,0,1⟩,⟨1569,[11, 13, 12, 4, 7, 0, 5, 6, 14, 2, 3, 9, 10, 1, 8],[5, 13, 9, 10, 3, 6, 7, 4, 14, 11, 12, 0, 2, 1, 8]⟩),
  (⟨7,8192,0,0,1⟩,⟨1571,[11, 12, 13, 4, 7, 0, 5, 6, 14, 1, 2, 9, 10, 3, 8],[5, 9, 10, 13, 3, 6, 7, 4, 14, 11, 12, 0, 1, 2, 8]⟩),
  (⟨14,14336,16256,1,0⟩,⟨447,[5, 6, 1, 2, 3, 4, 0, 7, 8, 14, 11, 12, 13, 9, 10],[6, 2, 3, 4, 5, 0, 1, 7, 8, 13, 14, 10, 11, 12, 9]⟩),
  (⟨14,13312,16256,1,0⟩,⟨1073,[14, 12, 13, 7, 8, 0, 2, 5, 10, 9, 11, 4, 1, 3, 6],[5, 12, 6, 13, 11, 7, 14, 3, 4, 9, 8, 10, 1, 2, 0]⟩),
  (⟨14,11264,16256,1,0⟩,⟨1073,[14, 11, 13, 7, 8, 0, 1, 5, 10, 9, 12, 4, 2, 3, 6],[5, 6, 12, 13, 11, 7, 14, 3, 4, 9, 8, 1, 10, 2, 0]⟩),
  (⟨14,7168,16256,1,0⟩,⟨1074,[14, 11, 12, 7, 8, 0, 3, 5, 10, 9, 13, 4, 1, 2, 6],[5, 12, 13, 6, 11, 7, 14, 3, 4, 9, 8, 1, 2, 10, 0]⟩),
  (⟨14,12800,16256,1,0⟩,⟨1073,[14, 12, 13, 7, 8, 0, 2, 6, 9, 10, 11, 4, 1, 3, 5],[5, 12, 6, 13, 11, 14, 7, 3, 4, 8, 9, 10, 1, 2, 0]⟩),
  (⟨14,10752,16256,1,0⟩,⟨1073,[14, 11, 13, 7, 8, 0, 1, 6, 9, 10, 12, 4, 2, 3, 5],[5, 6, 12, 13, 11, 14, 7, 3, 4, 8, 9, 1, 10, 2, 0]⟩),
  (⟨14,6656,16256,1,0⟩,⟨1074,[14, 11, 12, 7, 8, 0, 3, 6, 9, 10, 13, 4, 1, 2, 5],[5, 12, 13, 6, 11, 14, 7, 3, 4, 8, 9, 1, 2, 10, 0]⟩),
  (⟨14,9728,16256,1,0⟩,⟨921,[14, 11, 12, 3, 0, 5, 6, 4, 7, 8, 13, 1, 2, 9, 10],[4, 11, 12, 3, 7, 5, 6, 8, 9, 13, 14, 1, 2, 10, 0]⟩),
  (⟨14,5632,16256,1,0⟩,⟨919,[14, 11, 13, 1, 0, 5, 6, 4, 7, 8, 12, 2, 3, 9, 10],[4, 3, 11, 12, 7, 5, 6, 8, 9, 13, 14, 1, 10, 2, 0]⟩),
  (⟨14,3584,16256,1,0⟩,⟨919,[14, 12, 13, 2, 0, 5, 6, 4, 7, 8, 11, 1, 3, 9, 10],[4, 11, 3, 12, 7, 5, 6, 8, 9, 13, 14, 10, 1, 2, 0]⟩),
  (⟨14,12544,16256,1,0⟩,⟨1769,[12, 13, 11, 5, 6, 14, 7, 0, 2, 4, 1, 3, 8, 9, 10],[7, 10, 8, 11, 9, 3, 4, 6, 12, 13, 14, 2, 0, 1, 5]⟩),
  (⟨14,10496,16256,1,0⟩,⟨1769,[11, 13, 12, 5, 6, 14, 7, 0, 1, 4, 2, 3, 8, 9, 10],[7, 8, 10, 11, 9, 3, 4, 6, 12, 13, 14, 0, 2, 1, 5]⟩),
  (⟨14,6400,16256,1,0⟩,⟨1771,[11, 12, 13, 5, 6, 14, 7, 0, 3, 4, 1, 2, 8, 9, 10],[7, 10, 11, 8, 9, 3, 4, 6, 12, 13, 14, 0, 1, 2, 5]⟩),
  (⟨14,9472,16256,1,0⟩,⟨1171,[13, 6, 3, 4, 0, 14, 11, 12, 7, 1, 2, 8, 10, 9, 5],[4, 9, 10, 2, 3, 14, 1, 8, 11, 13, 12, 6, 7, 0, 5]⟩),
  (⟨14,5376,16256,1,0⟩,⟨1170,[12, 6, 1, 4, 0, 14, 11, 13, 7, 2, 3, 8, 10, 9, 5],[4, 2, 9, 10, 3, 14, 1, 8, 11, 13, 12, 6, 0, 7, 5]⟩),
  (⟨14,3328,16256,1,0⟩,⟨1170,[11, 6, 2, 4, 0, 14, 12, 13, 7, 1, 3, 8, 10, 9, 5],[4, 9, 2, 10, 3, 14, 1, 8, 11, 13, 12, 0, 6, 7, 5]⟩),
  (⟨14,8960,16256,1,0⟩,⟨1171,[13, 5, 3, 4, 0, 14, 11, 12, 7, 1, 2, 8, 9, 10, 6],[4, 9, 10, 2, 3, 1, 14, 8, 11, 12, 13, 6, 7, 0, 5]⟩),
  (⟨14,4864,16256,1,0⟩,⟨1170,[12, 5, 1, 4, 0, 14, 11, 13, 7, 2, 3, 8, 9, 10, 6],[4, 2, 9, 10, 3, 1, 14, 8, 11, 12, 13, 6, 0, 7, 5]⟩),
  (⟨14,2816,16256,1,0⟩,⟨1170,[11, 5, 2, 4, 0, 14, 12, 13, 7, 1, 3, 8, 9, 10, 6],[4, 9, 2, 10, 3, 1, 14, 8, 11, 12, 13, 0, 6, 7, 5]⟩),
  (⟨14,1792,16256,1,0⟩,⟨453,[5, 6, 1, 2, 3, 8, 11, 12, 13, 14, 4, 0, 7, 9, 10],[11, 2, 3, 4, 10, 0, 1, 12, 5, 13, 14, 6, 7, 8, 9]⟩),
  (⟨14,12416,16256,1,0⟩,⟨1769,[12, 13, 11, 5, 6, 14, 8, 0, 2, 4, 1, 3, 7, 9, 10],[7, 10, 8, 11, 9, 3, 4, 12, 6, 13, 14, 2, 0, 1, 5]⟩),
  (⟨14,10368,16256,1,0⟩,⟨1769,[11, 13, 12, 5, 6, 14, 8, 0, 1, 4, 2, 3, 7, 9, 10],[7, 8, 10, 11, 9, 3, 4, 12, 6, 13, 14, 0, 2, 1, 5]⟩),
  (⟨14,6272,16256,1,0⟩,⟨1771,[11, 12, 13, 5, 6, 14, 8, 0, 3, 4, 1, 2, 7, 9, 10],[7, 10, 11, 8, 9, 3, 4, 12, 6, 13, 14, 0, 1, 2, 5]⟩),
  (⟨14,9344,16256,1,0⟩,⟨1171,[13, 6, 3, 4, 0, 14, 11, 12, 8, 1, 2, 7, 10, 9, 5],[4, 9, 10, 2, 3, 14, 1, 11, 8, 13, 12, 6, 7, 0, 5]⟩),
  (⟨14,5248,16256,1,0⟩,⟨1170,[12, 6, 1, 4, 0, 14, 11, 13, 8, 2, 3, 7, 10, 9, 5],[4, 2, 9, 10, 3, 14, 1, 11, 8, 13, 12, 6, 0, 7, 5]⟩),
  (⟨14,3200,16256,1,0⟩,⟨1170,[11, 6, 2, 4, 0, 14, 12, 13, 8, 1, 3, 7, 10, 9, 5],[4, 9, 2, 10, 3, 14, 1, 11, 8, 13, 12, 0, 6, 7, 5]⟩),
  (⟨14,8832,16256,1,0⟩,⟨1171,[13, 5, 3, 4, 0, 14, 11, 12, 8, 1, 2, 7, 9, 10, 6],[4, 9, 10, 2, 3, 1, 14, 11, 8, 12, 13, 6, 7, 0, 5]⟩),
  (⟨14,4736,16256,1,0⟩,⟨1170,[12, 5, 1, 4, 0, 14, 11, 13, 8, 2, 3, 7, 9, 10, 6],[4, 2, 9, 10, 3, 1, 14, 11, 8, 12, 13, 6, 0, 7, 5]⟩),
  (⟨14,2688,16256,1,0⟩,⟨1170,[11, 5, 2, 4, 0, 14, 12, 13, 8, 1, 3, 7, 9, 10, 6],[4, 9, 2, 10, 3, 1, 14, 11, 8, 12, 13, 0, 6, 7, 5]⟩),
  (⟨14,1664,16256,1,0⟩,⟨453,[5, 6, 1, 2, 3, 7, 11, 12, 13, 14, 4, 0, 8, 9, 10],[11, 2, 3, 4, 10, 0, 1, 5, 12, 13, 14, 6, 7, 8, 9]⟩),
  (⟨10,2048,896,0,1⟩,⟨669,[5, 4, 7, 8, 11, 6, 2, 14, 10, 0, 1, 3, 9, 12, 13],[9, 10, 6, 11, 1, 0, 5, 2, 3, 12, 8, 4, 13, 14, 7]⟩),
  (⟨10,4096,896,0,1⟩,⟨669,[5, 4, 7, 8, 12, 6, 1, 14, 10, 0, 2, 3, 9, 11, 13],[9, 6, 10, 11, 1, 0, 5, 2, 3, 12, 8, 13, 4, 14, 7]⟩),
  (⟨10,8192,896,0,1⟩,⟨670,[5, 4, 7, 8, 13, 6, 3, 14, 10, 0, 1, 2, 9, 11, 12],[9, 10, 11, 6, 1, 0, 5, 2, 3, 12, 8, 13, 14, 4, 7]⟩),
  (⟨9,2048,384,0,1⟩,⟨1057,[2, 11, 14, 0, 12, 13, 10, 7, 8, 9, 4, 1, 3, 6, 5],[3, 11, 0, 12, 10, 14, 13, 7, 8, 9, 6, 1, 4, 5, 2]⟩),
  (⟨9,4096,384,0,1⟩,⟨1057,[1, 12, 14, 0, 11, 13, 10, 7, 8, 9, 4, 2, 3, 6, 5],[3, 0, 11, 12, 10, 14, 13, 7, 8, 9, 6, 4, 1, 5, 2]⟩),
  (⟨9,8192,384,0,1⟩,⟨1058,[3, 13, 14, 0, 11, 12, 10, 7, 8, 9, 4, 1, 2, 6, 5],[3, 11, 12, 0, 10, 14, 13, 7, 8, 9, 6, 4, 5, 1, 2]⟩),
  (⟨8,2048,128,0,1⟩,⟨621,[5, 6, 14, 12, 13, 1, 3, 11, 9, 10, 4, 2, 0, 8, 7],[12, 5, 11, 6, 10, 0, 1, 14, 13, 8, 9, 7, 3, 4, 2]⟩),
  (⟨8,4096,128,0,1⟩,⟨621,[5, 6, 14, 11, 13, 2, 3, 12, 9, 10, 4, 1, 0, 8, 7],[12, 11, 5, 6, 10, 0, 1, 14, 13, 8, 9, 3, 7, 4, 2]⟩),
  (⟨8,8192,128,0,1⟩,⟨623,[5, 6, 14, 11, 12, 1, 2, 13, 9, 10, 4, 3, 0, 8, 7],[12, 5, 6, 11, 10, 0, 1, 14, 13, 8, 9, 3, 4, 7, 2]⟩)]
def path7_96 : List (Audit64.Path (Codec64.parse key7_96).rows) := [⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_96 : Quick64.row (Codec64.parse key7_96).rows (cert7_96.map Prod.fst) path7_96 = true := by decide
theorem pass7_96 : test key7_96 keys8 cert7_96 = true := by decide +kernel
theorem row7_96 : ready key7_96 keys8 := bundle _ _ cert7_96 path7_96 audit7_96 pass7_96
def key7_846 : Key := [1, 1, 1, 131, 0, 0, 6, 0, 5, 8, 1, 0, 10, 0, 4, 7, 11, 1, 7, 130, 131, 132, 1, 7, 130, 131, 132, 139, 0, 8, 9, 0, 11, 15, 1, 16]
def cert7_846 : List (Raw64.Move × Ticket) := [
  (⟨2,8256,3,0,0⟩,⟨21,[2, 12, 8, 7, 4, 11, 0, 9, 10, 3, 13, 5, 1, 6],[6, 12, 0, 9, 4, 11, 13, 3, 2, 7, 8, 5, 1, 10]⟩),
  (⟨1,8256,1,0,0⟩,⟨265,[4, 12, 0, 11, 5, 13, 6, 3, 9, 10, 1, 8, 2, 7],[2, 10, 12, 7, 0, 4, 6, 13, 11, 8, 9, 3, 1, 5]⟩),
  (⟨6,512,7,0,1⟩,⟨1082,[8, 0, 1, 2, 3, 13, 4, 5, 11, 12, 6, 7, 10, 9, 14],[1, 2, 3, 4, 6, 7, 10, 11, 0, 13, 12, 8, 9, 5, 14]⟩),
  (⟨6,1024,7,0,1⟩,⟨1082,[8, 0, 1, 2, 3, 13, 4, 5, 11, 12, 6, 7, 9, 10, 14],[1, 2, 3, 4, 6, 7, 10, 11, 0, 12, 13, 8, 9, 5, 14]⟩),
  (⟨2,8192,3,0,1⟩,⟨1100,[0, 11, 7, 5, 8, 12, 6, 3, 9, 10, 13, 4, 14, 2, 1],[0, 14, 13, 7, 11, 3, 6, 2, 4, 8, 9, 1, 5, 10, 12]⟩),
  (⟨2,64,3,0,1⟩,⟨1776,[9, 10, 0, 11, 5, 6, 8, 13, 2, 1, 4, 3, 12, 7, 14],[2, 9, 8, 11, 10, 4, 5, 13, 6, 0, 1, 3, 12, 7, 14]⟩),
  (⟨1,8192,1,0,1⟩,⟨277,[12, 5, 2, 1, 13, 14, 0, 6, 7, 3, 11, 4, 8, 9, 10],[6, 3, 2, 9, 11, 1, 7, 8, 12, 13, 14, 10, 0, 4, 5]⟩),
  (⟨1,64,1,0,1⟩,⟨1335,[0, 1, 2, 5, 8, 6, 4, 12, 3, 13, 9, 10, 7, 14, 11],[0, 1, 2, 8, 6, 3, 5, 12, 4, 10, 11, 14, 7, 9, 13]⟩),
  (⟨0,8192,0,0,1⟩,⟨1685,[9, 10, 4, 5, 1, 2, 0, 3, 11, 8, 13, 14, 7, 6, 12],[6, 4, 5, 7, 2, 3, 13, 12, 9, 0, 1, 8, 14, 10, 11]⟩),
  (⟨14,9280,9799,1,0⟩,⟨1619,[1, 2, 3, 14, 12, 6, 7, 4, 5, 11, 8, 9, 10, 13, 0],[14, 0, 1, 2, 7, 8, 5, 6, 10, 11, 12, 9, 4, 13, 3]⟩),
  (⟨14,8768,9799,1,0⟩,⟨1619,[1, 2, 3, 14, 12, 6, 7, 4, 5, 11, 8, 10, 9, 13, 0],[14, 0, 1, 2, 7, 8, 5, 6, 10, 12, 11, 9, 4, 13, 3]⟩),
  (⟨14,9220,9799,1,0⟩,⟨1345,[6, 12, 10, 9, 11, 14, 7, 0, 5, 8, 1, 4, 2, 13, 3],[7, 10, 12, 14, 11, 8, 0, 6, 9, 3, 2, 4, 1, 13, 5]⟩),
  (⟨14,8708,9799,1,0⟩,⟨1345,[6, 12, 9, 10, 11, 14, 7, 0, 5, 8, 1, 4, 2, 13, 3],[7, 10, 12, 14, 11, 8, 0, 6, 9, 2, 3, 4, 1, 13, 5]⟩),
  (⟨14,9218,9799,1,0⟩,⟨1345,[6, 12, 10, 9, 11, 14, 7, 0, 4, 8, 2, 5, 1, 13, 3],[7, 12, 10, 14, 8, 11, 0, 6, 9, 3, 2, 4, 1, 13, 5]⟩),
  (⟨14,8706,9799,1,0⟩,⟨1345,[6, 12, 9, 10, 11, 14, 7, 0, 4, 8, 2, 5, 1, 13, 3],[7, 12, 10, 14, 8, 11, 0, 6, 9, 2, 3, 4, 1, 13, 5]⟩),
  (⟨14,8198,9799,1,0⟩,⟨1766,[13, 1, 2, 3, 14, 7, 6, 4, 5, 0, 12, 11, 9, 10, 8],[9, 1, 2, 3, 7, 8, 6, 5, 14, 12, 13, 11, 10, 0, 4]⟩),
  (⟨14,1030,9799,1,0⟩,⟨1627,[0, 13, 7, 3, 8, 14, 6, 9, 4, 5, 11, 1, 2, 10, 12],[0, 11, 12, 3, 8, 9, 6, 2, 4, 7, 13, 10, 14, 1, 5]⟩),
  (⟨14,518,9799,1,0⟩,⟨1627,[0, 13, 7, 3, 8, 14, 6, 10, 4, 5, 11, 1, 2, 9, 12],[0, 11, 12, 3, 8, 9, 6, 2, 4, 13, 7, 10, 14, 1, 5]⟩),
  (⟨14,9217,9799,1,0⟩,⟨1684,[6, 9, 4, 5, 1, 2, 8, 14, 3, 10, 13, 7, 0, 12, 11],[12, 4, 5, 8, 2, 3, 0, 11, 6, 1, 9, 14, 13, 10, 7]⟩),
  (⟨14,8705,9799,1,0⟩,⟨1684,[6, 10, 4, 5, 1, 2, 8, 14, 3, 9, 13, 7, 0, 12, 11],[12, 4, 5, 8, 2, 3, 0, 11, 6, 9, 1, 14, 13, 10, 7]⟩),
  (⟨14,8257,9799,1,0⟩,⟨492,[3, 8, 11, 0, 6, 9, 10, 13, 7, 12, 4, 5, 14, 1, 2],[3, 13, 14, 0, 10, 11, 4, 8, 1, 5, 6, 2, 9, 7, 12]⟩),
  (⟨14,1089,9799,1,0⟩,⟨1084,[14, 6, 1, 2, 4, 5, 13, 10, 8, 12, 7, 9, 11, 3, 0],[14, 2, 3, 13, 4, 5, 1, 10, 8, 11, 7, 12, 9, 6, 0]⟩),
  (⟨14,577,9799,1,0⟩,⟨1084,[14, 6, 1, 2, 4, 5, 13, 9, 8, 12, 7, 10, 11, 3, 0],[14, 2, 3, 13, 4, 5, 1, 10, 8, 7, 11, 12, 9, 6, 0]⟩),
  (⟨10,8192,583,0,1⟩,⟨101,[12, 10, 11, 3, 8, 13, 9, 1, 2, 0, 7, 6, 4, 5, 14],[9, 7, 8, 3, 12, 13, 11, 10, 4, 6, 1, 2, 0, 5, 14]⟩),
  (⟨9,8192,71,0,1⟩,⟨536,[4, 5, 11, 6, 3, 10, 7, 14, 8, 12, 0, 13, 9, 1, 2],[10, 13, 14, 4, 0, 1, 3, 6, 8, 12, 5, 2, 9, 11, 7]⟩)]
def path7_846 : List (Audit64.Path (Codec64.parse key7_846).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_846 : Quick64.row (Codec64.parse key7_846).rows (cert7_846.map Prod.fst) path7_846 = true := by decide
theorem pass7_846 : test key7_846 keys8 cert7_846 = true := by decide +kernel
theorem row7_846 : ready key7_846 keys8 := bundle _ _ cert7_846 path7_846 audit7_846 pass7_846
def key7_65 : Key := [0, 0, 0, 4, 5, 1, 1, 5, 1, 0, 4, 9, 0, 7, 1, 4, 133, 135, 1, 135, 138, 0, 10, 11, 13, 0, 5, 6, 11]
def cert7_65 : List (Raw64.Move × Ticket) := [
  (⟨5,0,824,0,2⟩,⟨1338,[3, 10, 8, 0, 5, 11, 4, 12, 13, 1, 7, 2, 6, 9],[3, 9, 11, 0, 6, 4, 12, 10, 2, 13, 1, 5, 7, 8]⟩),
  (⟨4,0,824,0,2⟩,⟨1488,[12, 13, 6, 10, 4, 2, 11, 5, 9, 0, 7, 1, 3, 8],[9, 11, 5, 12, 4, 7, 2, 10, 13, 8, 3, 6, 0, 1]⟩),
  (⟨3,0,824,0,2⟩,⟨868,[1, 12, 13, 3, 7, 8, 0, 6, 9, 5, 4, 2, 10, 11],[6, 0, 11, 3, 10, 9, 7, 4, 5, 8, 12, 13, 1, 2]⟩),
  (⟨12,544,824,1,1⟩,⟨656,[6, 10, 3, 8, 5, 9, 13, 4, 1, 0, 7, 2, 11, 12],[9, 8, 11, 2, 7, 4, 0, 10, 3, 5, 1, 12, 13, 6]⟩),
  (⟨12,288,824,1,1⟩,⟨1332,[9, 6, 8, 2, 4, 12, 13, 7, 0, 11, 1, 5, 3, 10],[8, 10, 3, 12, 4, 11, 1, 7, 2, 0, 13, 9, 5, 6]⟩),
  (⟨12,272,824,1,1⟩,⟨866,[2, 13, 8, 0, 4, 5, 3, 1, 12, 9, 10, 6, 7, 11],[3, 7, 0, 6, 4, 5, 11, 12, 2, 9, 10, 13, 8, 1]⟩),
  (⟨12,520,824,1,1⟩,⟨1332,[5, 10, 3, 11, 4, 12, 13, 0, 7, 2, 1, 9, 8, 6],[7, 10, 9, 2, 4, 0, 13, 8, 12, 11, 1, 3, 5, 6]⟩),
  (⟨12,24,824,1,1⟩,⟨866,[11, 13, 3, 7, 4, 9, 8, 1, 12, 5, 6, 10, 0, 2],[12, 7, 13, 2, 4, 9, 10, 3, 6, 5, 11, 0, 8, 1]⟩),
  (⟨9,0,824,0,2⟩,⟨1338,[8, 6, 3, 7, 9, 2, 4, 12, 13, 1, 0, 11, 10, 5],[10, 9, 5, 2, 6, 13, 1, 3, 0, 4, 12, 11, 7, 8]⟩),
  (⟨8,0,824,0,2⟩,⟨868,[1, 12, 13, 8, 0, 3, 7, 10, 5, 9, 4, 11, 6, 2],[4, 0, 13, 5, 10, 8, 12, 6, 3, 9, 7, 11, 1, 2]⟩),
  (⟨12,512,824,1,2⟩,⟨811,[10, 5, 7, 8, 13, 14, 12, 0, 1, 9, 4, 2, 11, 3, 6],[7, 8, 11, 13, 10, 1, 14, 2, 3, 9, 0, 12, 6, 4, 5]⟩),
  (⟨12,256,824,1,2⟩,⟨1252,[5, 2, 0, 3, 7, 13, 14, 10, 9, 11, 4, 12, 6, 1, 8],[2, 13, 1, 3, 10, 0, 12, 4, 14, 8, 7, 9, 11, 5, 6]⟩),
  (⟨12,32,824,1,2⟩,⟨811,[6, 9, 0, 3, 13, 14, 12, 7, 1, 5, 4, 11, 2, 8, 10],[2, 8, 12, 3, 10, 9, 0, 7, 13, 1, 14, 11, 6, 4, 5]⟩),
  (⟨12,16,824,1,2⟩,⟨29,[1, 12, 6, 10, 2, 11, 0, 7, 4, 13, 14, 5, 9, 3, 8],[6, 0, 4, 13, 8, 11, 2, 7, 14, 12, 3, 5, 1, 9, 10]⟩),
  (⟨12,8,824,1,2⟩,⟨1252,[9, 11, 7, 8, 0, 13, 14, 6, 5, 2, 4, 12, 10, 1, 3],[4, 13, 9, 14, 10, 8, 7, 2, 3, 0, 12, 1, 11, 5, 6]⟩)]
def path7_65 : List (Audit64.Path (Codec64.parse key7_65).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_65 : Quick64.row (Codec64.parse key7_65).rows (cert7_65.map Prod.fst) path7_65 = true := by decide
theorem pass7_65 : test key7_65 keys8 cert7_65 = true := by decide +kernel
theorem row7_65 : ready key7_65 keys8 := bundle _ _ cert7_65 path7_65 audit7_65 pass7_65
def key7_36 : Key := [0, 0, 0, 1, 5, 1, 4, 1, 6, 0, 6, 0, 4, 10, 0, 5, 10, 11, 0, 4, 5, 6]
def cert7_36 : List (Raw64.Move × Ticket) := [
  (⟨5,0,56,0,2⟩,⟨1543,[10, 11, 5, 6, 7, 8, 9, 2, 3, 4, 0, 1],[10, 11, 7, 8, 9, 2, 3, 4, 5, 6, 0, 1]⟩),
  (⟨4,0,56,0,2⟩,⟨1544,[10, 11, 4, 7, 6, 8, 9, 0, 3, 5, 1, 2],[7, 10, 11, 8, 2, 9, 4, 3, 5, 6, 0, 1]⟩),
  (⟨3,0,56,0,2⟩,⟨1544,[10, 11, 3, 8, 6, 7, 9, 1, 4, 5, 0, 2],[10, 7, 11, 2, 8, 9, 4, 5, 3, 6, 0, 1]⟩),
  (⟨10,32,56,1,2⟩,⟨1044,[2, 5, 9, 7, 8, 6, 0, 1, 3, 4, 11, 12, 10],[6, 7, 0, 8, 9, 1, 5, 3, 4, 2, 12, 10, 11]⟩),
  (⟨10,16,56,1,2⟩,⟨1045,[0, 4, 9, 6, 8, 7, 1, 2, 3, 5, 11, 12, 10],[0, 6, 7, 8, 1, 9, 3, 5, 4, 2, 12, 10, 11]⟩),
  (⟨10,8,56,1,2⟩,⟨1045,[1, 3, 9, 6, 7, 8, 0, 2, 4, 5, 11, 12, 10],[6, 0, 7, 1, 8, 9, 3, 4, 5, 2, 12, 10, 11]⟩),
  (⟨10,0,56,1,3⟩,⟨546,[6, 7, 8, 3, 4, 5, 0, 1, 2, 11, 12, 13, 9, 10],[6, 7, 8, 3, 4, 5, 0, 1, 2, 12, 13, 9, 10, 11]⟩)]
def path7_36 : List (Audit64.Path (Codec64.parse key7_36).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_36 : Quick64.row (Codec64.parse key7_36).rows (cert7_36.map Prod.fst) path7_36 = true := by decide
theorem pass7_36 : test key7_36 keys8 cert7_36 = true := by decide +kernel
theorem row7_36 : ready key7_36 keys8 := bundle _ _ cert7_36 path7_36 audit7_36 pass7_36
def key7_106 : Key := [0, 0, 0, 5, 1, 1, 133, 0, 7, 8, 1, 133, 134, 0, 9, 10, 0, 4, 11, 1, 4, 5, 1, 4, 6, 0, 5, 6, 12]
def cert7_106 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨313,[0, 11, 3, 4, 1, 9, 2, 6, 10, 5, 12, 8, 7],[0, 4, 6, 2, 3, 9, 7, 12, 11, 5, 8, 1, 10]⟩)]
def path7_106 : List (Audit64.Path (Codec64.parse key7_106).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_106 : Quick64.row (Codec64.parse key7_106).rows (cert7_106.map Prod.fst) path7_106 = true := by decide
theorem pass7_106 : test key7_106 keys8 cert7_106 = true := by decide +kernel
theorem row7_106 : ready key7_106 keys8 := bundle _ _ cert7_106 path7_106 audit7_106 pass7_106
def key7_74 : Key := [0, 0, 0, 5, 0, 4, 0, 5, 1, 1, 6, 1, 6, 136, 0, 4, 7, 8, 1, 8, 136, 137, 0, 7, 9, 13, 1, 5, 136, 137, 1, 4, 136, 137]
def cert7_74 : List (Raw64.Move × Ticket) := [
  (⟨9,4096,0,0,0⟩,⟨1712,[6, 7, 1, 12, 2, 4, 5, 3, 10, 9, 8, 0, 11],[11, 2, 4, 7, 5, 6, 0, 1, 10, 9, 8, 12, 3]⟩),
  (⟨9,32,0,0,0⟩,⟨304,[1, 3, 12, 11, 5, 8, 4, 2, 6, 7, 9, 0, 10],[11, 0, 7, 1, 6, 4, 8, 9, 5, 10, 12, 3, 2]⟩),
  (⟨9,0,0,0,1⟩,⟨1370,[5, 10, 1, 6, 7, 3, 9, 0, 11, 12, 2, 13, 4, 8],[7, 2, 10, 5, 12, 0, 3, 4, 13, 6, 1, 8, 9, 11]⟩)]
def path7_74 : List (Audit64.Path (Codec64.parse key7_74).rows) := [⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_74 : Quick64.row (Codec64.parse key7_74).rows (cert7_74.map Prod.fst) path7_74 = true := by decide
theorem pass7_74 : test key7_74 keys8 cert7_74 = true := by decide +kernel
theorem row7_74 : ready key7_74 keys8 := bundle _ _ cert7_74 path7_74 audit7_74 pass7_74
def key7_610 : Key := [1, 0, 0, 0, 6, 0, 4, 7, 0, 6, 1, 9, 130, 1, 9, 130, 136, 0, 5, 8, 1, 5, 12, 0, 5, 6, 7]
def cert7_610 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1611,[11, 6, 7, 0, 3, 9, 5, 10, 1, 2, 4, 8],[3, 8, 9, 4, 10, 6, 1, 2, 11, 5, 7, 0]⟩)]
def path7_610 : List (Audit64.Path (Codec64.parse key7_610).rows) := [⟨⟨9,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_610 : Quick64.row (Codec64.parse key7_610).rows (cert7_610.map Prod.fst) path7_610 = true := by decide
theorem pass7_610 : test key7_610 keys8 cert7_610 = true := by decide +kernel
theorem row7_610 : ready key7_610 keys8 := bundle _ _ cert7_610 path7_610 audit7_610 pass7_610
def key7_340 : Key := [0, 0, 4, 1, 1, 0, 6, 7, 1, 1, 8, 135, 0, 4, 5, 9, 0, 10, 1, 135, 136, 1, 135, 136, 139, 0, 4, 12, 14, 0, 5, 12, 13]
def cert7_340 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨1263,[2, 6, 5, 11, 12, 3, 8, 7, 4, 0, 1, 9, 10],[9, 10, 0, 5, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,4,0,0,0⟩,⟨1263,[3, 6, 5, 11, 12, 2, 8, 7, 4, 0, 1, 9, 10],[9, 10, 5, 0, 8, 2, 1, 7, 6, 11, 12, 3, 4]⟩),
  (⟨6,0,0,0,1⟩,⟨182,[7, 6, 8, 0, 1, 11, 12, 5, 13, 4, 9, 10, 2, 3],[3, 4, 12, 13, 9, 7, 1, 0, 2, 10, 11, 5, 6, 8]⟩)]
def path7_340 : List (Audit64.Path (Codec64.parse key7_340).rows) := []
theorem audit7_340 : Quick64.row (Codec64.parse key7_340).rows (cert7_340.map Prod.fst) path7_340 = true := by decide
theorem pass7_340 : test key7_340 keys8 cert7_340 = true := by decide +kernel
theorem row7_340 : ready key7_340 keys8 := bundle _ _ cert7_340 path7_340 audit7_340 pass7_340
def key7_806 : Key := [1, 1, 0, 1, 130, 1, 130, 133, 1, 133, 134, 0, 6, 8, 0, 6, 7, 10, 0, 4, 5, 0, 9, 12, 1, 130, 133, 134, 0, 4, 14, 0, 6, 13, 15]
def cert7_806 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨891,[2, 5, 10, 3, 4, 9, 11, 6, 7, 0, 8, 1, 12],[9, 11, 0, 3, 4, 1, 7, 8, 10, 5, 2, 6, 12]⟩),
  (⟨0,0,0,0,1⟩,⟨560,[0, 8, 9, 11, 1, 13, 5, 10, 12, 2, 6, 7, 3, 4],[0, 4, 9, 12, 13, 6, 10, 11, 1, 2, 7, 3, 8, 5]⟩)]
def path7_806 : List (Audit64.Path (Codec64.parse key7_806).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_806 : Quick64.row (Codec64.parse key7_806).rows (cert7_806.map Prod.fst) path7_806 = true := by decide
theorem pass7_806 : test key7_806 keys8 cert7_806 = true := by decide +kernel
theorem row7_806 : ready key7_806 keys8 := bundle _ _ cert7_806 path7_806 audit7_806 pass7_806
def key7_409 : Key := [0, 1, 0, 0, 6, 0, 4, 1, 7, 131, 1, 6, 131, 135, 0, 5, 8, 0, 6, 7, 0, 11, 12, 1, 8, 131, 135, 136, 1, 4, 1, 4, 13, 131, 135, 136, 140]
def cert7_409 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨1227,[1, 2, 3, 8, 0, 10, 7, 5, 6, 12, 9, 11, 4],[4, 0, 1, 2, 12, 7, 8, 6, 3, 10, 5, 11, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨92,[8, 7, 2, 3, 9, 4, 13, 11, 5, 6, 0, 1, 10, 12],[10, 11, 2, 3, 5, 8, 9, 1, 0, 4, 12, 7, 13, 6]⟩)]
def path7_409 : List (Audit64.Path (Codec64.parse key7_409).rows) := []
theorem audit7_409 : Quick64.row (Codec64.parse key7_409).rows (cert7_409.map Prod.fst) path7_409 = true := by decide
theorem pass7_409 : test key7_409 keys8 cert7_409 = true := by decide +kernel
theorem row7_409 : ready key7_409 keys8 := bundle _ _ cert7_409 path7_409 audit7_409 pass7_409
def key7_842 : Key := [1, 1, 1, 131, 0, 0, 0, 8, 0, 7, 9, 0, 7, 8, 0, 5, 6, 11, 1, 10, 131, 132, 1, 9, 131, 132, 139, 0, 4, 1, 8, 15, 131, 132, 139, 140, 1, 7, 15, 131, 132, 139, 140, 142]
def cert7_842 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 3, 13, 7, 12, 10, 8, 4, 5, 9, 1, 2, 11, 6],[1, 11, 12, 2, 8, 9, 14, 4, 7, 10, 6, 13, 5, 3, 0]⟩)]
def path7_842 : List (Audit64.Path (Codec64.parse key7_842).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_842 : Quick64.row (Codec64.parse key7_842).rows (cert7_842.map Prod.fst) path7_842 = true := by decide
theorem pass7_842 : test key7_842 keys8 cert7_842 = true := by decide +kernel
theorem row7_842 : ready key7_842 keys8 := bundle _ _ cert7_842 path7_842 audit7_842 pass7_842
def key7_934 : Key := [1, 1, 130, 1, 130, 0, 4, 0, 0, 8, 0, 5, 9, 0, 6, 8, 1, 7, 130, 131, 132, 0, 7, 10, 11, 0, 4, 8, 9]
def cert7_934 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨23,[6, 7, 10, 4, 5, 3, 8, 1, 2, 9, 11, 0],[11, 7, 8, 5, 3, 4, 0, 1, 6, 9, 2, 10]⟩)]
def path7_934 : List (Audit64.Path (Codec64.parse key7_934).rows) := []
theorem audit7_934 : Quick64.row (Codec64.parse key7_934).rows (cert7_934.map Prod.fst) path7_934 = true := by decide
theorem pass7_934 : test key7_934 keys8 cert7_934 = true := by decide +kernel
theorem row7_934 : ready key7_934 keys8 := bundle _ _ cert7_934 path7_934 audit7_934 pass7_934
end Joined64
