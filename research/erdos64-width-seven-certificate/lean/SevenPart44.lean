import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_39 : Key := [0, 0, 0, 5, 0, 4, 5, 0, 5, 7, 1, 8, 1, 6, 1, 4, 136, 1, 4, 136, 137, 0, 6, 1, 13, 136, 137, 138, 1, 13, 136, 137, 138, 140]
def cert6_39 : List (Raw64.Move × Ticket) := [
  (⟨5,1088,0,0,0⟩,⟨229,[3, 9, 10, 6, 11, 7, 8, 1, 4, 2, 5, 0],[11, 7, 9, 0, 8, 10, 3, 5, 6, 1, 2, 4]⟩),
  (⟨5,2112,0,0,0⟩,⟨229,[3, 9, 11, 6, 10, 7, 8, 1, 4, 2, 5, 0],[11, 7, 9, 0, 8, 10, 3, 5, 6, 1, 4, 2]⟩),
  (⟨5,256,0,0,1⟩,⟨830,[6, 12, 7, 5, 2, 10, 11, 4, 1, 3, 9, 0, 8],[11, 8, 4, 9, 7, 3, 0, 2, 12, 10, 5, 6, 1]⟩),
  (⟨5,1024,0,0,1⟩,⟨807,[12, 6, 1, 11, 2, 4, 9, 0, 10, 5, 3, 7, 8],[7, 2, 4, 10, 5, 9, 1, 11, 12, 6, 8, 3, 0]⟩),
  (⟨5,2048,0,0,1⟩,⟨807,[12, 6, 1, 10, 2, 4, 9, 0, 11, 5, 3, 7, 8],[7, 2, 4, 10, 5, 9, 1, 11, 12, 6, 3, 8, 0]⟩),
  (⟨5,64,0,0,1⟩,⟨401,[2, 12, 4, 9, 3, 6, 10, 11, 1, 5, 0, 7, 8],[10, 8, 0, 4, 2, 9, 5, 11, 12, 3, 6, 7, 1]⟩),
  (⟨5,128,0,0,1⟩,⟨830,[6, 12, 8, 5, 2, 10, 11, 4, 1, 3, 9, 0, 7],[11, 8, 4, 9, 7, 3, 0, 12, 2, 10, 5, 6, 1]⟩),
  (⟨7,0,3552,0,2⟩,⟨163,[9, 4, 6, 10, 11, 5, 2, 0, 12, 13, 1, 3, 7, 8],[7, 10, 6, 11, 1, 5, 2, 12, 13, 0, 3, 4, 8, 9]⟩),
  (⟨6,0,3552,0,2⟩,⟨213,[9, 1, 10, 11, 4, 7, 8, 12, 13, 5, 6, 2, 3, 0],[13, 1, 11, 12, 4, 9, 10, 5, 6, 0, 2, 3, 7, 8]⟩),
  (⟨5,0,3552,0,2⟩,⟨432,[5, 6, 3, 10, 11, 7, 8, 2, 4, 1, 12, 13, 0, 9],[12, 9, 7, 2, 8, 0, 1, 5, 6, 13, 3, 4, 10, 11]⟩),
  (⟨12,2112,3552,1,1⟩,⟨220,[3, 12, 6, 0, 2, 7, 8, 1, 11, 9, 13, 4, 10, 5],[3, 7, 4, 0, 11, 13, 2, 5, 6, 9, 12, 8, 1, 10]⟩),
  (⟨12,1088,3552,1,1⟩,⟨220,[3, 12, 6, 0, 2, 7, 8, 1, 10, 9, 13, 4, 11, 5],[3, 7, 4, 0, 11, 13, 2, 5, 6, 9, 8, 12, 1, 10]⟩),
  (⟨12,288,3552,1,1⟩,⟨700,[5, 9, 13, 4, 7, 3, 10, 11, 6, 12, 8, 2, 1, 0],[13, 12, 11, 5, 3, 0, 8, 4, 10, 1, 6, 7, 9, 2]⟩),
  (⟨12,160,3552,1,1⟩,⟨700,[5, 9, 13, 4, 8, 3, 10, 11, 6, 12, 7, 2, 1, 0],[13, 12, 11, 5, 3, 0, 8, 10, 4, 1, 6, 7, 9, 2]⟩),
  (⟨12,96,3552,1,1⟩,⟨932,[7, 8, 13, 5, 3, 10, 11, 0, 6, 4, 1, 2, 12, 9],[7, 10, 11, 4, 9, 3, 8, 0, 1, 13, 5, 6, 12, 2]⟩),
  (⟨11,0,3552,0,2⟩,⟨882,[7, 8, 2, 4, 11, 5, 1, 3, 0, 6, 10, 9, 12, 13],[8, 6, 2, 7, 3, 5, 9, 0, 1, 11, 10, 4, 12, 13]⟩),
  (⟨10,0,3552,0,2⟩,⟨882,[7, 8, 2, 4, 10, 5, 1, 3, 0, 6, 11, 9, 12, 13],[8, 6, 2, 7, 3, 5, 9, 0, 1, 11, 4, 10, 12, 13]⟩),
  (⟨8,0,3552,0,2⟩,⟨163,[9, 4, 6, 10, 11, 5, 2, 0, 12, 13, 1, 3, 8, 7],[7, 10, 6, 11, 1, 5, 2, 13, 12, 0, 3, 4, 8, 9]⟩)]
