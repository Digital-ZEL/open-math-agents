import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_624 : Key := [1, 0, 0, 1, 1, 5, 0, 5, 0, 4, 6, 0, 5, 7, 10, 1, 134, 1, 134, 138, 1, 6, 134, 138, 139, 1, 6, 134, 138, 139, 140, 0, 9, 12, 0, 9, 13, 16]
def cert7_624 : List (Raw64.Move × Ticket) := [
  (⟨3,768,1,0,0⟩,⟨962,[1, 8, 9, 3, 7, 2, 10, 11, 12, 13, 0, 4, 5, 6],[10, 0, 5, 3, 11, 12, 13, 4, 1, 2, 6, 7, 8, 9]⟩),
  (⟨3,1280,1,0,0⟩,⟨1763,[0, 11, 4, 13, 6, 8, 7, 1, 2, 12, 3, 9, 10, 5],[0, 7, 8, 10, 2, 13, 4, 6, 5, 11, 12, 1, 9, 3]⟩),
  (⟨3,1536,1,0,0⟩,⟨1763,[0, 11, 4, 12, 6, 9, 7, 1, 2, 13, 3, 8, 10, 5],[0, 7, 8, 10, 2, 13, 4, 6, 11, 5, 12, 1, 3, 9]⟩),
  (⟨3,2304,1,0,0⟩,⟨1763,[0, 10, 4, 13, 6, 8, 7, 1, 2, 12, 3, 9, 11, 5],[0, 7, 8, 10, 2, 13, 4, 6, 5, 11, 1, 12, 9, 3]⟩),
  (⟨3,2560,1,0,0⟩,⟨1763,[0, 10, 4, 12, 6, 9, 7, 1, 2, 13, 3, 8, 11, 5],[0, 7, 8, 10, 2, 13, 4, 6, 11, 5, 1, 12, 3, 9]⟩),
  (⟨3,256,1,0,1⟩,⟨735,[6, 8, 5, 1, 13, 9, 0, 2, 12, 4, 3, 14, 7, 10, 11],[6, 3, 7, 10, 9, 2, 0, 12, 1, 5, 13, 14, 8, 4, 11]⟩),
  (⟨3,512,1,0,1⟩,⟨735,[6, 9, 5, 1, 12, 8, 0, 2, 13, 4, 3, 14, 7, 10, 11],[6, 3, 7, 10, 9, 2, 0, 12, 5, 1, 13, 14, 4, 8, 11]⟩),
  (⟨3,1024,1,0,1⟩,⟨937,[2, 0, 4, 7, 11, 12, 13, 1, 3, 14, 5, 8, 9, 6, 10],[1, 7, 0, 8, 2, 10, 13, 3, 11, 12, 14, 4, 5, 6, 9]⟩),
  (⟨3,2048,1,0,1⟩,⟨937,[2, 0, 4, 7, 10, 12, 13, 1, 3, 14, 5, 8, 9, 6, 11],[1, 7, 0, 8, 2, 10, 13, 3, 11, 12, 4, 14, 5, 6, 9]⟩),
  (⟨0,16,0,0,1⟩,⟨981,[7, 8, 9, 3, 6, 4, 2, 0, 12, 13, 1, 10, 11, 14, 5],[7, 10, 6, 3, 5, 14, 4, 0, 1, 2, 11, 12, 8, 9, 13]⟩),
  (⟨14,2816,3865,1,0⟩,⟨1626,[0, 4, 7, 2, 6, 14, 3, 10, 12, 13, 5, 8, 9, 11, 1],[0, 14, 3, 6, 1, 10, 4, 2, 11, 12, 7, 13, 8, 9, 5]⟩),
  (⟨14,1792,3865,1,0⟩,⟨1626,[0, 4, 7, 2, 6, 14, 3, 11, 12, 13, 5, 8, 9, 10, 1],[0, 14, 3, 6, 1, 10, 4, 2, 11, 12, 13, 7, 8, 9, 5]⟩),
  (⟨14,2576,3865,1,0⟩,⟨1345,[3, 1, 11, 10, 5, 14, 7, 0, 12, 6, 8, 13, 9, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 10, 12, 3, 2, 8, 11, 5]⟩),
  (⟨14,1552,3865,1,0⟩,⟨1345,[3, 1, 10, 11, 5, 14, 7, 0, 12, 6, 8, 13, 9, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 10, 12, 2, 3, 8, 11, 5]⟩),
  (⟨14,2320,3865,1,0⟩,⟨1345,[3, 1, 11, 10, 5, 14, 7, 0, 13, 6, 9, 12, 8, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 12, 10, 3, 2, 11, 8, 5]⟩),
  (⟨14,1296,3865,1,0⟩,⟨1345,[3, 1, 10, 11, 5, 14, 7, 0, 13, 6, 9, 12, 8, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 12, 10, 2, 3, 11, 8, 5]⟩),
  (⟨14,784,3865,1,0⟩,⟨1765,[4, 8, 9, 2, 14, 7, 3, 12, 13, 0, 1, 5, 10, 11, 6],[9, 10, 3, 6, 0, 11, 14, 5, 1, 2, 12, 13, 7, 8, 4]⟩),
  (⟨14,2072,3865,1,0⟩,⟨1618,[8, 9, 2, 14, 1, 3, 7, 12, 13, 5, 6, 10, 11, 4, 0],[14, 4, 2, 5, 13, 9, 10, 6, 0, 1, 11, 12, 7, 8, 3]⟩),
  (⟨14,1048,3865,1,0⟩,⟨1618,[8, 9, 2, 14, 1, 3, 7, 12, 13, 5, 6, 11, 10, 4, 0],[14, 4, 2, 5, 13, 9, 10, 6, 0, 1, 12, 11, 7, 8, 3]⟩),
  (⟨14,2065,3865,1,0⟩,⟨1682,[3, 10, 12, 13, 8, 9, 6, 14, 2, 11, 4, 7, 0, 1, 5],[12, 13, 8, 0, 10, 14, 6, 11, 4, 5, 1, 9, 2, 3, 7]⟩),
  (⟨14,1041,3865,1,0⟩,⟨1682,[3, 11, 12, 13, 8, 9, 6, 14, 2, 10, 4, 7, 0, 1, 5],[12, 13, 8, 0, 10, 14, 6, 11, 4, 5, 9, 1, 2, 3, 7]⟩),
  (⟨14,2057,3865,1,0⟩,⟨1083,[14, 3, 8, 9, 12, 13, 4, 11, 6, 1, 7, 10, 5, 2, 0],[14, 9, 13, 1, 6, 12, 8, 10, 2, 3, 11, 7, 4, 5, 0]⟩),
  (⟨14,1033,3865,1,0⟩,⟨1083,[14, 3, 8, 9, 12, 13, 4, 10, 6, 1, 7, 11, 5, 2, 0],[14, 9, 13, 1, 6, 12, 8, 10, 2, 3, 7, 11, 4, 5, 0]⟩),
  (⟨14,25,3865,1,0⟩,⟨491,[2, 6, 5, 0, 3, 10, 11, 4, 7, 1, 12, 13, 14, 8, 9],[3, 9, 0, 4, 7, 2, 1, 8, 13, 14, 5, 6, 10, 11, 12]⟩)]
