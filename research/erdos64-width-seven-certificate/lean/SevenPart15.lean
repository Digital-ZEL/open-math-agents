import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_166 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 0, 6, 1, 4, 1, 5, 0, 9, 1, 12, 136, 137, 1, 12, 136, 137, 139, 0, 7, 8, 9]
def cert6_166 : List (Raw64.Move × Ticket) := [
  (⟨4,192,4,0,0⟩,⟨319,[5, 11, 3, 9, 10, 6, 7, 8, 4, 2, 0, 1],[10, 11, 9, 2, 8, 0, 5, 6, 7, 3, 4, 1]⟩),
  (⟨2,192,0,0,0⟩,⟨382,[0, 1, 6, 7, 3, 11, 9, 10, 2, 8, 4, 5],[0, 1, 8, 4, 10, 11, 2, 3, 9, 6, 7, 5]⟩),
  (⟨4,512,4,0,1⟩,⟨826,[6, 7, 12, 10, 2, 8, 9, 0, 1, 3, 11, 4, 5],[7, 8, 4, 9, 11, 12, 0, 1, 5, 6, 3, 10, 2]⟩),
  (⟨4,1024,4,0,1⟩,⟨826,[6, 7, 12, 9, 2, 8, 10, 0, 1, 3, 11, 4, 5],[7, 8, 4, 9, 11, 12, 0, 1, 5, 3, 6, 10, 2]⟩),
  (⟨4,64,4,0,1⟩,⟨931,[9, 10, 12, 2, 0, 6, 1, 11, 8, 7, 4, 5, 3],[4, 6, 3, 12, 10, 11, 5, 9, 8, 0, 1, 7, 2]⟩),
  (⟨4,128,4,0,1⟩,⟨931,[9, 10, 12, 2, 1, 7, 0, 11, 8, 6, 4, 5, 3],[6, 4, 3, 12, 10, 11, 9, 5, 8, 0, 1, 7, 2]⟩),
  (⟨2,64,0,0,1⟩,⟨133,[5, 3, 6, 0, 7, 4, 9, 10, 8, 2, 1, 12, 11],[3, 10, 9, 1, 5, 0, 2, 4, 8, 6, 7, 12, 11]⟩),
  (⟨2,128,0,0,1⟩,⟨133,[5, 3, 7, 1, 6, 4, 9, 10, 8, 2, 0, 12, 11],[10, 3, 9, 1, 5, 0, 4, 2, 8, 6, 7, 12, 11]⟩),
  (⟨12,208,1748,1,0⟩,⟨562,[12, 4, 8, 11, 5, 0, 1, 2, 9, 10, 3, 6, 7],[5, 6, 7, 10, 1, 4, 11, 12, 2, 8, 9, 3, 0]⟩),
  (⟨12,1044,1748,1,0⟩,⟨676,[2, 3, 0, 1, 12, 6, 7, 4, 10, 8, 9, 5, 11],[2, 3, 0, 1, 7, 11, 5, 6, 9, 10, 8, 12, 4]⟩),
  (⟨12,532,1748,1,0⟩,⟨676,[2, 3, 0, 1, 12, 6, 7, 4, 9, 8, 10, 5, 11],[2, 3, 0, 1, 7, 11, 5, 6, 9, 8, 10, 12, 4]⟩),
  (⟨7,0,1748,0,2⟩,⟨745,[4, 0, 2, 9, 10, 5, 7, 11, 6, 3, 1, 8, 12, 13],[1, 10, 2, 9, 0, 5, 8, 6, 11, 3, 4, 7, 12, 13]⟩),
  (⟨6,0,1748,0,2⟩,⟨745,[4, 1, 2, 9, 10, 5, 6, 11, 7, 3, 0, 8, 12, 13],[10, 1, 2, 9, 0, 5, 6, 8, 11, 3, 4, 7, 12, 13]⟩),
  (⟨4,0,1748,0,2⟩,⟨386,[0, 1, 6, 7, 9, 10, 2, 8, 11, 5, 3, 12, 13, 4],[0, 1, 6, 10, 13, 9, 2, 3, 7, 4, 5, 8, 11, 12]⟩),
  (⟨2,0,1748,0,2⟩,⟨261,[5, 11, 0, 1, 6, 7, 9, 10, 8, 2, 12, 13, 3, 4],[2, 3, 9, 12, 13, 0, 4, 5, 8, 6, 7, 1, 10, 11]⟩),
  (⟨12,192,1748,1,1⟩,⟨196,[5, 3, 9, 10, 4, 11, 13, 0, 1, 2, 12, 6, 7, 8],[7, 8, 9, 1, 4, 0, 11, 12, 13, 2, 3, 5, 10, 6]⟩),
  (⟨12,1040,1748,1,1⟩,⟨545,[12, 6, 7, 2, 10, 0, 1, 11, 4, 13, 9, 3, 8, 5],[5, 6, 3, 11, 8, 13, 1, 2, 12, 10, 4, 7, 0, 9]⟩),
  (⟨12,528,1748,1,1⟩,⟨545,[12, 6, 7, 2, 9, 0, 1, 11, 4, 13, 10, 3, 8, 5],[5, 6, 3, 11, 8, 13, 1, 2, 12, 4, 10, 7, 0, 9]⟩),
  (⟨12,144,1748,1,1⟩,⟨497,[0, 4, 13, 6, 2, 12, 11, 7, 8, 3, 1, 5, 9, 10],[0, 10, 4, 9, 1, 11, 3, 7, 8, 12, 13, 6, 5, 2]⟩),
  (⟨12,80,1748,1,1⟩,⟨497,[1, 4, 13, 7, 2, 12, 11, 6, 8, 3, 0, 5, 9, 10],[10, 0, 4, 9, 1, 11, 7, 3, 8, 12, 13, 6, 5, 2]⟩),
  (⟨12,1028,1748,1,1⟩,⟨743,[9, 3, 6, 7, 4, 11, 0, 1, 13, 8, 12, 10, 2, 5],[6, 7, 12, 1, 4, 13, 2, 3, 9, 0, 11, 5, 10, 8]⟩),
  (⟨12,516,1748,1,1⟩,⟨743,[10, 3, 6, 7, 4, 11, 0, 1, 13, 8, 12, 9, 2, 5],[6, 7, 12, 1, 4, 13, 2, 3, 9, 11, 0, 5, 10, 8]⟩),
  (⟨12,20,1748,1,1⟩,⟨215,[5, 12, 2, 0, 1, 4, 11, 13, 9, 10, 8, 6, 7, 3],[3, 4, 2, 13, 5, 0, 11, 12, 10, 8, 9, 6, 1, 7]⟩),
  (⟨10,0,1748,0,2⟩,⟨328,[0, 1, 2, 3, 6, 7, 5, 9, 11, 12, 13, 8, 4, 10],[0, 1, 2, 3, 12, 6, 4, 5, 11, 7, 13, 8, 9, 10]⟩),
  (⟨9,0,1748,0,2⟩,⟨328,[0, 1, 2, 3, 6, 7, 5, 10, 11, 12, 13, 8, 4, 9],[0, 1, 2, 3, 12, 6, 4, 5, 11, 13, 7, 8, 9, 10]⟩)]
