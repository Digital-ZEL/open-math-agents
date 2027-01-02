import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_49 : Key := [0, 0, 0, 5, 1, 6, 1, 4, 1, 4, 0, 5, 0, 5, 10, 1, 11, 134, 135, 1, 10, 134, 135, 138, 1, 0, 4, 6, 14]
def cert6_49 : List (Raw64.Move × Ticket) := [
  (⟨3,768,0,0,0⟩,⟨928,[8, 9, 10, 2, 11, 3, 1, 6, 7, 4, 5, 0],[11, 6, 3, 5, 9, 10, 7, 8, 0, 1, 2, 4]⟩),
  (⟨4,32,8,0,1⟩,⟨547,[4, 8, 9, 3, 5, 6, 7, 12, 1, 11, 0, 2, 10],[10, 8, 11, 3, 0, 4, 5, 6, 1, 2, 12, 9, 7]⟩),
  (⟨3,256,0,0,1⟩,⟨405,[1, 12, 0, 3, 6, 9, 10, 2, 4, 5, 7, 11, 8],[2, 0, 7, 3, 8, 9, 4, 10, 12, 5, 6, 11, 1]⟩),
  (⟨3,512,0,0,1⟩,⟨405,[1, 12, 0, 3, 7, 8, 10, 2, 4, 5, 6, 11, 9],[2, 0, 7, 3, 8, 9, 10, 4, 5, 12, 6, 11, 1]⟩),
  (⟨3,16,0,0,1⟩,⟨771,[4, 0, 8, 9, 11, 3, 1, 10, 12, 6, 7, 5, 2],[1, 6, 12, 5, 0, 11, 9, 10, 2, 3, 7, 4, 8]⟩),
  (⟨3,32,0,0,1⟩,⟨771,[5, 0, 8, 9, 11, 3, 1, 10, 12, 6, 7, 4, 2],[1, 6, 12, 5, 11, 0, 9, 10, 2, 3, 7, 4, 8]⟩),
  (⟨12,776,1848,1,0⟩,⟨563,[12, 3, 0, 2, 11, 6, 7, 10, 4, 5, 1, 8, 9],[2, 10, 3, 1, 8, 9, 5, 6, 11, 12, 7, 4, 0]⟩),
  (⟨12,1064,1848,1,0⟩,⟨677,[10, 1, 6, 7, 12, 8, 9, 3, 5, 0, 4, 11, 2],[9, 1, 12, 7, 10, 8, 2, 3, 5, 6, 0, 11, 4]⟩),
  (⟨12,1048,1848,1,0⟩,⟨677,[10, 1, 6, 7, 12, 8, 9, 3, 4, 0, 5, 11, 2],[9, 1, 12, 7, 8, 10, 2, 3, 5, 6, 0, 11, 4]⟩),
  (⟨9,1024,312,0,1⟩,⟨524,[11, 3, 8, 2, 7, 12, 4, 5, 9, 1, 0, 10, 6],[10, 9, 3, 1, 6, 7, 12, 4, 2, 8, 11, 0, 5]⟩),
  (⟨8,1024,56,0,1⟩,⟨938,[4, 5, 10, 1, 6, 8, 9, 3, 12, 7, 2, 11, 0],[12, 3, 10, 7, 0, 1, 4, 9, 5, 6, 2, 11, 8]⟩),
  (⟨5,0,1848,0,2⟩,⟨329,[6, 7, 10, 1, 8, 9, 11, 4, 2, 12, 13, 0, 3, 5],[11, 3, 8, 12, 7, 13, 0, 1, 4, 5, 2, 6, 9, 10]⟩),
  (⟨4,0,1848,0,2⟩,⟨329,[6, 7, 10, 1, 8, 9, 11, 5, 2, 12, 13, 0, 3, 4],[11, 3, 8, 12, 13, 7, 0, 1, 4, 5, 2, 6, 9, 10]⟩),
  (⟨3,0,1848,0,2⟩,⟨396,[6, 7, 8, 9, 4, 5, 10, 0, 2, 11, 1, 12, 13, 3],[7, 10, 8, 13, 4, 5, 0, 1, 2, 3, 6, 9, 11, 12]⟩),
  (⟨12,768,1848,1,1⟩,⟨197,[11, 1, 4, 5, 3, 2, 13, 6, 7, 10, 12, 8, 9, 0],[13, 1, 5, 4, 2, 3, 7, 8, 11, 12, 9, 0, 10, 6]⟩),
  (⟨12,1056,1848,1,1⟩,⟨744,[4, 1, 8, 9, 3, 2, 6, 7, 13, 0, 12, 5, 10, 11],[9, 1, 5, 4, 0, 11, 6, 7, 2, 3, 12, 13, 10, 8]⟩),
  (⟨12,1040,1848,1,1⟩,⟨744,[5, 1, 8, 9, 3, 2, 6, 7, 13, 0, 12, 4, 10, 11],[9, 1, 5, 4, 11, 0, 6, 7, 2, 3, 12, 13, 10, 8]⟩),
  (⟨12,1032,1848,1,1⟩,⟨216,[11, 12, 10, 6, 7, 3, 2, 13, 4, 5, 0, 8, 9, 1],[10, 13, 6, 5, 8, 9, 3, 4, 11, 12, 2, 0, 1, 7]⟩),
  (⟨12,520,1848,1,1⟩,⟨497,[7, 3, 13, 8, 10, 12, 2, 9, 0, 1, 6, 11, 4, 5],[8, 9, 6, 1, 12, 13, 10, 0, 3, 7, 4, 11, 5, 2]⟩),
  (⟨12,264,1848,1,1⟩,⟨497,[6, 3, 13, 9, 10, 12, 2, 8, 0, 1, 7, 11, 4, 5],[8, 9, 6, 1, 12, 13, 0, 10, 7, 3, 4, 11, 5, 2]⟩),
  (⟨12,40,1848,1,1⟩,⟨546,[12, 8, 9, 10, 5, 6, 7, 2, 3, 13, 4, 1, 0, 11],[12, 11, 7, 8, 10, 4, 5, 6, 1, 2, 3, 13, 0, 9]⟩),
  (⟨12,24,1848,1,1⟩,⟨546,[12, 8, 9, 10, 4, 6, 7, 2, 3, 13, 5, 1, 0, 11],[12, 11, 7, 8, 4, 10, 5, 6, 1, 2, 3, 13, 0, 9]⟩),
  (⟨10,0,1848,0,2⟩,⟨266,[11, 2, 6, 7, 8, 9, 4, 5, 0, 10, 12, 13, 1, 3],[8, 12, 1, 13, 6, 7, 2, 3, 4, 5, 9, 0, 10, 11]⟩),
  (⟨9,0,1848,0,2⟩,⟨745,[3, 7, 10, 4, 5, 11, 9, 2, 8, 1, 6, 0, 12, 13],[11, 9, 7, 0, 3, 4, 10, 1, 8, 6, 2, 5, 12, 13]⟩),
  (⟨8,0,1848,0,2⟩,⟨745,[3, 6, 10, 4, 5, 11, 8, 2, 9, 1, 7, 0, 12, 13],[11, 9, 7, 0, 3, 4, 1, 10, 6, 8, 2, 5, 12, 13]⟩)]
