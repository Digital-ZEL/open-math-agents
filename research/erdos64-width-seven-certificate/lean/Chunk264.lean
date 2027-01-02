import Destination64
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key4_25 : Key := [1, 0, 1, 1, 1, 133, 1, 132, 133, 134, 0, 6, 9, 0, 5, 7, 8, 0, 4, 5, 10, 1, 5]
def cert4_25 : List (Raw64.Move × Ticket) := [
  (⟨2,520,1,0,0⟩,⟨32,[2, 6, 1, 9, 4, 7, 3, 8, 0, 5],[8, 2, 0, 6, 4, 9, 1, 5, 7, 3]⟩),
  (⟨2,528,1,0,0⟩,⟨32,[2, 6, 1, 9, 3, 7, 4, 8, 0, 5],[8, 2, 0, 4, 6, 9, 1, 5, 7, 3]⟩),
  (⟨5,512,29,0,1⟩,⟨166,[3, 4, 0, 2, 7, 6, 8, 1, 9, 10, 5],[2, 7, 3, 0, 1, 10, 5, 4, 6, 8, 9]⟩),
  (⟨2,512,1,0,1⟩,⟨29,[1, 7, 2, 6, 10, 0, 5, 8, 9, 3, 4],[5, 0, 2, 9, 10, 6, 3, 1, 7, 8, 4]⟩),
  (⟨2,8,1,0,1⟩,⟨141,[0, 4, 6, 2, 3, 5, 7, 1, 8, 10, 9],[0, 7, 3, 4, 1, 5, 2, 6, 8, 10, 9]⟩),
  (⟨2,16,1,0,1⟩,⟨141,[0, 3, 6, 2, 4, 5, 7, 1, 8, 10, 9],[0, 7, 3, 1, 4, 5, 2, 6, 8, 10, 9]⟩),
  (⟨0,8,0,0,1⟩,⟨142,[5, 2, 0, 4, 6, 8, 1, 10, 7, 9, 3],[2, 6, 1, 10, 3, 0, 4, 8, 5, 9, 7]⟩),
  (⟨0,16,0,0,1⟩,⟨142,[5, 2, 0, 3, 6, 8, 1, 10, 7, 9, 4],[2, 6, 1, 3, 10, 0, 4, 8, 5, 9, 7]⟩),
  (⟨10,560,573,1,0⟩,⟨145,[4, 2, 7, 5, 0, 3, 6, 9, 10, 8, 1],[4, 10, 1, 5, 0, 3, 6, 2, 9, 7, 8]⟩),
  (⟨10,552,573,1,0⟩,⟨145,[3, 2, 7, 5, 0, 4, 6, 9, 10, 8, 1],[4, 10, 1, 0, 5, 3, 6, 2, 9, 7, 8]⟩),
  (⟨10,532,573,1,0⟩,⟨145,[4, 5, 7, 2, 0, 3, 6, 9, 10, 8, 1],[4, 10, 3, 5, 0, 1, 6, 2, 9, 7, 8]⟩),
  (⟨10,524,573,1,0⟩,⟨145,[3, 5, 7, 2, 0, 4, 6, 9, 10, 8, 1],[4, 10, 3, 0, 5, 1, 6, 2, 9, 7, 8]⟩),
  (⟨10,545,573,1,0⟩,⟨13,[7, 8, 6, 5, 1, 9, 2, 3, 4, 0, 10],[9, 4, 6, 7, 8, 3, 2, 0, 1, 5, 10]⟩),
  (⟨10,529,573,1,0⟩,⟨13,[6, 1, 7, 4, 8, 0, 3, 2, 5, 9, 10],[5, 1, 7, 6, 3, 8, 0, 2, 4, 9, 10]⟩),
  (⟨10,49,573,1,0⟩,⟨145,[5, 3, 6, 4, 9, 2, 7, 0, 10, 1, 8],[7, 9, 5, 1, 3, 0, 2, 6, 10, 4, 8]⟩),
  (⟨10,521,573,1,0⟩,⟨13,[6, 1, 7, 3, 8, 0, 4, 2, 5, 9, 10],[5, 1, 7, 3, 6, 8, 0, 2, 4, 9, 10]⟩),
  (⟨10,41,573,1,0⟩,⟨145,[5, 4, 6, 3, 9, 2, 7, 0, 10, 1, 8],[7, 9, 5, 3, 1, 0, 2, 6, 10, 4, 8]⟩),
  (⟨10,517,573,1,0⟩,⟨13,[7, 8, 6, 2, 1, 9, 5, 3, 4, 0, 10],[9, 4, 3, 7, 8, 6, 2, 0, 1, 5, 10]⟩),
  (⟨10,21,573,1,0⟩,⟨145,[2, 3, 6, 4, 9, 5, 7, 0, 10, 1, 8],[7, 9, 0, 1, 3, 5, 2, 6, 10, 4, 8]⟩),
  (⟨10,13,573,1,0⟩,⟨145,[2, 4, 6, 3, 9, 5, 7, 0, 10, 1, 8],[7, 9, 0, 3, 1, 5, 2, 6, 10, 4, 8]⟩),
  (⟨5,0,573,0,2⟩,⟨46,[7, 1, 3, 4, 9, 0, 10, 11, 6, 5, 2, 8],[5, 1, 10, 2, 3, 9, 8, 0, 11, 4, 6, 7]⟩),
  (⟨4,0,573,0,2⟩,⟨46,[6, 8, 2, 5, 0, 9, 10, 11, 7, 4, 3, 1],[4, 11, 2, 10, 9, 3, 0, 8, 1, 5, 6, 7]⟩),
  (⟨3,0,573,0,2⟩,⟨46,[6, 8, 2, 5, 0, 9, 10, 11, 7, 3, 4, 1],[4, 11, 2, 9, 10, 3, 0, 8, 1, 5, 6, 7]⟩),
  (⟨2,0,573,0,2⟩,⟨46,[7, 1, 3, 4, 9, 0, 10, 11, 6, 2, 5, 8],[5, 1, 9, 2, 3, 10, 8, 0, 11, 4, 6, 7]⟩),
  (⟨0,0,573,0,2⟩,⟨140,[3, 4, 6, 8, 10, 11, 7, 2, 5, 0, 1, 9],[9, 10, 7, 0, 1, 8, 2, 6, 3, 11, 4, 5]⟩),
  (⟨10,544,573,1,1⟩,⟨109,[5, 7, 9, 1, 0, 11, 2, 10, 6, 3, 4, 8],[4, 3, 6, 9, 10, 0, 8, 1, 11, 2, 7, 5]⟩),
  (⟨10,528,573,1,1⟩,⟨27,[7, 6, 2, 5, 4, 10, 1, 11, 8, 9, 0, 3],[10, 6, 2, 11, 4, 3, 1, 0, 8, 9, 5, 7]⟩),
  (⟨10,48,573,1,1⟩,⟨151,[4, 5, 6, 7, 1, 8, 0, 9, 10, 11, 2, 3],[6, 4, 10, 11, 0, 1, 2, 3, 5, 7, 8, 9]⟩),
  (⟨10,520,573,1,1⟩,⟨27,[7, 6, 2, 5, 3, 10, 1, 11, 8, 9, 0, 4],[10, 6, 2, 4, 11, 3, 1, 0, 8, 9, 5, 7]⟩),
  (⟨10,40,573,1,1⟩,⟨151,[3, 5, 6, 7, 1, 8, 0, 9, 10, 11, 2, 4],[6, 4, 10, 0, 11, 1, 2, 3, 5, 7, 8, 9]⟩),
  (⟨10,516,573,1,1⟩,⟨109,[2, 7, 9, 1, 0, 11, 5, 10, 6, 3, 4, 8],[4, 3, 0, 9, 10, 6, 8, 1, 11, 2, 7, 5]⟩),
  (⟨10,20,573,1,1⟩,⟨144,[2, 4, 6, 7, 1, 8, 0, 9, 10, 11, 3, 5],[6, 4, 0, 10, 1, 11, 2, 3, 5, 7, 8, 9]⟩),
  (⟨10,12,573,1,1⟩,⟨144,[2, 3, 6, 7, 1, 8, 0, 9, 10, 11, 4, 5],[6, 4, 0, 1, 10, 11, 2, 3, 5, 7, 8, 9]⟩),
  (⟨10,513,573,1,1⟩,⟨51,[1, 8, 0, 9, 11, 10, 6, 7, 2, 3, 4, 5],[2, 0, 8, 9, 10, 11, 6, 7, 1, 3, 5, 4]⟩),
  (⟨10,33,573,1,1⟩,⟨27,[6, 7, 3, 4, 5, 10, 8, 11, 1, 0, 9, 2],[9, 8, 11, 2, 3, 4, 0, 1, 6, 10, 5, 7]⟩),
  (⟨10,17,573,1,1⟩,⟨109,[4, 6, 0, 8, 9, 11, 3, 10, 7, 2, 5, 1],[2, 11, 9, 6, 0, 10, 1, 8, 3, 4, 7, 5]⟩),
  (⟨10,9,573,1,1⟩,⟨109,[3, 6, 0, 8, 9, 11, 4, 10, 7, 2, 5, 1],[2, 11, 9, 0, 6, 10, 1, 8, 3, 4, 7, 5]⟩),
  (⟨10,5,573,1,1⟩,⟨27,[6, 7, 3, 4, 2, 10, 8, 11, 1, 0, 9, 5],[9, 8, 4, 2, 3, 11, 0, 1, 6, 10, 5, 7]⟩),
  (⟨9,0,573,0,2⟩,⟨140,[2, 5, 7, 1, 10, 11, 6, 3, 4, 9, 8, 0],[11, 3, 0, 7, 8, 1, 6, 2, 10, 9, 4, 5]⟩)]
