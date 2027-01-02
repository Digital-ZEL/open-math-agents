import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_303 : Key := [0, 0, 4, 0, 4, 5, 1, 1, 1, 1, 135, 0, 8, 0, 7, 11, 0, 11, 12, 1, 5, 135, 136, 1, 4, 135, 136, 140, 1, 6, 135, 136, 140, 141, 0, 9, 10, 13]
def cert7_303 : List (Raw64.Move × Ticket) := [
  (⟨4,3072,8,0,0⟩,⟨1790,[10, 11, 3, 4, 12, 9, 0, 1, 7, 13, 5, 6, 8, 2],[6, 7, 13, 2, 3, 10, 11, 8, 12, 5, 0, 1, 4, 9]⟩),
  (⟨4,5120,8,0,0⟩,⟨1789,[10, 12, 3, 4, 11, 9, 1, 2, 7, 13, 5, 6, 8, 0],[13, 6, 7, 2, 3, 10, 11, 8, 12, 5, 0, 4, 1, 9]⟩),
  (⟨4,6144,8,0,0⟩,⟨1789,[11, 12, 3, 4, 10, 9, 0, 2, 7, 13, 5, 6, 8, 1],[6, 13, 7, 2, 3, 10, 11, 8, 12, 5, 4, 0, 1, 9]⟩),
  (⟨4,1056,8,0,0⟩,⟨1865,[11, 12, 6, 3, 8, 7, 10, 13, 9, 4, 0, 2, 5, 1],[10, 13, 11, 3, 9, 12, 2, 5, 4, 8, 6, 0, 1, 7]⟩),
  (⟨4,2080,8,0,0⟩,⟨1865,[10, 12, 6, 3, 8, 7, 11, 13, 9, 4, 1, 2, 5, 0],[13, 10, 11, 3, 9, 12, 2, 5, 4, 8, 0, 6, 1, 7]⟩),
  (⟨4,4128,8,0,0⟩,⟨1866,[10, 11, 6, 3, 8, 7, 12, 13, 9, 4, 0, 1, 5, 2],[10, 11, 13, 3, 9, 12, 2, 5, 4, 8, 0, 1, 6, 7]⟩),
  (⟨4,1088,8,0,0⟩,⟨1865,[11, 12, 5, 3, 8, 7, 10, 13, 9, 4, 0, 2, 6, 1],[10, 13, 11, 3, 9, 2, 12, 5, 4, 8, 6, 0, 1, 7]⟩),
  (⟨4,2112,8,0,0⟩,⟨1865,[10, 12, 5, 3, 8, 7, 11, 13, 9, 4, 1, 2, 6, 0],[13, 10, 11, 3, 9, 2, 12, 5, 4, 8, 0, 6, 1, 7]⟩),
  (⟨4,4160,8,0,0⟩,⟨1866,[10, 11, 5, 3, 8, 7, 12, 13, 9, 4, 0, 1, 6, 2],[10, 11, 13, 3, 9, 2, 12, 5, 4, 8, 0, 1, 6, 7]⟩),
  (⟨3,3072,0,0,0⟩,⟨550,[2, 0, 1, 12, 10, 11, 7, 4, 5, 6, 8, 9, 3, 13],[1, 2, 0, 12, 7, 8, 9, 6, 10, 11, 4, 5, 3, 13]⟩),
  (⟨3,5120,0,0,0⟩,⟨549,[0, 1, 2, 11, 10, 12, 7, 4, 5, 6, 8, 9, 3, 13],[0, 1, 2, 12, 7, 8, 9, 6, 10, 11, 4, 3, 5, 13]⟩),
  (⟨3,6144,0,0,0⟩,⟨549,[1, 0, 2, 10, 11, 12, 7, 4, 5, 6, 8, 9, 3, 13],[1, 0, 2, 12, 7, 8, 9, 6, 10, 11, 3, 4, 5, 13]⟩),
  (⟨3,1056,0,0,0⟩,⟨1650,[11, 12, 7, 3, 5, 6, 9, 1, 4, 10, 13, 8, 0, 2],[12, 7, 13, 3, 8, 4, 5, 2, 11, 6, 9, 0, 1, 10]⟩),
  (⟨3,2080,0,0,0⟩,⟨1650,[10, 12, 7, 3, 5, 6, 9, 0, 4, 11, 13, 8, 1, 2],[7, 12, 13, 3, 8, 4, 5, 2, 11, 6, 0, 9, 1, 10]⟩),
  (⟨3,4128,0,0,0⟩,⟨1651,[10, 11, 7, 3, 5, 6, 9, 2, 4, 12, 13, 8, 0, 1],[12, 13, 7, 3, 8, 4, 5, 2, 11, 6, 0, 1, 9, 10]⟩),
  (⟨3,1088,0,0,0⟩,⟨1650,[11, 12, 7, 3, 6, 5, 9, 1, 4, 10, 13, 8, 0, 2],[12, 7, 13, 3, 8, 5, 4, 2, 11, 6, 9, 0, 1, 10]⟩),
  (⟨3,2112,0,0,0⟩,⟨1650,[10, 12, 7, 3, 6, 5, 9, 0, 4, 11, 13, 8, 1, 2],[7, 12, 13, 3, 8, 5, 4, 2, 11, 6, 0, 9, 1, 10]⟩),
  (⟨3,4160,0,0,0⟩,⟨1651,[10, 11, 7, 3, 6, 5, 9, 2, 4, 12, 13, 8, 0, 1],[12, 13, 7, 3, 8, 5, 4, 2, 11, 6, 0, 1, 9, 10]⟩),
  (⟨4,1024,8,0,1⟩,⟨134,[13, 1, 9, 11, 12, 10, 3, 14, 7, 5, 6, 0, 2, 8, 4],[11, 1, 12, 6, 14, 9, 10, 8, 13, 2, 5, 3, 4, 0, 7]⟩),
  (⟨4,2048,8,0,1⟩,⟨134,[13, 0, 9, 10, 12, 11, 3, 14, 7, 5, 6, 1, 2, 8, 4],[1, 11, 12, 6, 14, 9, 10, 8, 13, 2, 3, 5, 4, 0, 7]⟩),
  (⟨4,4096,8,0,1⟩,⟨135,[13, 2, 9, 10, 11, 12, 3, 14, 7, 5, 6, 0, 1, 8, 4],[11, 12, 1, 6, 14, 9, 10, 8, 13, 2, 3, 4, 5, 0, 7]⟩),
  (⟨4,32,8,0,1⟩,⟨1613,[14, 10, 11, 12, 5, 6, 0, 1, 2, 4, 8, 9, 7, 3, 13],[6, 7, 8, 13, 9, 4, 5, 12, 10, 11, 1, 2, 3, 14, 0]⟩),
  (⟨4,64,8,0,1⟩,⟨1613,[14, 10, 11, 12, 6, 5, 0, 1, 2, 4, 8, 9, 7, 3, 13],[6, 7, 8, 13, 9, 5, 4, 12, 10, 11, 1, 2, 3, 14, 0]⟩),
  (⟨3,1024,0,0,1⟩,⟨1742,[11, 12, 14, 0, 2, 3, 5, 6, 7, 8, 13, 1, 4, 9, 10],[3, 11, 4, 5, 12, 6, 7, 8, 9, 13, 14, 0, 1, 10, 2]⟩),
  (⟨3,2048,0,0,1⟩,⟨1742,[10, 12, 14, 1, 2, 3, 5, 6, 7, 8, 13, 0, 4, 9, 11],[11, 3, 4, 5, 12, 6, 7, 8, 9, 13, 0, 14, 1, 10, 2]⟩),
  (⟨3,4096,0,0,1⟩,⟨1745,[10, 11, 14, 0, 1, 3, 5, 6, 7, 8, 13, 2, 4, 9, 12],[3, 4, 11, 5, 12, 6, 7, 8, 9, 13, 0, 1, 14, 10, 2]⟩),
  (⟨3,32,0,0,1⟩,⟨611,[8, 9, 4, 5, 7, 14, 13, 0, 1, 2, 3, 10, 11, 12, 6],[7, 8, 9, 10, 2, 3, 14, 4, 0, 1, 11, 12, 13, 6, 5]⟩),
  (⟨3,64,0,0,1⟩,⟨611,[8, 9, 4, 6, 7, 14, 13, 0, 1, 2, 3, 10, 11, 12, 5],[7, 8, 9, 10, 2, 14, 3, 4, 0, 1, 11, 12, 13, 6, 5]⟩),
  (⟨14,7168,7288,1,0⟩,⟨447,[7, 8, 0, 1, 2, 9, 13, 5, 6, 14, 10, 11, 12, 3, 4],[2, 3, 4, 13, 14, 7, 8, 0, 1, 5, 10, 11, 12, 6, 9]⟩),
  (⟨14,6208,7288,1,0⟩,⟨1769,[11, 12, 10, 7, 8, 14, 5, 13, 1, 9, 0, 2, 6, 3, 4],[10, 8, 11, 13, 14, 6, 12, 3, 4, 9, 2, 0, 1, 7, 5]⟩),
  (⟨14,5184,7288,1,0⟩,⟨1769,[10, 12, 11, 7, 8, 14, 5, 13, 0, 9, 1, 2, 6, 3, 4],[8, 10, 11, 13, 14, 6, 12, 3, 4, 9, 0, 2, 1, 7, 5]⟩),
  (⟨14,3136,7288,1,0⟩,⟨1771,[10, 11, 12, 7, 8, 14, 5, 13, 2, 9, 0, 1, 6, 3, 4],[10, 11, 8, 13, 14, 6, 12, 3, 4, 9, 0, 1, 2, 7, 5]⟩),
  (⟨14,6176,7288,1,0⟩,⟨1769,[11, 12, 10, 7, 8, 14, 6, 13, 1, 9, 0, 2, 5, 3, 4],[10, 8, 11, 13, 14, 12, 6, 3, 4, 9, 2, 0, 1, 7, 5]⟩),
  (⟨14,5152,7288,1,0⟩,⟨1769,[10, 12, 11, 7, 8, 14, 6, 13, 0, 9, 1, 2, 5, 3, 4],[8, 10, 11, 13, 14, 12, 6, 3, 4, 9, 0, 2, 1, 7, 5]⟩),
  (⟨14,3104,7288,1,0⟩,⟨1771,[10, 11, 12, 7, 8, 14, 6, 13, 2, 9, 0, 1, 5, 3, 4],[10, 11, 8, 13, 14, 12, 6, 3, 4, 9, 0, 1, 2, 7, 5]⟩),
  (⟨14,6160,7288,1,0⟩,⟨1073,[14, 11, 12, 5, 6, 13, 1, 7, 4, 3, 10, 9, 0, 2, 8],[12, 6, 13, 9, 8, 3, 4, 7, 14, 11, 10, 1, 2, 5, 0]⟩),
  (⟨14,5136,7288,1,0⟩,⟨1073,[14, 10, 12, 5, 6, 13, 0, 7, 4, 3, 11, 9, 1, 2, 8],[6, 12, 13, 9, 8, 3, 4, 7, 14, 11, 1, 10, 2, 5, 0]⟩),
  (⟨14,3088,7288,1,0⟩,⟨1074,[14, 10, 11, 5, 6, 13, 2, 7, 4, 3, 12, 9, 0, 1, 8],[12, 13, 6, 9, 8, 3, 4, 7, 14, 11, 1, 2, 10, 5, 0]⟩),
  (⟨14,4176,7288,1,0⟩,⟨1171,[12, 8, 2, 9, 13, 14, 10, 11, 5, 0, 1, 6, 4, 3, 7],[9, 10, 2, 13, 12, 8, 11, 14, 1, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2128,7288,1,0⟩,⟨1170,[11, 8, 0, 9, 13, 14, 10, 12, 5, 1, 2, 6, 4, 3, 7],[2, 9, 10, 13, 12, 8, 11, 14, 1, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1104,7288,1,0⟩,⟨1170,[10, 8, 1, 9, 13, 14, 11, 12, 5, 0, 2, 6, 4, 3, 7],[9, 2, 10, 13, 12, 8, 11, 14, 1, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4144,7288,1,0⟩,⟨1171,[12, 8, 2, 9, 13, 14, 10, 11, 6, 0, 1, 5, 4, 3, 7],[9, 10, 2, 13, 12, 11, 8, 14, 1, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2096,7288,1,0⟩,⟨1170,[11, 8, 0, 9, 13, 14, 10, 12, 6, 1, 2, 5, 4, 3, 7],[2, 9, 10, 13, 12, 11, 8, 14, 1, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1072,7288,1,0⟩,⟨1170,[10, 8, 1, 9, 13, 14, 11, 12, 6, 0, 2, 5, 4, 3, 7],[9, 2, 10, 13, 12, 11, 8, 14, 1, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,6152,7288,1,0⟩,⟨1073,[14, 11, 12, 5, 6, 13, 1, 8, 3, 4, 10, 9, 0, 2, 7],[12, 6, 13, 8, 9, 3, 4, 14, 7, 11, 10, 1, 2, 5, 0]⟩),
  (⟨14,5128,7288,1,0⟩,⟨1073,[14, 10, 12, 5, 6, 13, 0, 8, 3, 4, 11, 9, 1, 2, 7],[6, 12, 13, 8, 9, 3, 4, 14, 7, 11, 1, 10, 2, 5, 0]⟩),
  (⟨14,3080,7288,1,0⟩,⟨1074,[14, 10, 11, 5, 6, 13, 2, 8, 3, 4, 12, 9, 0, 1, 7],[12, 13, 6, 8, 9, 3, 4, 14, 7, 11, 1, 2, 10, 5, 0]⟩),
  (⟨14,4168,7288,1,0⟩,⟨1171,[12, 7, 2, 9, 13, 14, 10, 11, 5, 0, 1, 6, 3, 4, 8],[9, 10, 2, 12, 13, 8, 11, 1, 14, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2120,7288,1,0⟩,⟨1170,[11, 7, 0, 9, 13, 14, 10, 12, 5, 1, 2, 6, 3, 4, 8],[2, 9, 10, 12, 13, 8, 11, 1, 14, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1096,7288,1,0⟩,⟨1170,[10, 7, 1, 9, 13, 14, 11, 12, 5, 0, 2, 6, 3, 4, 8],[9, 2, 10, 12, 13, 8, 11, 1, 14, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4136,7288,1,0⟩,⟨1171,[12, 7, 2, 9, 13, 14, 10, 11, 6, 0, 1, 5, 3, 4, 8],[9, 10, 2, 12, 13, 11, 8, 1, 14, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2088,7288,1,0⟩,⟨1170,[11, 7, 0, 9, 13, 14, 10, 12, 6, 1, 2, 5, 3, 4, 8],[2, 9, 10, 12, 13, 11, 8, 1, 14, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1064,7288,1,0⟩,⟨1170,[10, 7, 1, 9, 13, 14, 11, 12, 6, 0, 2, 5, 3, 4, 8],[9, 2, 10, 12, 13, 11, 8, 1, 14, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4120,7288,1,0⟩,⟨921,[14, 10, 11, 2, 13, 7, 8, 9, 5, 6, 12, 0, 1, 3, 4],[11, 12, 3, 13, 14, 8, 9, 5, 6, 7, 1, 2, 10, 4, 0]⟩),
  (⟨14,2072,7288,1,0⟩,⟨919,[14, 10, 12, 0, 13, 7, 8, 9, 5, 6, 11, 1, 2, 3, 4],[3, 11, 12, 13, 14, 8, 9, 5, 6, 7, 1, 10, 2, 4, 0]⟩),
  (⟨14,1048,7288,1,0⟩,⟨919,[14, 11, 12, 1, 13, 7, 8, 9, 5, 6, 10, 0, 2, 3, 4],[11, 3, 12, 13, 14, 8, 9, 5, 6, 7, 10, 1, 2, 4, 0]⟩),
  (⟨14,88,7288,1,0⟩,⟨453,[7, 8, 0, 1, 2, 6, 10, 11, 12, 14, 9, 13, 5, 3, 4],[2, 3, 4, 13, 14, 12, 5, 0, 1, 10, 6, 7, 8, 11, 9]⟩),
  (⟨14,56,7288,1,0⟩,⟨453,[7, 8, 0, 1, 2, 5, 10, 11, 12, 14, 9, 13, 6, 3, 4],[2, 3, 4, 13, 14, 5, 12, 0, 1, 10, 6, 7, 8, 11, 9]⟩)]
def path7_303 : List (Audit64.Path (Codec64.parse key7_303).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨13,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_303 : Quick64.row (Codec64.parse key7_303).rows (cert7_303.map Prod.fst) path7_303 = true := by decide
theorem pass7_303 : test key7_303 keys8 cert7_303 = true := by decide +kernel
theorem row7_303 : ready key7_303 keys8 := bundle _ _ cert7_303 path7_303 audit7_303 pass7_303
def key7_76 : Key := [0, 0, 0, 5, 0, 4, 1, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 4, 1, 4, 1, 7, 134, 135, 136, 137, 0, 5, 10, 11, 0, 6, 8, 9, 0, 5, 6, 7]
def cert7_76 : List (Raw64.Move × Ticket) := [
  (⟨8,512,240,0,1⟩,⟨350,[13, 0, 4, 5, 6, 7, 8, 1, 2, 9, 10, 14, 11, 12, 3],[1, 7, 8, 14, 2, 3, 4, 5, 6, 9, 10, 12, 13, 0, 11]⟩)]
def path7_76 : List (Audit64.Path (Codec64.parse key7_76).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨12,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_76 : Quick64.row (Codec64.parse key7_76).rows (cert7_76.map Prod.fst) path7_76 = true := by decide
theorem pass7_76 : test key7_76 keys8 cert7_76 = true := by decide +kernel
theorem row7_76 : ready key7_76 keys8 := bundle _ _ cert7_76 path7_76 audit7_76 pass7_76
def key7_921 : Key := [1, 1, 130, 0, 4, 0, 0, 7, 1, 1, 0, 7, 9, 1, 0, 6, 11, 12, 0, 7, 8, 10, 0, 5, 6, 8]
def cert7_921 : List (Raw64.Move × Ticket) := [
  (⟨1,32,1,0,1⟩,⟨1549,[6, 5, 1, 2, 11, 12, 10, 0, 8, 3, 9, 4, 7],[7, 2, 3, 9, 11, 1, 0, 12, 8, 10, 6, 4, 5]⟩),
  (⟨6,0,355,0,2⟩,⟨1490,[12, 13, 2, 9, 6, 3, 4, 0, 8, 7, 11, 10, 1, 5],[7, 12, 2, 5, 6, 13, 4, 9, 8, 3, 11, 10, 0, 1]⟩),
  (⟨5,0,355,0,2⟩,⟨868,[10, 12, 13, 5, 7, 1, 11, 2, 8, 0, 6, 4, 9, 3],[9, 5, 7, 13, 11, 3, 10, 4, 8, 12, 0, 6, 1, 2]⟩),
  (⟨1,0,355,0,2⟩,⟨868,[10, 12, 13, 1, 11, 5, 7, 9, 0, 8, 6, 3, 2, 4],[8, 3, 12, 11, 13, 5, 10, 6, 9, 7, 0, 4, 1, 2]⟩),
  (⟨0,0,355,0,2⟩,⟨1338,[5, 9, 1, 11, 0, 3, 6, 12, 13, 10, 7, 4, 2, 8],[4, 2, 12, 5, 11, 0, 6, 10, 13, 1, 9, 3, 7, 8]⟩),
  (⟨12,288,355,1,1⟩,⟨1332,[0, 9, 5, 3, 6, 12, 13, 11, 7, 4, 10, 8, 1, 2],[0, 12, 13, 3, 9, 2, 4, 8, 11, 1, 10, 7, 5, 6]⟩),
  (⟨12,96,355,1,1⟩,⟨866,[3, 13, 5, 7, 6, 8, 1, 10, 12, 0, 2, 9, 11, 4],[9, 6, 10, 0, 13, 2, 4, 3, 5, 11, 7, 12, 8, 1]⟩),
  (⟨12,66,355,1,1⟩,⟨866,[4, 13, 1, 11, 6, 0, 5, 10, 12, 8, 9, 2, 7, 3],[5, 2, 11, 13, 0, 6, 4, 12, 9, 10, 7, 3, 8, 1]⟩),
  (⟨12,257,355,1,1⟩,⟨658,[2, 9, 1, 5, 0, 8, 13, 6, 10, 7, 11, 3, 4, 12],[4, 2, 0, 11, 12, 3, 7, 9, 5, 1, 8, 10, 13, 6]⟩),
  (⟨12,3,355,1,1⟩,⟨1332,[8, 2, 1, 4, 6, 12, 13, 7, 11, 3, 10, 0, 5, 9],[11, 2, 1, 9, 3, 12, 4, 7, 0, 13, 10, 8, 5, 6]⟩),
  (⟨8,0,355,0,2⟩,⟨1338,[1, 2, 5, 7, 8, 4, 6, 12, 13, 10, 11, 3, 9, 0],[13, 0, 1, 11, 5, 2, 6, 3, 4, 12, 9, 10, 7, 8]⟩),
  (⟨12,256,355,1,2⟩,⟨811,[9, 0, 7, 1, 13, 14, 12, 11, 10, 8, 6, 4, 3, 5, 2],[1, 3, 14, 12, 11, 13, 10, 2, 9, 0, 8, 7, 6, 4, 5]⟩),
  (⟨12,64,355,1,2⟩,⟨35,[10, 12, 2, 9, 3, 4, 7, 11, 6, 13, 14, 0, 8, 1, 5],[11, 13, 2, 4, 5, 14, 8, 6, 12, 3, 0, 7, 1, 9, 10]⟩),
  (⟨12,32,355,1,2⟩,⟨1252,[8, 3, 7, 1, 11, 13, 14, 2, 0, 4, 6, 12, 9, 10, 5],[8, 3, 7, 1, 9, 14, 10, 2, 0, 12, 13, 4, 11, 5, 6]⟩),
  (⟨12,2,355,1,2⟩,⟨1252,[0, 4, 11, 5, 7, 13, 14, 9, 8, 3, 6, 12, 2, 10, 1],[0, 14, 12, 9, 1, 3, 10, 4, 8, 7, 13, 2, 11, 5, 6]⟩),
  (⟨12,1,355,1,2⟩,⟨811,[2, 8, 11, 5, 13, 14, 12, 7, 10, 0, 6, 3, 4, 1, 9],[9, 13, 0, 11, 12, 3, 10, 7, 1, 14, 8, 2, 6, 4, 5]⟩)]
def path7_921 : List (Audit64.Path (Codec64.parse key7_921).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_921 : Quick64.row (Codec64.parse key7_921).rows (cert7_921.map Prod.fst) path7_921 = true := by decide
theorem pass7_921 : test key7_921 keys8 cert7_921 = true := by decide +kernel
theorem row7_921 : ready key7_921 keys8 := bundle _ _ cert7_921 path7_921 audit7_921 pass7_921
def key7_482 : Key := [0, 1, 1, 0, 4, 0, 4, 7, 0, 1, 131, 132, 0, 9, 0, 6, 10, 11, 0, 4, 5, 9, 1, 8, 131, 136, 1, 7, 131, 136, 140, 1, 9, 11]
def cert7_482 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1229,[13, 0, 3, 4, 12, 7, 2, 1, 6, 9, 8, 5, 10, 11],[1, 7, 6, 2, 3, 11, 8, 5, 10, 9, 12, 13, 4, 0]⟩)]
def path7_482 : List (Audit64.Path (Codec64.parse key7_482).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_482 : Quick64.row (Codec64.parse key7_482).rows (cert7_482.map Prod.fst) path7_482 = true := by decide
theorem pass7_482 : test key7_482 keys8 cert7_482 = true := by decide +kernel
theorem row7_482 : ready key7_482 keys8 := bundle _ _ cert7_482 path7_482 audit7_482 pass7_482
def key7_900 : Key := [1, 1, 130, 0, 0, 6, 1, 6, 0, 6, 8, 1, 1, 0, 7, 0, 9, 12, 0, 7, 10, 11, 1, 12, 0, 4, 5, 13]
def cert7_900 : List (Raw64.Move × Ticket) := [
  (⟨4,2048,0,0,0⟩,⟨1546,[6, 7, 10, 8, 0, 1, 5, 2, 11, 4, 9, 3, 12],[4, 5, 7, 11, 9, 6, 0, 1, 3, 10, 2, 8, 12]⟩),
  (⟨4,0,0,0,1⟩,⟨286,[2, 10, 13, 11, 9, 5, 3, 8, 4, 12, 6, 7, 0, 1],[12, 13, 0, 6, 8, 5, 10, 11, 7, 4, 1, 3, 9, 2]⟩)]
def path7_900 : List (Audit64.Path (Codec64.parse key7_900).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_900 : Quick64.row (Codec64.parse key7_900).rows (cert7_900.map Prod.fst) path7_900 = true := by decide
theorem pass7_900 : test key7_900 keys8 cert7_900 = true := by decide +kernel
theorem row7_900 : ready key7_900 keys8 := bundle _ _ cert7_900 path7_900 audit7_900 pass7_900
def key7_820 : Key := [1, 1, 1, 0, 0, 5, 7, 0, 7, 1, 132, 0, 10, 1, 9, 130, 132, 136, 0, 4, 7, 0, 6, 11, 13, 0, 9, 11, 1, 8, 15, 138]
def cert7_820 : List (Raw64.Move × Ticket) := [
  (⟨12,1,0,0,0⟩,⟨1321,[1, 7, 6, 11, 8, 4, 9, 12, 2, 5, 3, 10, 0],[12, 0, 8, 10, 5, 9, 2, 1, 4, 6, 11, 3, 7]⟩),
  (⟨12,0,0,0,1⟩,⟨310,[7, 4, 13, 1, 12, 10, 8, 6, 0, 9, 2, 5, 11, 3],[8, 3, 10, 13, 1, 11, 7, 0, 6, 9, 5, 12, 4, 2]⟩)]
def path7_820 : List (Audit64.Path (Codec64.parse key7_820).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_820 : Quick64.row (Codec64.parse key7_820).rows (cert7_820.map Prod.fst) path7_820 = true := by decide
theorem pass7_820 : test key7_820 keys8 cert7_820 = true := by decide +kernel
theorem row7_820 : ready key7_820 keys8 := bundle _ _ cert7_820 path7_820 audit7_820 pass7_820
def key7_557 : Key := [0, 1, 4, 0, 0, 0, 4, 7, 1, 4, 1, 6, 1, 6, 0, 7, 1, 12, 135, 1, 135, 139, 0, 6, 7, 8, 0, 9, 12, 14]
def cert7_557 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1337,[9, 4, 10, 3, 1, 5, 2, 0, 13, 11, 8, 6, 7, 12],[7, 4, 6, 3, 1, 5, 11, 12, 10, 0, 2, 9, 13, 8]⟩)]
def path7_557 : List (Audit64.Path (Codec64.parse key7_557).rows) := [⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_557 : Quick64.row (Codec64.parse key7_557).rows (cert7_557.map Prod.fst) path7_557 = true := by decide
theorem pass7_557 : test key7_557 keys8 cert7_557 = true := by decide +kernel
theorem row7_557 : ready key7_557 keys8 := bundle _ _ cert7_557 path7_557 audit7_557 pass7_557
def key7_227 : Key := [0, 0, 1, 5, 1, 132, 0, 7, 1, 5, 132, 0, 4, 0, 5, 8, 10, 0, 4, 7, 1, 10, 132, 133, 135, 0, 4, 8, 1, 14, 132, 133, 135, 139, 1, 12]
def cert7_227 : List (Raw64.Move × Ticket) := [
  (⟨3,4096,0,0,0⟩,⟨1017,[10, 11, 1, 6, 3, 7, 4, 0, 8, 12, 9, 2, 5],[7, 2, 11, 4, 6, 12, 3, 5, 8, 10, 0, 1, 9]⟩),
  (⟨3,0,0,0,1⟩,⟨403,[7, 1, 3, 10, 8, 9, 2, 5, 0, 12, 6, 13, 11, 4],[8, 1, 6, 2, 13, 7, 10, 0, 4, 5, 3, 12, 9, 11]⟩)]
def path7_227 : List (Audit64.Path (Codec64.parse key7_227).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_227 : Quick64.row (Codec64.parse key7_227).rows (cert7_227.map Prod.fst) path7_227 = true := by decide
theorem pass7_227 : test key7_227 keys8 cert7_227 = true := by decide +kernel
theorem row7_227 : ready key7_227 keys8 := bundle _ _ cert7_227 path7_227 audit7_227 pass7_227
def key7_702 : Key := [1, 0, 1, 0, 4, 5, 6, 0, 1, 0, 8, 0, 4, 8, 9, 1, 130, 135, 1, 130, 135, 138, 1, 5, 130, 135, 138, 139, 0, 5, 8, 10, 0, 10, 12, 13]
def cert7_702 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1468,[2, 13, 1, 7, 8, 9, 6, 0, 3, 4, 11, 5, 10, 12],[7, 2, 0, 8, 9, 11, 6, 3, 4, 5, 12, 10, 13, 1]⟩)]
def path7_702 : List (Audit64.Path (Codec64.parse key7_702).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_702 : Quick64.row (Codec64.parse key7_702).rows (cert7_702.map Prod.fst) path7_702 = true := by decide
theorem pass7_702 : test key7_702 keys8 cert7_702 = true := by decide +kernel
theorem row7_702 : ready key7_702 keys8 := bundle _ _ cert7_702 path7_702 audit7_702 pass7_702
def key7_232 : Key := [0, 0, 4, 0, 0, 0, 5, 1, 4, 7, 1, 4, 6, 135, 1, 5, 1, 135, 136, 1, 135, 136, 138, 1, 7, 135, 136, 138, 139, 1, 6, 135, 136, 138, 139, 140, 0, 6, 7, 8, 0, 8, 12, 13]
def cert7_232 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨359,[2, 1, 11, 4, 12, 7, 6, 13, 5, 14, 3, 0, 8, 9, 10],[11, 1, 0, 10, 3, 8, 6, 5, 12, 13, 14, 2, 4, 7, 9]⟩)]
def path7_232 : List (Audit64.Path (Codec64.parse key7_232).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_232 : Quick64.row (Codec64.parse key7_232).rows (cert7_232.map Prod.fst) path7_232 = true := by decide
theorem pass7_232 : test key7_232 keys8 cert7_232 = true := by decide +kernel
theorem row7_232 : ready key7_232 keys8 := bundle _ _ cert7_232 path7_232 audit7_232 pass7_232
def key7_700 : Key := [1, 0, 1, 0, 4, 1, 130, 0, 7, 1, 5, 130, 134, 1, 5, 130, 134, 136, 1, 130, 134, 136, 137, 0, 4, 6, 1, 13, 130, 134, 136, 137, 138, 0, 5, 12, 0, 7, 9, 15, 0, 8, 9, 14]
def cert7_700 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨428,[12, 11, 0, 3, 10, 13, 2, 1, 14, 4, 8, 6, 7, 5, 9],[2, 7, 6, 3, 9, 13, 11, 12, 10, 14, 4, 1, 0, 5, 8]⟩)]
def path7_700 : List (Audit64.Path (Codec64.parse key7_700).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_700 : Quick64.row (Codec64.parse key7_700).rows (cert7_700.map Prod.fst) path7_700 = true := by decide
theorem pass7_700 : test key7_700 keys8 cert7_700 = true := by decide +kernel
theorem row7_700 : ready key7_700 keys8 := bundle _ _ cert7_700 path7_700 audit7_700 pass7_700
def key7_172 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 4, 7, 0, 5, 6, 10, 1, 4, 132, 133, 135, 1, 5, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_172 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨525,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_172 : List (Audit64.Path (Codec64.parse key7_172).rows) := []
theorem audit7_172 : Quick64.row (Codec64.parse key7_172).rows (cert7_172.map Prod.fst) path7_172 = true := by decide
theorem pass7_172 : test key7_172 keys8 cert7_172 = true := by decide +kernel
theorem row7_172 : ready key7_172 keys8 := bundle _ _ cert7_172 path7_172 audit7_172 pass7_172
end Joined64
