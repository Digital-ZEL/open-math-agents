import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_167 : Key := [0, 0, 4, 1, 0, 4, 5, 1, 0, 6, 1, 5, 1, 4, 0, 9, 1, 12, 136, 137, 1, 12, 136, 137, 139, 0, 7, 8, 9]
def cert6_167 : List (Raw64.Move × Ticket) := [
  (⟨4,192,4,0,0⟩,⟨320,[5, 11, 3, 9, 10, 6, 7, 8, 4, 2, 0, 1],[10, 11, 9, 2, 8, 0, 5, 6, 7, 3, 4, 1]⟩),
  (⟨2,192,0,0,0⟩,⟨393,[0, 1, 6, 7, 3, 11, 9, 10, 2, 8, 4, 5],[0, 1, 8, 4, 10, 11, 2, 3, 9, 6, 7, 5]⟩),
  (⟨4,512,4,0,1⟩,⟨827,[6, 7, 12, 10, 2, 8, 9, 0, 1, 3, 11, 4, 5],[7, 8, 4, 9, 11, 12, 0, 1, 5, 6, 3, 10, 2]⟩),
  (⟨4,1024,4,0,1⟩,⟨827,[6, 7, 12, 9, 2, 8, 10, 0, 1, 3, 11, 4, 5],[7, 8, 4, 9, 11, 12, 0, 1, 5, 3, 6, 10, 2]⟩),
  (⟨4,64,4,0,1⟩,⟨931,[9, 10, 12, 2, 1, 6, 0, 11, 8, 7, 4, 5, 3],[6, 4, 3, 12, 10, 11, 5, 9, 8, 0, 1, 7, 2]⟩),
  (⟨4,128,4,0,1⟩,⟨931,[9, 10, 12, 2, 0, 7, 1, 11, 8, 6, 4, 5, 3],[4, 6, 3, 12, 10, 11, 9, 5, 8, 0, 1, 7, 2]⟩),
  (⟨2,64,0,0,1⟩,⟨133,[5, 3, 6, 1, 7, 4, 9, 10, 8, 2, 0, 12, 11],[10, 3, 9, 1, 5, 0, 2, 4, 8, 6, 7, 12, 11]⟩),
  (⟨2,128,0,0,1⟩,⟨133,[5, 3, 7, 0, 6, 4, 9, 10, 8, 2, 1, 12, 11],[3, 10, 9, 1, 5, 0, 4, 2, 8, 6, 7, 12, 11]⟩),
  (⟨12,208,1748,1,0⟩,⟨563,[12, 4, 8, 11, 5, 0, 1, 2, 9, 10, 3, 6, 7],[5, 6, 7, 10, 1, 4, 11, 12, 2, 8, 9, 3, 0]⟩),
  (⟨12,1044,1748,1,0⟩,⟨677,[2, 3, 0, 1, 12, 6, 7, 4, 10, 8, 9, 5, 11],[2, 3, 0, 1, 7, 11, 5, 6, 9, 10, 8, 12, 4]⟩),
  (⟨12,532,1748,1,0⟩,⟨677,[2, 3, 0, 1, 12, 6, 7, 4, 9, 8, 10, 5, 11],[2, 3, 0, 1, 7, 11, 5, 6, 9, 8, 10, 12, 4]⟩),
  (⟨7,0,1748,0,2⟩,⟨745,[4, 1, 2, 9, 10, 5, 7, 11, 6, 3, 0, 8, 12, 13],[10, 1, 2, 9, 0, 5, 8, 6, 11, 3, 4, 7, 12, 13]⟩),
  (⟨6,0,1748,0,2⟩,⟨745,[4, 0, 2, 9, 10, 5, 6, 11, 7, 3, 1, 8, 12, 13],[1, 10, 2, 9, 0, 5, 6, 8, 11, 3, 4, 7, 12, 13]⟩),
  (⟨4,0,1748,0,2⟩,⟨396,[0, 1, 6, 7, 9, 10, 2, 8, 11, 5, 3, 12, 13, 4],[0, 1, 6, 10, 13, 9, 2, 3, 7, 4, 5, 8, 11, 12]⟩),
  (⟨2,0,1748,0,2⟩,⟨266,[5, 11, 0, 1, 6, 7, 9, 10, 8, 2, 12, 13, 3, 4],[2, 3, 9, 12, 13, 0, 4, 5, 8, 6, 7, 1, 10, 11]⟩),
  (⟨12,192,1748,1,1⟩,⟨197,[5, 3, 9, 10, 4, 11, 13, 0, 1, 2, 12, 6, 7, 8],[7, 8, 9, 1, 4, 0, 11, 12, 13, 2, 3, 5, 10, 6]⟩),
  (⟨12,1040,1748,1,1⟩,⟨546,[12, 6, 7, 2, 10, 0, 1, 11, 4, 13, 9, 3, 8, 5],[5, 6, 3, 11, 8, 13, 1, 2, 12, 10, 4, 7, 0, 9]⟩),
  (⟨12,528,1748,1,1⟩,⟨546,[12, 6, 7, 2, 9, 0, 1, 11, 4, 13, 10, 3, 8, 5],[5, 6, 3, 11, 8, 13, 1, 2, 12, 4, 10, 7, 0, 9]⟩),
  (⟨12,144,1748,1,1⟩,⟨497,[1, 4, 13, 6, 2, 12, 11, 7, 8, 3, 0, 5, 9, 10],[10, 0, 4, 9, 1, 11, 3, 7, 8, 12, 13, 6, 5, 2]⟩),
  (⟨12,80,1748,1,1⟩,⟨497,[0, 4, 13, 7, 2, 12, 11, 6, 8, 3, 1, 5, 9, 10],[0, 10, 4, 9, 1, 11, 7, 3, 8, 12, 13, 6, 5, 2]⟩),
  (⟨12,1028,1748,1,1⟩,⟨744,[9, 3, 6, 7, 4, 11, 0, 1, 13, 8, 12, 10, 2, 5],[6, 7, 12, 1, 4, 13, 2, 3, 9, 0, 11, 5, 10, 8]⟩),
  (⟨12,516,1748,1,1⟩,⟨744,[10, 3, 6, 7, 4, 11, 0, 1, 13, 8, 12, 9, 2, 5],[6, 7, 12, 1, 4, 13, 2, 3, 9, 11, 0, 5, 10, 8]⟩),
  (⟨12,20,1748,1,1⟩,⟨216,[5, 12, 2, 0, 1, 4, 11, 13, 9, 10, 8, 6, 7, 3],[3, 4, 2, 13, 5, 0, 11, 12, 10, 8, 9, 6, 1, 7]⟩),
  (⟨10,0,1748,0,2⟩,⟨329,[0, 1, 2, 3, 6, 7, 5, 9, 11, 12, 13, 8, 4, 10],[0, 1, 2, 3, 12, 6, 4, 5, 11, 7, 13, 8, 9, 10]⟩),
  (⟨9,0,1748,0,2⟩,⟨329,[0, 1, 2, 3, 6, 7, 5, 10, 11, 12, 13, 8, 4, 9],[0, 1, 2, 3, 12, 6, 4, 5, 11, 13, 7, 8, 9, 10]⟩)]