def path7_624 : List (Audit64.Path (Codec64.parse key7_624).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_624 : Quick64.row (Codec64.parse key7_624).rows (cert7_624.map Prod.fst) path7_624 = true := by decide
theorem pass7_624 : test key7_624 keys8 cert7_624 = true := by decide +kernel
theorem row7_624 : ready key7_624 keys8 := bundle _ _ cert7_624 path7_624 audit7_624 pass7_624
def key7_213 : Key := [0, 0, 1, 4, 1, 4, 132, 0, 5, 1, 132, 133, 1, 132, 133, 135, 1, 1, 1, 8, 132, 133, 135, 136, 0, 11, 12, 0, 4, 5, 14, 0, 5, 8, 0, 9, 10, 16]
def cert7_213 : List (Raw64.Move × Ticket) := [
  (⟨7,256,108,0,1⟩,⟨616,[11, 0, 14, 9, 4, 12, 10, 13, 7, 8, 1, 2, 3, 5, 6],[1, 10, 11, 12, 4, 13, 14, 8, 9, 3, 6, 0, 5, 7, 2]⟩),
  (⟨7,512,108,0,1⟩,⟨961,[1, 5, 6, 13, 12, 0, 7, 2, 3, 9, 11, 8, 10, 4, 14],[5, 0, 7, 8, 13, 1, 2, 6, 11, 9, 12, 10, 4, 3, 14]⟩),
  (⟨3,256,4,0,1⟩,⟨1629,[5, 6, 12, 10, 1, 14, 3, 13, 4, 0, 9, 2, 11, 8, 7],[9, 4, 11, 6, 8, 0, 1, 14, 13, 10, 3, 12, 2, 7, 5]⟩),
  (⟨3,128,4,0,1⟩,⟨1629,[5, 6, 12, 10, 1, 14, 3, 13, 4, 0, 9, 2, 11, 7, 8],[9, 4, 11, 6, 8, 0, 1, 13, 14, 10, 3, 12, 2, 7, 5]⟩),
  (⟨2,256,0,0,1⟩,⟨893,[13, 8, 3, 9, 11, 12, 1, 10, 0, 2, 7, 4, 5, 6, 14],[8, 6, 9, 2, 11, 12, 13, 10, 1, 3, 7, 4, 5, 0, 14]⟩),
  (⟨2,128,0,0,1⟩,⟨893,[13, 7, 3, 9, 11, 12, 1, 10, 0, 2, 8, 4, 5, 6, 14],[8, 6, 9, 2, 11, 12, 13, 1, 10, 3, 7, 4, 5, 0, 14]⟩),
  (⟨8,512,236,0,1⟩,⟨442,[12, 1, 10, 8, 11, 4, 13, 14, 0, 9, 2, 3, 7, 5, 6],[8, 1, 10, 11, 5, 13, 14, 12, 3, 9, 2, 4, 0, 6, 7]⟩)]
def path7_213 : List (Audit64.Path (Codec64.parse key7_213).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_213 : Quick64.row (Codec64.parse key7_213).rows (cert7_213.map Prod.fst) path7_213 = true := by decide
theorem pass7_213 : test key7_213 keys8 cert7_213 = true := by decide +kernel
theorem row7_213 : ready key7_213 keys8 := bundle _ _ cert7_213 path7_213 audit7_213 pass7_213
def key7_593 : Key := [1, 0, 0, 0, 0, 7, 1, 1, 6, 1, 7, 135, 136, 0, 4, 5, 6, 0, 6, 8, 9, 1, 5, 0, 5, 7, 8]
def cert7_593 : List (Raw64.Move × Ticket) := [
  (⟨5,1024,1,0,1⟩,⟨475,[9, 4, 8, 10, 5, 2, 12, 1, 6, 7, 3, 0, 11],[11, 7, 5, 10, 1, 4, 8, 9, 2, 0, 3, 12, 6]⟩),
  (⟨7,0,1249,0,2⟩,⟨1498,[12, 13, 2, 8, 7, 4, 11, 0, 6, 1, 9, 3, 5, 10],[7, 9, 2, 11, 5, 12, 8, 4, 3, 10, 13, 6, 0, 1]⟩),
  (⟨6,0,1249,0,2⟩,⟨1338,[10, 8, 5, 9, 6, 11, 7, 12, 13, 3, 1, 4, 2, 0],[13, 10, 12, 9, 11, 2, 4, 6, 1, 3, 0, 5, 7, 8]⟩),
  (⟨5,0,1249,0,2⟩,⟨868,[3, 12, 13, 5, 9, 10, 1, 8, 6, 0, 7, 11, 2, 4],[9, 6, 12, 0, 13, 3, 8, 10, 7, 4, 5, 11, 1, 2]⟩),
  (⟨0,0,1249,0,2⟩,⟨1338,[5, 2, 10, 1, 0, 4, 7, 12, 13, 3, 9, 11, 8, 6],[4, 3, 1, 9, 5, 0, 13, 6, 12, 10, 2, 11, 7, 8]⟩),
  (⟨12,1152,1249,1,1⟩,⟨866,[11, 13, 10, 1, 7, 0, 5, 3, 12, 6, 2, 8, 9, 4],[5, 3, 10, 7, 13, 6, 9, 4, 11, 12, 2, 0, 8, 1]⟩),
  (⟨12,160,1249,1,1⟩,⟨866,[4, 13, 5, 9, 7, 6, 10, 3, 12, 0, 8, 2, 1, 11],[9, 12, 11, 7, 0, 2, 5, 4, 10, 3, 6, 13, 8, 1]⟩),
  (⟨12,96,1249,1,1⟩,⟨1332,[0, 2, 5, 4, 7, 12, 13, 1, 9, 11, 3, 6, 10, 8],[0, 7, 1, 10, 3, 2, 11, 4, 13, 8, 12, 9, 5, 6]⟩),
  (⟨12,1025,1249,1,1⟩,⟨1332,[6, 8, 10, 11, 7, 12, 13, 9, 1, 4, 3, 0, 5, 2],[11, 8, 13, 10, 9, 12, 0, 4, 1, 7, 2, 3, 5, 6]⟩),
  (⟨12,65,1249,1,1⟩,⟨666,[2, 8, 5, 10, 0, 6, 13, 7, 3, 1, 9, 4, 11, 12],[4, 9, 0, 8, 11, 2, 5, 7, 1, 10, 3, 12, 13, 6]⟩),
  (⟨10,0,1249,0,2⟩,⟨868,[3, 12, 13, 10, 1, 5, 9, 2, 0, 6, 7, 4, 8, 11],[8, 4, 7, 0, 11, 5, 9, 10, 12, 6, 3, 13, 1, 2]⟩),
  (⟨12,1024,1249,1,2⟩,⟨1252,[0, 11, 1, 5, 9, 13, 14, 2, 6, 4, 7, 12, 8, 3, 10],[0, 2, 7, 13, 9, 3, 8, 10, 12, 4, 14, 1, 11, 5, 6]⟩),
  (⟨12,128,1249,1,2⟩,⟨39,[3, 12, 2, 8, 4, 11, 1, 9, 7, 13, 14, 0, 6, 5, 10],[11, 6, 2, 0, 4, 13, 12, 8, 3, 7, 14, 5, 1, 9, 10]⟩),
  (⟨12,64,1249,1,2⟩,⟨811,[2, 0, 9, 10, 13, 14, 12, 1, 3, 6, 7, 11, 4, 5, 8],[1, 7, 0, 8, 12, 13, 9, 10, 14, 2, 3, 11, 6, 4, 5]⟩),
  (⟨12,32,1249,1,2⟩,⟨1252,[6, 4, 9, 10, 1, 13, 14, 8, 0, 11, 7, 12, 2, 3, 5],[8, 4, 12, 13, 1, 14, 0, 10, 7, 2, 3, 9, 11, 5, 6]⟩),
  (⟨12,1,1249,1,2⟩,⟨811,[8, 6, 1, 5, 13, 14, 12, 9, 3, 0, 7, 4, 11, 10, 2],[9, 2, 14, 8, 11, 3, 1, 10, 0, 7, 13, 12, 6, 4, 5]⟩)]
def path7_593 : List (Audit64.Path (Codec64.parse key7_593).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_593 : Quick64.row (Codec64.parse key7_593).rows (cert7_593.map Prod.fst) path7_593 = true := by decide
theorem pass7_593 : test key7_593 keys8 cert7_593 = true := by decide +kernel
theorem row7_593 : ready key7_593 keys8 := bundle _ _ cert7_593 path7_593 audit7_593 pass7_593
def key7_384 : Key := [0, 0, 4, 1, 4, 1, 5, 132, 1, 1, 0, 9, 0, 8, 10, 1, 0, 4, 5, 11, 0, 10, 1, 14, 0, 8, 12, 14]
def cert7_384 : List (Raw64.Move × Ticket) := [
  (⟨4,256,0,0,0⟩,⟨221,[10, 0, 1, 5, 12, 2, 3, 4, 7, 11, 8, 9, 6],[1, 2, 5, 6, 7, 3, 12, 8, 10, 11, 0, 9, 4]⟩),
  (⟨4,0,0,0,1⟩,⟨191,[4, 6, 10, 12, 0, 1, 7, 9, 2, 3, 5, 13, 8, 11],[4, 5, 8, 9, 0, 10, 1, 6, 12, 7, 2, 13, 3, 11]⟩)]
def path7_384 : List (Audit64.Path (Codec64.parse key7_384).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_384 : Quick64.row (Codec64.parse key7_384).rows (cert7_384.map Prod.fst) path7_384 = true := by decide
theorem pass7_384 : test key7_384 keys8 cert7_384 = true := by decide +kernel
theorem row7_384 : ready key7_384 keys8 := bundle _ _ cert7_384 path7_384 audit7_384 pass7_384
def key7_811 : Key := [1, 1, 0, 4, 0, 5, 0, 1, 8, 131, 1, 8, 131, 135, 0, 4, 6, 7, 0, 1, 12, 135, 136, 1, 12, 135, 136, 139, 0, 7, 12, 0, 6, 8, 15]
def cert7_811 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨489,[3, 7, 12, 10, 5, 6, 9, 2, 4, 11, 1, 8, 0],[12, 10, 7, 0, 8, 4, 5, 1, 11, 6, 3, 9, 2]⟩),
  (⟨0,1024,0,0,0⟩,⟨489,[3, 7, 12, 9, 5, 6, 10, 2, 4, 11, 1, 8, 0],[12, 10, 7, 0, 8, 4, 5, 1, 11, 3, 6, 9, 2]⟩),
  (⟨0,0,0,0,1⟩,⟨429,[12, 4, 8, 11, 9, 10, 0, 1, 13, 5, 6, 7, 3, 2],[6, 7, 13, 12, 1, 9, 10, 11, 2, 4, 5, 3, 0, 8]⟩)]
def path7_811 : List (Audit64.Path (Codec64.parse key7_811).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_811 : Quick64.row (Codec64.parse key7_811).rows (cert7_811.map Prod.fst) path7_811 = true := by decide
theorem pass7_811 : test key7_811 keys8 cert7_811 = true := by decide +kernel
theorem row7_811 : ready key7_811 keys8 := bundle _ _ cert7_811 path7_811 audit7_811 pass7_811
def key7_713 : Key := [1, 0, 1, 1, 1, 133, 0, 4, 5, 0, 5, 1, 5, 0, 6, 9, 0, 6, 11, 12, 0, 7, 10, 0, 8, 10, 14]
def cert7_713 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1198,[7, 2, 9, 12, 6, 8, 10, 11, 1, 0, 5, 3, 4],[9, 8, 1, 11, 12, 10, 4, 0, 5, 2, 6, 7, 3]⟩)]
def path7_713 : List (Audit64.Path (Codec64.parse key7_713).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_713 : Quick64.row (Codec64.parse key7_713).rows (cert7_713.map Prod.fst) path7_713 = true := by decide
theorem pass7_713 : test key7_713 keys8 cert7_713 = true := by decide +kernel
theorem row7_713 : ready key7_713 keys8 := bundle _ _ cert7_713 path7_713 audit7_713 pass7_713
def key7_421 : Key := [0, 1, 0, 1, 0, 6, 7, 1, 131, 1, 4, 0, 4, 7, 0, 4, 5, 6, 0, 6, 8, 0, 9, 11, 13]
def cert7_421 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨441,[0, 7, 4, 9, 8, 5, 3, 10, 1, 6, 11, 2],[0, 8, 11, 6, 2, 5, 9, 1, 4, 3, 7, 10]⟩)]
def path7_421 : List (Audit64.Path (Codec64.parse key7_421).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_421 : Quick64.row (Codec64.parse key7_421).rows (cert7_421.map Prod.fst) path7_421 = true := by decide
theorem pass7_421 : test key7_421 keys8 cert7_421 = true := by decide +kernel
theorem row7_421 : ready key7_421 keys8 := bundle _ _ cert7_421 path7_421 audit7_421 pass7_421
def key7_142 : Key := [0, 0, 1, 0, 6, 0, 5, 6, 0, 4, 7, 1, 4, 132, 1, 4, 132, 136, 1, 1, 5, 0, 5, 7, 1, 14, 132, 136, 137, 138, 0, 8, 9, 12]
def cert7_142 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨512,[2, 4, 3, 9, 5, 13, 12, 8, 11, 1, 10, 6, 7, 0],[13, 9, 0, 2, 1, 4, 11, 12, 7, 3, 10, 8, 6, 5]⟩)]
def path7_142 : List (Audit64.Path (Codec64.parse key7_142).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_142 : Quick64.row (Codec64.parse key7_142).rows (cert7_142.map Prod.fst) path7_142 = true := by decide
theorem pass7_142 : test key7_142 keys8 cert7_142 = true := by decide +kernel
theorem row7_142 : ready key7_142 keys8 := bundle _ _ cert7_142 path7_142 audit7_142 pass7_142
def key7_547 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 4, 131, 132, 133, 0, 6, 0, 5, 9, 1, 4, 0, 9, 10, 0, 0, 4, 8, 13, 0, 7, 12, 13, 1, 13, 133]
def cert7_547 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨677,[9, 11, 12, 10, 7, 13, 3, 1, 2, 5, 6, 0, 4, 8],[11, 7, 8, 6, 12, 9, 10, 4, 13, 0, 3, 1, 2, 5]⟩)]
def path7_547 : List (Audit64.Path (Codec64.parse key7_547).rows) := [⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_547 : Quick64.row (Codec64.parse key7_547).rows (cert7_547.map Prod.fst) path7_547 = true := by decide
theorem pass7_547 : test key7_547 keys8 cert7_547 = true := by decide +kernel
theorem row7_547 : ready key7_547 keys8 := bundle _ _ cert7_547 path7_547 audit7_547 pass7_547
def key7_131 : Key := [0, 0, 1, 0, 5, 1, 7, 132, 1, 4, 132, 134, 1, 4, 132, 134, 135, 0, 5, 0, 11, 1, 5, 1, 12, 132, 134, 135, 136, 1, 7, 12, 132, 134, 135, 136, 140, 0, 6, 11, 0, 4, 8, 16]
def cert7_131 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1007,[4, 5, 6, 11, 10, 7, 8, 3, 14, 2, 1, 12, 13, 9, 0],[14, 10, 9, 7, 0, 1, 2, 5, 6, 13, 4, 3, 11, 12, 8]⟩)]
def path7_131 : List (Audit64.Path (Codec64.parse key7_131).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_131 : Quick64.row (Codec64.parse key7_131).rows (cert7_131.map Prod.fst) path7_131 = true := by decide
theorem pass7_131 : test key7_131 keys8 cert7_131 = true := by decide +kernel
theorem row7_131 : ready key7_131 keys8 := bundle _ _ cert7_131 path7_131 audit7_131 pass7_131
def key7_561 : Key := [0, 1, 4, 0, 0, 4, 6, 0, 0, 8, 1, 8, 131, 1, 6, 131, 136, 1, 7, 0, 4, 8, 9, 0, 5, 6, 9]
def cert7_561 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨266,[3, 10, 6, 2, 1, 11, 5, 0, 8, 7, 4, 9],[7, 4, 3, 0, 10, 6, 2, 9, 8, 11, 1, 5]⟩)]
def path7_561 : List (Audit64.Path (Codec64.parse key7_561).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_561 : Quick64.row (Codec64.parse key7_561).rows (cert7_561.map Prod.fst) path7_561 = true := by decide
theorem pass7_561 : test key7_561 keys8 cert7_561 = true := by decide +kernel
theorem row7_561 : ready key7_561 keys8 := bundle _ _ cert7_561 path7_561 audit7_561 pass7_561
def key7_880 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 8, 12, 0, 7, 12, 0, 6, 13, 14, 0, 5, 13, 15]
def cert7_880 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨332,[7, 9, 3, 4, 6, 5, 10, 11, 12, 13, 8, 14, 1, 2, 0],[14, 12, 13, 2, 3, 5, 4, 0, 10, 1, 6, 7, 8, 9, 11]⟩)]
def path7_880 : List (Audit64.Path (Codec64.parse key7_880).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_880 : Quick64.row (Codec64.parse key7_880).rows (cert7_880.map Prod.fst) path7_880 = true := by decide
theorem pass7_880 : test key7_880 keys8 cert7_880 = true := by decide +kernel
theorem row7_880 : ready key7_880 keys8 := bundle _ _ cert7_880 path7_880 audit7_880 pass7_880
end Joined64
