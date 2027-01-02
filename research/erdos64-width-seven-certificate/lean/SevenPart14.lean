import DestSeven
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key6_45 : Key := [0, 0, 0, 5, 1, 1, 6, 1, 1, 5, 133, 0, 6, 9, 0, 7, 11, 1, 4, 136, 1, 4, 136, 139, 0, 4, 5, 12]
def cert6_45 : List (Raw64.Move × Ticket) := [
  (⟨5,576,24,0,0⟩,⟨314,[11, 8, 7, 5, 9, 2, 4, 1, 6, 0, 10, 3],[9, 7, 5, 11, 6, 3, 8, 2, 1, 4, 10, 0]⟩),
  (⟨5,1088,24,0,0⟩,⟨314,[11, 8, 7, 5, 10, 2, 4, 1, 6, 0, 9, 3],[9, 7, 5, 11, 6, 3, 8, 2, 1, 10, 4, 0]⟩),
  (⟨5,512,24,0,1⟩,⟨689,[9, 11, 1, 12, 4, 3, 8, 0, 5, 2, 10, 7, 6],[7, 2, 9, 5, 4, 8, 12, 11, 6, 0, 10, 1, 3]⟩),
  (⟨5,1024,24,0,1⟩,⟨689,[10, 11, 1, 12, 4, 3, 8, 0, 5, 2, 9, 7, 6],[7, 2, 9, 5, 4, 8, 12, 11, 6, 10, 0, 1, 3]⟩),
  (⟨5,64,24,0,1⟩,⟨2,[0, 7, 1, 8, 5, 12, 9, 10, 6, 2, 11, 4, 3],[0, 2, 9, 12, 11, 4, 8, 1, 3, 6, 7, 10, 5]⟩),
  (⟨4,512,8,0,1⟩,⟨448,[0, 6, 11, 1, 2, 8, 3, 4, 9, 5, 12, 7, 10],[0, 3, 4, 6, 7, 9, 1, 11, 5, 8, 12, 2, 10]⟩),
  (⟨4,1024,8,0,1⟩,⟨448,[0, 6, 11, 1, 2, 8, 3, 4, 10, 5, 12, 7, 9],[0, 3, 4, 6, 7, 9, 1, 11, 5, 12, 8, 2, 10]⟩),
  (⟨3,16,0,0,1⟩,⟨371,[3, 8, 9, 10, 6, 2, 0, 1, 7, 5, 11, 4, 12],[6, 7, 5, 0, 11, 9, 4, 8, 1, 2, 3, 10, 12]⟩),
  (⟨12,1096,1656,1,0⟩,⟨171,[1, 8, 4, 5, 0, 10, 2, 7, 3, 6, 9, 12, 11],[4, 0, 6, 8, 2, 3, 9, 7, 1, 10, 5, 12, 11]⟩),
  (⟨12,584,1656,1,0⟩,⟨171,[1, 8, 4, 5, 0, 9, 2, 7, 3, 6, 10, 12, 11],[4, 0, 6, 8, 2, 3, 9, 7, 1, 5, 10, 12, 11]⟩),
  (⟨6,0,1656,0,2⟩,⟨793,[12, 13, 11, 0, 9, 10, 8, 7, 2, 6, 1, 3, 4, 5],[3, 10, 8, 11, 12, 13, 9, 7, 6, 4, 5, 2, 0, 1]⟩),
  (⟨5,0,1656,0,2⟩,⟨335,[0, 11, 12, 13, 2, 3, 7, 9, 10, 1, 5, 4, 8, 6],[0, 9, 4, 5, 11, 10, 13, 6, 12, 7, 8, 1, 2, 3]⟩),
  (⟨4,0,1656,0,2⟩,⟨335,[0, 11, 12, 13, 7, 6, 2, 9, 10, 8, 4, 5, 1, 3],[0, 12, 6, 13, 10, 11, 5, 4, 9, 7, 8, 1, 2, 3]⟩),
  (⟨3,0,1656,0,2⟩,⟨793,[12, 13, 11, 0, 9, 10, 1, 2, 7, 3, 8, 6, 5, 4],[3, 6, 7, 9, 13, 12, 11, 8, 10, 4, 5, 2, 0, 1]⟩),
  (⟨12,1088,1656,1,1⟩,⟨770,[10, 12, 3, 1, 8, 4, 0, 2, 13, 6, 5, 11, 7, 9],[6, 3, 7, 2, 5, 10, 9, 12, 4, 13, 0, 11, 1, 8]⟩),
  (⟨12,576,1656,1,1⟩,⟨770,[9, 12, 3, 1, 8, 4, 0, 2, 13, 6, 5, 11, 7, 10],[6, 3, 7, 2, 5, 10, 9, 12, 4, 0, 13, 11, 1, 8]⟩),
  (⟨12,96,1656,1,1⟩,⟨535,[8, 4, 5, 3, 2, 12, 6, 0, 9, 10, 13, 1, 7, 11],[7, 11, 4, 3, 1, 2, 6, 12, 0, 8, 9, 13, 5, 10]⟩),
  (⟨12,1032,1656,1,1⟩,⟨770,[10, 12, 6, 8, 1, 5, 0, 7, 13, 3, 4, 11, 2, 9],[6, 4, 12, 9, 10, 5, 2, 7, 3, 13, 0, 11, 1, 8]⟩),
  (⟨12,520,1656,1,1⟩,⟨770,[9, 12, 6, 8, 1, 5, 0, 7, 13, 3, 4, 11, 2, 10],[6, 4, 12, 9, 10, 5, 2, 7, 3, 0, 13, 11, 1, 8]⟩),
  (⟨12,72,1656,1,1⟩,⟨836,[13, 9, 10, 1, 8, 2, 7, 11, 0, 4, 5, 12, 3, 6],[8, 3, 5, 12, 9, 10, 13, 6, 4, 1, 2, 7, 11, 0]⟩),
  (⟨12,24,1656,1,1⟩,⟨535,[1, 5, 4, 6, 7, 12, 3, 0, 9, 10, 13, 8, 2, 11],[7, 0, 12, 6, 2, 1, 3, 4, 11, 8, 9, 13, 5, 10]⟩),
  (⟨10,0,1656,0,2⟩,⟨365,[2, 7, 3, 6, 12, 13, 10, 9, 11, 1, 8, 0, 4, 5],[11, 9, 0, 2, 12, 13, 3, 1, 10, 7, 6, 8, 4, 5]⟩),
  (⟨9,0,1656,0,2⟩,⟨365,[2, 7, 3, 6, 12, 13, 9, 10, 11, 1, 8, 0, 4, 5],[11, 9, 0, 2, 12, 13, 3, 1, 10, 6, 7, 8, 4, 5]⟩)]
