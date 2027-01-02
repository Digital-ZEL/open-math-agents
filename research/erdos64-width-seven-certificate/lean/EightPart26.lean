import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_302 : Key := [0, 0, 4, 0, 4, 5, 1, 1, 1, 1, 135, 0, 8, 0, 7, 11, 0, 11, 12, 1, 4, 135, 136, 1, 5, 135, 136, 140, 1, 6, 135, 136, 140, 141, 0, 9, 10, 13]
def cert7_302 : List (Raw64.Move × Ticket) := [
  (⟨4,3072,8,0,0⟩,⟨1789,[10, 11, 3, 4, 12, 9, 0, 1, 7, 13, 5, 6, 8, 2],[6, 7, 13, 2, 3, 10, 11, 8, 12, 5, 0, 1, 4, 9]⟩),
  (⟨4,5120,8,0,0⟩,⟨1789,[10, 12, 3, 4, 11, 9, 0, 2, 7, 13, 5, 6, 8, 1],[6, 13, 7, 2, 3, 10, 11, 8, 12, 5, 0, 4, 1, 9]⟩),
  (⟨4,6144,8,0,0⟩,⟨1789,[11, 12, 3, 4, 10, 9, 1, 2, 7, 13, 5, 6, 8, 0],[13, 6, 7, 2, 3, 10, 11, 8, 12, 5, 4, 0, 1, 9]⟩),
  (⟨4,1056,8,0,0⟩,⟨1865,[11, 12, 6, 3, 8, 7, 10, 13, 9, 4, 1, 2, 5, 0],[13, 10, 11, 3, 9, 12, 2, 5, 4, 8, 6, 0, 1, 7]⟩),
  (⟨4,2080,8,0,0⟩,⟨1865,[10, 12, 6, 3, 8, 7, 11, 13, 9, 4, 0, 2, 5, 1],[10, 13, 11, 3, 9, 12, 2, 5, 4, 8, 0, 6, 1, 7]⟩),
  (⟨4,4128,8,0,0⟩,⟨1865,[10, 11, 6, 3, 8, 7, 12, 13, 9, 4, 0, 1, 5, 2],[10, 11, 13, 3, 9, 12, 2, 5, 4, 8, 0, 1, 6, 7]⟩),
  (⟨4,1088,8,0,0⟩,⟨1865,[11, 12, 5, 3, 8, 7, 10, 13, 9, 4, 1, 2, 6, 0],[13, 10, 11, 3, 9, 2, 12, 5, 4, 8, 6, 0, 1, 7]⟩),
  (⟨4,2112,8,0,0⟩,⟨1865,[10, 12, 5, 3, 8, 7, 11, 13, 9, 4, 0, 2, 6, 1],[10, 13, 11, 3, 9, 2, 12, 5, 4, 8, 0, 6, 1, 7]⟩),
  (⟨4,4160,8,0,0⟩,⟨1865,[10, 11, 5, 3, 8, 7, 12, 13, 9, 4, 0, 1, 6, 2],[10, 11, 13, 3, 9, 2, 12, 5, 4, 8, 0, 1, 6, 7]⟩),
  (⟨3,3072,0,0,0⟩,⟨549,[2, 0, 1, 12, 10, 11, 7, 4, 5, 6, 8, 9, 3, 13],[1, 2, 0, 12, 7, 8, 9, 6, 10, 11, 4, 5, 3, 13]⟩),
  (⟨3,5120,0,0,0⟩,⟨549,[1, 0, 2, 11, 10, 12, 7, 4, 5, 6, 8, 9, 3, 13],[1, 0, 2, 12, 7, 8, 9, 6, 10, 11, 4, 3, 5, 13]⟩),
  (⟨3,6144,0,0,0⟩,⟨549,[0, 1, 2, 10, 11, 12, 7, 4, 5, 6, 8, 9, 3, 13],[0, 1, 2, 12, 7, 8, 9, 6, 10, 11, 3, 4, 5, 13]⟩),
  (⟨3,1056,0,0,0⟩,⟨1650,[11, 12, 7, 3, 5, 6, 9, 0, 4, 10, 13, 8, 1, 2],[7, 12, 13, 3, 8, 4, 5, 2, 11, 6, 9, 0, 1, 10]⟩),
  (⟨3,2080,0,0,0⟩,⟨1650,[10, 12, 7, 3, 5, 6, 9, 1, 4, 11, 13, 8, 0, 2],[12, 7, 13, 3, 8, 4, 5, 2, 11, 6, 0, 9, 1, 10]⟩),
  (⟨3,4128,0,0,0⟩,⟨1650,[10, 11, 7, 3, 5, 6, 9, 2, 4, 12, 13, 8, 0, 1],[12, 13, 7, 3, 8, 4, 5, 2, 11, 6, 0, 1, 9, 10]⟩),
  (⟨3,1088,0,0,0⟩,⟨1650,[11, 12, 7, 3, 6, 5, 9, 0, 4, 10, 13, 8, 1, 2],[7, 12, 13, 3, 8, 5, 4, 2, 11, 6, 9, 0, 1, 10]⟩),
  (⟨3,2112,0,0,0⟩,⟨1650,[10, 12, 7, 3, 6, 5, 9, 1, 4, 11, 13, 8, 0, 2],[12, 7, 13, 3, 8, 5, 4, 2, 11, 6, 0, 9, 1, 10]⟩),
  (⟨3,4160,0,0,0⟩,⟨1650,[10, 11, 7, 3, 6, 5, 9, 2, 4, 12, 13, 8, 0, 1],[12, 13, 7, 3, 8, 5, 4, 2, 11, 6, 0, 1, 9, 10]⟩),
  (⟨4,1024,8,0,1⟩,⟨134,[13, 0, 9, 11, 12, 10, 3, 14, 7, 5, 6, 1, 2, 8, 4],[1, 11, 12, 6, 14, 9, 10, 8, 13, 2, 5, 3, 4, 0, 7]⟩),
  (⟨4,2048,8,0,1⟩,⟨134,[13, 1, 9, 10, 12, 11, 3, 14, 7, 5, 6, 0, 2, 8, 4],[11, 1, 12, 6, 14, 9, 10, 8, 13, 2, 3, 5, 4, 0, 7]⟩),
  (⟨4,4096,8,0,1⟩,⟨134,[13, 2, 9, 10, 11, 12, 3, 14, 7, 5, 6, 0, 1, 8, 4],[11, 12, 1, 6, 14, 9, 10, 8, 13, 2, 3, 4, 5, 0, 7]⟩),
  (⟨4,32,8,0,1⟩,⟨1612,[14, 10, 11, 12, 5, 6, 0, 1, 2, 4, 8, 9, 7, 3, 13],[6, 7, 8, 13, 9, 4, 5, 12, 10, 11, 1, 2, 3, 14, 0]⟩),
  (⟨4,64,8,0,1⟩,⟨1612,[14, 10, 11, 12, 6, 5, 0, 1, 2, 4, 8, 9, 7, 3, 13],[6, 7, 8, 13, 9, 5, 4, 12, 10, 11, 1, 2, 3, 14, 0]⟩),
  (⟨3,1024,0,0,1⟩,⟨1742,[11, 12, 14, 1, 2, 3, 5, 6, 7, 8, 13, 0, 4, 9, 10],[11, 3, 4, 5, 12, 6, 7, 8, 9, 13, 14, 0, 1, 10, 2]⟩),
  (⟨3,2048,0,0,1⟩,⟨1742,[10, 12, 14, 0, 2, 3, 5, 6, 7, 8, 13, 1, 4, 9, 11],[3, 11, 4, 5, 12, 6, 7, 8, 9, 13, 0, 14, 1, 10, 2]⟩),
  (⟨3,4096,0,0,1⟩,⟨1742,[10, 11, 14, 0, 1, 3, 5, 6, 7, 8, 13, 2, 4, 9, 12],[3, 4, 11, 5, 12, 6, 7, 8, 9, 13, 0, 1, 14, 10, 2]⟩),
  (⟨3,32,0,0,1⟩,⟨610,[8, 9, 4, 5, 7, 14, 13, 0, 1, 2, 3, 10, 11, 12, 6],[7, 8, 9, 10, 2, 3, 14, 4, 0, 1, 11, 12, 13, 6, 5]⟩),
  (⟨3,64,0,0,1⟩,⟨610,[8, 9, 4, 6, 7, 14, 13, 0, 1, 2, 3, 10, 11, 12, 5],[7, 8, 9, 10, 2, 14, 3, 4, 0, 1, 11, 12, 13, 6, 5]⟩),
  (⟨14,7168,7288,1,0⟩,⟨445,[7, 8, 0, 1, 2, 9, 13, 5, 6, 14, 10, 11, 12, 3, 4],[2, 3, 4, 13, 14, 7, 8, 0, 1, 5, 10, 11, 12, 6, 9]⟩),
  (⟨14,6208,7288,1,0⟩,⟨1769,[11, 12, 10, 7, 8, 14, 5, 13, 0, 9, 1, 2, 6, 3, 4],[8, 10, 11, 13, 14, 6, 12, 3, 4, 9, 2, 0, 1, 7, 5]⟩),
  (⟨14,5184,7288,1,0⟩,⟨1769,[10, 12, 11, 7, 8, 14, 5, 13, 1, 9, 0, 2, 6, 3, 4],[10, 8, 11, 13, 14, 6, 12, 3, 4, 9, 0, 2, 1, 7, 5]⟩),
  (⟨14,3136,7288,1,0⟩,⟨1769,[10, 11, 12, 7, 8, 14, 5, 13, 2, 9, 0, 1, 6, 3, 4],[10, 11, 8, 13, 14, 6, 12, 3, 4, 9, 0, 1, 2, 7, 5]⟩),
  (⟨14,6176,7288,1,0⟩,⟨1769,[11, 12, 10, 7, 8, 14, 6, 13, 0, 9, 1, 2, 5, 3, 4],[8, 10, 11, 13, 14, 12, 6, 3, 4, 9, 2, 0, 1, 7, 5]⟩),
  (⟨14,5152,7288,1,0⟩,⟨1769,[10, 12, 11, 7, 8, 14, 6, 13, 1, 9, 0, 2, 5, 3, 4],[10, 8, 11, 13, 14, 12, 6, 3, 4, 9, 0, 2, 1, 7, 5]⟩),
  (⟨14,3104,7288,1,0⟩,⟨1769,[10, 11, 12, 7, 8, 14, 6, 13, 2, 9, 0, 1, 5, 3, 4],[10, 11, 8, 13, 14, 12, 6, 3, 4, 9, 0, 1, 2, 7, 5]⟩),
  (⟨14,6160,7288,1,0⟩,⟨1073,[14, 11, 12, 5, 6, 13, 0, 7, 4, 3, 10, 9, 1, 2, 8],[6, 12, 13, 9, 8, 3, 4, 7, 14, 11, 10, 1, 2, 5, 0]⟩),
  (⟨14,5136,7288,1,0⟩,⟨1073,[14, 10, 12, 5, 6, 13, 1, 7, 4, 3, 11, 9, 0, 2, 8],[12, 6, 13, 9, 8, 3, 4, 7, 14, 11, 1, 10, 2, 5, 0]⟩),
  (⟨14,3088,7288,1,0⟩,⟨1073,[14, 10, 11, 5, 6, 13, 2, 7, 4, 3, 12, 9, 0, 1, 8],[12, 13, 6, 9, 8, 3, 4, 7, 14, 11, 1, 2, 10, 5, 0]⟩),
  (⟨14,4176,7288,1,0⟩,⟨1170,[12, 8, 2, 9, 13, 14, 10, 11, 5, 0, 1, 6, 4, 3, 7],[9, 10, 2, 13, 12, 8, 11, 14, 1, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2128,7288,1,0⟩,⟨1170,[11, 8, 1, 9, 13, 14, 10, 12, 5, 0, 2, 6, 4, 3, 7],[9, 2, 10, 13, 12, 8, 11, 14, 1, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1104,7288,1,0⟩,⟨1170,[10, 8, 0, 9, 13, 14, 11, 12, 5, 1, 2, 6, 4, 3, 7],[2, 9, 10, 13, 12, 8, 11, 14, 1, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4144,7288,1,0⟩,⟨1170,[12, 8, 2, 9, 13, 14, 10, 11, 6, 0, 1, 5, 4, 3, 7],[9, 10, 2, 13, 12, 11, 8, 14, 1, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2096,7288,1,0⟩,⟨1170,[11, 8, 1, 9, 13, 14, 10, 12, 6, 0, 2, 5, 4, 3, 7],[9, 2, 10, 13, 12, 11, 8, 14, 1, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1072,7288,1,0⟩,⟨1170,[10, 8, 0, 9, 13, 14, 11, 12, 6, 1, 2, 5, 4, 3, 7],[2, 9, 10, 13, 12, 11, 8, 14, 1, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,6152,7288,1,0⟩,⟨1073,[14, 11, 12, 5, 6, 13, 0, 8, 3, 4, 10, 9, 1, 2, 7],[6, 12, 13, 8, 9, 3, 4, 14, 7, 11, 10, 1, 2, 5, 0]⟩),
  (⟨14,5128,7288,1,0⟩,⟨1073,[14, 10, 12, 5, 6, 13, 1, 8, 3, 4, 11, 9, 0, 2, 7],[12, 6, 13, 8, 9, 3, 4, 14, 7, 11, 1, 10, 2, 5, 0]⟩),
  (⟨14,3080,7288,1,0⟩,⟨1073,[14, 10, 11, 5, 6, 13, 2, 8, 3, 4, 12, 9, 0, 1, 7],[12, 13, 6, 8, 9, 3, 4, 14, 7, 11, 1, 2, 10, 5, 0]⟩),
  (⟨14,4168,7288,1,0⟩,⟨1170,[12, 7, 2, 9, 13, 14, 10, 11, 5, 0, 1, 6, 3, 4, 8],[9, 10, 2, 12, 13, 8, 11, 1, 14, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2120,7288,1,0⟩,⟨1170,[11, 7, 1, 9, 13, 14, 10, 12, 5, 0, 2, 6, 3, 4, 8],[9, 2, 10, 12, 13, 8, 11, 1, 14, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1096,7288,1,0⟩,⟨1170,[10, 7, 0, 9, 13, 14, 11, 12, 5, 1, 2, 6, 3, 4, 8],[2, 9, 10, 12, 13, 8, 11, 1, 14, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4136,7288,1,0⟩,⟨1170,[12, 7, 2, 9, 13, 14, 10, 11, 6, 0, 1, 5, 3, 4, 8],[9, 10, 2, 12, 13, 11, 8, 1, 14, 3, 6, 7, 0, 4, 5]⟩),
  (⟨14,2088,7288,1,0⟩,⟨1170,[11, 7, 1, 9, 13, 14, 10, 12, 6, 0, 2, 5, 3, 4, 8],[9, 2, 10, 12, 13, 11, 8, 1, 14, 3, 6, 0, 7, 4, 5]⟩),
  (⟨14,1064,7288,1,0⟩,⟨1170,[10, 7, 0, 9, 13, 14, 11, 12, 6, 1, 2, 5, 3, 4, 8],[2, 9, 10, 12, 13, 11, 8, 1, 14, 3, 0, 6, 7, 4, 5]⟩),
  (⟨14,4120,7288,1,0⟩,⟨919,[14, 10, 11, 2, 13, 7, 8, 9, 5, 6, 12, 0, 1, 3, 4],[11, 12, 3, 13, 14, 8, 9, 5, 6, 7, 1, 2, 10, 4, 0]⟩),
  (⟨14,2072,7288,1,0⟩,⟨919,[14, 10, 12, 1, 13, 7, 8, 9, 5, 6, 11, 0, 2, 3, 4],[11, 3, 12, 13, 14, 8, 9, 5, 6, 7, 1, 10, 2, 4, 0]⟩),
  (⟨14,1048,7288,1,0⟩,⟨919,[14, 11, 12, 0, 13, 7, 8, 9, 5, 6, 10, 1, 2, 3, 4],[3, 11, 12, 13, 14, 8, 9, 5, 6, 7, 10, 1, 2, 4, 0]⟩),
  (⟨14,88,7288,1,0⟩,⟨451,[7, 8, 0, 1, 2, 6, 10, 11, 12, 14, 9, 13, 5, 3, 4],[2, 3, 4, 13, 14, 12, 5, 0, 1, 10, 6, 7, 8, 11, 9]⟩),
  (⟨14,56,7288,1,0⟩,⟨451,[7, 8, 0, 1, 2, 5, 10, 11, 12, 14, 9, 13, 6, 3, 4],[2, 3, 4, 13, 14, 5, 12, 0, 1, 10, 6, 7, 8, 11, 9]⟩)]
def path7_302 : List (Audit64.Path (Codec64.parse key7_302).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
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
theorem audit7_302 : Quick64.row (Codec64.parse key7_302).rows (cert7_302.map Prod.fst) path7_302 = true := by decide
theorem pass7_302 : test key7_302 keys8 cert7_302 = true := by decide +kernel
theorem row7_302 : ready key7_302 keys8 := bundle _ _ cert7_302 path7_302 audit7_302 pass7_302
def key7_75 : Key := [0, 0, 0, 5, 0, 4, 1, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 4, 1, 4, 1, 7, 134, 135, 136, 137, 0, 5, 8, 9, 0, 6, 10, 11, 0, 5, 6, 7]
def cert7_75 : List (Raw64.Move × Ticket) := [
  (⟨8,512,240,0,1⟩,⟨348,[13, 0, 4, 5, 6, 7, 8, 1, 2, 9, 10, 14, 11, 12, 3],[1, 7, 8, 14, 2, 3, 4, 5, 6, 9, 10, 12, 13, 0, 11]⟩)]
def path7_75 : List (Audit64.Path (Codec64.parse key7_75).rows) := [⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨1,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_75 : Quick64.row (Codec64.parse key7_75).rows (cert7_75.map Prod.fst) path7_75 = true := by decide
theorem pass7_75 : test key7_75 keys8 cert7_75 = true := by decide +kernel
theorem row7_75 : ready key7_75 keys8 := bundle _ _ cert7_75 path7_75 audit7_75 pass7_75
def key7_789 : Key := [1, 1, 0, 0, 6, 0, 1, 8, 0, 5, 6, 8, 0, 4, 7, 8, 0, 0, 6, 7, 12, 1, 12, 135, 1, 12, 135, 140]
def cert7_789 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,1⟩,⟨1037,[6, 1, 9, 10, 11, 7, 5, 2, 3, 4, 8, 0, 12],[11, 1, 7, 8, 9, 6, 0, 5, 10, 2, 3, 4, 12]⟩),
  (⟨5,0,3107,0,2⟩,⟨316,[5, 9, 0, 1, 2, 3, 12, 13, 6, 7, 4, 10, 11, 8],[2, 3, 4, 5, 10, 0, 8, 9, 13, 1, 11, 12, 6, 7]⟩),
  (⟨1,0,3107,0,2⟩,⟨248,[2, 8, 5, 7, 6, 3, 10, 11, 9, 4, 1, 0, 12, 13],[11, 10, 0, 5, 9, 2, 4, 3, 1, 8, 6, 7, 12, 13]⟩),
  (⟨0,0,3107,0,2⟩,⟨248,[3, 8, 5, 6, 7, 2, 10, 11, 9, 4, 0, 1, 12, 13],[10, 11, 5, 0, 9, 2, 3, 4, 1, 8, 6, 7, 12, 13]⟩),
  (⟨11,0,3107,0,2⟩,⟨427,[2, 3, 4, 6, 7, 10, 8, 0, 1, 9, 11, 5, 12, 13],[7, 8, 0, 1, 2, 11, 3, 4, 6, 9, 5, 10, 12, 13]⟩),
  (⟨10,0,3107,0,2⟩,⟨427,[2, 3, 4, 6, 7, 11, 8, 0, 1, 9, 10, 5, 12, 13],[7, 8, 0, 1, 2, 11, 3, 4, 6, 9, 10, 5, 12, 13]⟩),
  (⟨12,2048,3107,1,2⟩,⟨1774,[0, 1, 10, 9, 2, 3, 8, 5, 11, 4, 13, 14, 6, 7, 12],[0, 1, 4, 5, 9, 7, 12, 13, 6, 3, 2, 8, 14, 10, 11]⟩),
  (⟨12,1024,3107,1,2⟩,⟨1774,[0, 1, 11, 9, 2, 3, 8, 5, 10, 4, 13, 14, 6, 7, 12],[0, 1, 4, 5, 9, 7, 12, 13, 6, 3, 8, 2, 14, 10, 11]⟩),
  (⟨12,32,3107,1,2⟩,⟨1691,[10, 11, 2, 3, 5, 12, 0, 1, 9, 8, 13, 14, 4, 6, 7],[6, 7, 2, 3, 12, 4, 13, 14, 9, 8, 0, 1, 5, 10, 11]⟩),
  (⟨12,2,3107,1,2⟩,⟨1020,[7, 0, 2, 12, 1, 4, 3, 8, 6, 13, 14, 5, 10, 11, 9],[1, 4, 2, 6, 5, 11, 8, 0, 7, 14, 12, 13, 3, 9, 10]⟩),
  (⟨12,1,3107,1,2⟩,⟨1020,[6, 1, 3, 12, 0, 4, 2, 8, 7, 13, 14, 5, 10, 11, 9],[4, 1, 6, 2, 5, 11, 0, 8, 7, 14, 12, 13, 3, 9, 10]⟩)]
def path7_789 : List (Audit64.Path (Codec64.parse key7_789).rows) := [⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_789 : Quick64.row (Codec64.parse key7_789).rows (cert7_789.map Prod.fst) path7_789 = true := by decide
theorem pass7_789 : test key7_789 keys8 cert7_789 = true := by decide +kernel
theorem row7_789 : ready key7_789 keys8 := bundle _ _ cert7_789 path7_789 audit7_789 pass7_789
def key7_481 : Key := [0, 1, 1, 0, 4, 0, 4, 7, 0, 1, 131, 132, 0, 9, 0, 6, 10, 11, 0, 4, 5, 9, 1, 7, 131, 136, 1, 8, 131, 136, 140, 1, 9, 11]
def cert7_481 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1228,[13, 0, 3, 4, 12, 7, 2, 1, 6, 9, 8, 5, 10, 11],[1, 7, 6, 2, 3, 11, 8, 5, 10, 9, 12, 13, 4, 0]⟩)]
def path7_481 : List (Audit64.Path (Codec64.parse key7_481).rows) := [⟨⟨12,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_481 : Quick64.row (Codec64.parse key7_481).rows (cert7_481.map Prod.fst) path7_481 = true := by decide
theorem pass7_481 : test key7_481 keys8 cert7_481 = true := by decide +kernel
theorem row7_481 : ready key7_481 keys8 := bundle _ _ cert7_481 path7_481 audit7_481 pass7_481
def key7_898 : Key := [1, 1, 130, 0, 0, 6, 0, 4, 5, 0, 0, 6, 1, 10, 130, 131, 1, 7, 0, 8, 9, 10, 0, 7, 9, 12, 1, 6, 137, 1, 9, 130, 131, 137, 141]
def cert7_898 : List (Raw64.Move × Ticket) := [
  (⟨8,128,0,0,0⟩,⟨707,[6, 11, 4, 10, 3, 8, 0, 1, 5, 7, 9, 2, 12],[6, 7, 11, 4, 2, 8, 0, 9, 5, 10, 3, 1, 12]⟩),
  (⟨8,0,0,0,1⟩,⟨964,[6, 0, 1, 4, 7, 5, 8, 9, 13, 11, 10, 12, 3, 2],[1, 2, 13, 12, 3, 5, 0, 4, 6, 7, 10, 9, 11, 8]⟩)]
def path7_898 : List (Audit64.Path (Codec64.parse key7_898).rows) := [⟨⟨8,by decide⟩,⟨0,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_898 : Quick64.row (Codec64.parse key7_898).rows (cert7_898.map Prod.fst) path7_898 = true := by decide
theorem pass7_898 : test key7_898 keys8 cert7_898 = true := by decide +kernel
theorem row7_898 : ready key7_898 keys8 := bundle _ _ cert7_898 path7_898 audit7_898 pass7_898
def key7_818 : Key := [1, 1, 0, 5, 1, 6, 130, 0, 4, 1, 0, 8, 0, 6, 7, 0, 9, 11, 0, 5, 12, 1, 10, 130, 0, 8, 10, 13]
def cert7_818 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨889,[11, 3, 10, 0, 2, 7, 4, 6, 1, 8, 9, 5, 12],[3, 8, 4, 1, 6, 11, 7, 5, 9, 10, 2, 0, 12]⟩)]
def path7_818 : List (Audit64.Path (Codec64.parse key7_818).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_818 : Quick64.row (Codec64.parse key7_818).rows (cert7_818.map Prod.fst) path7_818 = true := by decide
theorem pass7_818 : test key7_818 keys8 cert7_818 = true := by decide +kernel
theorem row7_818 : ready key7_818 keys8 := bundle _ _ cert7_818 path7_818 audit7_818 pass7_818
def key7_555 : Key := [0, 1, 1, 131, 1, 132, 1, 4, 131, 132, 133, 0, 0, 6, 0, 5, 0, 10, 11, 0, 4, 9, 11, 0, 4, 7, 10, 1, 9, 12, 132, 134, 1, 9]
def cert7_555 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨193,[8, 9, 5, 11, 2, 4, 0, 6, 12, 13, 10, 1, 7, 3],[6, 11, 4, 13, 5, 2, 7, 12, 0, 1, 10, 3, 8, 9]⟩)]
def path7_555 : List (Audit64.Path (Codec64.parse key7_555).rows) := [⟨⟨11,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_555 : Quick64.row (Codec64.parse key7_555).rows (cert7_555.map Prod.fst) path7_555 = true := by decide
theorem pass7_555 : test key7_555 keys8 cert7_555 = true := by decide +kernel
theorem row7_555 : ready key7_555 keys8 := bundle _ _ cert7_555 path7_555 audit7_555 pass7_555
def key7_224 : Key := [0, 0, 1, 5, 1, 4, 5, 0, 4, 0, 1, 9, 133, 0, 9, 1, 136, 1, 8, 133, 136, 138, 1, 8, 133, 136, 138, 139, 0, 4, 11, 12, 0, 5, 9, 11]
def cert7_224 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨443,[5, 12, 0, 11, 3, 9, 10, 7, 4, 8, 2, 6, 1, 13],[2, 12, 10, 4, 8, 0, 11, 7, 9, 5, 6, 3, 1, 13]⟩)]
def path7_224 : List (Audit64.Path (Codec64.parse key7_224).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_224 : Quick64.row (Codec64.parse key7_224).rows (cert7_224.map Prod.fst) path7_224 = true := by decide
theorem pass7_224 : test key7_224 keys8 cert7_224 = true := by decide +kernel
theorem row7_224 : ready key7_224 keys8 := bundle _ _ cert7_224 path7_224 audit7_224 pass7_224
def key7_697 : Key := [1, 0, 1, 0, 1, 5, 132, 0, 4, 5, 7, 0, 7, 1, 7, 132, 134, 0, 5, 11, 1, 10, 0, 10, 1, 14, 130, 132, 134, 137, 0, 6, 12, 14]
def cert7_697 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨975,[1, 11, 2, 13, 7, 3, 8, 0, 6, 12, 9, 5, 4, 10],[7, 0, 2, 5, 12, 11, 8, 4, 6, 10, 13, 1, 9, 3]⟩)]
def path7_697 : List (Audit64.Path (Codec64.parse key7_697).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_697 : Quick64.row (Codec64.parse key7_697).rows (cert7_697.map Prod.fst) path7_697 = true := by decide
theorem pass7_697 : test key7_697 keys8 cert7_697 = true := by decide +kernel
theorem row7_697 : ready key7_697 keys8 := bundle _ _ cert7_697 path7_697 audit7_697 pass7_697
def key7_231 : Key := [0, 0, 4, 0, 0, 0, 5, 1, 4, 6, 1, 4, 7, 135, 1, 5, 1, 135, 136, 1, 135, 136, 138, 1, 6, 135, 136, 138, 139, 1, 7, 135, 136, 138, 139, 140, 0, 6, 7, 8, 0, 8, 12, 13]
def cert7_231 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨359,[3, 1, 11, 4, 12, 7, 6, 13, 5, 14, 2, 0, 8, 9, 10],[11, 1, 10, 0, 3, 8, 6, 5, 12, 13, 14, 2, 4, 7, 9]⟩)]
def path7_231 : List (Audit64.Path (Codec64.parse key7_231).rows) := [⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit7_231 : Quick64.row (Codec64.parse key7_231).rows (cert7_231.map Prod.fst) path7_231 = true := by decide
theorem pass7_231 : test key7_231 keys8 cert7_231 = true := by decide +kernel
theorem row7_231 : ready key7_231 keys8 := bundle _ _ cert7_231 path7_231 audit7_231 pass7_231
def key7_690 : Key := [1, 0, 0, 5, 1, 130, 0, 6, 1, 130, 0, 9, 0, 7, 8, 10, 1, 5, 130, 133, 135, 0, 4, 6, 1, 8, 130, 138, 1, 13, 0, 4, 5, 10]
def cert7_690 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1587,[3, 11, 13, 8, 0, 9, 5, 10, 2, 12, 7, 4, 6, 1],[4, 13, 8, 0, 11, 6, 12, 10, 3, 5, 7, 1, 9, 2]⟩)]
def path7_690 : List (Audit64.Path (Codec64.parse key7_690).rows) := [⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨12,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_690 : Quick64.row (Codec64.parse key7_690).rows (cert7_690.map Prod.fst) path7_690 = true := by decide
theorem pass7_690 : test key7_690 keys8 cert7_690 = true := by decide +kernel
theorem row7_690 : ready key7_690 keys8 := bundle _ _ cert7_690 path7_690 audit7_690 pass7_690
def key7_171 : Key := [0, 0, 1, 1, 132, 0, 1, 8, 132, 133, 0, 4, 6, 0, 5, 7, 10, 1, 5, 132, 133, 135, 1, 4, 132, 133, 135, 138, 1, 8, 132, 133, 135, 138, 139, 0, 9, 12, 13, 0, 4, 5, 8]
def cert7_171 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨523,[5, 4, 11, 10, 8, 9, 2, 3, 13, 6, 7, 0, 1, 12],[11, 12, 6, 7, 1, 0, 9, 10, 4, 5, 3, 2, 13, 8]⟩)]
def path7_171 : List (Audit64.Path (Codec64.parse key7_171).rows) := []
theorem audit7_171 : Quick64.row (Codec64.parse key7_171).rows (cert7_171.map Prod.fst) path7_171 = true := by decide
theorem pass7_171 : test key7_171 keys8 cert7_171 = true := by decide +kernel
theorem row7_171 : ready key7_171 keys8 := bundle _ _ cert7_171 path7_171 audit7_171 pass7_171
end Joined64
