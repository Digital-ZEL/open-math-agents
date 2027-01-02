import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_390 : Key := [1, 1, 1, 0, 0, 0, 7, 8, 0, 7, 0, 4, 5, 10, 1, 7, 1, 8, 130, 131, 132, 1, 10, 0, 6, 8, 9]
def cert6_390 : List (Raw64.Move × Ticket) := [
  (⟨2,1280,3,0,0⟩,⟨742,[10, 11, 0, 1, 2, 5, 8, 9, 7, 3, 4, 6],[2, 3, 4, 9, 10, 5, 11, 8, 6, 7, 0, 1]⟩),
  (⟨0,258,0,0,0⟩,⟨818,[9, 8, 0, 1, 4, 10, 11, 7, 6, 3, 2, 5],[2, 3, 10, 9, 4, 11, 8, 7, 1, 0, 5, 6]⟩),
  (⟨2,256,3,0,1⟩,⟨74,[4, 6, 7, 11, 3, 12, 0, 1, 5, 8, 2, 10, 9],[6, 7, 10, 4, 0, 8, 1, 2, 9, 12, 11, 3, 5]⟩),
  (⟨2,1024,3,0,1⟩,⟨244,[5, 3, 2, 11, 9, 0, 1, 10, 6, 12, 7, 8, 4],[5, 6, 2, 1, 12, 0, 8, 10, 11, 4, 7, 3, 9]⟩),
  (⟨1,256,1,0,1⟩,⟨704,[12, 6, 8, 7, 5, 4, 11, 10, 1, 3, 0, 2, 9],[10, 8, 11, 9, 5, 4, 1, 3, 2, 12, 7, 6, 0]⟩),
  (⟨0,256,0,0,1⟩,⟨462,[3, 9, 4, 7, 11, 12, 2, 10, 8, 1, 5, 6, 0],[12, 9, 6, 0, 2, 10, 11, 3, 8, 1, 7, 4, 5]⟩),
  (⟨0,2,0,0,1⟩,⟨829,[8, 10, 9, 2, 7, 11, 4, 0, 6, 1, 12, 5, 3],[7, 9, 3, 12, 6, 11, 8, 4, 0, 2, 1, 5, 10]⟩),
  (⟨12,772,1799,1,0⟩,⟨563,[12, 8, 7, 3, 6, 4, 11, 10, 0, 1, 5, 2, 9],[8, 9, 11, 3, 5, 10, 4, 2, 1, 12, 7, 6, 0]⟩),
  (⟨12,1282,1799,1,0⟩,⟨677,[10, 5, 4, 11, 12, 2, 9, 8, 1, 7, 0, 6, 3],[10, 8, 5, 12, 2, 1, 11, 9, 7, 6, 0, 3, 4]⟩),
  (⟨12,1281,1799,1,0⟩,⟨677,[10, 5, 4, 11, 12, 2, 9, 8, 0, 7, 1, 6, 3],[8, 10, 5, 12, 2, 1, 11, 9, 7, 6, 0, 3, 4]⟩),
  (⟨9,1024,263,0,1⟩,⟨524,[6, 8, 2, 3, 11, 12, 0, 1, 9, 5, 7, 10, 4],[6, 7, 2, 3, 12, 9, 0, 10, 1, 8, 11, 4, 5]⟩),
  (⟨8,512,7,0,1⟩,⟨843,[12, 0, 1, 6, 4, 9, 11, 3, 10, 5, 7, 8, 2],[1, 2, 12, 7, 4, 9, 3, 10, 11, 5, 8, 6, 0]⟩),
  (⟨2,0,1799,0,2⟩,⟨745,[8, 4, 10, 0, 1, 6, 2, 3, 9, 5, 11, 7, 12, 13],[3, 4, 6, 7, 1, 9, 5, 11, 0, 8, 2, 10, 12, 13]⟩),
  (⟨1,0,1799,0,2⟩,⟨329,[4, 11, 10, 5, 2, 9, 6, 0, 3, 12, 13, 7, 8, 1],[7, 13, 4, 8, 0, 3, 6, 11, 12, 5, 2, 1, 9, 10]⟩),
  (⟨0,0,1799,0,2⟩,⟨329,[4, 11, 10, 5, 2, 9, 6, 1, 3, 12, 13, 7, 8, 0],[13, 7, 4, 8, 0, 3, 6, 11, 12, 5, 2, 1, 9, 10]⟩),
  (⟨12,1280,1799,1,1⟩,⟨216,[6, 12, 10, 4, 11, 8, 3, 13, 0, 1, 7, 2, 9, 5],[8, 9, 11, 6, 3, 13, 0, 10, 5, 12, 2, 4, 1, 7]⟩),
  (⟨12,768,1799,1,1⟩,⟨497,[11, 8, 13, 2, 10, 12, 3, 9, 7, 5, 4, 6, 0, 1],[12, 13, 3, 6, 10, 9, 11, 8, 1, 7, 4, 0, 5, 2]⟩),
  (⟨12,516,1799,1,1⟩,⟨197,[6, 5, 0, 1, 8, 3, 13, 4, 11, 10, 12, 2, 9, 7],[2, 3, 11, 5, 7, 1, 0, 13, 4, 12, 9, 8, 10, 6]⟩),
  (⟨12,260,1799,1,1⟩,⟨497,[4, 8, 13, 9, 10, 12, 3, 2, 7, 5, 11, 6, 0, 1],[12, 13, 7, 6, 0, 9, 11, 8, 1, 3, 4, 10, 5, 2]⟩),
  (⟨12,1026,1799,1,1⟩,⟨744,[0, 5, 2, 9, 8, 3, 4, 11, 13, 7, 12, 1, 10, 6],[0, 11, 2, 5, 6, 1, 13, 9, 4, 3, 12, 7, 10, 8]⟩),
  (⟨12,258,1799,1,1⟩,⟨546,[12, 2, 9, 10, 1, 4, 11, 3, 8, 13, 0, 5, 7, 6],[10, 4, 1, 7, 5, 11, 13, 12, 8, 2, 3, 6, 0, 9]⟩),
  (⟨12,1025,1799,1,1⟩,⟨744,[1, 5, 2, 9, 8, 3, 4, 11, 13, 7, 12, 0, 10, 6],[11, 0, 2, 5, 6, 1, 13, 9, 4, 3, 12, 7, 10, 8]⟩),
  (⟨12,257,1799,1,1⟩,⟨546,[12, 2, 9, 10, 0, 4, 11, 3, 8, 13, 1, 5, 7, 6],[4, 10, 1, 7, 5, 11, 13, 12, 8, 2, 3, 6, 0, 9]⟩),
  (⟨10,0,1799,0,2⟩,⟨266,[6, 3, 4, 11, 2, 9, 0, 1, 7, 10, 12, 13, 5, 8],[6, 7, 4, 1, 2, 12, 0, 8, 13, 5, 9, 3, 10, 11]⟩),
  (⟨9,0,1799,0,2⟩,⟨745,[8, 11, 10, 0, 1, 6, 9, 3, 2, 5, 4, 7, 12, 13],[3, 4, 8, 7, 10, 9, 5, 11, 0, 6, 2, 1, 12, 13]⟩),
  (⟨8,0,1799,0,2⟩,⟨396,[4, 11, 2, 9, 0, 1, 10, 7, 3, 6, 5, 12, 13, 8],[4, 5, 2, 8, 0, 10, 9, 7, 13, 3, 6, 1, 11, 12]⟩)]
