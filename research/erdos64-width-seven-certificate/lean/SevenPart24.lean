import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_391 : Key := [1, 1, 1, 0, 0, 4, 5, 0, 7, 1, 9, 0, 8, 9, 0, 6, 11, 1, 130, 131, 132, 1, 7, 0, 7, 12, 13]
def cert6_391 : List (Raw64.Move × Ticket) := [
  (⟨6,512,7,0,1⟩,⟨518,[7, 0, 1, 11, 10, 2, 3, 5, 9, 4, 12, 8, 6],[1, 2, 5, 6, 9, 7, 12, 0, 11, 8, 4, 3, 10]⟩),
  (⟨2,1024,3,0,1⟩,⟨748,[9, 11, 5, 2, 10, 12, 3, 6, 8, 0, 1, 7, 4],[9, 10, 3, 6, 12, 2, 7, 11, 8, 0, 4, 1, 5]⟩),
  (⟨2,64,3,0,1⟩,⟨916,[0, 1, 7, 6, 4, 5, 3, 2, 8, 12, 10, 9, 11],[0, 1, 7, 6, 4, 5, 3, 2, 8, 11, 10, 12, 9]⟩),
  (⟨1,1024,1,0,1⟩,⟨722,[12, 5, 6, 9, 7, 3, 0, 11, 4, 2, 8, 1, 10],[6, 11, 9, 5, 8, 1, 2, 4, 10, 3, 12, 7, 0]⟩),
  (⟨0,1024,0,0,1⟩,⟨631,[10, 11, 4, 1, 2, 3, 7, 5, 6, 0, 8, 9, 12],[9, 3, 4, 5, 2, 7, 8, 6, 10, 11, 0, 1, 12]⟩),
  (⟨0,2,0,0,1⟩,⟨556,[5, 6, 8, 4, 7, 2, 0, 3, 9, 11, 1, 10, 12],[6, 10, 5, 7, 3, 0, 1, 4, 2, 8, 11, 9, 12]⟩),
  (⟨12,70,1607,1,0⟩,⟨173,[5, 8, 9, 10, 4, 1, 3, 11, 2, 6, 0, 12, 7],[10, 5, 8, 6, 4, 0, 9, 12, 1, 2, 3, 7, 11]⟩),
  (⟨12,69,1607,1,0⟩,⟨173,[5, 8, 9, 10, 4, 0, 3, 11, 2, 6, 1, 12, 7],[5, 10, 8, 6, 4, 0, 9, 12, 1, 2, 3, 7, 11]⟩),
  (⟨6,0,1607,0,2⟩,⟨793,[12, 13, 7, 4, 0, 1, 8, 11, 3, 6, 5, 2, 10, 9],[4, 5, 11, 8, 3, 10, 9, 2, 6, 13, 12, 7, 0, 1]⟩),
  (⟨2,0,1607,0,2⟩,⟨793,[12, 13, 7, 4, 0, 1, 5, 3, 11, 2, 8, 6, 9, 10],[4, 5, 9, 7, 3, 6, 11, 2, 10, 12, 13, 8, 0, 1]⟩),
  (⟨1,0,1607,0,2⟩,⟨366,[3, 11, 2, 6, 12, 13, 1, 0, 7, 5, 8, 4, 9, 10],[7, 6, 2, 0, 11, 9, 3, 8, 10, 12, 13, 1, 4, 5]⟩),
  (⟨0,0,1607,0,2⟩,⟨366,[3, 11, 2, 6, 12, 13, 0, 1, 7, 5, 8, 4, 9, 10],[6, 7, 2, 0, 11, 9, 3, 8, 10, 12, 13, 1, 4, 5]⟩),
  (⟨12,576,1607,1,1⟩,⟨535,[8, 10, 9, 2, 3, 12, 6, 4, 0, 1, 13, 5, 11, 7],[8, 9, 3, 4, 7, 11, 6, 13, 0, 2, 1, 12, 5, 10]⟩),
  (⟨12,1028,1607,1,1⟩,⟨535,[5, 9, 10, 6, 11, 12, 2, 4, 0, 1, 13, 8, 3, 7],[8, 9, 6, 12, 7, 0, 3, 13, 11, 1, 2, 4, 5, 10]⟩),
  (⟨12,68,1607,1,1⟩,⟨838,[13, 0, 1, 5, 8, 3, 11, 7, 4, 9, 10, 12, 2, 6],[1, 2, 12, 5, 8, 3, 13, 7, 4, 9, 10, 6, 11, 0]⟩),
  (⟨12,66,1607,1,1⟩,⟨770,[1, 12, 2, 5, 8, 10, 4, 3, 13, 6, 9, 7, 11, 0],[13, 0, 2, 7, 6, 3, 9, 11, 4, 10, 5, 12, 1, 8]⟩),
  (⟨12,6,1607,1,1⟩,⟨770,[1, 12, 6, 8, 5, 9, 4, 11, 13, 2, 10, 7, 3, 0],[13, 0, 9, 12, 6, 4, 2, 11, 3, 5, 10, 7, 1, 8]⟩),
  (⟨12,65,1607,1,1⟩,⟨770,[0, 12, 2, 5, 8, 10, 4, 3, 13, 6, 9, 7, 11, 1],[0, 13, 2, 7, 6, 3, 9, 11, 4, 10, 5, 12, 1, 8]⟩),
  (⟨12,5,1607,1,1⟩,⟨770,[0, 12, 6, 8, 5, 9, 4, 11, 13, 2, 10, 7, 3, 1],[0, 13, 9, 12, 6, 4, 2, 11, 3, 5, 10, 7, 1, 8]⟩),
  (⟨10,0,1607,0,2⟩,⟨335,[4, 7, 12, 13, 11, 6, 3, 0, 1, 8, 10, 9, 5, 2],[7, 8, 13, 6, 0, 12, 5, 1, 9, 11, 10, 4, 2, 3]⟩),
  (⟨9,0,1607,0,2⟩,⟨335,[4, 7, 12, 13, 3, 2, 11, 0, 1, 5, 9, 10, 8, 6],[7, 8, 5, 4, 0, 9, 13, 1, 12, 10, 11, 6, 2, 3]⟩)]