def path4_25 : List (Audit64.Path (Codec64.parse key4_25).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit4_25 : Quick64.row (Codec64.parse key4_25).rows (cert4_25.map Prod.fst) path4_25 = true := by decide
theorem pass4_25 : test key4_25 keys5 cert4_25 = true := by decide +kernel
theorem row4_25 : ready key4_25 keys5 := bundle _ _ cert4_25 path4_25 audit4_25 pass4_25
def key4_32 : Key := [1, 1, 0, 0, 6, 1, 6, 1, 7, 134, 0, 6, 7, 0, 4, 5, 10]
def cert4_32 : List (Raw64.Move × Ticket) := [
  (⟨1,48,1,0,0⟩,⟨38,[2, 3, 0, 6, 4, 5, 7, 1],[2, 7, 0, 1, 4, 5, 3, 6]⟩),
  (⟨0,18,0,0,0⟩,⟨76,[0, 5, 4, 7, 3, 6, 2, 1],[0, 7, 6, 4, 2, 1, 5, 3]⟩),
  (⟨0,34,0,0,0⟩,⟨76,[0, 4, 5, 7, 2, 6, 3, 1],[0, 7, 4, 6, 1, 2, 5, 3]⟩),
  (⟨0,48,0,0,0⟩,⟨52,[7, 0, 4, 5, 2, 3, 6, 1],[1, 7, 4, 5, 2, 3, 6, 0]⟩),
  (⟨1,16,1,0,1⟩,⟨115,[4, 1, 7, 8, 0, 6, 3, 5, 2],[4, 1, 8, 6, 0, 7, 5, 2, 3]⟩),
  (⟨1,32,1,0,1⟩,⟨115,[5, 1, 7, 8, 0, 6, 2, 4, 3],[4, 1, 6, 8, 7, 0, 5, 2, 3]⟩),
  (⟨0,2,0,0,1⟩,⟨101,[1, 6, 0, 2, 3, 4, 5, 8, 7],[2, 0, 3, 4, 5, 6, 1, 8, 7]⟩),
  (⟨0,16,0,0,1⟩,⟨59,[6, 8, 7, 2, 4, 3, 1, 5, 0],[8, 6, 3, 5, 4, 7, 0, 2, 1]⟩),
  (⟨0,32,0,0,1⟩,⟨59,[6, 8, 7, 3, 5, 2, 1, 4, 0],[8, 6, 5, 3, 7, 4, 0, 2, 1]⟩),
  (⟨8,50,51,1,0⟩,⟨104,[1, 2, 3, 8, 0, 4, 5, 7, 6],[4, 0, 1, 2, 5, 6, 8, 7, 3]⟩),
  (⟨8,49,51,1,0⟩,⟨104,[0, 2, 3, 8, 1, 4, 5, 7, 6],[0, 4, 1, 2, 5, 6, 8, 7, 3]⟩),
  (⟨5,0,51,0,2⟩,⟨80,[3, 0, 1, 5, 8, 9, 2, 6, 4, 7],[1, 2, 6, 0, 8, 3, 7, 9, 4, 5]⟩),
  (⟨4,0,51,0,2⟩,⟨80,[2, 0, 1, 4, 8, 9, 3, 6, 5, 7],[1, 2, 0, 6, 3, 8, 7, 9, 4, 5]⟩),
  (⟨1,0,51,0,2⟩,⟨19,[6, 1, 4, 5, 7, 8, 9, 0, 2, 3],[7, 1, 8, 9, 2, 3, 0, 4, 5, 6]⟩),
  (⟨0,0,51,0,2⟩,⟨19,[6, 0, 4, 5, 7, 8, 9, 1, 2, 3],[1, 7, 8, 9, 2, 3, 0, 4, 5, 6]⟩),
  (⟨8,48,51,1,1⟩,⟨72,[6, 9, 4, 5, 8, 0, 1, 2, 3, 7],[5, 6, 7, 8, 2, 3, 0, 9, 4, 1]⟩),
  (⟨8,34,51,1,1⟩,⟨135,[1, 9, 5, 6, 3, 7, 2, 8, 0, 4],[8, 0, 6, 4, 9, 2, 3, 5, 7, 1]⟩),
  (⟨8,18,51,1,1⟩,⟨135,[1, 9, 4, 6, 2, 7, 3, 8, 0, 5],[8, 0, 4, 6, 2, 9, 3, 5, 7, 1]⟩),
  (⟨8,33,51,1,1⟩,⟨135,[0, 9, 5, 6, 3, 7, 2, 8, 1, 4],[0, 8, 6, 4, 9, 2, 3, 5, 7, 1]⟩),
  (⟨8,17,51,1,1⟩,⟨135,[0, 9, 4, 6, 2, 7, 3, 8, 1, 5],[0, 8, 4, 6, 2, 9, 3, 5, 7, 1]⟩),
  (⟨8,32,51,1,2⟩,⟨2,[7, 2, 8, 9, 10, 5, 3, 4, 6, 0, 1],[9, 10, 1, 6, 7, 5, 8, 0, 2, 3, 4]⟩),
  (⟨8,16,51,1,2⟩,⟨2,[7, 3, 8, 9, 10, 4, 2, 5, 6, 0, 1],[9, 10, 6, 1, 5, 7, 8, 0, 2, 3, 4]⟩),
  (⟨8,2,51,1,2⟩,⟨99,[0, 8, 7, 2, 3, 6, 9, 10, 4, 5, 1],[0, 10, 3, 4, 8, 9, 5, 2, 1, 6, 7]⟩),
  (⟨8,1,51,1,2⟩,⟨99,[1, 8, 7, 2, 3, 6, 9, 10, 4, 5, 0],[10, 0, 3, 4, 8, 9, 5, 2, 1, 6, 7]⟩),
  (⟨8,0,51,1,3⟩,⟨35,[7, 6, 2, 3, 9, 10, 11, 0, 1, 4, 5, 8],[7, 8, 2, 3, 9, 10, 1, 0, 11, 4, 5, 6]⟩)]
def path4_32 : List (Audit64.Path (Codec64.parse key4_32).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩]⟩]
theorem audit4_32 : Quick64.row (Codec64.parse key4_32).rows (cert4_32.map Prod.fst) path4_32 = true := by decide
theorem pass4_32 : test key4_32 keys5 cert4_32 = true := by decide +kernel
theorem row4_32 : ready key4_32 keys5 := bundle _ _ cert4_32 path4_32 audit4_32 pass4_32
def key4_26 : Key := [1, 0, 1, 5, 0, 4, 5, 0, 7, 0, 6, 1, 5, 1, 8, 130, 1, 8, 130, 137, 1, 9, 1, 9]
def cert4_26 : List (Raw64.Move × Ticket) := [
  (⟨2,256,0,0,0⟩,⟨92,[3, 0, 8, 6, 4, 5, 9, 10, 1, 2, 7],[1, 8, 9, 0, 4, 5, 3, 10, 2, 6, 7]⟩),
  (⟨2,512,0,0,0⟩,⟨31,[5, 2, 3, 9, 10, 7, 8, 1, 0, 4, 6],[8, 7, 1, 2, 9, 0, 10, 5, 6, 3, 4]⟩),
  (⟨2,1024,0,0,0⟩,⟨31,[5, 2, 3, 10, 9, 7, 8, 1, 0, 4, 6],[8, 7, 1, 2, 9, 0, 10, 5, 6, 4, 3]⟩),
  (⟨2,64,0,0,0⟩,⟨152,[7, 8, 6, 1, 2, 9, 10, 0, 4, 5, 3],[7, 3, 4, 10, 8, 9, 2, 0, 1, 5, 6]⟩),
  (⟨2,128,0,0,0⟩,⟨92,[3, 0, 7, 6, 4, 5, 9, 10, 1, 2, 8],[1, 8, 9, 0, 4, 5, 3, 2, 10, 6, 7]⟩),
  (⟨2,0,0,0,1⟩,⟨83,[3, 0, 2, 4, 1, 9, 10, 7, 8, 6, 11, 5],[1, 4, 2, 0, 3, 11, 9, 7, 8, 5, 6, 10]⟩)]
