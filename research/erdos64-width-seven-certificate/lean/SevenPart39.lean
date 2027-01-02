import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_163 : Key := [0, 0, 4, 0, 5, 1, 0, 6, 1, 4, 1, 4, 0, 5, 6, 7, 1, 8, 133, 1, 133, 138, 1, 133, 138, 139, 0, 8, 13, 14]
def cert6_163 : List (Raw64.Move × Ticket) := [
  (⟨6,256,40,0,1⟩,⟨945,[5, 9, 10, 0, 12, 8, 3, 7, 1, 4, 2, 11, 6],[3, 8, 10, 6, 9, 0, 12, 7, 5, 1, 2, 11, 4]⟩),
  (⟨5,256,8,0,1⟩,⟨291,[2, 1, 4, 9, 10, 7, 11, 6, 3, 5, 12, 8, 0],[12, 1, 0, 8, 2, 9, 7, 5, 11, 3, 4, 6, 10]⟩),
  (⟨5,64,8,0,1⟩,⟨632,[8, 5, 7, 3, 4, 12, 1, 6, 9, 10, 0, 2, 11],[10, 6, 11, 3, 4, 1, 7, 2, 0, 8, 9, 12, 5]⟩),
  (⟨3,32,0,0,1⟩,⟨6,[2, 0, 3, 8, 1, 7, 11, 9, 10, 4, 6, 12, 5],[1, 4, 0, 2, 9, 12, 10, 5, 3, 7, 8, 6, 11]⟩),
  (⟨3,64,0,0,1⟩,⟨6,[2, 0, 3, 8, 1, 7, 11, 9, 10, 4, 5, 12, 6],[1, 4, 0, 2, 9, 10, 12, 5, 3, 7, 8, 6, 11]⟩),
  (⟨6,0,1896,0,2⟩,⟨163,[11, 7, 8, 9, 10, 3, 4, 0, 12, 13, 2, 1, 6, 5],[7, 11, 10, 5, 6, 13, 12, 1, 2, 3, 4, 0, 8, 9]⟩),
  (⟨5,0,1896,0,2⟩,⟨163,[11, 7, 8, 9, 10, 3, 4, 0, 12, 13, 2, 1, 5, 6],[7, 11, 10, 5, 6, 12, 13, 1, 2, 3, 4, 0, 8, 9]⟩),
  (⟨3,0,1896,0,2⟩,⟨432,[3, 8, 1, 9, 10, 5, 6, 4, 7, 2, 12, 13, 0, 11],[12, 2, 9, 0, 7, 5, 6, 8, 1, 3, 4, 13, 10, 11]⟩),
  (⟨12,1280,1896,1,1⟩,⟨220,[1, 12, 8, 0, 4, 5, 6, 2, 10, 11, 13, 7, 9, 3],[3, 0, 7, 13, 4, 5, 6, 11, 2, 12, 8, 9, 1, 10]⟩),
  (⟨12,768,1896,1,1⟩,⟨220,[1, 12, 8, 0, 4, 5, 6, 2, 9, 11, 13, 7, 10, 3],[3, 0, 7, 13, 4, 5, 6, 11, 2, 8, 12, 9, 1, 10]⟩),
  (⟨12,264,1896,1,1⟩,⟨932,[5, 6, 13, 3, 1, 9, 10, 0, 8, 7, 2, 4, 12, 11],[7, 4, 10, 3, 11, 0, 1, 9, 8, 5, 6, 13, 12, 2]⟩),
  (⟨12,72,1896,1,1⟩,⟨700,[3, 11, 13, 7, 5, 1, 9, 10, 8, 12, 6, 4, 2, 0],[13, 5, 12, 0, 11, 4, 10, 3, 8, 6, 7, 1, 9, 2]⟩),
  (⟨12,40,1896,1,1⟩,⟨700,[3, 11, 13, 7, 6, 1, 9, 10, 8, 12, 5, 4, 2, 0],[13, 5, 12, 0, 11, 10, 4, 3, 8, 6, 7, 1, 9, 2]⟩),
  (⟨10,0,1896,0,2⟩,⟨882,[5, 6, 4, 7, 10, 3, 2, 1, 0, 8, 9, 11, 12, 13],[8, 7, 6, 5, 2, 0, 1, 3, 9, 10, 4, 11, 12, 13]⟩),
  (⟨9,0,1896,0,2⟩,⟨882,[5, 6, 4, 7, 9, 3, 2, 1, 0, 8, 10, 11, 12, 13],[8, 7, 6, 5, 2, 0, 1, 3, 9, 4, 10, 11, 12, 13]⟩),
  (⟨8,0,1896,0,2⟩,⟨213,[11, 2, 9, 10, 7, 5, 6, 12, 13, 3, 8, 4, 1, 0],[13, 12, 1, 9, 11, 5, 6, 4, 10, 2, 3, 0, 7, 8]⟩)]
