import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_20 : Key := [0, 0, 0, 4, 0, 5, 6, 0, 4, 5, 1, 6, 1, 7, 1, 1, 0, 8, 11, 12, 1, 5, 1, 4]
def cert6_20 : List (Raw64.Move × Ticket) := [
  (⟨6,2304,32,0,0⟩,⟨892,[11, 5, 4, 0, 7, 3, 2, 9, 8, 10, 6, 1],[3, 11, 6, 5, 2, 1, 10, 4, 8, 7, 9, 0]⟩),
  (⟨6,2176,32,0,0⟩,⟨892,[11, 5, 4, 0, 8, 3, 2, 9, 7, 10, 6, 1],[3, 11, 6, 5, 2, 1, 10, 8, 4, 7, 9, 0]⟩),
  (⟨5,1280,0,0,0⟩,⟨250,[1, 4, 2, 0, 10, 6, 9, 8, 3, 7, 5, 11],[3, 0, 2, 8, 1, 10, 5, 9, 7, 6, 4, 11]⟩),
  (⟨5,1152,0,0,0⟩,⟨250,[1, 4, 2, 0, 10, 6, 9, 7, 3, 8, 5, 11],[3, 0, 2, 8, 1, 10, 5, 7, 9, 6, 4, 11]⟩),
  (⟨7,256,96,0,1⟩,⟨655,[8, 2, 3, 7, 0, 1, 4, 9, 5, 6, 12, 10, 11],[4, 5, 1, 2, 6, 8, 9, 3, 0, 7, 11, 12, 10]⟩),
  (⟨6,256,32,0,1⟩,⟨640,[11, 6, 0, 1, 5, 7, 4, 2, 9, 10, 8, 3, 12],[2, 3, 7, 11, 6, 4, 1, 5, 10, 8, 9, 0, 12]⟩),
  (⟨6,2048,32,0,1⟩,⟨390,[4, 0, 11, 6, 10, 2, 12, 9, 1, 5, 3, 7, 8],[1, 8, 5, 10, 0, 9, 3, 11, 12, 7, 4, 2, 6]⟩),
  (⟨6,128,32,0,1⟩,⟨640,[11, 6, 0, 1, 5, 8, 4, 2, 9, 10, 7, 3, 12],[2, 3, 7, 11, 6, 4, 1, 10, 5, 8, 9, 0, 12]⟩),
  (⟨5,256,0,0,1⟩,⟨392,[1, 3, 6, 10, 5, 9, 8, 0, 2, 4, 7, 12, 11],[7, 0, 8, 1, 9, 4, 2, 10, 6, 5, 3, 12, 11]⟩),
  (⟨5,1024,0,0,1⟩,⟨467,[1, 11, 0, 12, 9, 6, 4, 3, 7, 8, 5, 10, 2],[2, 0, 12, 7, 6, 10, 5, 8, 9, 4, 11, 1, 3]⟩),
  (⟨5,128,0,0,1⟩,⟨392,[1, 3, 6, 10, 5, 9, 7, 0, 2, 4, 8, 12, 11],[7, 0, 8, 1, 9, 4, 2, 6, 10, 5, 3, 12, 11]⟩),
  (⟨12,3328,3552,1,0⟩,⟨171,[0, 1, 5, 6, 9, 8, 2, 3, 10, 11, 7, 12, 4],[0, 1, 6, 7, 12, 2, 3, 10, 5, 4, 8, 9, 11]⟩),
  (⟨12,3200,3552,1,0⟩,⟨171,[0, 1, 5, 6, 9, 7, 2, 3, 10, 11, 8, 12, 4],[0, 1, 6, 7, 12, 2, 3, 5, 10, 4, 8, 9, 11]⟩),
  (⟨10,2048,480,0,1⟩,⟨494,[0, 12, 6, 10, 11, 9, 3, 1, 7, 8, 2, 4, 5],[0, 7, 10, 6, 11, 12, 2, 8, 9, 5, 3, 4, 1]⟩),
  (⟨7,0,3552,0,2⟩,⟨365,[2, 3, 10, 11, 12, 13, 7, 8, 4, 0, 1, 9, 5, 6],[9, 10, 0, 1, 8, 12, 13, 6, 7, 11, 2, 3, 4, 5]⟩),
  (⟨6,0,3552,0,2⟩,⟨335,[9, 4, 12, 13, 2, 10, 3, 7, 8, 0, 6, 5, 1, 11],[9, 12, 4, 6, 1, 11, 10, 7, 8, 0, 5, 13, 2, 3]⟩),
  (⟨5,0,3552,0,2⟩,⟨335,[9, 4, 12, 13, 3, 11, 2, 7, 8, 1, 5, 6, 0, 10],[12, 9, 6, 4, 1, 10, 11, 7, 8, 0, 13, 5, 2, 3]⟩),
  (⟨12,3072,3552,1,1⟩,⟨836,[13, 7, 8, 0, 1, 2, 3, 4, 9, 5, 6, 12, 10, 11],[3, 4, 5, 6, 7, 9, 10, 1, 2, 8, 12, 13, 11, 0]⟩),
  (⟨12,2304,3552,1,1⟩,⟨770,[8, 12, 10, 0, 1, 5, 9, 2, 13, 11, 6, 4, 3, 7],[3, 4, 7, 12, 11, 5, 10, 13, 0, 6, 2, 9, 1, 8]⟩),
  (⟨12,1280,3552,1,1⟩,⟨770,[8, 12, 11, 1, 0, 6, 9, 3, 13, 10, 5, 4, 2, 7],[4, 3, 12, 7, 11, 10, 5, 13, 0, 6, 9, 2, 1, 8]⟩),
  (⟨12,2176,3552,1,1⟩,⟨770,[7, 12, 10, 0, 1, 5, 9, 2, 13, 11, 6, 4, 3, 8],[3, 4, 7, 12, 11, 5, 10, 0, 13, 6, 2, 9, 1, 8]⟩),
  (⟨12,1152,3552,1,1⟩,⟨770,[7, 12, 11, 1, 0, 6, 9, 3, 13, 10, 5, 4, 2, 8],[4, 3, 12, 7, 11, 10, 5, 0, 13, 6, 9, 2, 1, 8]⟩),
  (⟨12,2112,3552,1,1⟩,⟨535,[1, 5, 6, 10, 2, 12, 11, 9, 7, 8, 13, 0, 3, 4],[11, 0, 4, 12, 13, 1, 2, 8, 9, 7, 3, 6, 5, 10]⟩),
  (⟨12,1056,3552,1,1⟩,⟨535,[0, 6, 5, 11, 3, 12, 10, 9, 7, 8, 13, 1, 2, 4],[0, 11, 12, 4, 13, 2, 1, 8, 9, 7, 6, 3, 5, 10]⟩),
  (⟨11,0,3552,0,2⟩,⟨793,[12, 13, 4, 9, 7, 8, 1, 3, 2, 11, 0, 10, 5, 6],[10, 6, 8, 7, 2, 12, 13, 4, 5, 3, 11, 9, 0, 1]⟩),
  (⟨10,0,3552,0,2⟩,⟨793,[12, 13, 4, 9, 7, 8, 0, 2, 3, 10, 1, 11, 6, 5],[6, 10, 7, 8, 2, 13, 12, 4, 5, 3, 9, 11, 0, 1]⟩),
  (⟨8,0,3552,0,2⟩,⟨365,[2, 3, 10, 11, 12, 13, 8, 7, 4, 0, 1, 9, 5, 6],[9, 10, 0, 1, 8, 12, 13, 7, 6, 11, 2, 3, 4, 5]⟩)]
