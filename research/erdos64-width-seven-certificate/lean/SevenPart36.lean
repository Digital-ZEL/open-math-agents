import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_63 : Key := [0, 0, 1, 1, 0, 5, 0, 4, 5, 8, 1, 4, 132, 133, 1, 5, 1, 136, 1, 136, 138, 0, 6, 7, 8, 0, 4, 12, 13]
def cert6_63 : List (Raw64.Move × Ticket) := [
  (⟨2,136,0,0,0⟩,⟨276,[0, 5, 2, 3, 1, 8, 9, 4, 11, 6, 7, 10],[0, 4, 2, 3, 7, 1, 9, 10, 5, 6, 11, 8]⟩),
  (⟨7,256,76,0,1⟩,⟨807,[12, 6, 5, 9, 0, 1, 11, 10, 8, 7, 4, 2, 3],[4, 5, 11, 12, 10, 2, 1, 9, 8, 3, 7, 6, 0]⟩),
  (⟨7,512,76,0,1⟩,⟨807,[12, 6, 5, 8, 0, 1, 11, 10, 9, 7, 4, 2, 3],[4, 5, 11, 12, 10, 2, 1, 9, 3, 8, 7, 6, 0]⟩),
  (⟨6,128,12,0,1⟩,⟨147,[0, 10, 7, 12, 5, 11, 2, 3, 8, 9, 6, 4, 1],[0, 12, 6, 7, 11, 4, 10, 2, 8, 9, 1, 5, 3]⟩),
  (⟨3,128,4,0,1⟩,⟨924,[8, 9, 11, 7, 0, 5, 1, 12, 10, 3, 2, 6, 4],[4, 6, 10, 9, 12, 5, 11, 3, 0, 1, 8, 2, 7]⟩),
  (⟨2,8,0,0,1⟩,⟨452,[4, 12, 1, 7, 8, 9, 11, 2, 3, 0, 6, 5, 10],[9, 2, 7, 8, 0, 11, 10, 3, 4, 5, 12, 6, 1]⟩),
  (⟨2,128,0,0,1⟩,⟨502,[0, 7, 8, 9, 12, 3, 11, 10, 5, 2, 1, 4, 6],[0, 10, 9, 5, 11, 8, 12, 1, 2, 3, 7, 6, 4]⟩),
  (⟨7,0,972,0,2⟩,⟨432,[7, 6, 4, 8, 9, 2, 3, 0, 1, 5, 12, 13, 10, 11],[7, 8, 5, 6, 2, 9, 1, 0, 3, 4, 12, 13, 10, 11]⟩),
  (⟨6,0,972,0,2⟩,⟨213,[11, 5, 8, 9, 1, 2, 3, 12, 13, 7, 6, 0, 4, 10],[11, 4, 5, 6, 12, 1, 10, 9, 2, 3, 13, 0, 7, 8]⟩),
  (⟨3,0,972,0,2⟩,⟨163,[11, 1, 6, 8, 9, 7, 0, 10, 12, 13, 5, 4, 3, 2],[6, 1, 13, 12, 11, 10, 2, 5, 3, 4, 7, 0, 8, 9]⟩),
  (⟨2,0,972,0,2⟩,⟨163,[11, 1, 6, 8, 9, 7, 0, 10, 12, 13, 5, 4, 2, 3],[6, 1, 12, 13, 11, 10, 2, 5, 3, 4, 7, 0, 8, 9]⟩),
  (⟨12,576,972,1,1⟩,⟨220,[4, 12, 6, 10, 0, 2, 3, 5, 9, 11, 13, 1, 8, 7],[4, 11, 5, 6, 0, 7, 2, 13, 12, 8, 3, 9, 1, 10]⟩),
  (⟨12,320,972,1,1⟩,⟨220,[4, 12, 6, 10, 0, 2, 3, 5, 8, 11, 13, 1, 9, 7],[4, 11, 5, 6, 0, 7, 2, 13, 8, 12, 3, 9, 1, 10]⟩),
  (⟨12,192,972,1,1⟩,⟨932,[2, 3, 13, 7, 4, 8, 9, 10, 6, 1, 5, 0, 12, 11],[11, 9, 0, 1, 4, 10, 8, 3, 5, 6, 7, 13, 12, 2]⟩),
  (⟨12,136,972,1,1⟩,⟨700,[7, 11, 13, 1, 2, 4, 8, 9, 6, 12, 3, 0, 5, 10],[11, 3, 4, 10, 5, 12, 8, 0, 6, 7, 13, 1, 9, 2]⟩),
  (⟨12,132,972,1,1⟩,⟨700,[7, 11, 13, 1, 3, 4, 8, 9, 6, 12, 2, 0, 5, 10],[11, 3, 10, 4, 5, 12, 8, 0, 6, 7, 13, 1, 9, 2]⟩),
  (⟨9,0,972,0,2⟩,⟨882,[2, 3, 0, 1, 9, 7, 5, 4, 10, 6, 8, 11, 12, 13],[2, 3, 0, 1, 7, 6, 9, 5, 10, 4, 8, 11, 12, 13]⟩),
  (⟨8,0,972,0,2⟩,⟨882,[2, 3, 0, 1, 8, 7, 5, 4, 10, 6, 9, 11, 12, 13],[2, 3, 0, 1, 7, 6, 9, 5, 4, 10, 8, 11, 12, 13]⟩)]