def path6_163 : List (Audit64.Path (Codec64.parse key6_163).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_163 : Quick64.row (Codec64.parse key6_163).rows (cert6_163.map Prod.fst) path6_163 = true := by decide
theorem pass6_163 : test key6_163 keys7 cert6_163 = true := by decide +kernel
theorem row6_163 : ready key6_163 keys7 := bundle _ _ cert6_163 path6_163 audit6_163 pass6_163
def key6_104 : Key := [0, 0, 1, 5, 1, 4, 132, 0, 5, 0, 4, 8, 1, 8, 132, 133, 1, 9, 132, 133, 136, 0, 0, 4, 5, 12, 1, 12, 1, 12]
def cert6_104 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,76,0,1⟩,⟨927,[3, 10, 7, 8, 1, 6, 4, 12, 5, 0, 11, 9, 2],[9, 4, 12, 0, 6, 8, 5, 2, 3, 11, 1, 10, 7]⟩),
  (⟨7,2048,76,0,1⟩,⟨927,[3, 11, 7, 8, 1, 6, 4, 12, 5, 0, 10, 9, 2],[9, 4, 12, 0, 6, 8, 5, 2, 3, 11, 10, 1, 7]⟩),
  (⟨6,1024,12,0,1⟩,⟨723,[12, 5, 7, 10, 8, 2, 4, 3, 9, 11, 0, 1, 6],[10, 11, 5, 7, 6, 1, 12, 2, 4, 8, 3, 9, 0]⟩),
  (⟨6,2048,12,0,1⟩,⟨723,[12, 5, 7, 11, 8, 2, 4, 3, 9, 10, 0, 1, 6],[10, 11, 5, 7, 6, 1, 12, 2, 4, 8, 9, 3, 0]⟩),
  (⟨12,2060,3276,1,0⟩,⟨175,[0, 1, 6, 7, 8, 11, 4, 5, 2, 3, 10, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 10, 5, 11]⟩),
  (⟨12,1036,3276,1,0⟩,⟨175,[0, 1, 6, 7, 8, 10, 4, 5, 2, 3, 11, 12, 9],[0, 1, 8, 9, 6, 7, 2, 3, 4, 12, 5, 10, 11]⟩),
  (⟨10,2048,204,0,1⟩,⟨87,[0, 1, 4, 5, 2, 3, 8, 10, 11, 6, 7, 9, 12],[0, 1, 4, 5, 2, 3, 9, 10, 6, 11, 7, 8, 12]⟩),
  (⟨7,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 4, 3, 5, 10, 11, 1, 7, 6, 0, 2],[12, 9, 13, 5, 4, 6, 11, 10, 0, 1, 7, 8, 2, 3]⟩),
  (⟨6,0,3276,0,2⟩,⟨335,[8, 9, 12, 13, 5, 2, 4, 10, 11, 0, 6, 7, 1, 3],[9, 12, 5, 13, 6, 4, 10, 11, 0, 1, 7, 8, 2, 3]⟩),
  (⟨3,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 1, 4, 5, 3, 0, 2, 7, 6],[10, 6, 11, 9, 7, 8, 13, 12, 3, 2, 4, 5, 0, 1]⟩),
  (⟨2,0,3276,0,2⟩,⟨793,[12, 13, 9, 8, 10, 11, 0, 5, 4, 2, 1, 3, 6, 7],[6, 10, 9, 11, 8, 7, 12, 13, 3, 2, 4, 5, 0, 1]⟩),
  (⟨12,2056,3276,1,1⟩,⟨770,[11, 12, 2, 0, 1, 7, 8, 5, 13, 3, 6, 9, 4, 10],[3, 4, 2, 9, 12, 7, 10, 5, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1032,3276,1,1⟩,⟨770,[10, 12, 2, 0, 1, 7, 8, 5, 13, 3, 6, 9, 4, 11],[3, 4, 2, 9, 12, 7, 10, 5, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,72,3276,1,1⟩,⟨535,[1, 7, 6, 2, 5, 12, 3, 8, 10, 11, 13, 0, 4, 9],[11, 0, 3, 6, 12, 4, 2, 1, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,2052,3276,1,1⟩,⟨770,[11, 12, 3, 1, 0, 6, 8, 4, 13, 2, 7, 9, 5, 10],[4, 3, 9, 2, 7, 12, 5, 10, 6, 11, 13, 0, 1, 8]⟩),
  (⟨12,1028,3276,1,1⟩,⟨770,[10, 12, 3, 1, 0, 6, 8, 4, 13, 2, 7, 9, 5, 11],[4, 3, 9, 2, 7, 12, 5, 10, 6, 11, 0, 13, 1, 8]⟩),
  (⟨12,132,3276,1,1⟩,⟨535,[0, 6, 7, 3, 4, 12, 2, 8, 10, 11, 13, 1, 5, 9],[0, 11, 6, 3, 4, 12, 1, 2, 7, 13, 8, 9, 5, 10]⟩),
  (⟨12,12,3276,1,1⟩,⟨840,[13, 10, 11, 0, 1, 4, 5, 9, 8, 6, 7, 12, 2, 3],[3, 4, 12, 13, 5, 6, 9, 10, 8, 7, 1, 2, 11, 0]⟩),
  (⟨11,0,3276,0,2⟩,⟨369,[4, 5, 2, 3, 12, 13, 11, 10, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 7, 6, 4, 5]⟩),
  (⟨10,0,3276,0,2⟩,⟨369,[4, 5, 2, 3, 12, 13, 10, 11, 9, 0, 1, 8, 6, 7],[9, 10, 2, 3, 0, 1, 12, 13, 11, 8, 6, 7, 4, 5]⟩)]
def path6_104 : List (Audit64.Path (Codec64.parse key6_104).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_104 : Quick64.row (Codec64.parse key6_104).rows (cert6_104.map Prod.fst) path6_104 = true := by decide
theorem pass6_104 : test key6_104 keys7 cert6_104 = true := by decide +kernel
theorem row6_104 : ready key6_104 keys7 := bundle _ _ cert6_104 path6_104 audit6_104 pass6_104
def key6_407 : Key := [1, 1, 1, 130, 0, 5, 6, 0, 4, 7, 0, 6, 0, 9, 0, 8, 9, 10, 0, 10, 1, 12, 130, 1, 12, 130, 139]
def cert6_407 : List (Raw64.Move × Ticket) := [
  (⟨2,2,0,0,0⟩,⟨610,[0, 2, 6, 7, 4, 8, 9, 10, 3, 1, 5],[0, 9, 1, 8, 4, 10, 2, 3, 5, 6, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨926,[9, 10, 8, 0, 4, 1, 5, 3, 2, 11, 6, 7],[3, 5, 8, 7, 4, 6, 10, 11, 2, 0, 1, 9]⟩)]
def path6_407 : List (Audit64.Path (Codec64.parse key6_407).rows) := [⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_407 : Quick64.row (Codec64.parse key6_407).rows (cert6_407.map Prod.fst) path6_407 = true := by decide
theorem pass6_407 : test key6_407 keys7 cert6_407 = true := by decide +kernel
theorem row6_407 : ready key6_407 keys7 := bundle _ _ cert6_407 path6_407 audit6_407 pass6_407
def key6_192 : Key := [0, 1, 0, 0, 6, 1, 7, 1, 7, 134, 1, 6, 134, 135, 0, 5, 10, 1, 4, 134, 135, 136, 1, 4, 134, 135, 136, 138, 0, 11, 1, 14, 134, 135, 0, 4, 6, 14]
def cert6_192 : List (Raw64.Move × Ticket) := [
  (⟨6,2,0,0,0⟩,⟨811,[1, 11, 6, 10, 3, 4, 5, 7, 0, 8, 9, 12, 2],[8, 0, 12, 4, 5, 6, 2, 7, 9, 10, 3, 1, 11]⟩),
  (⟨6,0,0,0,1⟩,⟨420,[2, 13, 7, 11, 10, 0, 3, 12, 1, 6, 4, 5, 8, 9],[5, 8, 0, 6, 10, 11, 9, 2, 12, 13, 4, 3, 7, 1]⟩)]
def path6_192 : List (Audit64.Path (Codec64.parse key6_192).rows) := [⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_192 : Quick64.row (Codec64.parse key6_192).rows (cert6_192.map Prod.fst) path6_192 = true := by decide
theorem pass6_192 : test key6_192 keys7 cert6_192 = true := by decide +kernel
theorem row6_192 : ready key6_192 keys7 := bundle _ _ cert6_192 path6_192 audit6_192 pass6_192
def key6_0 : Key := [0, 0, 0, 0, 4, 1, 0, 6, 8, 1, 5, 6, 134, 0, 4, 5, 9, 1, 4, 134, 136, 1, 7, 134, 136, 138, 1, 7, 134, 136, 138, 139, 1, 6, 134, 136, 138, 139, 140, 1, 5]
def cert6_0 : List (Raw64.Move × Ticket) := [
  (⟨6,4096,0,0,0⟩,⟨719,[8, 6, 12, 7, 4, 3, 11, 0, 5, 9, 10, 2, 1],[7, 12, 11, 5, 4, 8, 1, 3, 0, 9, 10, 6, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨893,[11, 8, 6, 0, 13, 1, 3, 4, 9, 10, 7, 5, 12, 2],[3, 5, 13, 6, 7, 11, 2, 10, 1, 8, 9, 0, 12, 4]⟩)]
def path6_0 : List (Audit64.Path (Codec64.parse key6_0).rows) := []
theorem audit6_0 : Quick64.row (Codec64.parse key6_0).rows (cert6_0.map Prod.fst) path6_0 = true := by decide
theorem pass6_0 : test key6_0 keys7 cert6_0 = true := by decide +kernel
theorem row6_0 : ready key6_0 keys7 := bundle _ _ cert6_0 path6_0 audit6_0 pass6_0
def key6_197 : Key := [0, 1, 0, 1, 131, 1, 131, 133, 0, 7, 0, 8, 9, 1, 4, 0, 6, 9, 1, 6, 131, 133, 134, 1, 6, 131, 133, 134, 139, 1, 4, 12, 131, 133, 134, 139, 140, 0, 4, 5, 10]
def cert6_197 : List (Raw64.Move × Ticket) := [
  (⟨11,128,0,0,0⟩,⟨290,[12, 6, 0, 3, 5, 11, 4, 2, 9, 10, 1, 7, 8],[2, 10, 7, 3, 6, 4, 1, 11, 12, 8, 9, 5, 0]⟩),
  (⟨11,0,0,0,1⟩,⟨214,[12, 8, 1, 9, 10, 7, 0, 13, 4, 5, 11, 6, 2, 3],[6, 2, 12, 13, 8, 9, 11, 5, 1, 3, 4, 10, 0, 7]⟩)]
def path6_197 : List (Audit64.Path (Codec64.parse key6_197).rows) := []
theorem audit6_197 : Quick64.row (Codec64.parse key6_197).rows (cert6_197.map Prod.fst) path6_197 = true := by decide
theorem pass6_197 : test key6_197 keys7 cert6_197 = true := by decide +kernel
theorem row6_197 : ready key6_197 keys7 := bundle _ _ cert6_197 path6_197 audit6_197 pass6_197
def key6_434 : Key := [1, 1, 130, 0, 5, 1, 130, 131, 1, 130, 131, 133, 1, 0, 6, 7, 0, 6, 8, 10, 0, 5, 9, 1, 130, 131, 133, 134, 1, 130, 131, 133, 134, 139, 0, 13, 14, 0, 4, 12, 15]
def cert6_434 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨749,[5, 1, 11, 12, 2, 3, 4, 9, 10, 8, 6, 7, 0],[12, 1, 4, 5, 6, 0, 10, 11, 9, 7, 8, 2, 3]⟩),
  (⟨1,0,0,0,1⟩,⟨59,[8, 2, 1, 6, 7, 0, 12, 9, 10, 11, 13, 5, 3, 4],[5, 2, 1, 12, 13, 11, 3, 4, 0, 7, 8, 9, 6, 10]⟩)]
def path6_434 : List (Audit64.Path (Codec64.parse key6_434).rows) := []
theorem audit6_434 : Quick64.row (Codec64.parse key6_434).rows (cert6_434.map Prod.fst) path6_434 = true := by decide
theorem pass6_434 : test key6_434 keys7 cert6_434 = true := by decide +kernel
theorem row6_434 : ready key6_434 keys7 := bundle _ _ cert6_434 path6_434 audit6_434 pass6_434
end Joined64