def path6_20 : List (Audit64.Path (Codec64.parse key6_20).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨9,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_20 : Quick64.row (Codec64.parse key6_20).rows (cert6_20.map Prod.fst) path6_20 = true := by decide
theorem pass6_20 : test key6_20 keys7 cert6_20 = true := by decide +kernel
theorem row6_20 : ready key6_20 keys7 := bundle _ _ cert6_20 path6_20 audit6_20 pass6_20
def key6_113 : Key := [0, 0, 4, 0, 0, 5, 1, 4, 1, 4, 134, 1, 1, 6, 1, 134, 135, 137, 1, 7, 134, 135, 138, 0, 5, 6, 12, 1, 6, 138, 0, 7, 10, 15]
def cert6_113 : List (Raw64.Move × Ticket) := [
  (⟨11,128,0,0,0⟩,⟨241,[12, 3, 2, 11, 0, 7, 9, 8, 10, 1, 4, 5, 6],[4, 9, 2, 1, 10, 11, 12, 5, 7, 6, 8, 3, 0]⟩),
  (⟨11,64,0,0,0⟩,⟨511,[10, 7, 8, 1, 2, 9, 3, 0, 11, 12, 6, 4, 5],[7, 3, 4, 6, 11, 12, 10, 1, 2, 5, 0, 8, 9]⟩),
  (⟨11,32,0,0,0⟩,⟨510,[11, 7, 5, 4, 6, 2, 12, 1, 3, 9, 0, 8, 10],[10, 7, 5, 8, 3, 2, 4, 1, 11, 9, 12, 0, 6]⟩),
  (⟨11,16,0,0,0⟩,⟨510,[11, 7, 4, 5, 6, 2, 12, 1, 3, 9, 0, 8, 10],[10, 7, 5, 8, 2, 3, 4, 1, 11, 9, 12, 0, 6]⟩),
  (⟨11,0,0,0,1⟩,⟨824,[13, 9, 7, 12, 4, 5, 10, 8, 3, 11, 2, 1, 6, 0],[13, 11, 10, 8, 4, 5, 12, 2, 7, 1, 6, 9, 3, 0]⟩)]
def path6_113 : List (Audit64.Path (Codec64.parse key6_113).rows) := [⟨⟨11,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_113 : Quick64.row (Codec64.parse key6_113).rows (cert6_113.map Prod.fst) path6_113 = true := by decide
theorem pass6_113 : test key6_113 keys7 cert6_113 = true := by decide +kernel
theorem row6_113 : ready key6_113 keys7 := bundle _ _ cert6_113 path6_113 audit6_113 pass6_113
def key6_8 : Key := [0, 0, 0, 1, 0, 4, 6, 1, 6, 0, 5, 6, 1, 8, 135, 0, 4, 7, 1, 5, 12, 1, 5, 1, 4, 133, 135, 137, 139, 1, 10, 133, 135, 137, 139, 141]
def cert6_8 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨508,[1, 12, 10, 11, 5, 8, 7, 2, 6, 0, 9, 3, 4],[9, 0, 7, 11, 12, 4, 8, 6, 5, 10, 2, 3, 1]⟩),
  (⟨9,32,0,0,0⟩,⟨316,[2, 4, 0, 3, 5, 1, 7, 10, 9, 11, 12, 8, 6],[2, 5, 0, 3, 1, 4, 12, 6, 11, 8, 7, 9, 10]⟩),
  (⟨9,0,0,0,1⟩,⟨845,[13, 12, 11, 1, 6, 3, 8, 0, 4, 10, 9, 7, 5, 2],[7, 3, 13, 5, 8, 12, 4, 11, 6, 10, 9, 2, 1, 0]⟩)]