def path6_390 : List (Audit64.Path (Codec64.parse key6_390).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_390 : Quick64.row (Codec64.parse key6_390).rows (cert6_390.map Prod.fst) path6_390 = true := by decide
theorem pass6_390 : test key6_390 keys7 cert6_390 = true := by decide +kernel
theorem row6_390 : ready key6_390 keys7 := bundle _ _ cert6_390 path6_390 audit6_390 pass6_390
def key6_334 : Key := [1, 0, 1, 5, 0, 5, 0, 7, 1, 0, 7, 8, 0, 4, 5, 1, 10, 132, 0, 8, 9, 11]
def cert6_334 : List (Raw64.Move × Ticket) := [
  (⟨2,32,1,0,1⟩,⟨50,[4, 7, 3, 8, 2, 6, 5, 1, 0, 9, 10],[8, 7, 4, 2, 0, 6, 5, 1, 3, 9, 10]⟩),
  (⟨0,256,0,0,1⟩,⟨332,[3, 6, 2, 5, 0, 4, 8, 7, 9, 10, 1],[4, 10, 2, 0, 5, 3, 1, 7, 6, 8, 9]⟩),
  (⟨5,0,293,0,2⟩,⟨583,[5, 10, 11, 0, 2, 3, 6, 7, 4, 1, 9, 8],[3, 9, 4, 5, 8, 0, 6, 7, 11, 10, 1, 2]⟩),
  (⟨2,0,293,0,2⟩,⟨583,[2, 10, 11, 0, 5, 4, 6, 7, 3, 9, 1, 8],[3, 10, 0, 8, 5, 4, 6, 7, 11, 9, 1, 2]⟩),
  (⟨0,0,293,0,2⟩,⟨184,[6, 7, 2, 5, 0, 10, 11, 3, 4, 1, 9, 8],[4, 9, 2, 7, 8, 3, 0, 1, 11, 10, 5, 6]⟩),
  (⟨8,0,293,0,2⟩,⟨67,[1, 9, 7, 2, 5, 3, 4, 8, 10, 11, 6, 0],[11, 0, 3, 5, 6, 4, 10, 2, 7, 1, 8, 9]⟩),
  (⟨10,256,293,1,2⟩,⟨279,[7, 1, 9, 10, 6, 3, 4, 0, 11, 12, 8, 2, 5],[7, 1, 11, 5, 6, 12, 4, 0, 10, 2, 3, 8, 9]⟩),
  (⟨10,32,293,1,2⟩,⟨543,[3, 5, 0, 8, 9, 10, 1, 4, 7, 11, 12, 2, 6],[2, 6, 11, 0, 7, 1, 12, 8, 3, 4, 5, 9, 10]⟩),
  (⟨10,4,293,1,2⟩,⟨543,[4, 2, 0, 8, 1, 10, 9, 3, 7, 11, 12, 5, 6],[2, 4, 1, 7, 0, 11, 12, 8, 3, 6, 5, 9, 10]⟩),
  (⟨10,1,293,1,2⟩,⟨339,[3, 4, 11, 12, 10, 8, 0, 6, 7, 2, 5, 1, 9],[6, 11, 9, 0, 1, 10, 7, 8, 5, 12, 4, 2, 3]⟩),
  (⟨10,0,293,1,3⟩,⟨652,[8, 3, 4, 7, 2, 5, 1, 9, 11, 12, 13, 0, 10, 6],[11, 6, 4, 1, 2, 5, 13, 3, 0, 7, 12, 8, 9, 10]⟩)]
def path6_334 : List (Audit64.Path (Codec64.parse key6_334).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_334 : Quick64.row (Codec64.parse key6_334).rows (cert6_334.map Prod.fst) path6_334 = true := by decide
theorem pass6_334 : test key6_334 keys7 cert6_334 = true := by decide +kernel
theorem row6_334 : ready key6_334 keys7 := bundle _ _ cert6_334 path6_334 audit6_334 pass6_334
def key6_223 : Key := [0, 1, 1, 1, 0, 5, 0, 8, 0, 4, 5, 8, 0, 7, 9, 0, 6, 9, 11, 1, 4, 132, 133, 1, 4, 132, 133, 139]
def cert6_223 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,0⟩,⟨517,[1, 9, 10, 5, 3, 8, 6, 0, 7, 4, 2],[7, 0, 10, 4, 9, 3, 6, 8, 5, 1, 2]⟩),
  (⟨1,8,0,0,0⟩,⟨517,[1, 9, 10, 5, 2, 7, 6, 0, 8, 4, 3],[7, 0, 4, 10, 9, 3, 6, 5, 8, 1, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨645,[11, 4, 1, 0, 9, 10, 2, 3, 7, 8, 6, 5],[3, 2, 6, 7, 1, 11, 10, 8, 9, 4, 5, 0]⟩)]
def path6_223 : List (Audit64.Path (Codec64.parse key6_223).rows) := [⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_223 : Quick64.row (Codec64.parse key6_223).rows (cert6_223.map Prod.fst) path6_223 = true := by decide
theorem pass6_223 : test key6_223 keys7 cert6_223 = true := by decide +kernel
theorem row6_223 : ready key6_223 keys7 := bundle _ _ cert6_223 path6_223 audit6_223 pass6_223
def key6_409 : Key := [1, 1, 1, 131, 0, 0, 0, 5, 6, 8, 1, 7, 0, 7, 1, 8, 130, 131, 132, 136, 0, 4, 11, 0, 4, 7, 8, 1, 11, 13, 131, 132, 138]
def cert6_409 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨415,[9, 8, 3, 10, 11, 0, 7, 1, 2, 6, 12, 4, 5],[5, 7, 8, 2, 11, 12, 9, 6, 1, 0, 3, 4, 10]⟩)]
def path6_409 : List (Audit64.Path (Codec64.parse key6_409).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit6_409 : Quick64.row (Codec64.parse key6_409).rows (cert6_409.map Prod.fst) path6_409 = true := by decide
theorem pass6_409 : test key6_409 keys7 cert6_409 = true := by decide +kernel
theorem row6_409 : ready key6_409 keys7 := bundle _ _ cert6_409 path6_409 audit6_409 pass6_409
def key6_185 : Key := [0, 0, 4, 1, 5, 0, 0, 7, 1, 5, 132, 1, 4, 1, 7, 132, 0, 8, 0, 7, 8, 1, 12, 132, 135, 137, 1, 12, 132, 135, 137, 140, 1, 4, 13, 132, 140, 141]
def cert6_185 : List (Raw64.Move × Ticket) := [
  (⟨12,64,0,0,0⟩,⟨923,[10, 11, 8, 3, 2, 7, 6, 1, 12, 5, 0, 4, 9],[10, 7, 4, 3, 11, 9, 6, 5, 2, 12, 0, 1, 8]⟩),
  (⟨12,0,0,0,1⟩,⟨747,[7, 9, 10, 11, 2, 13, 8, 0, 5, 4, 3, 6, 1, 12],[7, 12, 4, 10, 9, 8, 11, 0, 6, 1, 2, 3, 13, 5]⟩)]
def path6_185 : List (Audit64.Path (Codec64.parse key6_185).rows) := [⟨⟨12,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_185 : Quick64.row (Codec64.parse key6_185).rows (cert6_185.map Prod.fst) path6_185 = true := by decide
theorem pass6_185 : test key6_185 keys7 cert6_185 = true := by decide +kernel
theorem row6_185 : ready key6_185 keys7 := bundle _ _ cert6_185 path6_185 audit6_185 pass6_185
def key6_389 : Key := [1, 1, 0, 5, 1, 130, 131, 1, 130, 131, 133, 0, 6, 1, 131, 133, 134, 0, 9, 10, 0, 4, 9, 1, 6, 131, 133, 134, 136, 0, 7, 8, 11, 0, 4, 5, 12]
def cert6_389 : List (Raw64.Move × Ticket) := [
  (⟨0,512,0,0,0⟩,⟨395,[0, 11, 1, 9, 3, 4, 2, 7, 5, 8, 10, 6],[0, 2, 6, 4, 5, 8, 11, 7, 9, 3, 10, 1]⟩),
  (⟨0,0,0,0,1⟩,⟨108,[0, 7, 10, 6, 5, 9, 3, 4, 8, 12, 11, 1, 2],[0, 11, 12, 6, 7, 4, 3, 1, 8, 5, 2, 10, 9]⟩)]
def path6_389 : List (Audit64.Path (Codec64.parse key6_389).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_389 : Quick64.row (Codec64.parse key6_389).rows (cert6_389.map Prod.fst) path6_389 = true := by decide
theorem pass6_389 : test key6_389 keys7 cert6_389 = true := by decide +kernel
theorem row6_389 : ready key6_389 keys7 := bundle _ _ cert6_389 path6_389 audit6_389 pass6_389
def key6_176 : Key := [0, 0, 4, 1, 1, 132, 1, 0, 6, 0, 7, 9, 1, 4, 132, 133, 1, 5, 132, 133, 0, 5, 8, 12, 0, 4, 9, 10]
def cert6_176 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨342,[10, 0, 4, 11, 8, 9, 2, 3, 7, 5, 6, 1],[1, 11, 6, 7, 2, 9, 10, 8, 4, 5, 0, 3]⟩)]
def path6_176 : List (Audit64.Path (Codec64.parse key6_176).rows) := [⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨1,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_176 : Quick64.row (Codec64.parse key6_176).rows (cert6_176.map Prod.fst) path6_176 = true := by decide
theorem pass6_176 : test key6_176 keys7 cert6_176 = true := by decide +kernel
theorem row6_176 : ready key6_176 keys7 := bundle _ _ cert6_176 path6_176 audit6_176 pass6_176
def key6_440 : Key := [1, 1, 130, 1, 1, 0, 0, 8, 1, 9, 130, 131, 0, 4, 5, 9, 0, 8, 0, 8, 12, 0, 6, 7, 10, 1, 12, 130, 131, 136, 1, 13, 130, 131, 136, 141]
def cert6_440 : List (Raw64.Move × Ticket) := [
  (⟨6,8,0,0,0⟩,⟨848,[3, 11, 12, 8, 9, 4, 5, 6, 0, 1, 7, 10, 2],[8, 9, 12, 0, 5, 6, 7, 10, 3, 4, 11, 1, 2]⟩),
  (⟨6,4,0,0,0⟩,⟨848,[2, 11, 12, 8, 9, 4, 5, 6, 0, 1, 7, 10, 3],[8, 9, 0, 12, 5, 6, 7, 10, 3, 4, 11, 1, 2]⟩),
  (⟨6,0,0,0,1⟩,⟨355,[5, 4, 11, 12, 7, 8, 9, 2, 3, 6, 13, 10, 0, 1],[12, 13, 7, 8, 1, 0, 9, 4, 5, 6, 11, 2, 3, 10]⟩)]
def path6_440 : List (Audit64.Path (Codec64.parse key6_440).rows) := []
theorem audit6_440 : Quick64.row (Codec64.parse key6_440).rows (cert6_440.map Prod.fst) path6_440 = true := by decide
theorem pass6_440 : test key6_440 keys7 cert6_440 = true := by decide +kernel
theorem row6_440 : ready key6_440 keys7 := bundle _ _ cert6_440 path6_440 audit6_440 pass6_440
def key6_288 : Key := [0, 1, 4, 1, 4, 131, 1, 131, 132, 1, 131, 132, 133, 0, 0, 4, 1, 10, 0, 6, 9, 0, 5, 9, 12, 1, 9, 131, 132, 133, 134, 0, 7, 8, 10]
def cert6_288 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨810,[12, 10, 1, 8, 2, 6, 5, 3, 4, 0, 11, 9, 7],[9, 2, 4, 7, 8, 6, 5, 12, 3, 11, 1, 10, 0]⟩)]
def path6_288 : List (Audit64.Path (Codec64.parse key6_288).rows) := [⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_288 : Quick64.row (Codec64.parse key6_288).rows (cert6_288.map Prod.fst) path6_288 = true := by decide
theorem pass6_288 : test key6_288 keys7 cert6_288 = true := by decide +kernel
theorem row6_288 : ready key6_288 keys7 := bundle _ _ cert6_288 path6_288 audit6_288 pass6_288
def key6_140 : Key := [0, 0, 4, 0, 4, 0, 4, 6, 1, 1, 134, 1, 6, 134, 135, 1, 7, 134, 135, 136, 1, 5, 134, 135, 136, 137, 1, 5, 134, 135, 136, 137, 138, 0, 10, 11, 0, 8, 9, 1, 14, 15, 134, 135, 136, 137, 138, 139]
def cert6_140 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨119,[2, 1, 12, 3, 11, 13, 10, 4, 5, 8, 9, 0, 7, 6],[11, 1, 0, 3, 7, 8, 13, 12, 9, 10, 6, 4, 2, 5]⟩)]
def path6_140 : List (Audit64.Path (Codec64.parse key6_140).rows) := []
theorem audit6_140 : Quick64.row (Codec64.parse key6_140).rows (cert6_140.map Prod.fst) path6_140 = true := by decide
theorem pass6_140 : test key6_140 keys7 cert6_140 = true := by decide +kernel
theorem row6_140 : ready key6_140 keys7 := bundle _ _ cert6_140 path6_140 audit6_140 pass6_140
end Joined64