def path6_45 : List (Audit64.Path (Codec64.parse key6_45).rows) := [⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_45 : Quick64.row (Codec64.parse key6_45).rows (cert6_45.map Prod.fst) path6_45 = true := by decide
theorem pass6_45 : test key6_45 keys7 cert6_45 = true := by decide +kernel
theorem row6_45 : ready key6_45 keys7 := bundle _ _ cert6_45 path6_45 audit6_45 pass6_45
def key6_19 : Key := [0, 0, 0, 4, 0, 5, 6, 0, 4, 5, 0, 6, 7, 1, 4, 1, 5, 1, 8, 136, 137, 1, 9]
def cert6_19 : List (Raw64.Move × Ticket) := [
  (⟨6,128,0,0,1⟩,⟨463,[6, 8, 4, 5, 2, 10, 7, 1, 9, 0, 3],[9, 7, 4, 10, 2, 3, 0, 6, 1, 8, 5]⟩),
  (⟨8,512,192,0,1⟩,⟨777,[9, 10, 4, 2, 3, 5, 0, 1, 8, 6, 7],[6, 7, 3, 4, 2, 5, 9, 10, 8, 0, 1]⟩),
  (⟨7,0,960,0,2⟩,⟨583,[7, 10, 11, 8, 6, 2, 5, 4, 3, 0, 1, 9],[9, 10, 5, 8, 7, 6, 4, 0, 3, 11, 1, 2]⟩),
  (⟨6,0,960,0,2⟩,⟨583,[6, 10, 11, 8, 7, 3, 5, 4, 2, 1, 0, 9],[10, 9, 8, 5, 7, 6, 0, 4, 3, 11, 1, 2]⟩),
  (⟨9,0,960,0,2⟩,⟨67,[0, 1, 4, 6, 7, 2, 3, 9, 10, 11, 5, 8],[0, 1, 5, 6, 2, 10, 3, 4, 11, 7, 8, 9]⟩),
  (⟨8,0,960,0,2⟩,⟨184,[5, 4, 6, 7, 8, 10, 11, 2, 3, 0, 1, 9],[9, 10, 7, 8, 1, 0, 2, 3, 4, 11, 5, 6]⟩),
  (⟨10,512,960,1,2⟩,⟨279,[4, 0, 1, 10, 5, 2, 3, 8, 11, 12, 9, 6, 7],[1, 2, 5, 6, 0, 4, 11, 12, 7, 10, 3, 8, 9]⟩),
  (⟨10,256,960,1,2⟩,⟨339,[2, 3, 11, 12, 10, 9, 8, 5, 4, 6, 7, 0, 1],[11, 12, 0, 1, 8, 7, 9, 10, 6, 5, 4, 2, 3]⟩),
  (⟨10,128,960,1,2⟩,⟨543,[2, 7, 8, 9, 1, 10, 0, 3, 4, 11, 12, 6, 5],[6, 4, 0, 7, 8, 12, 11, 1, 2, 3, 5, 9, 10]⟩),
  (⟨10,64,960,1,2⟩,⟨543,[3, 6, 8, 9, 0, 10, 1, 2, 4, 11, 12, 7, 5],[4, 6, 7, 0, 8, 12, 1, 11, 2, 3, 5, 9, 10]⟩),
  (⟨10,0,960,1,3⟩,⟨652,[9, 2, 3, 4, 6, 7, 0, 1, 11, 12, 13, 8, 10, 5],[6, 7, 1, 2, 3, 13, 4, 5, 11, 0, 12, 8, 9, 10]⟩)]
def path6_19 : List (Audit64.Path (Codec64.parse key6_19).rows) := [⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨0,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_19 : Quick64.row (Codec64.parse key6_19).rows (cert6_19.map Prod.fst) path6_19 = true := by decide
theorem pass6_19 : test key6_19 keys7 cert6_19 = true := by decide +kernel
theorem row6_19 : ready key6_19 keys7 := bundle _ _ cert6_19 path6_19 audit6_19 pass6_19
def key6_202 : Key := [0, 1, 0, 4, 1, 131, 1, 0, 4, 7, 0, 8, 1, 6, 131, 133, 1, 6, 131, 133, 137, 0, 5, 9, 10, 0, 4, 8, 10]
def cert6_202 : List (Raw64.Move × Ticket) := [
  (⟨4,8,0,0,0⟩,⟨79,[6, 5, 0, 9, 3, 4, 7, 8, 2, 1, 10],[2, 9, 8, 4, 5, 1, 0, 6, 7, 3, 10]⟩),
  (⟨4,0,0,0,1⟩,⟨55,[4, 2, 10, 11, 5, 0, 9, 7, 8, 1, 6, 3],[5, 9, 1, 11, 0, 4, 10, 7, 8, 6, 2, 3]⟩)]
def path6_202 : List (Audit64.Path (Codec64.parse key6_202).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_202 : Quick64.row (Codec64.parse key6_202).rows (cert6_202.map Prod.fst) path6_202 = true := by decide
theorem pass6_202 : test key6_202 keys7 cert6_202 = true := by decide +kernel
theorem row6_202 : ready key6_202 keys7 := bundle _ _ cert6_202 path6_202 audit6_202 pass6_202
def key6_399 : Key := [1, 1, 1, 1, 1, 0, 8, 0, 8, 0, 4, 9, 0, 5, 10, 0, 6, 10, 11, 0, 7, 9, 12]
def cert6_399 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨577,[4, 11, 0, 1, 2, 3, 5, 6, 7, 8, 9, 10],[2, 3, 4, 5, 0, 6, 7, 8, 9, 10, 11, 1]⟩)]
def path6_399 : List (Audit64.Path (Codec64.parse key6_399).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit6_399 : Quick64.row (Codec64.parse key6_399).rows (cert6_399.map Prod.fst) path6_399 = true := by decide
theorem pass6_399 : test key6_399 keys7 cert6_399 = true := by decide +kernel
theorem row6_399 : ready key6_399 keys7 := bundle _ _ cert6_399 path6_399 audit6_399 pass6_399
def key6_147 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 1, 134, 1, 134, 135, 1, 134, 135, 136, 0, 7, 10, 11, 1, 5, 7, 134, 135, 1, 6, 7, 134, 135, 0, 4, 8, 9]
def cert6_147 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨585,[11, 4, 5, 1, 8, 10, 9, 12, 3, 6, 7, 2, 0],[12, 3, 11, 8, 1, 2, 9, 10, 4, 6, 5, 0, 7]⟩)]
def path6_147 : List (Audit64.Path (Codec64.parse key6_147).rows) := [⟨⟨9,by decide⟩,⟨6,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨7,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨1,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit6_147 : Quick64.row (Codec64.parse key6_147).rows (cert6_147.map Prod.fst) path6_147 = true := by decide
theorem pass6_147 : test key6_147 keys7 cert6_147 = true := by decide +kernel
theorem row6_147 : ready key6_147 keys7 := bundle _ _ cert6_147 path6_147 audit6_147 pass6_147
def key6_377 : Key := [1, 1, 0, 4, 0, 6, 0, 0, 8, 1, 8, 130, 1, 8, 130, 136, 0, 5, 9, 0, 7, 9, 1, 6, 12, 130, 136, 137, 1, 13, 1, 7]
def cert6_377 : List (Raw64.Move × Ticket) := [
  (⟨10,2048,0,0,0⟩,⟨4,[3, 4, 8, 10, 11, 12, 5, 1, 9, 2, 0, 6, 7],[10, 7, 9, 0, 1, 6, 11, 12, 2, 8, 3, 4, 5]⟩),
  (⟨10,2,0,0,0⟩,⟨350,[8, 5, 0, 12, 6, 7, 1, 9, 3, 10, 4, 2, 11],[2, 6, 11, 8, 10, 1, 4, 5, 0, 7, 9, 12, 3]⟩),
  (⟨10,0,0,0,1⟩,⟨13,[8, 9, 2, 12, 13, 4, 6, 7, 3, 10, 0, 5, 1, 11],[10, 12, 2, 8, 5, 11, 6, 7, 0, 1, 9, 13, 3, 4]⟩)]
def path6_377 : List (Audit64.Path (Codec64.parse key6_377).rows) := [⟨⟨10,by decide⟩,⟨12,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit6_377 : Quick64.row (Codec64.parse key6_377).rows (cert6_377.map Prod.fst) path6_377 = true := by decide
theorem pass6_377 : test key6_377 keys7 cert6_377 = true := by decide +kernel
theorem row6_377 : ready key6_377 keys7 := bundle _ _ cert6_377 path6_377 audit6_377 pass6_377
def key6_150 : Key := [0, 0, 4, 0, 4, 5, 0, 1, 4, 7, 1, 134, 1, 134, 135, 1, 134, 135, 136, 1, 134, 135, 136, 137, 1, 7, 1, 7, 0, 6, 11, 12, 0, 5, 9, 10]
def cert6_150 : List (Raw64.Move × Ticket) := [
  (⟨4,512,0,0,0⟩,⟨265,[1, 2, 3, 4, 9, 10, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 4, 5, 6, 7]⟩),
  (⟨4,1024,0,0,0⟩,⟨265,[1, 2, 3, 4, 10, 9, 11, 12, 5, 6, 7, 8, 0],[12, 0, 1, 2, 3, 8, 9, 10, 11, 5, 4, 6, 7]⟩),
  (⟨4,0,0,0,1⟩,⟨414,[3, 13, 1, 2, 11, 12, 5, 6, 7, 8, 4, 9, 10, 0],[13, 2, 3, 0, 10, 6, 7, 8, 9, 11, 12, 4, 5, 1]⟩)]
def path6_150 : List (Audit64.Path (Codec64.parse key6_150).rows) := []
theorem audit6_150 : Quick64.row (Codec64.parse key6_150).rows (cert6_150.map Prod.fst) path6_150 = true := by decide
theorem pass6_150 : test key6_150 keys7 cert6_150 = true := by decide +kernel
theorem row6_150 : ready key6_150 keys7 := bundle _ _ cert6_150 path6_150 audit6_150 pass6_150
def key6_386 : Key := [1, 1, 0, 5, 0, 4, 1, 6, 130, 1, 130, 134, 0, 7, 0, 7, 10, 1, 130, 135, 0, 8, 11, 12, 0, 6, 9, 10]
def cert6_386 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨939,[5, 8, 0, 2, 4, 1, 11, 6, 7, 3, 9, 10],[2, 5, 3, 9, 4, 0, 7, 8, 1, 10, 11, 6]⟩)]
def path6_386 : List (Audit64.Path (Codec64.parse key6_386).rows) := [⟨⟨4,by decide⟩,⟨1,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_386 : Quick64.row (Codec64.parse key6_386).rows (cert6_386.map Prod.fst) path6_386 = true := by decide
theorem pass6_386 : test key6_386 keys7 cert6_386 = true := by decide +kernel
theorem row6_386 : ready key6_386 keys7 := bundle _ _ cert6_386 path6_386 audit6_386 pass6_386
def key6_264 : Key := [0, 1, 4, 0, 0, 0, 7, 1, 131, 0, 4, 7, 8, 1, 6, 7, 131, 135, 1, 6, 8, 131, 135, 0, 4, 6, 9]
def cert6_264 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨894,[5, 8, 6, 2, 1, 10, 3, 0, 7, 4, 9],[7, 4, 3, 6, 9, 0, 2, 8, 1, 10, 5]⟩)]
def path6_264 : List (Audit64.Path (Codec64.parse key6_264).rows) := [⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit6_264 : Quick64.row (Codec64.parse key6_264).rows (cert6_264.map Prod.fst) path6_264 = true := by decide
theorem pass6_264 : test key6_264 keys7 cert6_264 = true := by decide +kernel
theorem row6_264 : ready key6_264 keys7 := bundle _ _ cert6_264 path6_264 audit6_264 pass6_264
def key6_35 : Key := [0, 0, 0, 5, 0, 1, 7, 1, 7, 134, 1, 6, 134, 135, 1, 5, 134, 135, 136, 1, 4, 134, 135, 136, 137, 1, 4, 134, 135, 136, 137, 138, 0, 4, 10, 11, 0, 5, 6, 7]
def cert6_35 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨71,[11, 0, 10, 3, 2, 7, 12, 4, 5, 6, 1, 8, 9],[1, 10, 4, 3, 7, 8, 9, 5, 11, 12, 2, 0, 6]⟩)]
def path6_35 : List (Audit64.Path (Codec64.parse key6_35).rows) := []
theorem audit6_35 : Quick64.row (Codec64.parse key6_35).rows (cert6_35.map Prod.fst) path6_35 = true := by decide
theorem pass6_35 : test key6_35 keys7 cert6_35 = true := by decide +kernel
theorem row6_35 : ready key6_35 keys7 := bundle _ _ cert6_35 path6_35 audit6_35 pass6_35
def key6_461 : Key := [1, 1, 130, 1, 130, 131, 1, 130, 131, 132, 1, 130, 131, 132, 133, 1, 130, 131, 132, 133, 134, 1, 130, 131, 132, 133, 134, 135, 0, 5, 0, 4, 11, 0, 6, 11, 12, 0, 7, 8, 0, 9, 10, 14, 0, 4, 5, 6]
def cert6_461 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨256,[10, 11, 0, 8, 12, 7, 9, 13, 3, 4, 5, 6, 1, 2],[2, 12, 13, 8, 9, 10, 11, 5, 3, 6, 0, 1, 4, 7]⟩)]
def path6_461 : List (Audit64.Path (Codec64.parse key6_461).rows) := []
theorem audit6_461 : Quick64.row (Codec64.parse key6_461).rows (cert6_461.map Prod.fst) path6_461 = true := by decide
theorem pass6_461 : test key6_461 keys7 cert6_461 = true := by decide +kernel
theorem row6_461 : ready key6_461 keys7 := bundle _ _ cert6_461 path6_461 audit6_461 pass6_461
end Joined64