def path6_8 : List (Audit64.Path (Codec64.parse key6_8).rows) := [⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_8 : Quick64.row (Codec64.parse key6_8).rows (cert6_8.map Prod.fst) path6_8 = true := by decide
theorem pass6_8 : test key6_8 keys7 cert6_8 = true := by decide +kernel
theorem row6_8 : ready key6_8 keys7 := bundle _ _ cert6_8 path6_8 audit6_8 pass6_8
def key6_142 : Key := [0, 0, 4, 0, 4, 0, 5, 1, 4, 5, 1, 6, 1, 135, 1, 135, 136, 0, 7, 10, 11, 0, 6, 7, 1, 13, 135]
def cert6_142 : List (Raw64.Move × Ticket) := [
  (⟨4,1024,0,0,0⟩,⟨107,[3, 4, 0, 10, 1, 5, 8, 9, 6, 7, 2],[2, 4, 10, 0, 1, 5, 8, 9, 6, 7, 3]⟩),
  (⟨4,0,0,0,1⟩,⟨100,[2, 8, 3, 1, 5, 6, 7, 11, 4, 10, 9, 0],[11, 3, 0, 2, 8, 4, 5, 6, 1, 10, 9, 7]⟩)]
def path6_142 : List (Audit64.Path (Codec64.parse key6_142).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_142 : Quick64.row (Codec64.parse key6_142).rows (cert6_142.map Prod.fst) path6_142 = true := by decide
theorem pass6_142 : test key6_142 keys7 cert6_142 = true := by decide +kernel
theorem row6_142 : ready key6_142 keys7 := bundle _ _ cert6_142 path6_142 audit6_142 pass6_142
def key6_357 : Key := [1, 0, 4, 0, 5, 0, 4, 5, 0, 7, 1, 1, 135, 1, 6, 135, 136, 1, 6, 135, 136, 0, 8, 10, 0, 8, 9, 13]
def cert6_357 : List (Raw64.Move × Ticket) := [
  (⟨0,32,0,0,0⟩,⟨816,[7, 8, 2, 4, 5, 3, 10, 0, 6, 9, 1],[7, 10, 2, 5, 3, 4, 8, 0, 1, 9, 6]⟩),
  (⟨0,64,0,0,0⟩,⟨816,[7, 8, 2, 4, 6, 3, 9, 0, 5, 10, 1],[7, 10, 2, 5, 3, 8, 4, 0, 1, 6, 9]⟩),
  (⟨0,0,0,0,1⟩,⟨725,[11, 2, 7, 8, 9, 10, 4, 0, 5, 6, 1, 3],[7, 10, 1, 11, 6, 8, 9, 2, 3, 4, 5, 0]⟩)]
def path6_357 : List (Audit64.Path (Codec64.parse key6_357).rows) := [⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_357 : Quick64.row (Codec64.parse key6_357).rows (cert6_357.map Prod.fst) path6_357 = true := by decide
theorem pass6_357 : test key6_357 keys7 cert6_357 = true := by decide +kernel
theorem row6_357 : ready key6_357 keys7 := bundle _ _ cert6_357 path6_357 audit6_357 pass6_357
def key6_111 : Key := [0, 0, 4, 0, 0, 1, 4, 6, 1, 5, 6, 0, 6, 7, 1, 7, 1, 7, 137, 0, 4, 5, 10]
def cert6_111 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨90,[6, 0, 1, 4, 9, 7, 8, 2, 5, 3, 10],[1, 2, 7, 9, 3, 8, 0, 5, 6, 4, 10]⟩)]
def path6_111 : List (Audit64.Path (Codec64.parse key6_111).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_111 : Quick64.row (Codec64.parse key6_111).rows (cert6_111.map Prod.fst) path6_111 = true := by decide
theorem pass6_111 : test key6_111 keys7 cert6_111 = true := by decide +kernel
theorem row6_111 : ready key6_111 keys7 := bundle _ _ cert6_111 path6_111 audit6_111 pass6_111
def key6_311 : Key := [1, 0, 0, 4, 5, 1, 130, 1, 5, 130, 0, 5, 0, 9, 1, 0, 7, 9, 11, 1, 10, 130, 134, 0, 6, 7, 10]
def cert6_311 : List (Raw64.Move × Ticket) := [
  (⟨3,128,0,0,0⟩,⟨253,[3, 8, 1, 2, 6, 7, 5, 10, 0, 4, 9],[8, 2, 3, 0, 9, 6, 4, 5, 1, 10, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨347,[1, 2, 7, 11, 9, 6, 0, 4, 3, 8, 5, 10],[6, 0, 1, 8, 7, 10, 5, 2, 9, 4, 11, 3]⟩)]
def path6_311 : List (Audit64.Path (Codec64.parse key6_311).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_311 : Quick64.row (Codec64.parse key6_311).rows (cert6_311.map Prod.fst) path6_311 = true := by decide
theorem pass6_311 : test key6_311 keys7 cert6_311 = true := by decide +kernel
theorem row6_311 : ready key6_311 keys7 := bundle _ _ cert6_311 path6_311 audit6_311 pass6_311
def key6_116 : Key := [0, 0, 4, 0, 0, 6, 0, 4, 5, 7, 0, 7, 1, 6, 1, 6, 1, 5, 9, 1, 4, 9, 138]
def cert6_116 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨49,[5, 2, 8, 1, 4, 6, 7, 10, 9, 0, 3],[9, 3, 1, 10, 4, 0, 5, 6, 2, 8, 7]⟩)]
def path6_116 : List (Audit64.Path (Codec64.parse key6_116).rows) := [⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_116 : Quick64.row (Codec64.parse key6_116).rows (cert6_116.map Prod.fst) path6_116 = true := by decide
theorem pass6_116 : test key6_116 keys7 cert6_116 = true := by decide +kernel
theorem row6_116 : ready key6_116 keys7 := bundle _ _ cert6_116 path6_116 audit6_116 pass6_116
def key6_333 : Key := [1, 0, 1, 1, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 1, 132, 133, 134, 135, 1, 0, 5, 7, 8, 0, 4, 5, 0, 9, 13, 0, 5, 6, 11, 0, 6, 10, 14]
def cert6_333 : List (Raw64.Move × Ticket) := [
  (⟨2,128,0,0,0⟩,⟨160,[12, 9, 7, 6, 11, 5, 0, 3, 4, 2, 10, 8, 1],[6, 12, 9, 7, 8, 5, 3, 2, 11, 1, 10, 4, 0]⟩),
  (⟨2,1,0,0,0⟩,⟨165,[2, 10, 7, 5, 12, 1, 9, 6, 11, 0, 8, 3, 4],[9, 5, 0, 11, 12, 3, 7, 2, 10, 6, 1, 8, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨891,[5, 0, 1, 12, 6, 10, 3, 4, 2, 8, 11, 13, 9, 7],[1, 2, 8, 6, 7, 0, 4, 13, 9, 12, 5, 10, 3, 11]⟩)]
def path6_333 : List (Audit64.Path (Codec64.parse key6_333).rows) := []
theorem audit6_333 : Quick64.row (Codec64.parse key6_333).rows (cert6_333.map Prod.fst) path6_333 = true := by decide
theorem pass6_333 : test key6_333 keys7 cert6_333 = true := by decide +kernel
theorem row6_333 : ready key6_333 keys7 := bundle _ _ cert6_333 path6_333 audit6_333 pass6_333
def key6_136 : Key := [0, 0, 4, 0, 1, 6, 1, 5, 133, 1, 4, 133, 134, 0, 0, 5, 6, 0, 4, 6, 1, 10, 1, 10, 11, 133, 134, 135, 1, 10, 12, 133, 134, 135, 140]
def cert6_136 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨208,[6, 1, 9, 5, 0, 3, 10, 12, 2, 8, 4, 7, 11],[4, 1, 8, 5, 10, 3, 0, 11, 9, 2, 6, 12, 7]⟩)]
def path6_136 : List (Audit64.Path (Codec64.parse key6_136).rows) := [⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_136 : Quick64.row (Codec64.parse key6_136).rows (cert6_136.map Prod.fst) path6_136 = true := by decide
theorem pass6_136 : test key6_136 keys7 cert6_136 = true := by decide +kernel
theorem row6_136 : ready key6_136 keys7 := bundle _ _ cert6_136 path6_136 audit6_136 pass6_136
def key6_416 : Key := [1, 1, 130, 0, 0, 4, 5, 0, 6, 7, 0, 0, 9, 1, 6, 10, 130, 131, 1, 6, 9, 130, 131, 0, 8, 9, 10]
def cert6_416 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨62,[9, 2, 4, 10, 7, 5, 8, 3, 0, 1, 6],[8, 9, 1, 7, 2, 5, 10, 4, 6, 0, 3]⟩)]
def path6_416 : List (Audit64.Path (Codec64.parse key6_416).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_416 : Quick64.row (Codec64.parse key6_416).rows (cert6_416.map Prod.fst) path6_416 = true := by decide
theorem pass6_416 : test key6_416 keys7 cert6_416 = true := by decide +kernel
theorem row6_416 : ready key6_416 keys7 := bundle _ _ cert6_416 path6_416 audit6_416 pass6_416
def key6_422 : Key := [1, 1, 130, 0, 1, 6, 130, 131, 0, 6, 0, 6, 8, 1, 130, 131, 133, 1, 130, 131, 133, 136, 1, 9, 130, 131, 133, 136, 137, 1, 8, 130, 131, 133, 136, 137, 138, 0, 4, 10, 0, 5, 11, 14, 0, 7, 10, 11]
def cert6_422 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨897,[6, 7, 4, 5, 10, 11, 2, 13, 12, 0, 1, 8, 9, 3],[9, 10, 6, 13, 2, 3, 0, 1, 11, 12, 4, 5, 8, 7]⟩)]
def path6_422 : List (Audit64.Path (Codec64.parse key6_422).rows) := []
theorem audit6_422 : Quick64.row (Codec64.parse key6_422).rows (cert6_422.map Prod.fst) path6_422 = true := by decide
theorem pass6_422 : test key6_422 keys7 cert6_422 = true := by decide +kernel
theorem row6_422 : ready key6_422 keys7 := bundle _ _ cert6_422 path6_422 audit6_422 pass6_422
end Joined64