def path6_166 : List (Audit64.Path (Codec64.parse key6_166).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_166 : Quick64.row (Codec64.parse key6_166).rows (cert6_166.map Prod.fst) path6_166 = true := by decide
theorem pass6_166 : test key6_166 keys7 cert6_166 = true := by decide +kernel
theorem row6_166 : ready key6_166 keys7 := bundle _ _ cert6_166 path6_166 audit6_166 pass6_166
def key6_144 : Key := [0, 0, 4, 0, 4, 5, 0, 0, 6, 7, 0, 5, 7, 1, 7, 1, 4, 1, 8, 136, 1, 9, 136, 138]
def cert6_144 : List (Raw64.Move × Ticket) := [
  (⟨6,128,0,0,1⟩,⟨559,[6, 7, 4, 5, 8, 9, 0, 3, 1, 2, 10],[6, 8, 9, 7, 2, 3, 0, 1, 4, 5, 10]⟩),
  (⟨7,0,960,0,2⟩,⟨68,[4, 5, 3, 8, 9, 1, 2, 7, 10, 11, 0, 6],[10, 5, 6, 2, 0, 1, 11, 7, 3, 4, 8, 9]⟩),
  (⟨6,0,960,0,2⟩,⟨185,[0, 3, 8, 9, 6, 10, 11, 1, 2, 4, 5, 7],[0, 7, 8, 1, 9, 10, 4, 11, 2, 3, 5, 6]⟩),
  (⟨9,0,960,0,2⟩,⟨583,[9, 10, 11, 6, 8, 2, 0, 3, 1, 4, 5, 7],[6, 8, 5, 7, 9, 10, 3, 11, 4, 0, 1, 2]⟩),
  (⟨8,0,960,0,2⟩,⟨583,[8, 10, 11, 6, 9, 1, 0, 3, 2, 5, 4, 7],[6, 5, 8, 7, 10, 9, 3, 11, 0, 4, 1, 2]⟩),
  (⟨10,512,960,1,2⟩,⟨543,[2, 9, 6, 7, 5, 10, 4, 1, 3, 11, 12, 8, 0],[12, 7, 0, 8, 6, 4, 2, 3, 11, 1, 5, 9, 10]⟩),
  (⟨10,256,960,1,2⟩,⟨543,[1, 8, 6, 7, 4, 10, 5, 2, 3, 11, 12, 9, 0],[12, 0, 7, 8, 4, 6, 2, 3, 1, 11, 5, 9, 10]⟩),
  (⟨10,128,960,1,2⟩,⟨281,[3, 4, 5, 10, 0, 1, 2, 6, 11, 12, 7, 8, 9],[4, 5, 6, 0, 1, 2, 7, 10, 11, 12, 3, 8, 9]⟩),
  (⟨10,64,960,1,2⟩,⟨341,[1, 2, 11, 12, 10, 7, 6, 0, 3, 8, 9, 4, 5],[7, 0, 1, 8, 11, 12, 6, 5, 9, 10, 4, 2, 3]⟩),
  (⟨10,0,960,1,3⟩,⟨654,[7, 1, 2, 3, 8, 9, 4, 5, 11, 12, 13, 6, 10, 0],[13, 1, 2, 3, 6, 7, 11, 0, 4, 5, 12, 8, 9, 10]⟩)]
def path6_144 : List (Audit64.Path (Codec64.parse key6_144).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_144 : Quick64.row (Codec64.parse key6_144).rows (cert6_144.map Prod.fst) path6_144 = true := by decide
theorem pass6_144 : test key6_144 keys7 cert6_144 = true := by decide +kernel
theorem row6_144 : ready key6_144 keys7 := bundle _ _ cert6_144 path6_144 audit6_144 pass6_144
def key6_164 : Key := [0, 0, 4, 0, 5, 1, 0, 6, 1, 5, 1, 4, 135, 0, 6, 7, 0, 4, 7, 11, 1, 8, 136, 1, 8, 136]
def cert6_164 : List (Raw64.Move × Ticket) := [
  (⟨3,32,0,0,0⟩,⟨334,[8, 3, 9, 10, 2, 4, 7, 5, 0, 6, 1],[8, 10, 4, 1, 5, 7, 9, 6, 0, 2, 3]⟩),
  (⟨3,0,0,0,1⟩,⟨8,[0, 4, 3, 5, 8, 7, 2, 11, 1, 6, 9, 10],[0, 8, 6, 2, 1, 3, 9, 5, 4, 10, 11, 7]⟩)]
def path6_164 : List (Audit64.Path (Codec64.parse key6_164).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_164 : Quick64.row (Codec64.parse key6_164).rows (cert6_164.map Prod.fst) path6_164 = true := by decide
theorem pass6_164 : test key6_164 keys7 cert6_164 = true := by decide +kernel
theorem row6_164 : ready key6_164 keys7 := bundle _ _ cert6_164 path6_164 audit6_164 pass6_164
def key6_374 : Key := [1, 1, 0, 1, 0, 4, 7, 0, 0, 5, 6, 1, 9, 1, 6, 137, 0, 6, 8, 9, 0, 7, 9, 10]
def cert6_374 : List (Raw64.Move × Ticket) := [
  (⟨3,1,0,0,0⟩,⟨239,[3, 4, 6, 5, 0, 1, 9, 7, 8, 2, 10],[4, 5, 9, 0, 1, 3, 2, 7, 8, 6, 10]⟩),
  (⟨3,0,0,0,1⟩,⟨69,[2, 5, 9, 7, 3, 8, 4, 10, 0, 1, 11, 6],[8, 9, 0, 4, 6, 1, 11, 3, 5, 2, 7, 10]⟩)]
def path6_374 : List (Audit64.Path (Codec64.parse key6_374).rows) := [⟨⟨3,by decide⟩,⟨1,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_374 : Quick64.row (Codec64.parse key6_374).rows (cert6_374.map Prod.fst) path6_374 = true := by decide
theorem pass6_374 : test key6_374 keys7 cert6_374 = true := by decide +kernel
theorem row6_374 : ready key6_374 keys7 := bundle _ _ cert6_374 path6_374 audit6_374 pass6_374
def key6_127 : Key := [0, 0, 4, 0, 1, 5, 1, 5, 133, 1, 4, 133, 134, 0, 6, 0, 6, 10, 0, 4, 9, 1, 11, 133, 134, 1, 10, 133, 134, 139, 1, 6, 12, 133, 134, 139, 140]
def cert6_127 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨285,[0, 1, 5, 8, 11, 6, 7, 3, 4, 9, 10, 2, 12],[0, 1, 11, 7, 8, 2, 5, 6, 3, 9, 10, 4, 12]⟩)]
def path6_127 : List (Audit64.Path (Codec64.parse key6_127).rows) := [⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_127 : Quick64.row (Codec64.parse key6_127).rows (cert6_127.map Prod.fst) path6_127 = true := by decide
theorem pass6_127 : test key6_127 keys7 cert6_127 = true := by decide +kernel
theorem row6_127 : ready key6_127 keys7 := bundle _ _ cert6_127 path6_127 audit6_127 pass6_127
def key6_355 : Key := [1, 0, 4, 0, 4, 1, 0, 5, 0, 1, 6, 1, 9, 130, 133, 1, 8, 130, 133, 137, 1, 8, 130, 133, 137, 138, 0, 6, 9, 0, 5, 7, 9, 1, 14, 137, 138, 139]
def cert6_355 : List (Raw64.Move × Ticket) := [
  (⟨0,64,0,0,0⟩,⟨160,[10, 11, 6, 12, 0, 7, 3, 8, 9, 2, 5, 4, 1],[4, 12, 9, 6, 11, 10, 2, 5, 7, 8, 0, 1, 3]⟩),
  (⟨0,0,0,0,1⟩,⟨891,[7, 3, 1, 10, 12, 5, 8, 9, 2, 4, 0, 6, 11, 13],[10, 2, 8, 1, 9, 5, 11, 0, 6, 7, 3, 12, 4, 13]⟩)]
def path6_355 : List (Audit64.Path (Codec64.parse key6_355).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_355 : Quick64.row (Codec64.parse key6_355).rows (cert6_355.map Prod.fst) path6_355 = true := by decide
theorem pass6_355 : test key6_355 keys7 cert6_355 = true := by decide +kernel
theorem row6_355 : ready key6_355 keys7 := bundle _ _ cert6_355 path6_355 audit6_355 pass6_355
def key6_138 : Key := [0, 0, 4, 0, 4, 0, 0, 5, 7, 0, 6, 7, 8, 1, 6, 1, 5, 1, 4, 7]
def cert6_138 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨36,[1, 2, 8, 6, 7, 9, 3, 4, 5, 0],[9, 0, 1, 6, 7, 8, 3, 4, 2, 5]⟩)]
def path6_138 : List (Audit64.Path (Codec64.parse key6_138).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_138 : Quick64.row (Codec64.parse key6_138).rows (cert6_138.map Prod.fst) path6_138 = true := by decide
theorem pass6_138 : test key6_138 keys7 cert6_138 = true := by decide +kernel
theorem row6_138 : ready key6_138 keys7 := bundle _ _ cert6_138 path6_138 audit6_138 pass6_138
def key6_350 : Key := [1, 0, 4, 0, 0, 5, 0, 1, 0, 5, 6, 7, 1, 6, 0, 6, 8, 9, 1, 8, 135, 1, 7, 8, 135, 139]
def cert6_350 : List (Raw64.Move × Ticket) := [
  (⟨10,128,0,0,0⟩,⟨35,[2, 10, 1, 7, 5, 9, 4, 8, 3, 6, 0],[10, 2, 0, 8, 6, 4, 9, 3, 7, 5, 1]⟩),
  (⟨10,0,0,0,1⟩,⟨83,[2, 10, 3, 6, 0, 5, 9, 4, 8, 1, 7, 11],[4, 9, 0, 2, 7, 5, 3, 10, 8, 6, 1, 11]⟩)]
def path6_350 : List (Audit64.Path (Codec64.parse key6_350).rows) := [⟨⟨10,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit6_350 : Quick64.row (Codec64.parse key6_350).rows (cert6_350.map Prod.fst) path6_350 = true := by decide
theorem pass6_350 : test key6_350 keys7 cert6_350 = true := by decide +kernel
theorem row6_350 : ready key6_350 keys7 := bundle _ _ cert6_350 path6_350 audit6_350 pass6_350
def key6_174 : Key := [0, 0, 4, 1, 1, 132, 0, 6, 7, 1, 132, 133, 1, 132, 133, 135, 0, 6, 1, 5, 132, 133, 135, 136, 1, 4, 132, 133, 135, 136, 138, 0, 9, 10, 11, 0, 4, 5, 8, 1, 11]
def cert6_174 : List (Raw64.Move × Ticket) := [
  (⟨2,4096,0,0,0⟩,⟨941,[3, 8, 9, 11, 12, 4, 10, 0, 1, 7, 2, 5, 6],[7, 8, 10, 0, 5, 11, 12, 9, 1, 2, 6, 3, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨625,[12, 4, 10, 13, 3, 11, 7, 2, 8, 9, 5, 6, 0, 1],[12, 13, 7, 4, 1, 10, 11, 6, 8, 9, 2, 5, 0, 3]⟩)]
def path6_174 : List (Audit64.Path (Codec64.parse key6_174).rows) := []
theorem audit6_174 : Quick64.row (Codec64.parse key6_174).rows (cert6_174.map Prod.fst) path6_174 = true := by decide
theorem pass6_174 : test key6_174 keys7 cert6_174 = true := by decide +kernel
theorem row6_174 : ready key6_174 keys7 := bundle _ _ cert6_174 path6_174 audit6_174 pass6_174
def key6_427 : Key := [1, 1, 130, 0, 4, 0, 1, 0, 1, 7, 130, 131, 1, 7, 130, 131, 0, 7, 9, 1, 12, 130, 131, 136, 137, 0, 5, 6, 9, 1, 6, 130, 131, 136, 137, 139, 0, 8, 9, 15]
def cert6_427 : List (Raw64.Move × Ticket) := [
  (⟨11,16,0,0,0⟩,⟨852,[4, 9, 6, 7, 5, 2, 0, 1, 3, 11, 8, 12, 10],[6, 7, 5, 8, 0, 4, 2, 3, 10, 1, 12, 9, 11]⟩),
  (⟨11,0,0,0,1⟩,⟨433,[10, 4, 2, 3, 5, 6, 7, 8, 0, 1, 13, 9, 11, 12],[8, 9, 2, 3, 1, 4, 5, 6, 7, 11, 0, 12, 13, 10]⟩)]
def path6_427 : List (Audit64.Path (Codec64.parse key6_427).rows) := []
theorem audit6_427 : Quick64.row (Codec64.parse key6_427).rows (cert6_427.map Prod.fst) path6_427 = true := by decide
theorem pass6_427 : test key6_427 keys7 cert6_427 = true := by decide +kernel
theorem row6_427 : ready key6_427 keys7 := bundle _ _ cert6_427 path6_427 audit6_427 pass6_427
end Joined64