def path6_63 : List (Audit64.Path (Codec64.parse key6_63).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_63 : Quick64.row (Codec64.parse key6_63).rows (cert6_63.map Prod.fst) path6_63 = true := by decide
theorem pass6_63 : test key6_63 keys7 cert6_63 = true := by decide +kernel
theorem row6_63 : ready key6_63 keys7 := bundle _ _ cert6_63 path6_63 audit6_63 pass6_63
def key6_178 : Key := [0, 0, 4, 1, 1, 132, 1, 4, 132, 133, 1, 5, 132, 133, 134, 0, 1, 10, 1, 0, 6, 7, 0, 10, 12, 13, 0, 4, 5, 10]
def cert6_178 : List (Raw64.Move × Ticket) := [
  (⟨5,384,28,0,0⟩,⟨540,[10, 2, 3, 4, 9, 11, 5, 8, 1, 6, 0, 7],[10, 8, 1, 2, 3, 6, 9, 11, 7, 4, 0, 5]⟩),
  (⟨4,384,12,0,0⟩,⟨742,[8, 0, 2, 3, 4, 11, 7, 5, 9, 6, 1, 10],[1, 10, 2, 3, 4, 7, 9, 6, 0, 8, 11, 5]⟩),
  (⟨5,256,28,0,1⟩,⟨224,[10, 5, 12, 8, 9, 0, 4, 11, 7, 2, 3, 6, 1],[5, 12, 9, 10, 6, 1, 11, 8, 3, 4, 0, 7, 2]⟩),
  (⟨5,128,28,0,1⟩,⟨636,[8, 11, 5, 4, 2, 3, 10, 6, 9, 12, 0, 7, 1],[10, 12, 4, 5, 3, 2, 7, 11, 0, 8, 6, 1, 9]⟩),
  (⟨4,256,12,0,1⟩,⟨244,[11, 6, 4, 0, 5, 2, 3, 8, 10, 12, 9, 7, 1],[3, 12, 5, 6, 2, 4, 1, 11, 7, 10, 8, 0, 9]⟩),
  (⟨4,128,12,0,1⟩,⟨74,[1, 10, 9, 0, 6, 12, 2, 3, 11, 7, 4, 8, 5],[3, 0, 6, 7, 10, 12, 4, 9, 11, 2, 1, 8, 5]⟩),
  (⟨3,128,4,0,1⟩,⟨703,[12, 10, 7, 9, 11, 0, 1, 8, 3, 6, 2, 4, 5],[5, 6, 10, 8, 11, 12, 9, 2, 7, 3, 1, 4, 0]⟩),
  (⟨2,128,0,0,1⟩,⟨525,[9, 4, 5, 0, 1, 12, 6, 11, 2, 3, 8, 7, 10],[3, 4, 8, 9, 1, 2, 6, 11, 10, 0, 12, 7, 5]⟩),
  (⟨12,176,444,1,0⟩,⟨562,[12, 7, 9, 6, 10, 0, 1, 8, 2, 3, 11, 4, 5],[5, 6, 8, 9, 11, 12, 3, 1, 7, 2, 4, 10, 0]⟩),
  (⟨12,392,444,1,0⟩,⟨676,[8, 11, 0, 1, 12, 4, 5, 7, 3, 9, 2, 10, 6],[2, 3, 10, 8, 5, 6, 12, 7, 0, 9, 11, 1, 4]⟩),
  (⟨12,388,444,1,0⟩,⟨676,[8, 11, 0, 1, 12, 4, 5, 7, 2, 9, 3, 10, 6],[2, 3, 8, 10, 5, 6, 12, 7, 0, 9, 11, 1, 4]⟩),
  (⟨7,0,444,0,2⟩,⟨386,[0, 1, 4, 5, 2, 3, 8, 9, 6, 10, 11, 12, 13, 7],[0, 1, 4, 5, 2, 3, 8, 13, 6, 7, 9, 10, 11, 12]⟩),
  (⟨5,0,444,0,2⟩,⟨745,[7, 0, 8, 2, 3, 10, 5, 6, 4, 11, 1, 9, 12, 13],[1, 10, 3, 4, 8, 6, 7, 0, 2, 11, 5, 9, 12, 13]⟩),
  (⟨4,0,444,0,2⟩,⟨745,[7, 1, 8, 2, 3, 10, 4, 6, 5, 11, 0, 9, 12, 13],[10, 1, 3, 4, 6, 8, 7, 0, 2, 11, 5, 9, 12, 13]⟩),
  (⟨3,0,444,0,2⟩,⟨328,[0, 1, 8, 11, 4, 5, 10, 2, 6, 12, 13, 9, 7, 3],[0, 1, 7, 13, 4, 5, 8, 12, 2, 11, 6, 3, 9, 10]⟩),
  (⟨2,0,444,0,2⟩,⟨328,[0, 1, 8, 11, 4, 5, 10, 3, 6, 12, 13, 9, 7, 2],[0, 1, 13, 7, 4, 5, 8, 12, 2, 11, 6, 3, 9, 10]⟩),
  (⟨12,384,444,1,1⟩,⟨215,[10, 12, 8, 0, 1, 7, 6, 13, 2, 3, 9, 4, 5, 11],[3, 4, 8, 9, 11, 12, 6, 5, 2, 10, 0, 13, 1, 7]⟩),
  (⟨12,160,444,1,1⟩,⟨497,[0, 7, 13, 4, 8, 12, 6, 5, 9, 11, 1, 10, 2, 3],[0, 10, 12, 13, 3, 7, 6, 1, 4, 8, 11, 9, 5, 2]⟩),
  (⟨12,144,444,1,1⟩,⟨497,[1, 7, 13, 5, 8, 12, 6, 4, 9, 11, 0, 10, 2, 3],[10, 0, 12, 13, 7, 3, 6, 1, 4, 8, 11, 9, 5, 2]⟩),
  (⟨12,48,444,1,1⟩,⟨196,[10, 11, 2, 3, 7, 6, 13, 0, 1, 8, 12, 4, 5, 9],[7, 8, 2, 3, 11, 12, 5, 4, 9, 13, 0, 1, 10, 6]⟩),
  (⟨12,264,444,1,1⟩,⟨743,[2, 11, 4, 5, 7, 6, 0, 1, 13, 9, 12, 3, 8, 10],[6, 7, 0, 11, 2, 3, 5, 4, 12, 9, 13, 1, 10, 8]⟩),
  (⟨12,136,444,1,1⟩,⟨545,[12, 4, 5, 8, 3, 0, 1, 6, 7, 13, 2, 11, 9, 10],[5, 6, 10, 4, 1, 2, 7, 8, 3, 12, 13, 11, 0, 9]⟩),
  (⟨12,260,444,1,1⟩,⟨743,[3, 11, 4, 5, 7, 6, 0, 1, 13, 9, 12, 2, 8, 10],[6, 7, 11, 0, 2, 3, 5, 4, 12, 9, 13, 1, 10, 8]⟩),
  (⟨12,132,444,1,1⟩,⟨545,[12, 4, 5, 8, 2, 0, 1, 6, 7, 13, 3, 11, 9, 10],[5, 6, 4, 10, 1, 2, 7, 8, 3, 12, 13, 11, 0, 9]⟩),
  (⟨8,0,444,0,2⟩,⟨261,[10, 6, 0, 1, 4, 5, 2, 3, 9, 8, 12, 13, 11, 7],[2, 3, 6, 7, 4, 5, 1, 13, 9, 8, 0, 12, 10, 11]⟩)]
def path6_178 : List (Audit64.Path (Codec64.parse key6_178).rows) := [⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_178 : Quick64.row (Codec64.parse key6_178).rows (cert6_178.map Prod.fst) path6_178 = true := by decide
theorem pass6_178 : test key6_178 keys7 cert6_178 = true := by decide +kernel
theorem row6_178 : ready key6_178 keys7 := bundle _ _ cert6_178 path6_178 audit6_178 pass6_178
def key6_25 : Key := [0, 0, 0, 4, 1, 5, 1, 133, 1, 133, 134, 0, 5, 8, 9, 1, 1, 6, 133, 134, 135, 0, 4, 5, 0, 6, 11, 12, 1, 4, 133, 134, 135, 1, 13, 133, 134, 135, 138, 141]
def cert6_25 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨803,[7, 13, 0, 11, 12, 9, 6, 3, 2, 8, 10, 4, 5, 1],[2, 13, 8, 7, 11, 12, 6, 0, 9, 5, 10, 3, 4, 1]⟩)]
def path6_25 : List (Audit64.Path (Codec64.parse key6_25).rows) := [⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_25 : Quick64.row (Codec64.parse key6_25).rows (cert6_25.map Prod.fst) path6_25 = true := by decide
theorem pass6_25 : test key6_25 keys7 cert6_25 = true := by decide +kernel
theorem row6_25 : ready key6_25 keys7 := bundle _ _ cert6_25 path6_25 audit6_25 pass6_25
def key6_183 : Key := [0, 0, 4, 1, 4, 0, 0, 7, 0, 4, 7, 8, 1, 5, 132, 0, 5, 1, 8, 11, 132, 1, 7, 11, 132]
def cert6_183 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨217,[7, 3, 9, 6, 1, 8, 4, 2, 10, 5, 0],[10, 4, 7, 1, 6, 9, 3, 0, 5, 2, 8]⟩)]
def path6_183 : List (Audit64.Path (Codec64.parse key6_183).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_183 : Quick64.row (Codec64.parse key6_183).rows (cert6_183.map Prod.fst) path6_183 = true := by decide
theorem pass6_183 : test key6_183 keys7 cert6_183 = true := by decide +kernel
theorem row6_183 : ready key6_183 keys7 := bundle _ _ cert6_183 path6_183 audit6_183 pass6_183
def key6_454 : Key := [1, 1, 130, 1, 130, 131, 1, 0, 5, 0, 4, 8, 0, 8, 9, 0, 6, 10, 1, 1, 11, 130, 131, 132, 0, 7, 12, 0, 6, 12, 14]
def cert6_454 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨857,[8, 9, 0, 1, 4, 5, 11, 3, 10, 6, 7, 12, 2],[2, 3, 12, 7, 4, 5, 9, 10, 0, 1, 8, 6, 11]⟩)]
def path6_454 : List (Audit64.Path (Codec64.parse key6_454).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_454 : Quick64.row (Codec64.parse key6_454).rows (cert6_454.map Prod.fst) path6_454 = true := by decide
theorem pass6_454 : test key6_454 keys7 cert6_454 = true := by decide +kernel
theorem row6_454 : ready key6_454 keys7 := bundle _ _ cert6_454 path6_454 audit6_454 pass6_454
def key6_340 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 0, 4, 5, 0, 6, 0, 7, 10, 0, 9, 10, 11, 0, 5, 8, 1, 5, 13, 130, 132, 133]
def cert6_340 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨337,[8, 5, 4, 11, 9, 10, 2, 3, 0, 6, 7, 1],[8, 11, 6, 7, 2, 1, 9, 10, 0, 4, 5, 3]⟩)]
def path6_340 : List (Audit64.Path (Codec64.parse key6_340).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit6_340 : Quick64.row (Codec64.parse key6_340).rows (cert6_340.map Prod.fst) path6_340 = true := by decide
theorem pass6_340 : test key6_340 keys7 cert6_340 = true := by decide +kernel
theorem row6_340 : ready key6_340 keys7 := bundle _ _ cert6_340 path6_340 audit6_340 pass6_340
def key6_290 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 8, 9, 10, 0, 6, 0, 5, 12, 1, 4, 131, 132, 133, 134, 135, 136, 0, 12, 13, 0, 7, 14, 15]
def cert6_290 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨488,[8, 10, 13, 9, 2, 11, 1, 0, 4, 5, 6, 12, 7, 3],[7, 6, 4, 13, 8, 9, 10, 12, 0, 3, 1, 5, 11, 2]⟩)]
def path6_290 : List (Audit64.Path (Codec64.parse key6_290).rows) := []
theorem audit6_290 : Quick64.row (Codec64.parse key6_290).rows (cert6_290.map Prod.fst) path6_290 = true := by decide
theorem pass6_290 : test key6_290 keys7 cert6_290 = true := by decide +kernel
theorem row6_290 : ready key6_290 keys7 := bundle _ _ cert6_290 path6_290 audit6_290 pass6_290
end Joined64