def path6_391 : List (Audit64.Path (Codec64.parse key6_391).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_391 : Quick64.row (Codec64.parse key6_391).rows (cert6_391.map Prod.fst) path6_391 = true := by decide
theorem pass6_391 : test key6_391 keys7 cert6_391 = true := by decide +kernel
theorem row6_391 : ready key6_391 keys7 := bundle _ _ cert6_391 path6_391 audit6_391 pass6_391
def key6_145 : Key := [0, 0, 4, 0, 4, 5, 0, 0, 7, 0, 4, 7, 8, 1, 7, 1, 8, 136, 1, 6, 1, 5]
def cert6_145 : List (Raw64.Move × Ticket) := [
  (⟨7,0,960,0,2⟩,⟨327,[1, 2, 6, 7, 8, 9, 0, 10, 11, 5, 4, 3],[6, 0, 1, 11, 10, 9, 2, 3, 4, 5, 7, 8]⟩),
  (⟨6,0,960,0,2⟩,⟨327,[1, 2, 7, 6, 8, 9, 0, 10, 11, 5, 3, 4],[6, 0, 1, 10, 11, 9, 3, 2, 4, 5, 7, 8]⟩),
  (⟨10,768,960,1,1⟩,⟨233,[1, 2, 5, 10, 3, 4, 6, 7, 8, 9, 0, 11],[10, 0, 1, 4, 5, 2, 6, 7, 8, 9, 3, 11]⟩),
  (⟨10,192,960,1,1⟩,⟨234,[3, 4, 0, 10, 1, 2, 8, 9, 6, 7, 5, 11],[2, 4, 5, 0, 1, 10, 8, 9, 6, 7, 3, 11]⟩),
  (⟨9,0,960,0,2⟩,⟨325,[3, 4, 8, 9, 6, 7, 5, 10, 11, 0, 1, 2],[9, 10, 11, 0, 1, 6, 4, 5, 2, 3, 7, 8]⟩),
  (⟨8,0,960,0,2⟩,⟨325,[3, 4, 9, 8, 6, 7, 5, 10, 11, 0, 2, 1],[9, 11, 10, 0, 1, 6, 4, 5, 3, 2, 7, 8]⟩),
  (⟨10,512,960,1,2⟩,⟨888,[6, 7, 2, 10, 8, 1, 3, 4, 0, 11, 12, 9, 5],[8, 5, 2, 6, 7, 12, 0, 1, 4, 11, 3, 9, 10]⟩),
  (⟨10,256,960,1,2⟩,⟨888,[6, 7, 1, 10, 9, 2, 3, 4, 0, 11, 12, 8, 5],[8, 2, 5, 6, 7, 12, 0, 1, 11, 4, 3, 9, 10]⟩),
  (⟨10,128,960,1,2⟩,⟨889,[8, 9, 3, 10, 6, 4, 1, 2, 5, 11, 12, 7, 0],[12, 6, 7, 2, 5, 8, 4, 11, 0, 1, 3, 9, 10]⟩),
  (⟨10,64,960,1,2⟩,⟨889,[8, 9, 4, 10, 7, 3, 1, 2, 5, 11, 12, 6, 0],[12, 6, 7, 5, 2, 8, 11, 4, 0, 1, 3, 9, 10]⟩),
  (⟨10,0,960,1,3⟩,⟨259,[1, 2, 3, 4, 11, 12, 13, 0, 5, 10, 6, 7, 8, 9],[7, 0, 1, 2, 3, 8, 10, 11, 12, 13, 9, 4, 5, 6]⟩)]
def path6_145 : List (Audit64.Path (Codec64.parse key6_145).rows) := [⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_145 : Quick64.row (Codec64.parse key6_145).rows (cert6_145.map Prod.fst) path6_145 = true := by decide
theorem pass6_145 : test key6_145 keys7 cert6_145 = true := by decide +kernel
theorem row6_145 : ready key6_145 keys7 := bundle _ _ cert6_145 path6_145 audit6_145 pass6_145
def key6_198 : Key := [0, 1, 0, 4, 0, 4, 5, 1, 1, 6, 1, 6, 135, 1, 135, 136, 0, 5, 8, 0, 11, 12, 0, 4, 7, 13]
def cert6_198 : List (Raw64.Move × Ticket) := [
  (⟨1,16,0,0,0⟩,⟨610,[7, 1, 0, 10, 9, 2, 5, 6, 8, 4, 3],[2, 1, 5, 10, 9, 6, 7, 0, 8, 4, 3]⟩),
  (⟨1,0,0,0,1⟩,⟨926,[5, 6, 2, 7, 9, 4, 3, 8, 1, 11, 0, 10],[10, 8, 2, 6, 5, 0, 1, 3, 7, 4, 11, 9]⟩)]
def path6_198 : List (Audit64.Path (Codec64.parse key6_198).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit6_198 : Quick64.row (Codec64.parse key6_198).rows (cert6_198.map Prod.fst) path6_198 = true := by decide
theorem pass6_198 : test key6_198 keys7 cert6_198 = true := by decide +kernel
theorem row6_198 : ready key6_198 keys7 := bundle _ _ cert6_198 path6_198 audit6_198 pass6_198
def key6_397 : Key := [1, 1, 1, 1, 0, 5, 1, 0, 8, 0, 4, 6, 10, 0, 7, 0, 9, 10, 12, 0, 6, 8, 12]
def cert6_397 : List (Raw64.Move × Ticket) := [
  (⟨2,1,0,0,0⟩,⟨248,[2, 7, 4, 6, 10, 3, 5, 8, 9, 1, 0],[10, 9, 0, 5, 2, 6, 3, 1, 7, 8, 4]⟩),
  (⟨2,0,0,0,1⟩,⟨582,[4, 1, 0, 3, 5, 11, 6, 10, 2, 7, 8, 9],[2, 1, 8, 3, 0, 4, 6, 9, 10, 11, 7, 5]⟩)]
def path6_397 : List (Audit64.Path (Codec64.parse key6_397).rows) := [⟨⟨2,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨10,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit6_397 : Quick64.row (Codec64.parse key6_397).rows (cert6_397.map Prod.fst) path6_397 = true := by decide
theorem pass6_397 : test key6_397 keys7 cert6_397 = true := by decide +kernel
theorem row6_397 : ready key6_397 keys7 := bundle _ _ cert6_397 path6_397 audit6_397 pass6_397
def key6_129 : Key := [0, 0, 4, 0, 1, 5, 1, 6, 0, 4, 0, 4, 9, 0, 6, 1, 11, 1, 11, 1, 5, 6, 133, 1, 10, 133, 140, 1, 9, 133, 140, 141]
def cert6_129 : List (Raw64.Move × Ticket) := [
  (⟨10,16,0,0,0⟩,⟨431,[10, 3, 0, 11, 12, 5, 6, 8, 9, 1, 7, 2, 4],[2, 9, 11, 1, 12, 5, 6, 10, 7, 8, 0, 3, 4]⟩),
  (⟨10,0,0,0,1⟩,⟨688,[4, 1, 0, 8, 9, 13, 10, 7, 5, 6, 3, 2, 11, 12],[2, 1, 11, 10, 0, 8, 9, 7, 3, 4, 6, 12, 13, 5]⟩)]
def path6_129 : List (Audit64.Path (Codec64.parse key6_129).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_129 : Quick64.row (Codec64.parse key6_129).rows (cert6_129.map Prod.fst) path6_129 = true := by decide
theorem pass6_129 : test key6_129 keys7 cert6_129 = true := by decide +kernel
theorem row6_129 : ready key6_129 keys7 := bundle _ _ cert6_129 path6_129 audit6_129 pass6_129
def key6_368 : Key := [1, 0, 4, 1, 130, 1, 130, 132, 1, 130, 132, 133, 0, 6, 0, 5, 1, 9, 1, 130, 0, 6, 9, 1, 10, 130, 0, 10, 12, 13, 0, 5, 7, 8]
def cert6_368 : List (Raw64.Move × Ticket) := [
  (⟨2,1024,0,0,0⟩,⟨902,[3, 4, 5, 10, 8, 7, 9, 11, 0, 2, 6, 12, 1],[8, 12, 9, 0, 1, 2, 10, 5, 4, 6, 3, 7, 11]⟩),
  (⟨2,0,0,0,1⟩,⟨73,[9, 12, 1, 2, 5, 3, 4, 8, 7, 13, 10, 0, 11, 6],[11, 2, 3, 5, 6, 4, 13, 8, 7, 0, 10, 12, 1, 9]⟩)]
def path6_368 : List (Audit64.Path (Codec64.parse key6_368).rows) := [⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_368 : Quick64.row (Codec64.parse key6_368).rows (cert6_368.map Prod.fst) path6_368 = true := by decide
theorem pass6_368 : test key6_368 keys7 cert6_368 = true := by decide +kernel
theorem row6_368 : ready key6_368 keys7 := bundle _ _ cert6_368 path6_368 audit6_368 pass6_368
def key6_143 : Key := [0, 0, 4, 0, 4, 0, 6, 1, 7, 0, 6, 1, 5, 134, 1, 9, 134, 136, 1, 4, 134, 136, 0, 5, 7, 11, 1, 9]
def cert6_143 : List (Raw64.Move × Ticket) := [
  (⟨7,1024,0,0,0⟩,⟨251,[5, 7, 0, 1, 3, 10, 2, 9, 6, 8, 4],[2, 3, 6, 4, 10, 0, 8, 1, 9, 7, 5]⟩),
  (⟨7,0,0,0,1⟩,⟨345,[0, 1, 10, 11, 4, 3, 6, 8, 5, 7, 2, 9],[0, 1, 10, 5, 4, 8, 6, 9, 7, 11, 2, 3]⟩)]
def path6_143 : List (Audit64.Path (Codec64.parse key6_143).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_143 : Quick64.row (Codec64.parse key6_143).rows (cert6_143.map Prod.fst) path6_143 = true := by decide
theorem pass6_143 : test key6_143 keys7 cert6_143 = true := by decide +kernel
theorem row6_143 : ready key6_143 keys7 := bundle _ _ cert6_143 path6_143 audit6_143 pass6_143
def key6_373 : Key := [1, 1, 0, 0, 6, 0, 6, 7, 0, 4, 5, 1, 8, 130, 131, 1, 7, 130, 131, 136, 0, 5, 9, 1, 0, 6, 12, 13]
def cert6_373 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨728,[0, 10, 9, 6, 7, 8, 11, 1, 3, 4, 5, 2],[0, 7, 11, 8, 9, 10, 3, 4, 5, 2, 1, 6]⟩)]
def path6_373 : List (Audit64.Path (Codec64.parse key6_373).rows) := [⟨⟨1,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_373 : Quick64.row (Codec64.parse key6_373).rows (cert6_373.map Prod.fst) path6_373 = true := by decide
theorem pass6_373 : test key6_373 keys7 cert6_373 = true := by decide +kernel
theorem row6_373 : ready key6_373 keys7 := bundle _ _ cert6_373 path6_373 audit6_373 pass6_373
def key6_188 : Key := [0, 0, 4, 1, 5, 1, 132, 1, 132, 133, 1, 4, 132, 133, 134, 0, 0, 7, 10, 0, 6, 8, 10, 1, 5, 132, 133, 134, 135, 1, 10, 0, 4, 8, 11]
def cert6_188 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨649,[10, 1, 2, 11, 12, 7, 8, 5, 6, 3, 9, 4, 0],[12, 1, 2, 9, 11, 7, 8, 5, 6, 10, 0, 3, 4]⟩)]
def path6_188 : List (Audit64.Path (Codec64.parse key6_188).rows) := [⟨⟨2,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_188 : Quick64.row (Codec64.parse key6_188).rows (cert6_188.map Prod.fst) path6_188 = true := by decide
theorem pass6_188 : test key6_188 keys7 cert6_188 = true := by decide +kernel
theorem row6_188 : ready key6_188 keys7 := bundle _ _ cert6_188 path6_188 audit6_188 pass6_188
def key6_430 : Key := [1, 1, 130, 0, 4, 5, 0, 6, 0, 1, 7, 130, 131, 0, 8, 1, 10, 0, 8, 0, 8, 12, 1, 12, 130, 131, 135, 1, 13, 130, 131, 135, 140, 1, 7, 10, 130, 131, 135, 140, 141]
def cert6_430 : List (Raw64.Move × Ticket) := [
  (⟨12,128,0,0,0⟩,⟨749,[7, 6, 2, 3, 4, 10, 11, 0, 1, 12, 8, 9, 5],[7, 8, 2, 3, 4, 12, 1, 0, 10, 11, 5, 6, 9]⟩),
  (⟨12,0,0,0,1⟩,⟨59,[12, 4, 6, 8, 9, 5, 3, 0, 1, 2, 7, 13, 10, 11],[7, 8, 9, 6, 1, 5, 2, 10, 3, 4, 12, 13, 0, 11]⟩)]
def path6_430 : List (Audit64.Path (Codec64.parse key6_430).rows) := []
theorem audit6_430 : Quick64.row (Codec64.parse key6_430).rows (cert6_430.map Prod.fst) path6_430 = true := by decide
theorem pass6_430 : test key6_430 keys7 cert6_430 = true := by decide +kernel
theorem row6_430 : ready key6_430 keys7 := bundle _ _ cert6_430 path6_430 audit6_430 pass6_430
end Joined64