def path6_167 : List (Audit64.Path (Codec64.parse key6_167).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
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
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_167 : Quick64.row (Codec64.parse key6_167).rows (cert6_167.map Prod.fst) path6_167 = true := by decide
theorem pass6_167 : test key6_167 keys7 cert6_167 = true := by decide +kernel
theorem row6_167 : ready key6_167 keys7 := bundle _ _ cert6_167 path6_167 audit6_167 pass6_167
def key6_18 : Key := [0, 0, 0, 4, 0, 5, 1, 1, 134, 1, 5, 1, 4, 0, 6, 8, 0, 7, 9, 12, 1, 6, 134, 135, 1, 7, 134, 135, 140, 1, 4, 5]
def cert6_18 : List (Raw64.Move × Ticket) := [
  (⟨12,32,0,0,0⟩,⟨649,[6, 2, 0, 9, 7, 3, 12, 4, 1, 11, 10, 5, 8],[2, 8, 1, 5, 7, 11, 0, 4, 12, 3, 10, 9, 6]⟩),
  (⟨12,16,0,0,0⟩,⟨649,[7, 3, 1, 8, 6, 2, 12, 5, 0, 10, 11, 4, 9],[8, 2, 5, 1, 11, 7, 4, 0, 3, 12, 9, 10, 6]⟩),
  (⟨12,0,0,0,1⟩,⟨800,[6, 7, 12, 10, 11, 2, 3, 0, 1, 4, 5, 13, 8, 9],[7, 8, 5, 6, 9, 10, 0, 1, 12, 13, 3, 4, 2, 11]⟩)]
def path6_18 : List (Audit64.Path (Codec64.parse key6_18).rows) := [⟨⟨12,by decide⟩,⟨6,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_18 : Quick64.row (Codec64.parse key6_18).rows (cert6_18.map Prod.fst) path6_18 = true := by decide
theorem pass6_18 : test key6_18 keys7 cert6_18 = true := by decide +kernel
theorem row6_18 : ready key6_18 keys7 := bundle _ _ cert6_18 path6_18 audit6_18 pass6_18
def key6_153 : Key := [0, 0, 4, 0, 4, 5, 1, 4, 1, 5, 133, 1, 1, 133, 134, 1, 133, 134, 136, 1, 0, 6, 10, 11, 0, 9, 0, 9, 12, 14, 1, 14, 133, 134, 135, 136, 137]
def cert6_153 : List (Raw64.Move × Ticket) := [
  (⟨5,64,0,0,0⟩,⟨790,[7, 8, 0, 1, 11, 10, 12, 2, 9, 5, 6, 3, 4],[2, 3, 7, 11, 12, 9, 10, 0, 1, 8, 5, 4, 6]⟩),
  (⟨5,128,0,0,0⟩,⟨790,[6, 8, 0, 1, 11, 10, 12, 2, 9, 5, 7, 3, 4],[2, 3, 7, 11, 12, 9, 0, 10, 1, 8, 5, 4, 6]⟩),
  (⟨5,16,0,0,0⟩,⟨212,[9, 10, 6, 7, 1, 12, 8, 3, 5, 0, 11, 4, 2],[9, 4, 12, 7, 11, 8, 2, 3, 6, 0, 1, 10, 5]⟩),
  (⟨5,8,0,0,0⟩,⟨212,[9, 10, 6, 7, 0, 12, 8, 4, 5, 1, 11, 3, 2],[4, 9, 12, 11, 7, 8, 2, 3, 6, 0, 1, 10, 5]⟩),
  (⟨5,0,0,0,1⟩,⟨552,[2, 12, 3, 4, 6, 7, 5, 11, 9, 0, 1, 8, 13, 10],[9, 10, 0, 2, 3, 6, 4, 5, 11, 8, 13, 7, 1, 12]⟩)]
def path6_153 : List (Audit64.Path (Codec64.parse key6_153).rows) := [⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_153 : Quick64.row (Codec64.parse key6_153).rows (cert6_153.map Prod.fst) path6_153 = true := by decide
theorem pass6_153 : test key6_153 keys7 cert6_153 = true := by decide +kernel
theorem row6_153 : ready key6_153 keys7 := bundle _ _ cert6_153 path6_153 audit6_153 pass6_153
def key6_28 : Key := [0, 0, 0, 4, 5, 0, 4, 1, 1, 4, 6, 1, 5, 0, 7, 8, 1, 1, 7, 134, 136, 138, 0, 5, 11, 12]
def cert6_28 : List (Raw64.Move × Ticket) := [
  (⟨5,256,0,0,0⟩,⟨277,[3, 0, 1, 6, 4, 5, 8, 10, 9, 7, 2],[1, 2, 10, 0, 4, 5, 3, 9, 6, 8, 7]⟩),
  (⟨5,16,0,0,0⟩,⟨809,[4, 6, 5, 10, 8, 2, 1, 7, 9, 3, 0],[10, 6, 5, 9, 0, 2, 1, 7, 4, 8, 3]⟩),
  (⟨5,0,0,0,1⟩,⟨403,[3, 11, 2, 0, 6, 10, 4, 8, 7, 9, 5, 1],[3, 11, 2, 0, 6, 10, 4, 8, 7, 9, 5, 1]⟩)]
def path6_28 : List (Audit64.Path (Codec64.parse key6_28).rows) := [⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_28 : Quick64.row (Codec64.parse key6_28).rows (cert6_28.map Prod.fst) path6_28 = true := by decide
theorem pass6_28 : test key6_28 keys7 cert6_28 = true := by decide +kernel
theorem row6_28 : ready key6_28 keys7 := bundle _ _ cert6_28 path6_28 audit6_28 pass6_28
def key6_208 : Key := [0, 1, 0, 4, 5, 1, 4, 0, 1, 1, 135, 1, 8, 0, 5, 8, 0, 4, 8, 12, 0, 6, 9, 10]
def cert6_208 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨98,[10, 8, 9, 4, 5, 6, 3, 11, 7, 2, 0, 1],[10, 11, 9, 6, 3, 4, 5, 8, 1, 2, 0, 7]⟩)]
def path6_208 : List (Audit64.Path (Codec64.parse key6_208).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_208 : Quick64.row (Codec64.parse key6_208).rows (cert6_208.map Prod.fst) path6_208 = true := by decide
theorem pass6_208 : test key6_208 keys7 cert6_208 = true := by decide +kernel
theorem row6_208 : ready key6_208 keys7 := bundle _ _ cert6_208 path6_208 audit6_208 pass6_208
def key6_400 : Key := [1, 1, 1, 1, 1, 0, 8, 0, 8, 0, 5, 9, 0, 4, 9, 0, 6, 10, 11, 0, 7, 10, 12]
def cert6_400 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨579,[4, 11, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10],[2, 3, 4, 5, 0, 6, 7, 8, 9, 10, 11, 1]⟩)]
def path6_400 : List (Audit64.Path (Codec64.parse key6_400).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_400 : Quick64.row (Codec64.parse key6_400).rows (cert6_400.map Prod.fst) path6_400 = true := by decide
theorem pass6_400 : test key6_400 keys7 cert6_400 = true := by decide +kernel
theorem row6_400 : ready key6_400 keys7 := bundle _ _ cert6_400 path6_400 audit6_400 pass6_400
def key6_159 : Key := [0, 0, 4, 0, 5, 0, 1, 7, 1, 6, 0, 4, 7, 0, 4, 5, 8, 1, 6, 7, 135, 1, 10, 135, 138]
def cert6_159 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨113,[2, 0, 10, 3, 8, 5, 6, 7, 1, 4, 9],[1, 8, 0, 3, 9, 5, 6, 7, 4, 10, 2]⟩)]
def path6_159 : List (Audit64.Path (Codec64.parse key6_159).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_159 : Quick64.row (Codec64.parse key6_159).rows (cert6_159.map Prod.fst) path6_159 = true := by decide
theorem pass6_159 : test key6_159 keys7 cert6_159 = true := by decide +kernel
theorem row6_159 : ready key6_159 keys7 := bundle _ _ cert6_159 path6_159 audit6_159 pass6_159
def key6_382 : Key := [1, 1, 0, 4, 5, 0, 0, 6, 7, 0, 4, 0, 5, 9, 1, 7, 0, 7, 9, 10, 1, 8, 137]
def cert6_382 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨413,[2, 10, 6, 5, 8, 9, 4, 7, 3, 0, 1],[9, 10, 0, 8, 6, 3, 2, 7, 4, 5, 1]⟩)]
def path6_382 : List (Audit64.Path (Codec64.parse key6_382).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_382 : Quick64.row (Codec64.parse key6_382).rows (cert6_382.map Prod.fst) path6_382 = true := by decide
theorem pass6_382 : test key6_382 keys7 cert6_382 = true := by decide +kernel
theorem row6_382 : ready key6_382 keys7 := bundle _ _ cert6_382 path6_382 audit6_382 pass6_382
def key6_161 : Key := [0, 0, 4, 0, 5, 0, 5, 6, 1, 6, 1, 7, 1, 4, 134, 135, 1, 4, 134, 135, 136, 0, 8, 9, 0, 12, 1, 13, 134, 135, 136, 137, 1, 13, 136, 137, 140]
def cert6_161 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨389,[2, 4, 12, 3, 10, 6, 7, 9, 1, 5, 8, 11, 0],[12, 8, 0, 3, 1, 9, 5, 6, 10, 7, 4, 11, 2]⟩)]
def path6_161 : List (Audit64.Path (Codec64.parse key6_161).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_161 : Quick64.row (Codec64.parse key6_161).rows (cert6_161.map Prod.fst) path6_161 = true := by decide
theorem pass6_161 : test key6_161 keys7 cert6_161 = true := by decide +kernel
theorem row6_161 : ready key6_161 keys7 := bundle _ _ cert6_161 path6_161 audit6_161 pass6_161
def key6_388 : Key := [1, 1, 0, 5, 1, 1, 133, 0, 1, 9, 133, 134, 0, 6, 10, 0, 7, 8, 9, 0, 4, 9, 0, 6, 11, 13]
def cert6_388 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨97,[8, 7, 10, 2, 3, 4, 0, 11, 1, 5, 6, 9],[6, 8, 3, 4, 5, 9, 10, 1, 0, 11, 2, 7]⟩)]
def path6_388 : List (Audit64.Path (Codec64.parse key6_388).rows) := [⟨⟨6,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit6_388 : Quick64.row (Codec64.parse key6_388).rows (cert6_388.map Prod.fst) path6_388 = true := by decide
theorem pass6_388 : test key6_388 keys7 cert6_388 = true := by decide +kernel
theorem row6_388 : ready key6_388 keys7 := bundle _ _ cert6_388 path6_388 audit6_388 pass6_388
def key6_265 : Key := [0, 1, 4, 0, 0, 0, 7, 1, 131, 0, 4, 7, 8, 1, 6, 8, 131, 135, 1, 6, 7, 131, 135, 0, 4, 6, 9]
def cert6_265 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨894,[5, 8, 6, 2, 1, 10, 4, 0, 7, 3, 9],[7, 4, 3, 9, 6, 0, 2, 8, 1, 10, 5]⟩)]
def path6_265 : List (Audit64.Path (Codec64.parse key6_265).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_265 : Quick64.row (Codec64.parse key6_265).rows (cert6_265.map Prod.fst) path6_265 = true := by decide
theorem pass6_265 : test key6_265 keys7 cert6_265 = true := by decide +kernel
theorem row6_265 : ready key6_265 keys7 := bundle _ _ cert6_265 path6_265 audit6_265 pass6_265
def key6_62 : Key := [0, 0, 1, 0, 6, 1, 4, 132, 1, 5, 132, 134, 0, 5, 7, 0, 4, 7, 10, 0, 4, 5, 6]
def cert6_62 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨362,[6, 7, 4, 5, 9, 2, 8, 3, 0, 1],[8, 9, 5, 7, 2, 3, 0, 1, 6, 4]⟩)]
def path6_62 : List (Audit64.Path (Codec64.parse key6_62).rows) := []
theorem audit6_62 : Quick64.row (Codec64.parse key6_62).rows (cert6_62.map Prod.fst) path6_62 = true := by decide
theorem pass6_62 : test key6_62 keys7 cert6_62 = true := by decide +kernel
theorem row6_62 : ready key6_62 keys7 := bundle _ _ cert6_62 path6_62 audit6_62 pass6_62
end Joined64