def path6_39 : List (Audit64.Path (Codec64.parse key6_39).rows) := [⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_39 : Quick64.row (Codec64.parse key6_39).rows (cert6_39.map Prod.fst) path6_39 = true := by decide
theorem pass6_39 : test key6_39 keys7 cert6_39 = true := by decide +kernel
theorem row6_39 : ready key6_39 keys7 := bundle _ _ cert6_39 path6_39 audit6_39 pass6_39
def key6_89 : Key := [0, 0, 1, 4, 1, 5, 132, 0, 4, 0, 5, 8, 1, 8, 132, 133, 1, 9, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_89 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[3, 10, 7, 8, 0, 6, 4, 12, 5, 1, 11, 9, 2],[4, 9, 12, 0, 6, 8, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[3, 11, 7, 8, 0, 6, 4, 12, 5, 1, 10, 9, 2],[4, 9, 12, 0, 6, 8, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 5, 7, 10, 8, 2, 4, 3, 9, 11, 1, 0, 6],[11, 10, 5, 7, 6, 1, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 5, 7, 11, 8, 2, 4, 3, 9, 10, 1, 0, 6],[11, 10, 5, 7, 6, 1, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨170,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨170,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨43,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 3, 5, 10, 11, 0, 7, 6, 1, 2],[9, 12, 13, 5, 4, 6, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 2, 4, 10, 11, 1, 6, 7, 0, 3],[12, 9, 5, 13, 6, 4, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 4, 5, 3, 1, 2, 7, 6],[6, 10, 11, 9, 7, 8, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 5, 4, 2, 0, 3, 6, 7],[10, 6, 9, 11, 8, 7, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 1, 0, 7, 8, 5, 13, 3, 6, 9, 4, 10],[4, 3, 2, 9, 12, 7, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 1, 0, 7, 8, 5, 13, 3, 6, 9, 4, 11],[4, 3, 2, 9, 12, 7, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,72,3276,1,1⟩,⟨535,[0, 7, 6, 2, 5, 12, 3, 8, 10, 11, 13, 1, 4, 9],[0, 11, 3, 6, 12, 4, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 0, 1, 6, 8, 4, 13, 2, 7, 9, 5, 10],[3, 4, 9, 2, 7, 12, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 0, 1, 6, 8, 4, 13, 2, 7, 9, 5, 11],[3, 4, 9, 2, 7, 12, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,132,3276,1,1⟩,⟨535,[1, 6, 7, 3, 4, 12, 2, 8, 10, 11, 13, 0, 5, 9],[11, 0, 6, 3, 4, 12, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨835,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨363,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨363,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_89 : List (Audit64.Path (Codec64.parse key6_89).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_89 : Quick64.row (Codec64.parse key6_89).rows (cert6_89.map Prod.fst) path6_89 = true := by decide
theorem pass6_89 : test key6_89 keys7 cert6_89 = true := by decide +kernel
theorem row6_89 : ready key6_89 keys7 := bundle _ _ cert6_89 path6_89 audit6_89 pass6_89
def key6_234 : Key := [0, 1, 1, 131, 0, 0, 7, 1, 131, 132, 0, 4, 7, 0, 4, 5, 6, 1, 10, 0, 7, 8, 9, 1, 4, 8, 135]
def cert6_234 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨483,[9, 8, 11, 3, 4, 5, 1, 2, 7, 6, 10, 0],[11, 6, 7, 3, 4, 5, 9, 8, 1, 0, 10, 2]⟩)]
def path6_234 : List (Audit64.Path (Codec64.parse key6_234).rows) := [⟨⟨10,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_234 : Quick64.row (Codec64.parse key6_234).rows (cert6_234.map Prod.fst) path6_234 = true := by decide
theorem pass6_234 : test key6_234 keys7 cert6_234 = true := by decide +kernel
theorem row6_234 : ready key6_234 keys7 := bundle _ _ cert6_234 path6_234 audit6_234 pass6_234
def key6_77 : Key := [0, 0, 1, 4, 1, 4, 0, 5, 0, 5, 1, 1, 136, 1, 8, 136, 137, 1, 9, 136, 137, 138, 0, 8, 10, 0, 9, 11, 14, 1, 4, 5, 136, 137, 138, 139]
def cert6_77 : List (Raw64.Move × Ticket) := [
  (⟨12,8,0,0,0⟩,⟨134,[4, 5, 2, 0, 10, 11, 1, 6, 7, 3, 8, 9, 12],[3, 6, 2, 9, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,4,0,0,0⟩,⟨134,[4, 5, 3, 0, 10, 11, 1, 6, 7, 2, 8, 9, 12],[3, 6, 9, 2, 0, 1, 7, 8, 10, 11, 4, 5, 12]⟩),
  (⟨12,0,0,0,1⟩,⟨904,[6, 7, 0, 13, 8, 9, 10, 11, 12, 1, 4, 5, 2, 3],[2, 9, 12, 13, 10, 11, 0, 1, 4, 5, 6, 7, 8, 3]⟩)]
def path6_77 : List (Audit64.Path (Codec64.parse key6_77).rows) := []
theorem audit6_77 : Quick64.row (Codec64.parse key6_77).rows (cert6_77.map Prod.fst) path6_77 = true := by decide
theorem pass6_77 : test key6_77 keys7 cert6_77 = true := by decide +kernel
theorem row6_77 : ready key6_77 keys7 := bundle _ _ cert6_77 path6_77 audit6_77 pass6_77
def key6_292 : Key := [1, 0, 0, 0, 4, 1, 5, 130, 1, 130, 134, 1, 6, 1, 6, 0, 8, 9, 1, 5, 130, 134, 135, 0, 5, 6, 7, 0, 7, 12, 13]
def cert6_292 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨115,[4, 11, 0, 10, 9, 1, 8, 5, 2, 3, 6, 7, 12],[2, 5, 8, 9, 0, 7, 10, 11, 6, 4, 3, 1, 12]⟩)]
def path6_292 : List (Audit64.Path (Codec64.parse key6_292).rows) := [⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_292 : Quick64.row (Codec64.parse key6_292).rows (cert6_292.map Prod.fst) path6_292 = true := by decide
theorem pass6_292 : test key6_292 keys7 cert6_292 = true := by decide +kernel
theorem row6_292 : ready key6_292 keys7 := bundle _ _ cert6_292 path6_292 audit6_292 pass6_292
def key6_95 : Key := [0, 0, 1, 5, 0, 0, 7, 1, 0, 5, 7, 8, 0, 4, 5, 9, 1, 4, 7, 132, 1, 4, 8, 132, 138]
def cert6_95 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨406,[7, 10, 4, 8, 5, 2, 0, 6, 1, 9, 3],[6, 8, 5, 10, 2, 4, 7, 0, 3, 9, 1]⟩)]
def path6_95 : List (Audit64.Path (Codec64.parse key6_95).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_95 : Quick64.row (Codec64.parse key6_95).rows (cert6_95.map Prod.fst) path6_95 = true := by decide
theorem pass6_95 : test key6_95 keys7 cert6_95 = true := by decide +kernel
theorem row6_95 : ready key6_95 keys7 := bundle _ _ cert6_95 path6_95 audit6_95 pass6_95
def key6_347 : Key := [1, 0, 1, 130, 1, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 0, 8, 0, 9, 10, 0, 4, 10, 11, 1, 5, 132, 133, 0, 5, 6, 7, 0, 5, 8, 9]
def cert6_347 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨18,[8, 1, 4, 2, 3, 5, 9, 0, 6, 10, 11, 12, 7],[7, 1, 3, 4, 2, 5, 8, 12, 0, 6, 9, 10, 11]⟩)]
def path6_347 : List (Audit64.Path (Codec64.parse key6_347).rows) := [⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_347 : Quick64.row (Codec64.parse key6_347).rows (cert6_347.map Prod.fst) path6_347 = true := by decide
theorem pass6_347 : test key6_347 keys7 cert6_347 = true := by decide +kernel
theorem row6_347 : ready key6_347 keys7 := bundle _ _ cert6_347 path6_347 audit6_347 pass6_347
def key6_308 : Key := [1, 0, 0, 4, 1, 6, 130, 1, 6, 130, 133, 0, 4, 5, 0, 9, 0, 5, 8, 0, 5, 7, 11, 1, 10, 130, 133, 134, 1, 10, 130, 133, 134, 139]
def cert6_308 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨754,[11, 0, 2, 6, 5, 1, 7, 8, 3, 4, 9, 10],[1, 5, 2, 8, 9, 4, 3, 6, 7, 10, 11, 0]⟩)]
def path6_308 : List (Audit64.Path (Codec64.parse key6_308).rows) := []
theorem audit6_308 : Quick64.row (Codec64.parse key6_308).rows (cert6_308.map Prod.fst) path6_308 = true := by decide
theorem pass6_308 : test key6_308 keys7 cert6_308 = true := by decide +kernel
theorem row6_308 : ready key6_308 keys7 := bundle _ _ cert6_308 path6_308 audit6_308 pass6_308
end Joined64