def path4_26 : List (Audit64.Path (Codec64.parse key4_26).rows) := [⟨⟨2,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit4_26 : Quick64.row (Codec64.parse key4_26).rows (cert4_26.map Prod.fst) path4_26 = true := by decide
theorem pass4_26 : test key4_26 keys5 cert4_26 = true := by decide +kernel
theorem row4_26 : ready key4_26 keys5 := bundle _ _ cert4_26 path4_26 audit4_26 pass4_26
def key4_51 : Key := [1, 1, 130, 1, 130, 131, 1, 132, 1, 132, 0, 7, 8, 0, 4, 5, 0, 0, 6, 10, 11, 1, 9, 11, 132, 1, 11]
def cert4_51 : List (Raw64.Move × Ticket) := [
  (⟨9,1024,0,0,0⟩,⟨89,[9, 10, 0, 1, 6, 3, 4, 8, 5, 7, 2],[2, 3, 10, 5, 6, 8, 4, 9, 7, 0, 1]⟩),
  (⟨9,16,0,0,0⟩,⟨120,[2, 10, 9, 8, 6, 5, 0, 1, 4, 3, 7],[6, 7, 0, 9, 8, 5, 4, 10, 3, 2, 1]⟩),
  (⟨9,8,0,0,0⟩,⟨120,[2, 10, 9, 8, 6, 5, 0, 1, 3, 4, 7],[6, 7, 0, 8, 9, 5, 4, 10, 3, 2, 1]⟩),
  (⟨9,2,0,0,0⟩,⟨128,[10, 0, 6, 7, 1, 9, 5, 8, 2, 3, 4],[1, 4, 8, 9, 10, 6, 2, 3, 7, 5, 0]⟩),
  (⟨9,1,0,0,0⟩,⟨128,[10, 1, 6, 7, 0, 9, 5, 8, 2, 3, 4],[4, 1, 8, 9, 10, 6, 2, 3, 7, 5, 0]⟩),
  (⟨9,0,0,0,1⟩,⟨158,[2, 3, 4, 8, 6, 5, 11, 0, 1, 10, 7, 9],[7, 8, 0, 1, 2, 5, 4, 10, 3, 11, 9, 6]⟩)]
def path4_51 : List (Audit64.Path (Codec64.parse key4_51).rows) := []
theorem audit4_51 : Quick64.row (Codec64.parse key4_51).rows (cert4_51.map Prod.fst) path4_51 = true := by decide
theorem pass4_51 : test key4_51 keys5 cert4_51 = true := by decide +kernel
theorem row4_51 : ready key4_51 keys5 := bundle _ _ cert4_51 path4_51 audit4_51 pass4_51
def key4_14 : Key := [0, 1, 0, 0, 5, 1, 6, 7, 1, 4, 134, 1, 4, 134, 135, 1, 6, 135, 136, 1, 6, 135, 136, 0, 4, 7, 1, 13, 135, 136]
def cert4_14 : List (Raw64.Move × Ticket) := [
  (⟨4,256,0,0,0⟩,⟨3,[9, 2, 0, 3, 1, 4, 5, 6, 10, 8, 7],[2, 4, 1, 3, 5, 6, 7, 10, 9, 0, 8]⟩),
  (⟨4,128,0,0,0⟩,⟨3,[9, 2, 0, 3, 1, 4, 5, 6, 10, 7, 8],[2, 4, 1, 3, 5, 6, 7, 9, 10, 0, 8]⟩),
  (⟨4,2,0,0,0⟩,⟨68,[3, 7, 8, 9, 4, 5, 6, 10, 2, 1, 0],[10, 9, 8, 0, 4, 5, 6, 1, 2, 3, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨117,[10, 9, 11, 1, 7, 8, 0, 2, 4, 5, 6, 3],[6, 3, 7, 11, 8, 9, 10, 4, 5, 1, 0, 2]⟩)]
def path4_14 : List (Audit64.Path (Codec64.parse key4_14).rows) := [⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit4_14 : Quick64.row (Codec64.parse key4_14).rows (cert4_14.map Prod.fst) path4_14 = true := by decide
theorem pass4_14 : test key4_14 keys5 cert4_14 = true := by decide +kernel
theorem row4_14 : ready key4_14 keys5 := bundle _ _ cert4_14 path4_14 audit4_14 pass4_14
def key4_42 : Key := [1, 1, 130, 0, 1, 6, 130, 131, 0, 1, 8, 0, 6, 8, 9, 1, 6, 133, 0, 4, 5, 8]
def cert4_42 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨168,[7, 3, 0, 1, 9, 2, 6, 4, 8, 5],[2, 3, 5, 1, 7, 9, 6, 0, 8, 4]⟩)]
def path4_42 : List (Audit64.Path (Codec64.parse key4_42).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨1,by decide⟩,[⟨4,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩]
theorem audit4_42 : Quick64.row (Codec64.parse key4_42).rows (cert4_42.map Prod.fst) path4_42 = true := by decide
theorem pass4_42 : test key4_42 keys5 cert4_42 = true := by decide +kernel
theorem row4_42 : ready key4_42 keys5 := bundle _ _ cert4_42 path4_42 audit4_42 pass4_42
def key4_34 : Key := [1, 1, 0, 5, 0, 4, 1, 0, 6, 7, 8, 1, 0, 6, 10, 1, 7, 11, 130]
def cert4_34 : List (Raw64.Move × Ticket) := [
  (⟨8,64,0,0,0⟩,⟨93,[4, 2, 3, 6, 7, 8, 0, 1, 5],[6, 7, 1, 2, 0, 8, 3, 4, 5]⟩),
  (⟨8,0,0,0,1⟩,⟨4,[2, 3, 5, 7, 8, 0, 1, 4, 6, 9],[5, 6, 0, 1, 7, 2, 8, 3, 4, 9]⟩)]
def path4_34 : List (Audit64.Path (Codec64.parse key4_34).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨4,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit4_34 : Quick64.row (Codec64.parse key4_34).rows (cert4_34.map Prod.fst) path4_34 = true := by decide
theorem pass4_34 : test key4_34 keys5 cert4_34 = true := by decide +kernel
theorem row4_34 : ready key4_34 keys5 := bundle _ _ cert4_34 path4_34 audit4_34 pass4_34
def key4_27 : Key := [1, 0, 4, 0, 0, 5, 1, 7, 0, 5, 6, 1, 9, 130, 1, 6, 7, 136, 1, 6, 136, 137]
def cert4_27 : List (Raw64.Move × Ticket) := [
  (⟨7,16,0,0,0⟩,⟨23,[1, 2, 0, 8, 3, 7, 5, 6, 4],[2, 0, 1, 4, 8, 6, 7, 5, 3]⟩),
  (⟨7,0,0,0,1⟩,⟨130,[4, 9, 0, 8, 5, 3, 7, 1, 2, 6],[2, 7, 8, 5, 0, 4, 9, 6, 3, 1]⟩)]
def path4_27 : List (Audit64.Path (Codec64.parse key4_27).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit4_27 : Quick64.row (Codec64.parse key4_27).rows (cert4_27.map Prod.fst) path4_27 = true := by decide
theorem pass4_27 : test key4_27 keys5 cert4_27 = true := by decide +kernel
theorem row4_27 : ready key4_27 keys5 := bundle _ _ cert4_27 path4_27 audit4_27 pass4_27
def key4_40 : Key := [1, 1, 130, 0, 1, 1, 6, 130, 131, 0, 1, 6, 1, 9, 130, 131, 134, 1, 9, 130, 131, 134, 137, 0, 4, 5, 8, 0, 6, 7, 9]
def cert4_40 : List (Raw64.Move × Ticket) := [
  (⟨4,64,0,0,0⟩,⟨43,[4, 2, 3, 6, 5, 7, 8, 10, 9, 0, 1],[9, 10, 1, 2, 0, 4, 3, 5, 6, 8, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨26,[4, 10, 3, 11, 5, 9, 6, 2, 0, 1, 7, 8],[8, 9, 7, 2, 0, 4, 6, 10, 11, 5, 1, 3]⟩)]
def path4_40 : List (Audit64.Path (Codec64.parse key4_40).rows) := [⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit4_40 : Quick64.row (Codec64.parse key4_40).rows (cert4_40.map Prod.fst) path4_40 = true := by decide
theorem pass4_40 : test key4_40 keys5 cert4_40 = true := by decide +kernel
theorem row4_40 : ready key4_40 keys5 := bundle _ _ cert4_40 path4_40 audit4_40 pass4_40
def key4_23 : Key := [1, 0, 0, 4, 1, 5, 130, 0, 5, 6, 1, 130, 133, 1, 6, 8, 133, 0, 4, 5, 9]
def cert4_23 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨126,[6, 5, 2, 3, 4, 1, 8, 0, 7],[7, 5, 2, 3, 4, 1, 0, 8, 6]⟩)]
def path4_23 : List (Audit64.Path (Codec64.parse key4_23).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit4_23 : Quick64.row (Codec64.parse key4_23).rows (cert4_23.map Prod.fst) path4_23 = true := by decide
theorem pass4_23 : test key4_23 keys5 cert4_23 = true := by decide +kernel
theorem row4_23 : ready key4_23 keys5 := bundle _ _ cert4_23 path4_23 audit4_23 pass4_23
def key4_16 : Key := [0, 1, 4, 0, 0, 1, 7, 131, 1, 6, 131, 134, 0, 5, 6, 7, 1, 4, 7, 131, 134, 135, 1, 4, 6, 131, 134, 135, 137]
def cert4_16 : List (Raw64.Move × Ticket) := [
  (⟨1,0,0,0,1⟩,⟨119,[9, 1, 4, 5, 6, 7, 8, 2, 3, 0],[9, 1, 7, 8, 2, 3, 4, 5, 6, 0]⟩)]
def path4_16 : List (Audit64.Path (Codec64.parse key4_16).rows) := []
theorem audit4_16 : Quick64.row (Codec64.parse key4_16).rows (cert4_16.map Prod.fst) path4_16 = true := by decide
theorem pass4_16 : test key4_16 keys5 cert4_16 = true := by decide +kernel
theorem row4_16 : ready key4_16 keys5 := bundle _ _ cert4_16 path4_16 audit4_16 pass4_16
end Joined64
