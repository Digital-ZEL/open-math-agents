import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_95 : Key := [0, 0, 0, 5, 0, 5, 6, 0, 4, 0, 8, 0, 8, 9, 1, 4, 1, 4, 137, 1, 9, 137, 138, 1, 10, 137, 138, 139, 1, 6, 1, 5, 1, 7]
def cert7_95 : List (Raw64.Move × Ticket) := [
  (⟨7,6144,0,0,0⟩,⟨978,[3, 9, 10, 11, 12, 4, 0, 13, 1, 2, 5, 6, 8, 7],[6, 8, 9, 0, 5, 10, 11, 13, 12, 1, 2, 3, 4, 7]⟩),
  (⟨7,10240,0,0,0⟩,⟨976,[1, 9, 10, 11, 13, 4, 0, 12, 2, 3, 5, 6, 8, 7],[6, 0, 8, 9, 5, 10, 11, 13, 12, 1, 2, 3, 7, 4]⟩),
  (⟨7,12288,0,0,0⟩,⟨976,[2, 9, 10, 12, 13, 4, 0, 11, 1, 3, 5, 6, 8, 7],[6, 8, 0, 9, 5, 10, 11, 13, 12, 1, 2, 7, 3, 4]⟩),
  (⟨10,6144,896,0,0⟩,⟨235,[4, 1, 2, 13, 7, 8, 9, 11, 12, 5, 10, 6, 0, 3],[12, 1, 2, 13, 0, 9, 11, 4, 5, 6, 10, 7, 8, 3]⟩),
  (⟨10,10240,896,0,0⟩,⟨234,[4, 2, 3, 12, 7, 8, 9, 11, 13, 5, 10, 6, 0, 1],[12, 13, 1, 2, 0, 9, 11, 4, 5, 6, 10, 7, 3, 8]⟩),
  (⟨10,12288,896,0,0⟩,⟨234,[4, 1, 3, 11, 7, 8, 9, 12, 13, 5, 10, 6, 0, 2],[12, 1, 13, 2, 0, 9, 11, 4, 5, 6, 10, 3, 7, 8]⟩),
  (⟨9,6144,384,0,0⟩,⟨495,[0, 4, 3, 13, 6, 10, 9, 5, 7, 8, 1, 2, 11, 12],[0, 10, 11, 2, 1, 7, 4, 8, 9, 6, 5, 12, 13, 3]⟩),
  (⟨9,10240,384,0,0⟩,⟨494,[0, 4, 1, 12, 6, 10, 9, 5, 7, 8, 2, 3, 11, 13],[0, 2, 10, 11, 1, 7, 4, 8, 9, 6, 5, 12, 3, 13]⟩),
  (⟨9,12288,384,0,0⟩,⟨494,[0, 4, 2, 11, 6, 10, 9, 5, 7, 8, 1, 3, 12, 13],[0, 10, 2, 11, 1, 7, 4, 8, 9, 6, 5, 3, 12, 13]⟩),
  (⟨8,6144,128,0,0⟩,⟨1647,[9, 10, 0, 3, 7, 11, 12, 13, 4, 8, 5, 6, 1, 2],[2, 12, 13, 3, 8, 10, 11, 4, 9, 0, 1, 5, 6, 7]⟩),
  (⟨8,10240,128,0,0⟩,⟨1646,[9, 10, 0, 1, 7, 11, 13, 12, 4, 8, 5, 6, 2, 3],[2, 3, 12, 13, 8, 10, 11, 4, 9, 0, 1, 5, 7, 6]⟩),
  (⟨8,12288,128,0,0⟩,⟨1646,[9, 10, 0, 2, 7, 12, 13, 11, 4, 8, 5, 6, 1, 3],[2, 12, 3, 13, 8, 10, 11, 4, 9, 0, 1, 7, 5, 6]⟩),
  (⟨7,2048,0,0,1⟩,⟨1568,[12, 13, 11, 4, 7, 0, 5, 6, 14, 1, 3, 9, 10, 2, 8],[5, 9, 13, 10, 3, 6, 7, 4, 14, 11, 12, 2, 0, 1, 8]⟩),
  (⟨7,4096,0,0,1⟩,⟨1568,[11, 13, 12, 4, 7, 0, 5, 6, 14, 2, 3, 9, 10, 1, 8],[5, 13, 9, 10, 3, 6, 7, 4, 14, 11, 12, 0, 2, 1, 8]⟩),
  (⟨7,8192,0,0,1⟩,⟨1570,[11, 12, 13, 4, 7, 0, 5, 6, 14, 1, 2, 9, 10, 3, 8],[5, 9, 10, 13, 3, 6, 7, 4, 14, 11, 12, 0, 1, 2, 8]⟩),
  (⟨14,14336,16256,1,0⟩,⟨446,[5, 6, 1, 2, 3, 4, 0, 7, 8, 14, 11, 12, 13, 9, 10],[6, 2, 3, 4, 5, 0, 1, 7, 8, 13, 14, 10, 11, 12, 9]⟩),
  (⟨14,13312,16256,1,0⟩,⟨1073,[14, 12, 13, 7, 8, 0, 2, 6, 10, 9, 11, 4, 1, 3, 5],[5, 12, 6, 13, 11, 14, 7, 3, 4, 9, 8, 10, 1, 2, 0]⟩),
  (⟨14,11264,16256,1,0⟩,⟨1073,[14, 11, 13, 7, 8, 0, 1, 6, 10, 9, 12, 4, 2, 3, 5],[5, 6, 12, 13, 11, 14, 7, 3, 4, 9, 8, 1, 10, 2, 0]⟩),
  (⟨14,7168,16256,1,0⟩,⟨1074,[14, 11, 12, 7, 8, 0, 3, 6, 10, 9, 13, 4, 1, 2, 5],[5, 12, 13, 6, 11, 14, 7, 3, 4, 9, 8, 1, 2, 10, 0]⟩),
  (⟨14,12800,16256,1,0⟩,⟨1073,[14, 12, 13, 7, 8, 0, 2, 5, 9, 10, 11, 4, 1, 3, 6],[5, 12, 6, 13, 11, 7, 14, 3, 4, 8, 9, 10, 1, 2, 0]⟩),
  (⟨14,10752,16256,1,0⟩,⟨1073,[14, 11, 13, 7, 8, 0, 1, 5, 9, 10, 12, 4, 2, 3, 6],[5, 6, 12, 13, 11, 7, 14, 3, 4, 8, 9, 1, 10, 2, 0]⟩),
  (⟨14,6656,16256,1,0⟩,⟨1074,[14, 11, 12, 7, 8, 0, 3, 5, 9, 10, 13, 4, 1, 2, 6],[5, 12, 13, 6, 11, 7, 14, 3, 4, 8, 9, 1, 2, 10, 0]⟩),
  (⟨14,9728,16256,1,0⟩,⟨920,[14, 11, 12, 3, 0, 5, 6, 4, 7, 8, 13, 1, 2, 9, 10],[4, 11, 12, 3, 7, 5, 6, 8, 9, 13, 14, 1, 2, 10, 0]⟩),
  (⟨14,5632,16256,1,0⟩,⟨918,[14, 11, 13, 1, 0, 5, 6, 4, 7, 8, 12, 2, 3, 9, 10],[4, 3, 11, 12, 7, 5, 6, 8, 9, 13, 14, 1, 10, 2, 0]⟩),
  (⟨14,3584,16256,1,0⟩,⟨918,[14, 12, 13, 2, 0, 5, 6, 4, 7, 8, 11, 1, 3, 9, 10],[4, 11, 3, 12, 7, 5, 6, 8, 9, 13, 14, 10, 1, 2, 0]⟩),
  (⟨14,12544,16256,1,0⟩,⟨1768,[12, 13, 11, 5, 6, 14, 7, 0, 2, 4, 1, 3, 8, 9, 10],[7, 10, 8, 11, 9, 3, 4, 6, 12, 13, 14, 2, 0, 1, 5]⟩),
  (⟨14,10496,16256,1,0⟩,⟨1768,[11, 13, 12, 5, 6, 14, 7, 0, 1, 4, 2, 3, 8, 9, 10],[7, 8, 10, 11, 9, 3, 4, 6, 12, 13, 14, 0, 2, 1, 5]⟩),
  (⟨14,6400,16256,1,0⟩,⟨1770,[11, 12, 13, 5, 6, 14, 7, 0, 3, 4, 1, 2, 8, 9, 10],[7, 10, 11, 8, 9, 3, 4, 6, 12, 13, 14, 0, 1, 2, 5]⟩),
  (⟨14,9472,16256,1,0⟩,⟨1171,[13, 5, 3, 4, 0, 14, 11, 12, 7, 1, 2, 8, 10, 9, 6],[4, 9, 10, 2, 3, 1, 14, 8, 11, 13, 12, 6, 7, 0, 5]⟩),
  (⟨14,5376,16256,1,0⟩,⟨1170,[12, 5, 1, 4, 0, 14, 11, 13, 7, 2, 3, 8, 10, 9, 6],[4, 2, 9, 10, 3, 1, 14, 8, 11, 13, 12, 6, 0, 7, 5]⟩),
  (⟨14,3328,16256,1,0⟩,⟨1170,[11, 5, 2, 4, 0, 14, 12, 13, 7, 1, 3, 8, 10, 9, 6],[4, 9, 2, 10, 3, 1, 14, 8, 11, 13, 12, 0, 6, 7, 5]⟩),
  (⟨14,8960,16256,1,0⟩,⟨1171,[13, 6, 3, 4, 0, 14, 11, 12, 7, 1, 2, 8, 9, 10, 5],[4, 9, 10, 2, 3, 14, 1, 8, 11, 12, 13, 6, 7, 0, 5]⟩),
  (⟨14,4864,16256,1,0⟩,⟨1170,[12, 6, 1, 4, 0, 14, 11, 13, 7, 2, 3, 8, 9, 10, 5],[4, 2, 9, 10, 3, 14, 1, 8, 11, 12, 13, 6, 0, 7, 5]⟩),
  (⟨14,2816,16256,1,0⟩,⟨1170,[11, 6, 2, 4, 0, 14, 12, 13, 7, 1, 3, 8, 9, 10, 5],[4, 9, 2, 10, 3, 14, 1, 8, 11, 12, 13, 0, 6, 7, 5]⟩),
  (⟨14,1792,16256,1,0⟩,⟨452,[5, 6, 1, 2, 3, 8, 11, 12, 13, 14, 4, 0, 7, 9, 10],[11, 2, 3, 4, 10, 0, 1, 12, 5, 13, 14, 6, 7, 8, 9]⟩),
  (⟨14,12416,16256,1,0⟩,⟨1768,[12, 13, 11, 5, 6, 14, 8, 0, 2, 4, 1, 3, 7, 9, 10],[7, 10, 8, 11, 9, 3, 4, 12, 6, 13, 14, 2, 0, 1, 5]⟩),
  (⟨14,10368,16256,1,0⟩,⟨1768,[11, 13, 12, 5, 6, 14, 8, 0, 1, 4, 2, 3, 7, 9, 10],[7, 8, 10, 11, 9, 3, 4, 12, 6, 13, 14, 0, 2, 1, 5]⟩),
  (⟨14,6272,16256,1,0⟩,⟨1770,[11, 12, 13, 5, 6, 14, 8, 0, 3, 4, 1, 2, 7, 9, 10],[7, 10, 11, 8, 9, 3, 4, 12, 6, 13, 14, 0, 1, 2, 5]⟩),
  (⟨14,9344,16256,1,0⟩,⟨1171,[13, 5, 3, 4, 0, 14, 11, 12, 8, 1, 2, 7, 10, 9, 6],[4, 9, 10, 2, 3, 1, 14, 11, 8, 13, 12, 6, 7, 0, 5]⟩),
  (⟨14,5248,16256,1,0⟩,⟨1170,[12, 5, 1, 4, 0, 14, 11, 13, 8, 2, 3, 7, 10, 9, 6],[4, 2, 9, 10, 3, 1, 14, 11, 8, 13, 12, 6, 0, 7, 5]⟩),
  (⟨14,3200,16256,1,0⟩,⟨1170,[11, 5, 2, 4, 0, 14, 12, 13, 8, 1, 3, 7, 10, 9, 6],[4, 9, 2, 10, 3, 1, 14, 11, 8, 13, 12, 0, 6, 7, 5]⟩),
  (⟨14,8832,16256,1,0⟩,⟨1171,[13, 6, 3, 4, 0, 14, 11, 12, 8, 1, 2, 7, 9, 10, 5],[4, 9, 10, 2, 3, 14, 1, 11, 8, 12, 13, 6, 7, 0, 5]⟩),
  (⟨14,4736,16256,1,0⟩,⟨1170,[12, 6, 1, 4, 0, 14, 11, 13, 8, 2, 3, 7, 9, 10, 5],[4, 2, 9, 10, 3, 14, 1, 11, 8, 12, 13, 6, 0, 7, 5]⟩),
  (⟨14,2688,16256,1,0⟩,⟨1170,[11, 6, 2, 4, 0, 14, 12, 13, 8, 1, 3, 7, 9, 10, 5],[4, 9, 2, 10, 3, 14, 1, 11, 8, 12, 13, 0, 6, 7, 5]⟩),
  (⟨14,1664,16256,1,0⟩,⟨452,[5, 6, 1, 2, 3, 7, 11, 12, 13, 14, 4, 0, 8, 9, 10],[11, 2, 3, 4, 10, 0, 1, 5, 12, 13, 14, 6, 7, 8, 9]⟩),
  (⟨10,2048,896,0,1⟩,⟨669,[6, 4, 7, 8, 11, 5, 2, 14, 10, 0, 1, 3, 9, 12, 13],[9, 10, 6, 11, 1, 5, 0, 2, 3, 12, 8, 4, 13, 14, 7]⟩),
  (⟨10,4096,896,0,1⟩,⟨669,[6, 4, 7, 8, 12, 5, 1, 14, 10, 0, 2, 3, 9, 11, 13],[9, 6, 10, 11, 1, 5, 0, 2, 3, 12, 8, 13, 4, 14, 7]⟩),
  (⟨10,8192,896,0,1⟩,⟨670,[6, 4, 7, 8, 13, 5, 3, 14, 10, 0, 1, 2, 9, 11, 12],[9, 10, 11, 6, 1, 5, 0, 2, 3, 12, 8, 13, 14, 4, 7]⟩),
  (⟨9,2048,384,0,1⟩,⟨1057,[2, 11, 14, 0, 12, 13, 10, 7, 8, 9, 4, 1, 3, 5, 6],[3, 11, 0, 12, 10, 13, 14, 7, 8, 9, 6, 1, 4, 5, 2]⟩),
  (⟨9,4096,384,0,1⟩,⟨1057,[1, 12, 14, 0, 11, 13, 10, 7, 8, 9, 4, 2, 3, 5, 6],[3, 0, 11, 12, 10, 13, 14, 7, 8, 9, 6, 4, 1, 5, 2]⟩),
  (⟨9,8192,384,0,1⟩,⟨1058,[3, 13, 14, 0, 11, 12, 10, 7, 8, 9, 4, 1, 2, 5, 6],[3, 11, 12, 0, 10, 13, 14, 7, 8, 9, 6, 4, 5, 1, 2]⟩),
  (⟨8,2048,128,0,1⟩,⟨620,[5, 6, 14, 12, 13, 1, 3, 11, 9, 10, 4, 2, 0, 8, 7],[12, 5, 11, 6, 10, 0, 1, 14, 13, 8, 9, 7, 3, 4, 2]⟩),
  (⟨8,4096,128,0,1⟩,⟨620,[5, 6, 14, 11, 13, 2, 3, 12, 9, 10, 4, 1, 0, 8, 7],[12, 11, 5, 6, 10, 0, 1, 14, 13, 8, 9, 3, 7, 4, 2]⟩),
  (⟨8,8192,128,0,1⟩,⟨622,[5, 6, 14, 11, 12, 1, 2, 13, 9, 10, 4, 3, 0, 8, 7],[12, 5, 6, 11, 10, 0, 1, 14, 13, 8, 9, 3, 4, 7, 2]⟩)]