def path6_49 : List (Audit64.Path (Codec64.parse key6_49).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_49 : Quick64.row (Codec64.parse key6_49).rows (cert6_49.map Prod.fst) path6_49 = true := by decide
theorem pass6_49 : test key6_49 keys7 cert6_49 = true := by decide +kernel
theorem row6_49 : ready key6_49 keys7 := bundle _ _ cert6_49 path6_49 audit6_49 pass6_49
def key6_254 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 0, 6, 8, 0, 5, 8, 9, 0, 4, 0, 4, 7, 8, 1, 4, 131, 132, 133, 1, 11, 1, 11]
def cert6_254 : List (Raw64.Move × Ticket) := [
  (⟨3,1024,6,0,1⟩,⟨530,[4, 1, 2, 12, 3, 9, 7, 5, 6, 0, 8, 10, 11],[9, 1, 2, 4, 0, 7, 8, 6, 10, 5, 11, 12, 3]⟩),
  (⟨3,2048,6,0,1⟩,⟨530,[4, 1, 2, 12, 3, 9, 7, 5, 6, 0, 8, 11, 10],[9, 1, 2, 4, 0, 7, 8, 6, 10, 5, 12, 11, 3]⟩),
  (⟨12,2568,3598,1,0⟩,⟨677,[9, 4, 5, 6, 12, 1, 2, 3, 11, 7, 10, 0, 8],[11, 5, 6, 7, 1, 2, 3, 9, 12, 0, 10, 8, 4]⟩),
  (⟨12,1544,3598,1,0⟩,⟨677,[9, 4, 5, 6, 12, 1, 2, 3, 10, 7, 11, 0, 8],[11, 5, 6, 7, 1, 2, 3, 9, 12, 0, 8, 10, 4]⟩),
  (⟨12,14,3598,1,0⟩,⟨563,[12, 3, 7, 8, 0, 5, 6, 9, 10, 11, 4, 1, 2],[4, 11, 12, 1, 10, 5, 6, 2, 3, 7, 8, 9, 0]⟩),
  (⟨10,2048,526,0,1⟩,⟨130,[7, 4, 9, 8, 11, 0, 10, 1, 2, 5, 6, 12, 3],[5, 7, 8, 12, 1, 9, 10, 0, 3, 2, 6, 4, 11]⟩),
  (⟨3,0,3598,0,2⟩,⟨396,[5, 6, 1, 2, 10, 11, 9, 7, 8, 0, 4, 12, 13, 3],[9, 2, 3, 13, 10, 0, 1, 7, 8, 6, 4, 5, 11, 12]⟩),
  (⟨2,0,3598,0,2⟩,⟨745,[3, 6, 9, 10, 11, 0, 2, 8, 1, 4, 5, 7, 12, 13],[5, 8, 6, 0, 9, 10, 1, 11, 7, 2, 3, 4, 12, 13]⟩),
  (⟨1,0,3598,0,2⟩,⟨745,[3, 5, 9, 10, 11, 0, 1, 8, 2, 4, 6, 7, 12, 13],[5, 6, 8, 0, 9, 1, 10, 11, 7, 2, 3, 4, 12, 13]⟩),
  (⟨12,2560,3598,1,1⟩,⟨744,[10, 4, 1, 2, 3, 8, 5, 6, 13, 7, 12, 11, 9, 0],[13, 2, 3, 4, 1, 6, 7, 9, 5, 12, 0, 11, 10, 8]⟩),
  (⟨12,1536,3598,1,1⟩,⟨744,[11, 4, 1, 2, 3, 8, 5, 6, 13, 7, 12, 10, 9, 0],[13, 2, 3, 4, 1, 6, 7, 9, 5, 12, 11, 0, 10, 8]⟩),
  (⟨12,2056,3598,1,1⟩,⟨546,[12, 1, 2, 9, 11, 5, 6, 8, 3, 13, 10, 4, 7, 0],[13, 1, 2, 8, 11, 5, 6, 12, 7, 3, 10, 4, 0, 9]⟩),
  (⟨12,1032,3598,1,1⟩,⟨546,[12, 1, 2, 9, 10, 5, 6, 8, 3, 13, 11, 4, 7, 0],[13, 1, 2, 8, 11, 5, 6, 12, 7, 3, 4, 10, 0, 9]⟩),
  (⟨12,520,3598,1,1⟩,⟨216,[0, 12, 9, 5, 6, 3, 8, 13, 10, 11, 7, 1, 2, 4],[0, 11, 12, 5, 13, 3, 4, 10, 6, 2, 8, 9, 1, 7]⟩),
  (⟨12,12,3598,1,1⟩,⟨497,[6, 3, 13, 1, 9, 12, 8, 2, 7, 4, 5, 0, 10, 11],[11, 3, 7, 1, 9, 10, 0, 8, 6, 4, 12, 13, 5, 2]⟩),
  (⟨12,10,3598,1,1⟩,⟨497,[5, 3, 13, 2, 9, 12, 8, 1, 7, 4, 6, 0, 10, 11],[11, 7, 3, 1, 9, 0, 10, 8, 6, 4, 12, 13, 5, 2]⟩),
  (⟨12,6,3598,1,1⟩,⟨197,[0, 4, 10, 11, 3, 8, 13, 5, 6, 9, 12, 1, 2, 7],[0, 11, 12, 4, 1, 7, 8, 13, 5, 9, 2, 3, 10, 6]⟩),
  (⟨11,0,3598,0,2⟩,⟨329,[5, 6, 9, 4, 1, 2, 0, 10, 8, 12, 13, 7, 3, 11],[6, 4, 5, 12, 3, 0, 1, 11, 8, 2, 7, 13, 9, 10]⟩),
  (⟨10,0,3598,0,2⟩,⟨329,[5, 6, 9, 4, 1, 2, 0, 11, 8, 12, 13, 7, 3, 10],[6, 4, 5, 12, 3, 0, 1, 11, 8, 2, 13, 7, 9, 10]⟩),
  (⟨9,0,3598,0,2⟩,⟨266,[0, 8, 5, 6, 1, 2, 10, 11, 7, 9, 12, 13, 4, 3],[0, 4, 5, 13, 12, 2, 3, 8, 1, 9, 6, 7, 10, 11]⟩)]
