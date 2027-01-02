import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_6 : Key := [0, 0, 0, 0, 6, 1, 5, 1, 5, 134, 1, 4, 134, 135, 1, 4, 134, 135, 136, 0, 4, 5, 1, 6, 1, 7, 0, 6, 7, 12]
def cert6_6 : List (Raw64.Move × Ticket) := [
  (⟨7,1536,112,0,0⟩,⟨237,[7, 0, 1, 2, 3, 6, 8, 11, 4, 5, 9, 10],[1, 2, 3, 4, 8, 9, 5, 0, 6, 10, 11, 7]⟩),
  (⟨6,1536,48,0,0⟩,⟨500,[8, 9, 10, 4, 5, 0, 11, 7, 1, 2, 3, 6],[5, 8, 9, 10, 3, 4, 11, 7, 0, 1, 2, 6]⟩),
  (⟨5,1536,16,0,0⟩,⟨357,[1, 8, 6, 7, 11, 2, 3, 5, 9, 10, 0, 4],[10, 0, 5, 6, 11, 7, 2, 3, 1, 8, 9, 4]⟩),
  (⟨4,1536,0,0,0⟩,⟨541,[4, 6, 7, 5, 1, 0, 2, 3, 9, 10, 8, 11],[5, 4, 6, 7, 0, 3, 1, 2, 10, 8, 9, 11]⟩),
  (⟨7,512,112,0,1⟩,⟨109,[1, 0, 9, 11, 7, 3, 6, 8, 12, 10, 4, 5, 2],[1, 0, 12, 5, 10, 11, 6, 4, 7, 2, 9, 3, 8]⟩),
  (⟨7,1024,112,0,1⟩,⟨109,[1, 0, 10, 11, 7, 2, 6, 8, 12, 9, 4, 5, 3],[1, 0, 5, 12, 10, 11, 6, 4, 7, 9, 2, 3, 8]⟩),
  (⟨6,512,48,0,1⟩,⟨194,[8, 2, 4, 5, 10, 0, 7, 6, 9, 3, 1, 11, 12],[5, 10, 1, 9, 2, 3, 7, 6, 0, 8, 4, 11, 12]⟩),
  (⟨6,1024,48,0,1⟩,⟨194,[8, 3, 4, 5, 9, 0, 7, 6, 10, 2, 1, 11, 12],[5, 10, 9, 1, 2, 3, 7, 6, 0, 4, 8, 11, 12]⟩),
  (⟨5,512,16,0,1⟩,⟨774,[12, 10, 11, 0, 8, 2, 4, 9, 3, 1, 5, 6, 7],[3, 9, 5, 8, 6, 10, 11, 12, 4, 7, 1, 2, 0]⟩),
  (⟨5,1024,16,0,1⟩,⟨774,[12, 9, 11, 0, 8, 3, 4, 10, 2, 1, 5, 6, 7],[3, 9, 8, 5, 6, 10, 11, 12, 4, 1, 7, 2, 0]⟩),
  (⟨4,512,0,0,1⟩,⟨642,[9, 1, 2, 5, 0, 4, 10, 8, 3, 12, 6, 7, 11],[4, 1, 2, 8, 5, 3, 10, 11, 7, 0, 6, 12, 9]⟩),
  (⟨4,1024,0,0,1⟩,⟨642,[10, 1, 3, 5, 0, 4, 9, 8, 2, 12, 6, 7, 11],[4, 1, 8, 2, 5, 3, 10, 11, 7, 6, 0, 12, 9]⟩),
  (⟨7,0,1776,0,2⟩,⟨168,[7, 8, 4, 5, 2, 3, 0, 11, 12, 13, 6, 9, 10, 1],[6, 13, 4, 5, 2, 3, 10, 0, 1, 11, 12, 7, 8, 9]⟩),
  (⟨6,0,1776,0,2⟩,⟨168,[6, 8, 4, 5, 2, 3, 0, 11, 12, 13, 7, 9, 10, 1],[6, 13, 4, 5, 2, 3, 0, 10, 1, 11, 12, 7, 8, 9]⟩),
  (⟨5,0,1776,0,2⟩,⟨168,[5, 8, 6, 7, 2, 3, 1, 11, 12, 13, 4, 9, 10, 0],[13, 6, 4, 5, 10, 0, 2, 3, 1, 11, 12, 7, 8, 9]⟩),
  (⟨4,0,1776,0,2⟩,⟨168,[4, 8, 6, 7, 2, 3, 1, 11, 12, 13, 5, 9, 10, 0],[13, 6, 4, 5, 0, 10, 2, 3, 1, 11, 12, 7, 8, 9]⟩),
  (⟨12,1536,1776,1,1⟩,⟨270,[2, 3, 12, 4, 5, 6, 7, 13, 9, 10, 8, 0, 1, 11],[11, 12, 0, 1, 3, 4, 5, 6, 10, 8, 9, 13, 2, 7]⟩),
  (⟨12,160,1776,1,1⟩,⟨950,[5, 7, 4, 6, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 2, 0, 3, 1, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,96,1776,1,1⟩,⟨950,[5, 6, 4, 7, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 2, 0, 1, 3, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,144,1776,1,1⟩,⟨950,[4, 7, 5, 6, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 0, 2, 3, 1, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,80,1776,1,1⟩,⟨950,[4, 6, 5, 7, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 0, 2, 1, 3, 5, 11, 12, 4, 13, 8]⟩),
  (⟨10,0,1776,0,2⟩,⟨476,[3, 12, 13, 8, 0, 1, 9, 10, 4, 5, 6, 7, 11, 2],[4, 5, 13, 0, 8, 9, 10, 11, 3, 6, 7, 12, 1, 2]⟩),
  (⟨9,0,1776,0,2⟩,⟨476,[2, 12, 13, 8, 0, 1, 10, 9, 4, 5, 6, 7, 11, 3],[4, 5, 0, 13, 8, 9, 10, 11, 3, 7, 6, 12, 1, 2]⟩)]
def path6_6 : List (Audit64.Path (Codec64.parse key6_6).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_6 : Quick64.row (Codec64.parse key6_6).rows (cert6_6.map Prod.fst) path6_6 = true := by decide
theorem pass6_6 : test key6_6 keys7 cert6_6 = true := by decide +kernel
theorem row6_6 : ready key6_6 keys7 := bundle _ _ cert6_6 path6_6 audit6_6 pass6_6
def key6_7 : Key := [0, 0, 0, 0, 6, 1, 5, 1, 5, 134, 1, 4, 134, 135, 1, 4, 134, 135, 136, 0, 4, 5, 1, 7, 1, 6, 0, 6, 7, 12]
def cert6_7 : List (Raw64.Move × Ticket) := [
  (⟨7,1536,112,0,0⟩,⟨238,[7, 0, 1, 2, 3, 6, 8, 11, 4, 5, 9, 10],[1, 2, 3, 4, 8, 9, 5, 0, 6, 10, 11, 7]⟩),
  (⟨6,1536,48,0,0⟩,⟨501,[8, 9, 10, 4, 5, 0, 11, 7, 1, 2, 3, 6],[5, 8, 9, 10, 3, 4, 11, 7, 0, 1, 2, 6]⟩),
  (⟨5,1536,16,0,0⟩,⟨358,[1, 8, 6, 7, 11, 2, 3, 5, 9, 10, 0, 4],[10, 0, 5, 6, 11, 7, 2, 3, 1, 8, 9, 4]⟩),
  (⟨4,1536,0,0,0⟩,⟨542,[4, 6, 7, 5, 1, 0, 2, 3, 9, 10, 8, 11],[5, 4, 6, 7, 0, 3, 1, 2, 10, 8, 9, 11]⟩),
  (⟨7,512,112,0,1⟩,⟨109,[1, 0, 9, 11, 7, 2, 6, 8, 12, 10, 4, 5, 3],[1, 0, 5, 12, 10, 11, 6, 4, 7, 2, 9, 3, 8]⟩),
  (⟨7,1024,112,0,1⟩,⟨109,[1, 0, 10, 11, 7, 3, 6, 8, 12, 9, 4, 5, 2],[1, 0, 12, 5, 10, 11, 6, 4, 7, 9, 2, 3, 8]⟩),
  (⟨6,512,48,0,1⟩,⟨194,[8, 3, 4, 5, 10, 0, 7, 6, 9, 2, 1, 11, 12],[5, 10, 9, 1, 2, 3, 7, 6, 0, 8, 4, 11, 12]⟩),
  (⟨6,1024,48,0,1⟩,⟨194,[8, 2, 4, 5, 9, 0, 7, 6, 10, 3, 1, 11, 12],[5, 10, 1, 9, 2, 3, 7, 6, 0, 4, 8, 11, 12]⟩),
  (⟨5,512,16,0,1⟩,⟨774,[12, 10, 11, 0, 8, 3, 4, 9, 2, 1, 5, 6, 7],[3, 9, 8, 5, 6, 10, 11, 12, 4, 7, 1, 2, 0]⟩),
  (⟨5,1024,16,0,1⟩,⟨774,[12, 9, 11, 0, 8, 2, 4, 10, 3, 1, 5, 6, 7],[3, 9, 5, 8, 6, 10, 11, 12, 4, 1, 7, 2, 0]⟩),
  (⟨4,512,0,0,1⟩,⟨642,[9, 1, 3, 5, 0, 4, 10, 8, 2, 12, 6, 7, 11],[4, 1, 8, 2, 5, 3, 10, 11, 7, 0, 6, 12, 9]⟩),
  (⟨4,1024,0,0,1⟩,⟨642,[10, 1, 2, 5, 0, 4, 9, 8, 3, 12, 6, 7, 11],[4, 1, 2, 8, 5, 3, 10, 11, 7, 6, 0, 12, 9]⟩),
  (⟨7,0,1776,0,2⟩,⟨169,[7, 8, 4, 5, 2, 3, 0, 11, 12, 13, 6, 9, 10, 1],[6, 13, 4, 5, 2, 3, 10, 0, 1, 11, 12, 7, 8, 9]⟩),
  (⟨6,0,1776,0,2⟩,⟨169,[6, 8, 4, 5, 2, 3, 0, 11, 12, 13, 7, 9, 10, 1],[6, 13, 4, 5, 2, 3, 0, 10, 1, 11, 12, 7, 8, 9]⟩),
  (⟨5,0,1776,0,2⟩,⟨169,[5, 8, 6, 7, 2, 3, 1, 11, 12, 13, 4, 9, 10, 0],[13, 6, 4, 5, 10, 0, 2, 3, 1, 11, 12, 7, 8, 9]⟩),
  (⟨4,0,1776,0,2⟩,⟨169,[4, 8, 6, 7, 2, 3, 1, 11, 12, 13, 5, 9, 10, 0],[13, 6, 4, 5, 0, 10, 2, 3, 1, 11, 12, 7, 8, 9]⟩),
  (⟨12,1536,1776,1,1⟩,⟨272,[2, 3, 12, 4, 5, 6, 7, 13, 9, 10, 8, 0, 1, 11],[11, 12, 0, 1, 3, 4, 5, 6, 10, 8, 9, 13, 2, 7]⟩),
  (⟨12,160,1776,1,1⟩,⟨951,[5, 7, 4, 6, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 2, 0, 3, 1, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,96,1776,1,1⟩,⟨951,[5, 6, 4, 7, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 2, 0, 1, 3, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,144,1776,1,1⟩,⟨951,[4, 7, 5, 6, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 0, 2, 3, 1, 5, 11, 12, 4, 13, 8]⟩),
  (⟨12,80,1776,1,1⟩,⟨951,[4, 6, 5, 7, 11, 8, 2, 3, 13, 0, 1, 9, 10, 12],[9, 10, 6, 7, 0, 2, 1, 3, 5, 11, 12, 4, 13, 8]⟩),
  (⟨10,0,1776,0,2⟩,⟨476,[2, 12, 13, 8, 0, 1, 9, 10, 4, 5, 6, 7, 11, 3],[4, 5, 0, 13, 8, 9, 10, 11, 3, 6, 7, 12, 1, 2]⟩),
  (⟨9,0,1776,0,2⟩,⟨476,[3, 12, 13, 8, 0, 1, 10, 9, 4, 5, 6, 7, 11, 2],[4, 5, 13, 0, 8, 9, 10, 11, 3, 7, 6, 12, 1, 2]⟩)]
def path6_7 : List (Audit64.Path (Codec64.parse key6_7).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_7 : Quick64.row (Codec64.parse key6_7).rows (cert6_7.map Prod.fst) path6_7 = true := by decide
theorem pass6_7 : test key6_7 keys7 cert6_7 = true := by decide +kernel
theorem row6_7 : ready key6_7 keys7 := bundle _ _ cert6_7 path6_7 audit6_7 pass6_7
def key6_212 : Key := [0, 1, 0, 5, 1, 1, 4, 1, 4, 134, 0, 4, 6, 0, 7, 10, 0, 8, 11, 1, 0, 6, 12, 13]
def cert6_212 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨580,[7, 3, 1, 5, 9, 11, 6, 8, 0, 2, 4, 10],[8, 2, 9, 1, 10, 3, 6, 0, 7, 4, 11, 5]⟩)]
def path6_212 : List (Audit64.Path (Codec64.parse key6_212).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit6_212 : Quick64.row (Codec64.parse key6_212).rows (cert6_212.map Prod.fst) path6_212 = true := by decide
theorem pass6_212 : test key6_212 keys7 cert6_212 = true := by decide +kernel
theorem row6_212 : ready key6_212 keys7 := bundle _ _ cert6_212 path6_212 audit6_212 pass6_212
def key6_30 : Key := [0, 0, 0, 4, 5, 0, 5, 0, 4, 6, 1, 1, 8, 135, 0, 4, 7, 9, 1, 5, 7]
def cert6_30 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨379,[7, 3, 5, 0, 8, 9, 4, 1, 6, 2],[3, 7, 9, 1, 6, 2, 8, 0, 4, 5]⟩)]
def path6_30 : List (Audit64.Path (Codec64.parse key6_30).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_30 : Quick64.row (Codec64.parse key6_30).rows (cert6_30.map Prod.fst) path6_30 = true := by decide
theorem pass6_30 : test key6_30 keys7 cert6_30 = true := by decide +kernel
theorem row6_30 : ready key6_30 keys7 := bundle _ _ cert6_30 path6_30 audit6_30 pass6_30
def key6_205 : Key := [0, 1, 0, 4, 5, 0, 5, 6, 0, 4, 1, 8, 1, 131, 135, 1, 131, 135, 136, 1, 4, 0, 10, 11, 0, 7, 8, 13]
def cert6_205 : List (Raw64.Move × Ticket) := [
  (⟨1,32,0,0,0⟩,⟨62,[3, 4, 10, 8, 0, 1, 5, 9, 6, 7, 2],[4, 5, 10, 0, 1, 6, 8, 9, 3, 7, 2]⟩),
  (⟨1,0,0,0,1⟩,⟨435,[9, 8, 10, 1, 2, 0, 5, 6, 7, 4, 11, 3],[5, 3, 4, 11, 9, 6, 7, 8, 1, 0, 2, 10]⟩)]
def path6_205 : List (Audit64.Path (Codec64.parse key6_205).rows) := [⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_205 : Quick64.row (Codec64.parse key6_205).rows (cert6_205.map Prod.fst) path6_205 = true := by decide
theorem pass6_205 : test key6_205 keys7 cert6_205 = true := by decide +kernel
theorem row6_205 : ready key6_205 keys7 := bundle _ _ cert6_205 path6_205 audit6_205 pass6_205
def key6_15 : Key := [0, 0, 0, 4, 0, 4, 5, 1, 1, 134, 1, 0, 4, 6, 10, 0, 7, 8, 9, 1, 5, 6, 134, 135, 1, 5, 134, 135, 139]
def cert6_15 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨435,[8, 11, 3, 7, 2, 9, 10, 4, 5, 1, 6, 0],[11, 9, 4, 2, 7, 8, 10, 3, 0, 5, 6, 1]⟩)]
def path6_15 : List (Audit64.Path (Codec64.parse key6_15).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit6_15 : Quick64.row (Codec64.parse key6_15).rows (cert6_15.map Prod.fst) path6_15 = true := by decide
theorem pass6_15 : test key6_15 keys7 cert6_15 = true := by decide +kernel
theorem row6_15 : ready key6_15 keys7 := bundle _ _ cert6_15 path6_15 audit6_15 pass6_15
def key6_230 : Key := [0, 1, 1, 4, 1, 131, 0, 4, 7, 0, 4, 0, 5, 8, 0, 7, 9, 0, 9, 10, 11]
def cert6_230 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨37,[0, 3, 6, 1, 2, 9, 5, 7, 8, 4],[0, 3, 4, 1, 9, 6, 2, 7, 8, 5]⟩)]
def path6_230 : List (Audit64.Path (Codec64.parse key6_230).rows) := [⟨⟨3,by decide⟩,⟨2,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit6_230 : Quick64.row (Codec64.parse key6_230).rows (cert6_230.map Prod.fst) path6_230 = true := by decide
theorem pass6_230 : test key6_230 keys7 cert6_230 = true := by decide +kernel
theorem row6_230 : ready key6_230 keys7 := bundle _ _ cert6_230 path6_230 audit6_230 pass6_230
def key6_11 : Key := [0, 0, 0, 1, 6, 1, 6, 133, 1, 6, 133, 134, 1, 5, 133, 134, 135, 1, 5, 133, 134, 135, 136, 0, 4, 8, 0, 4, 9, 0, 4, 5, 7, 1, 12, 133, 134, 135, 136, 137, 1, 13, 133, 134, 135, 136, 137, 141]
def cert6_11 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨231,[2, 3, 8, 9, 10, 4, 5, 13, 6, 7, 11, 12, 0, 1],[12, 13, 0, 1, 5, 6, 8, 9, 2, 3, 4, 10, 11, 7]⟩)]
def path6_11 : List (Audit64.Path (Codec64.parse key6_11).rows) := []
theorem audit6_11 : Quick64.row (Codec64.parse key6_11).rows (cert6_11.map Prod.fst) path6_11 = true := by decide
theorem pass6_11 : test key6_11 keys7 cert6_11 = true := by decide +kernel
theorem row6_11 : ready key6_11 keys7 := bundle _ _ cert6_11 path6_11 audit6_11 pass6_11
def key6_421 : Key := [1, 1, 130, 0, 1, 6, 130, 131, 0, 6, 0, 6, 8, 1, 130, 131, 133, 1, 130, 131, 133, 136, 1, 8, 130, 131, 133, 136, 137, 1, 9, 130, 131, 133, 136, 137, 138, 0, 4, 10, 0, 5, 11, 14, 0, 7, 10, 11]
def cert6_421 : List (Raw64.Move × Ticket) := [
  (⟨3,0,0,0,1⟩,⟨896,[6, 7, 4, 5, 10, 11, 2, 13, 12, 0, 1, 8, 9, 3],[9, 10, 6, 13, 2, 3, 0, 1, 11, 12, 4, 5, 8, 7]⟩)]
def path6_421 : List (Audit64.Path (Codec64.parse key6_421).rows) := []
theorem audit6_421 : Quick64.row (Codec64.parse key6_421).rows (cert6_421.map Prod.fst) path6_421 = true := by decide
theorem pass6_421 : test key6_421 keys7 cert6_421 = true := by decide +kernel
theorem row6_421 : ready key6_421 keys7 := bundle _ _ cert6_421 path6_421 audit6_421 pass6_421
end Joined64