def path7_95 : List (Audit64.Path (Codec64.parse key7_95).rows) := [⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_95 : Quick64.row (Codec64.parse key7_95).rows (cert7_95.map Prod.fst) path7_95 = true := by decide
theorem pass7_95 : test key7_95 keys8 cert7_95 = true := by decide +kernel
theorem row7_95 : ready key7_95 keys8 := bundle _ _ cert7_95 path7_95 audit7_95 pass7_95
def key7_844 : Key := [1, 1, 1, 131, 0, 0, 5, 0, 6, 8, 1, 0, 10, 0, 4, 7, 11, 1, 7, 130, 131, 132, 1, 7, 130, 131, 132, 139, 0, 8, 9, 0, 11, 15, 1, 16]
def cert7_844 : List (Raw64.Move × Ticket) := [
  (⟨2,8256,3,0,0⟩,⟨21,[2, 12, 8, 7, 5, 11, 0, 9, 10, 3, 13, 4, 1, 6],[6, 12, 0, 9, 11, 4, 13, 3, 2, 7, 8, 5, 1, 10]⟩),
  (⟨1,8256,1,0,0⟩,⟨265,[5, 12, 0, 11, 4, 13, 6, 3, 9, 10, 1, 8, 2, 7],[2, 10, 12, 7, 4, 0, 6, 13, 11, 8, 9, 3, 1, 5]⟩),
  (⟨6,512,7,0,1⟩,⟨1081,[8, 0, 1, 2, 3, 13, 4, 5, 11, 12, 6, 7, 10, 9, 14],[1, 2, 3, 4, 6, 7, 10, 11, 0, 13, 12, 8, 9, 5, 14]⟩),
  (⟨6,1024,7,0,1⟩,⟨1081,[8, 0, 1, 2, 3, 13, 4, 5, 11, 12, 6, 7, 9, 10, 14],[1, 2, 3, 4, 6, 7, 10, 11, 0, 12, 13, 8, 9, 5, 14]⟩),
  (⟨2,8192,3,0,1⟩,⟨1100,[0, 11, 7, 4, 8, 12, 6, 3, 9, 10, 13, 5, 14, 2, 1],[0, 14, 13, 7, 3, 11, 6, 2, 4, 8, 9, 1, 5, 10, 12]⟩),
  (⟨2,64,3,0,1⟩,⟨1776,[9, 10, 0, 11, 4, 6, 8, 13, 2, 1, 5, 3, 12, 7, 14],[2, 9, 8, 11, 4, 10, 5, 13, 6, 0, 1, 3, 12, 7, 14]⟩),
  (⟨1,8192,1,0,1⟩,⟨277,[12, 4, 2, 1, 13, 14, 0, 6, 7, 3, 11, 5, 8, 9, 10],[6, 3, 2, 9, 1, 11, 7, 8, 12, 13, 14, 10, 0, 4, 5]⟩),
  (⟨1,64,1,0,1⟩,⟨1335,[0, 1, 2, 4, 8, 6, 5, 12, 3, 13, 9, 10, 7, 14, 11],[0, 1, 2, 8, 3, 6, 5, 12, 4, 10, 11, 14, 7, 9, 13]⟩),
  (⟨0,8192,0,0,1⟩,⟨1683,[9, 10, 4, 5, 1, 2, 0, 3, 11, 8, 13, 14, 7, 6, 12],[6, 4, 5, 7, 2, 3, 13, 12, 9, 0, 1, 8, 14, 10, 11]⟩),
  (⟨14,9280,9799,1,0⟩,⟨1618,[1, 2, 3, 14, 12, 6, 7, 4, 5, 11, 8, 9, 10, 13, 0],[14, 0, 1, 2, 7, 8, 5, 6, 10, 11, 12, 9, 4, 13, 3]⟩),
  (⟨14,8768,9799,1,0⟩,⟨1618,[1, 2, 3, 14, 12, 6, 7, 4, 5, 11, 8, 10, 9, 13, 0],[14, 0, 1, 2, 7, 8, 5, 6, 10, 12, 11, 9, 4, 13, 3]⟩),
  (⟨14,9220,9799,1,0⟩,⟨1345,[6, 12, 10, 9, 11, 14, 7, 0, 4, 8, 1, 5, 2, 13, 3],[7, 10, 12, 14, 8, 11, 0, 6, 9, 3, 2, 4, 1, 13, 5]⟩),
  (⟨14,8708,9799,1,0⟩,⟨1345,[6, 12, 9, 10, 11, 14, 7, 0, 4, 8, 1, 5, 2, 13, 3],[7, 10, 12, 14, 8, 11, 0, 6, 9, 2, 3, 4, 1, 13, 5]⟩),
  (⟨14,9218,9799,1,0⟩,⟨1345,[6, 12, 10, 9, 11, 14, 7, 0, 5, 8, 2, 4, 1, 13, 3],[7, 12, 10, 14, 11, 8, 0, 6, 9, 3, 2, 4, 1, 13, 5]⟩),
  (⟨14,8706,9799,1,0⟩,⟨1345,[6, 12, 9, 10, 11, 14, 7, 0, 5, 8, 2, 4, 1, 13, 3],[7, 12, 10, 14, 11, 8, 0, 6, 9, 2, 3, 4, 1, 13, 5]⟩),
  (⟨14,8198,9799,1,0⟩,⟨1765,[13, 1, 2, 3, 14, 7, 6, 4, 5, 0, 12, 11, 9, 10, 8],[9, 1, 2, 3, 7, 8, 6, 5, 14, 12, 13, 11, 10, 0, 4]⟩),
  (⟨14,1030,9799,1,0⟩,⟨1626,[0, 13, 7, 3, 8, 14, 6, 9, 4, 5, 11, 1, 2, 10, 12],[0, 11, 12, 3, 8, 9, 6, 2, 4, 7, 13, 10, 14, 1, 5]⟩),
  (⟨14,518,9799,1,0⟩,⟨1626,[0, 13, 7, 3, 8, 14, 6, 10, 4, 5, 11, 1, 2, 9, 12],[0, 11, 12, 3, 8, 9, 6, 2, 4, 13, 7, 10, 14, 1, 5]⟩),
  (⟨14,9217,9799,1,0⟩,⟨1682,[6, 9, 4, 5, 1, 2, 8, 14, 3, 10, 13, 7, 0, 12, 11],[12, 4, 5, 8, 2, 3, 0, 11, 6, 1, 9, 14, 13, 10, 7]⟩),
  (⟨14,8705,9799,1,0⟩,⟨1682,[6, 10, 4, 5, 1, 2, 8, 14, 3, 9, 13, 7, 0, 12, 11],[12, 4, 5, 8, 2, 3, 0, 11, 6, 9, 1, 14, 13, 10, 7]⟩),
  (⟨14,8257,9799,1,0⟩,⟨491,[3, 8, 11, 0, 6, 9, 10, 13, 7, 12, 4, 5, 14, 1, 2],[3, 13, 14, 0, 10, 11, 4, 8, 1, 5, 6, 2, 9, 7, 12]⟩),
  (⟨14,1089,9799,1,0⟩,⟨1083,[14, 6, 1, 2, 4, 5, 13, 10, 8, 12, 7, 9, 11, 3, 0],[14, 2, 3, 13, 4, 5, 1, 10, 8, 11, 7, 12, 9, 6, 0]⟩),
  (⟨14,577,9799,1,0⟩,⟨1083,[14, 6, 1, 2, 4, 5, 13, 9, 8, 12, 7, 10, 11, 3, 0],[14, 2, 3, 13, 4, 5, 1, 10, 8, 7, 11, 12, 9, 6, 0]⟩),
  (⟨10,8192,583,0,1⟩,⟨100,[12, 10, 11, 3, 8, 13, 9, 1, 2, 0, 7, 6, 4, 5, 14],[9, 7, 8, 3, 12, 13, 11, 10, 4, 6, 1, 2, 0, 5, 14]⟩),
  (⟨9,8192,71,0,1⟩,⟨535,[4, 5, 11, 6, 3, 10, 7, 14, 8, 12, 0, 13, 9, 1, 2],[10, 13, 14, 4, 0, 1, 3, 6, 8, 12, 5, 2, 9, 11, 7]⟩)]
def path7_844 : List (Audit64.Path (Codec64.parse key7_844).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_844 : Quick64.row (Codec64.parse key7_844).rows (cert7_844.map Prod.fst) path7_844 = true := by decide
theorem pass7_844 : test key7_844 keys8 cert7_844 = true := by decide +kernel
theorem row7_844 : ready key7_844 keys8 := bundle _ _ cert7_844 path7_844 audit7_844 pass7_844
def key7_647 : Key := [1, 0, 0, 5, 0, 0, 4, 5, 6, 0, 6, 0, 5, 1, 7, 130, 1, 10, 1, 9, 0, 7, 9, 10, 1, 7, 137]
def cert7_647 : List (Raw64.Move × Ticket) := [
  (⟨8,512,129,0,1⟩,⟨1339,[7, 8, 0, 4, 12, 11, 10, 9, 6, 3, 2, 1, 5],[2, 11, 10, 9, 3, 12, 8, 0, 1, 7, 6, 5, 4]⟩),
  (⟨7,0,2945,0,2⟩,⟨1298,[0, 10, 12, 13, 3, 8, 9, 4, 7, 5, 6, 11, 1, 2],[0, 12, 13, 4, 7, 9, 10, 8, 5, 6, 1, 11, 2, 3]⟩),
  (⟨0,0,2945,0,2⟩,⟨856,[10, 12, 13, 3, 5, 6, 1, 2, 7, 11, 4, 0, 8, 9],[11, 6, 7, 3, 10, 4, 5, 8, 12, 13, 0, 9, 1, 2]⟩),
  (⟨12,2560,2945,1,1⟩,⟨325,[12, 2, 0, 8, 13, 1, 3, 5, 10, 9, 6, 4, 7, 11],[2, 5, 1, 6, 11, 7, 10, 12, 3, 9, 8, 13, 0, 4]⟩),
  (⟨12,2304,2945,1,1⟩,⟨325,[12, 1, 0, 9, 13, 2, 3, 6, 10, 8, 5, 4, 7, 11],[2, 1, 5, 6, 11, 10, 7, 12, 9, 3, 8, 13, 0, 4]⟩),
  (⟨12,640,2945,1,1⟩,⟨325,[12, 2, 0, 8, 13, 1, 3, 5, 10, 9, 6, 4, 11, 7],[2, 5, 1, 6, 11, 7, 10, 13, 3, 9, 8, 12, 0, 4]⟩),
  (⟨12,384,2945,1,1⟩,⟨325,[12, 1, 0, 9, 13, 2, 3, 6, 10, 8, 5, 4, 11, 7],[2, 1, 5, 6, 11, 10, 7, 13, 9, 3, 8, 12, 0, 4]⟩),
  (⟨11,0,2945,0,2⟩,⟨1298,[0, 10, 12, 13, 3, 8, 9, 4, 11, 5, 6, 7, 1, 2],[0, 12, 13, 4, 7, 9, 10, 11, 5, 6, 1, 8, 2, 3]⟩),
  (⟨9,0,2945,0,2⟩,⟨285,[4, 5, 12, 13, 3, 1, 9, 7, 11, 8, 0, 6, 2, 10],[10, 5, 12, 4, 0, 1, 11, 7, 9, 6, 13, 8, 2, 3]⟩),
  (⟨8,0,2945,0,2⟩,⟨285,[4, 6, 12, 13, 3, 2, 8, 7, 11, 9, 0, 5, 1, 10],[10, 12, 5, 4, 0, 11, 1, 7, 6, 9, 13, 8, 2, 3]⟩),
  (⟨12,2048,2945,1,2⟩,⟨133,[3, 4, 10, 8, 9, 0, 5, 6, 12, 7, 1, 2, 13, 14, 11],[5, 10, 11, 0, 1, 6, 7, 9, 3, 4, 2, 14, 8, 12, 13]⟩),
  (⟨12,512,2945,1,2⟩,⟨1881,[8, 7, 11, 0, 9, 3, 1, 5, 2, 10, 12, 13, 14, 4, 6],[3, 6, 8, 5, 13, 7, 14, 1, 0, 4, 9, 2, 10, 11, 12]⟩),
  (⟨12,256,2945,1,2⟩,⟨1881,[9, 7, 11, 0, 8, 3, 2, 6, 1, 10, 12, 13, 14, 4, 5],[3, 8, 6, 5, 13, 14, 7, 1, 4, 0, 9, 2, 10, 11, 12]⟩),
  (⟨12,128,2945,1,2⟩,⟨133,[3, 4, 10, 8, 9, 0, 5, 6, 12, 11, 1, 2, 13, 14, 7],[5, 10, 11, 0, 1, 6, 7, 14, 3, 4, 2, 9, 8, 12, 13]⟩),
  (⟨12,1,2945,1,2⟩,⟨1502,[13, 14, 10, 5, 6, 0, 4, 7, 11, 3, 12, 8, 9, 1, 2],[5, 13, 14, 9, 6, 3, 4, 7, 11, 12, 2, 8, 10, 0, 1]⟩)]
def path7_647 : List (Audit64.Path (Codec64.parse key7_647).rows) := [⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_647 : Quick64.row (Codec64.parse key7_647).rows (cert7_647.map Prod.fst) path7_647 = true := by decide
theorem pass7_647 : test key7_647 keys8 cert7_647 = true := by decide +kernel
theorem row7_647 : ready key7_647 keys8 := bundle _ _ cert7_647 path7_647 audit7_647 pass7_647
def key7_53 : Key := [0, 0, 0, 4, 1, 1, 0, 7, 1, 134, 0, 4, 6, 8, 1, 5, 134, 136, 1, 5, 134, 136, 138, 1, 9, 0, 4, 5, 10, 0, 6, 9, 14]
def cert7_53 : List (Raw64.Move × Ticket) := [
  (⟨10,16,0,0,0⟩,⟨1672,[8, 9, 0, 2, 10, 12, 1, 11, 7, 6, 5, 3, 4],[2, 6, 3, 11, 12, 10, 9, 8, 0, 1, 4, 7, 5]⟩),
  (⟨10,0,0,0,1⟩,⟨1206,[4, 0, 2, 5, 10, 6, 8, 9, 1, 12, 3, 13, 7, 11],[1, 8, 2, 10, 0, 3, 5, 12, 6, 7, 4, 13, 9, 11]⟩)]
def path7_53 : List (Audit64.Path (Codec64.parse key7_53).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_53 : Quick64.row (Codec64.parse key7_53).rows (cert7_53.map Prod.fst) path7_53 = true := by decide
theorem pass7_53 : test key7_53 keys8 cert7_53 = true := by decide +kernel
theorem row7_53 : ready key7_53 keys8 := bundle _ _ cert7_53 path7_53 audit7_53 pass7_53
def key7_575 : Key := [0, 1, 4, 1, 0, 4, 0, 5, 0, 6, 7, 8, 1, 7, 1, 1, 137, 0, 8, 0, 11, 12, 1, 13, 0, 4, 13, 14]
def cert7_575 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨704,[9, 13, 5, 10, 4, 12, 1, 2, 0, 7, 8, 3, 11, 6],[8, 6, 7, 11, 4, 2, 13, 9, 10, 0, 3, 12, 5, 1]⟩)]
def path7_575 : List (Audit64.Path (Codec64.parse key7_575).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_575 : Quick64.row (Codec64.parse key7_575).rows (cert7_575.map Prod.fst) path7_575 = true := by decide
theorem pass7_575 : test key7_575 keys8 cert7_575 = true := by decide +kernel
theorem row7_575 : ready key7_575 keys8 := bundle _ _ cert7_575 path7_575 audit7_575 pass7_575
def key7_311 : Key := [0, 0, 4, 0, 5, 0, 0, 6, 7, 0, 7, 1, 4, 1, 1, 8, 1, 6, 136, 137, 138, 0, 4, 9, 11, 1, 9, 1, 5, 7, 139]
def cert7_311 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1670,[9, 7, 4, 10, 11, 2, 6, 12, 5, 3, 8, 1, 0, 13],[12, 11, 5, 9, 2, 8, 6, 1, 10, 0, 3, 4, 7, 13]⟩)]
def path7_311 : List (Audit64.Path (Codec64.parse key7_311).rows) := [⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_311 : Quick64.row (Codec64.parse key7_311).rows (cert7_311.map Prod.fst) path7_311 = true := by decide
theorem pass7_311 : test key7_311 keys8 cert7_311 = true := by decide +kernel
theorem row7_311 : ready key7_311 keys8 := bundle _ _ cert7_311 path7_311 audit7_311 pass7_311
def key7_179 : Key := [0, 0, 1, 1, 132, 0, 5, 0, 4, 0, 4, 9, 0, 5, 6, 1, 4, 132, 133, 0, 5, 7, 11, 1, 8, 9, 133, 1, 8, 10, 133]
def cert7_179 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨553,[5, 10, 4, 9, 8, 0, 6, 11, 2, 1, 12, 3, 7],[5, 9, 8, 11, 2, 0, 6, 12, 4, 3, 1, 7, 10]⟩)]
def path7_179 : List (Audit64.Path (Codec64.parse key7_179).rows) := [⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_179 : Quick64.row (Codec64.parse key7_179).rows (cert7_179.map Prod.fst) path7_179 = true := by decide
theorem pass7_179 : test key7_179 keys8 cert7_179 = true := by decide +kernel
theorem row7_179 : ready key7_179 keys8 := bundle _ _ cert7_179 path7_179 audit7_179 pass7_179
def key7_771 : Key := [1, 0, 4, 1, 130, 1, 130, 132, 0, 5, 0, 4, 0, 1, 8, 1, 9, 0, 7, 10, 0, 6, 10, 13, 1, 5, 132, 133, 0, 8, 9, 10]
def cert7_771 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨692,[9, 10, 2, 3, 5, 0, 8, 11, 7, 1, 12, 6, 4],[5, 9, 2, 3, 12, 4, 11, 8, 6, 0, 1, 7, 10]⟩),
  (⟨0,2048,0,0,0⟩,⟨1504,[7, 8, 6, 9, 10, 11, 4, 5, 12, 2, 3, 0, 1],[11, 12, 9, 10, 6, 7, 2, 0, 1, 3, 4, 5, 8]⟩),
  (⟨0,0,0,0,1⟩,⟨1606,[8, 2, 3, 4, 12, 13, 5, 11, 1, 6, 0, 9, 10, 7],[10, 8, 1, 2, 3, 6, 9, 13, 0, 11, 12, 7, 4, 5]⟩)]