def path6_254 : List (Audit64.Path (Codec64.parse key6_254).rows) := [⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_254 : Quick64.row (Codec64.parse key6_254).rows (cert6_254.map Prod.fst) path6_254 = true := by decide
theorem pass6_254 : test key6_254 keys7 cert6_254 = true := by decide +kernel
theorem row6_254 : ready key6_254 keys7 := bundle _ _ cert6_254 path6_254 audit6_254 pass6_254
def key6_53 : Key := [0, 0, 1, 0, 1, 7, 0, 5, 0, 4, 6, 7, 1, 4, 134, 1, 9, 134, 137, 1, 5, 134, 137, 138, 1, 5, 134, 137, 138, 139, 0, 4, 8, 9, 1, 7]
def cert6_53 : List (Raw64.Move × Ticket) := [
  (⟨4,4096,0,0,0⟩,⟨41,[3, 1, 6, 5, 7, 12, 8, 4, 0, 9, 10, 11, 2],[8, 1, 12, 0, 7, 3, 2, 4, 6, 9, 10, 11, 5]⟩),
  (⟨4,0,0,0,1⟩,⟨506,[5, 13, 8, 12, 11, 9, 10, 4, 3, 7, 6, 1, 0, 2],[12, 11, 13, 8, 7, 0, 10, 9, 2, 5, 6, 4, 3, 1]⟩)]
def path6_53 : List (Audit64.Path (Codec64.parse key6_53).rows) := [⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_53 : Quick64.row (Codec64.parse key6_53).rows (cert6_53.map Prod.fst) path6_53 = true := by decide
theorem pass6_53 : test key6_53 keys7 cert6_53 = true := by decide +kernel
theorem row6_53 : ready key6_53 keys7 := bundle _ _ cert6_53 path6_53 audit6_53 pass6_53
def key6_263 : Key := [0, 1, 1, 131, 1, 132, 0, 7, 0, 6, 0, 4, 5, 7, 1, 131, 132, 133, 1, 131, 132, 133, 137, 1, 8, 0, 9, 11, 12, 0, 4, 8, 9, 1, 4, 131, 132, 133, 137, 138]
def cert6_263 : List (Raw64.Move × Ticket) := [
  (⟨3,512,0,0,0⟩,⟨719,[2, 3, 9, 11, 12, 10, 1, 5, 0, 7, 8, 6, 4],[8, 6, 0, 1, 12, 7, 11, 9, 10, 2, 5, 3, 4]⟩),
  (⟨3,2,0,0,0⟩,⟨380,[4, 11, 9, 0, 2, 12, 7, 8, 6, 10, 1, 3, 5],[3, 10, 4, 11, 0, 12, 8, 6, 7, 2, 9, 1, 5]⟩),
  (⟨3,0,0,0,1⟩,⟨893,[1, 2, 3, 5, 13, 4, 10, 12, 7, 8, 11, 0, 9, 6],[11, 0, 1, 2, 5, 3, 13, 8, 9, 12, 6, 10, 7, 4]⟩)]
def path6_263 : List (Audit64.Path (Codec64.parse key6_263).rows) := []
theorem audit6_263 : Quick64.row (Codec64.parse key6_263).rows (cert6_263.map Prod.fst) path6_263 = true := by decide
theorem pass6_263 : test key6_263 keys7 cert6_263 = true := by decide +kernel
theorem row6_263 : ready key6_263 keys7 := bundle _ _ cert6_263 path6_263 audit6_263 pass6_263
def key6_64 : Key := [0, 0, 1, 1, 0, 6, 0, 7, 8, 1, 4, 133, 1, 5, 133, 136, 0, 8, 10, 11, 1, 4, 133, 136, 137, 1, 5, 133, 136, 137, 139, 0, 4, 5, 9]
def cert6_64 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨773,[2, 12, 1, 8, 4, 6, 7, 10, 11, 0, 5, 3, 9],[9, 2, 0, 11, 4, 10, 5, 6, 3, 12, 7, 8, 1]⟩)]
def path6_64 : List (Audit64.Path (Codec64.parse key6_64).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_64 : Quick64.row (Codec64.parse key6_64).rows (cert6_64.map Prod.fst) path6_64 = true := by decide
theorem pass6_64 : test key6_64 keys7 cert6_64 = true := by decide +kernel
theorem row6_64 : ready key6_64 keys7 := bundle _ _ cert6_64 path6_64 audit6_64 pass6_64
def key6_313 : Key := [1, 0, 0, 5, 0, 1, 0, 5, 6, 1, 5, 134, 1, 6, 134, 136, 0, 4, 10, 11, 1, 7, 134, 136, 137, 1, 7, 134, 136, 137, 139, 0, 7, 8, 9]
def cert6_313 : List (Raw64.Move × Ticket) := [
  (⟨6,1,0,0,0⟩,⟨674,[7, 1, 5, 6, 3, 9, 10, 8, 11, 4, 0, 2],[10, 1, 11, 4, 9, 2, 3, 0, 7, 5, 6, 8]⟩),
  (⟨6,0,0,0,1⟩,⟨132,[3, 6, 0, 8, 11, 4, 2, 1, 9, 10, 12, 7, 5],[2, 7, 6, 0, 5, 12, 1, 11, 3, 8, 9, 4, 10]⟩)]
def path6_313 : List (Audit64.Path (Codec64.parse key6_313).rows) := []
theorem audit6_313 : Quick64.row (Codec64.parse key6_313).rows (cert6_313.map Prod.fst) path6_313 = true := by decide
theorem pass6_313 : test key6_313 keys7 cert6_313 = true := by decide +kernel
theorem row6_313 : ready key6_313 keys7 := bundle _ _ cert6_313 path6_313 audit6_313 pass6_313
def key6_260 : Key := [0, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 4, 131, 132, 133, 134, 0, 8, 9, 0, 4, 0, 10, 11, 1, 12, 131, 132, 133, 134, 135, 0, 5, 8, 11, 0, 4, 6, 7]
def cert6_260 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨223,[8, 4, 12, 1, 5, 7, 2, 3, 11, 9, 0, 10, 6],[10, 3, 6, 7, 1, 4, 12, 5, 0, 9, 11, 8, 2]⟩)]
def path6_260 : List (Audit64.Path (Codec64.parse key6_260).rows) := []
theorem audit6_260 : Quick64.row (Codec64.parse key6_260).rows (cert6_260.map Prod.fst) path6_260 = true := by decide
theorem pass6_260 : test key6_260 keys7 cert6_260 = true := by decide +kernel
theorem row6_260 : ready key6_260 keys7 := bundle _ _ cert6_260 path6_260 audit6_260 pass6_260
end Joined64