def path7_771 : List (Audit64.Path (Codec64.parse key7_771).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_771 : Quick64.row (Codec64.parse key7_771).rows (cert7_771.map Prod.fst) path7_771 = true := by decide
theorem pass7_771 : test key7_771 keys8 cert7_771 = true := by decide +kernel
theorem row7_771 : ready key7_771 keys8 := bundle _ _ cert7_771 path7_771 audit7_771 pass7_771
def key7_478 : Key := [0, 1, 1, 0, 1, 4, 0, 7, 1, 4, 7, 131, 132, 134, 1, 1, 7, 0, 9, 0, 6, 13, 0, 5, 13, 14, 0, 4, 9, 11]
def cert7_478 : List (Raw64.Move × Ticket) := [
  (⟨6,256,0,0,0⟩,⟨61,[0, 9, 3, 1, 2, 6, 7, 12, 4, 10, 11, 8, 5],[0, 3, 4, 2, 8, 12, 5, 6, 11, 1, 9, 10, 7]⟩),
  (⟨6,0,0,0,1⟩,⟨1508,[1, 2, 0, 6, 4, 13, 3, 12, 5, 10, 11, 7, 8, 9],[2, 0, 1, 6, 4, 8, 3, 11, 12, 13, 9, 10, 7, 5]⟩)]
def path7_478 : List (Audit64.Path (Codec64.parse key7_478).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_478 : Quick64.row (Codec64.parse key7_478).rows (cert7_478.map Prod.fst) path7_478 = true := by decide
theorem pass7_478 : test key7_478 keys8 cert7_478 = true := by decide +kernel
theorem row7_478 : ready key7_478 keys8 := bundle _ _ cert7_478 path7_478 audit7_478 pass7_478
def key7_45 : Key := [0, 0, 0, 4, 0, 5, 6, 1, 5, 1, 4, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 6, 134, 135, 138, 1, 7, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_45 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨506,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_45 : List (Audit64.Path (Codec64.parse key7_45).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_45 : Quick64.row (Codec64.parse key7_45).rows (cert7_45.map Prod.fst) path7_45 = true := by decide
theorem pass7_45 : test key7_45 keys8 cert7_45 = true := by decide +kernel
theorem row7_45 : ready key7_45 keys8 := bundle _ _ cert7_45 path7_45 audit7_45 pass7_45
def key7_408 : Key := [0, 1, 0, 0, 6, 0, 4, 1, 6, 131, 1, 7, 131, 135, 0, 5, 8, 0, 6, 7, 0, 11, 12, 1, 8, 131, 135, 136, 1, 4, 1, 4, 13, 131, 135, 136, 140]
def cert7_408 : List (Raw64.Move × Ticket) := [
  (⟨12,2048,0,0,0⟩,⟨1226,[1, 2, 3, 8, 0, 10, 7, 5, 6, 12, 9, 11, 4],[4, 0, 1, 2, 12, 7, 8, 6, 3, 10, 5, 11, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨91,[8, 7, 2, 3, 9, 4, 13, 11, 5, 6, 0, 1, 10, 12],[10, 11, 2, 3, 5, 8, 9, 1, 0, 4, 12, 7, 13, 6]⟩)]
def path7_408 : List (Audit64.Path (Codec64.parse key7_408).rows) := []
theorem audit7_408 : Quick64.row (Codec64.parse key7_408).rows (cert7_408.map Prod.fst) path7_408 = true := by decide
theorem pass7_408 : test key7_408 keys8 cert7_408 = true := by decide +kernel
theorem row7_408 : ready key7_408 keys8 := bundle _ _ cert7_408 path7_408 audit7_408 pass7_408
def key7_841 : Key := [1, 1, 1, 131, 0, 0, 0, 8, 0, 7, 9, 0, 7, 8, 0, 5, 6, 11, 1, 10, 131, 132, 1, 9, 131, 132, 139, 0, 4, 1, 7, 15, 131, 132, 139, 140, 1, 8, 15, 131, 132, 139, 140, 142]
def cert7_841 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 4, 13, 7, 12, 9, 8, 3, 6, 10, 1, 2, 11, 5],[1, 11, 12, 8, 2, 14, 9, 4, 7, 6, 10, 13, 5, 3, 0]⟩)]
def path7_841 : List (Audit64.Path (Codec64.parse key7_841).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_841 : Quick64.row (Codec64.parse key7_841).rows (cert7_841.map Prod.fst) path7_841 = true := by decide
theorem pass7_841 : test key7_841 keys8 cert7_841 = true := by decide +kernel
theorem row7_841 : ready key7_841 keys8 := bundle _ _ cert7_841 path7_841 audit7_841 pass7_841
def key7_913 : Key := [1, 1, 130, 0, 1, 6, 130, 131, 0, 5, 1, 8, 130, 131, 133, 1, 8, 130, 131, 133, 135, 0, 7, 0, 5, 6, 0, 11, 0, 6, 12, 13, 0, 4, 11, 13]
def cert7_913 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨1179,[3, 4, 2, 12, 10, 7, 8, 0, 11, 1, 5, 6, 9],[7, 9, 2, 0, 1, 10, 11, 5, 6, 12, 4, 8, 3]⟩)]
def path7_913 : List (Audit64.Path (Codec64.parse key7_913).rows) := []
theorem audit7_913 : Quick64.row (Codec64.parse key7_913).rows (cert7_913.map Prod.fst) path7_913 = true := by decide
theorem pass7_913 : test key7_913 keys8 cert7_913 = true := by decide +kernel
theorem row7_913 : ready key7_913 keys8 := bundle _ _ cert7_913 path7_913 audit7_913 pass7_913
end Joined64
