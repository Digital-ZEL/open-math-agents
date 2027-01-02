import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_709 : Key := [1, 0, 1, 0, 6, 1, 0, 5, 7, 1, 1, 136, 0, 5, 8, 1, 9, 136, 137, 0, 4, 7, 0, 10, 11, 1, 5, 134, 136, 137, 139, 0, 12, 14, 15]
def cert7_709 : List (Raw64.Move × Ticket) := [
  (⟨2,4112,1,0,0⟩,⟨992,[5, 6, 7, 12, 10, 8, 9, 4, 11, 3, 1, 2, 0, 13],[12, 10, 11, 9, 7, 0, 1, 2, 5, 6, 4, 8, 3, 13]⟩),
  (⟨0,4608,0,0,0⟩,⟨787,[10, 2, 13, 0, 3, 12, 6, 7, 4, 9, 5, 8, 1, 11],[3, 12, 1, 4, 8, 10, 6, 7, 11, 9, 0, 13, 5, 2]⟩),
  (⟨0,4112,0,0,0⟩,⟨430,[8, 13, 5, 10, 12, 4, 11, 2, 6, 7, 1, 9, 0, 3],[12, 10, 7, 13, 5, 2, 8, 9, 0, 11, 3, 6, 4, 1]⟩),
  (⟨0,4160,0,0,0⟩,⟨568,[0, 10, 3, 5, 12, 1, 8, 2, 11, 4, 7, 9, 6, 13],[0, 5, 7, 2, 9, 3, 12, 10, 6, 11, 1, 8, 4, 13]⟩),
  (⟨0,80,0,0,0⟩,⟨1039,[0, 6, 3, 12, 9, 11, 2, 8, 1, 5, 7, 10, 13, 4],[0, 8, 6, 2, 13, 9, 1, 10, 7, 4, 11, 5, 3, 12]⟩),
  (⟨0,4224,0,0,0⟩,⟨568,[0, 10, 3, 5, 12, 1, 8, 2, 11, 4, 6, 9, 7, 13],[0, 5, 7, 2, 9, 3, 10, 12, 6, 11, 1, 8, 4, 13]⟩),
  (⟨0,144,0,0,0⟩,⟨1039,[0, 7, 3, 12, 9, 11, 2, 8, 1, 5, 6, 10, 13, 4],[0, 8, 6, 2, 13, 9, 10, 1, 7, 4, 11, 5, 3, 12]⟩),
  (⟨4,512,5,0,1⟩,⟨228,[5, 13, 8, 14, 6, 7, 11, 2, 4, 3, 10, 1, 0, 12, 9],[12, 11, 7, 9, 8, 0, 4, 5, 2, 14, 10, 6, 13, 1, 3]⟩),
  (⟨4,64,5,0,1⟩,⟨1308,[9, 13, 14, 0, 2, 3, 12, 1, 7, 4, 6, 11, 8, 10, 5],[3, 7, 4, 5, 9, 14, 10, 8, 12, 0, 13, 11, 6, 1, 2]⟩),
  (⟨4,128,5,0,1⟩,⟨1308,[9, 13, 14, 0, 2, 3, 12, 1, 6, 4, 7, 11, 8, 10, 5],[3, 7, 4, 5, 9, 14, 8, 10, 12, 0, 13, 11, 6, 1, 2]⟩),
  (⟨2,4096,1,0,1⟩,⟨345,[2, 5, 0, 6, 7, 9, 10, 11, 1, 14, 13, 3, 8, 4, 12],[2, 8, 0, 11, 13, 1, 3, 4, 12, 5, 6, 7, 14, 10, 9]⟩),
  (⟨2,16,1,0,1⟩,⟨1140,[0, 2, 13, 4, 8, 11, 1, 6, 7, 12, 9, 3, 5, 10, 14],[0, 6, 1, 11, 3, 12, 7, 8, 4, 10, 13, 5, 9, 2, 14]⟩),
  (⟨0,512,0,0,1⟩,⟨1412,[9, 0, 5, 6, 7, 3, 14, 13, 2, 11, 10, 1, 12, 8, 4],[1, 11, 8, 5, 14, 2, 3, 4, 13, 0, 10, 9, 12, 7, 6]⟩),
  (⟨0,4096,0,0,1⟩,⟨377,[10, 5, 9, 0, 12, 2, 13, 4, 14, 3, 1, 8, 6, 7, 11],[3, 10, 5, 9, 7, 1, 12, 13, 11, 2, 0, 14, 4, 6, 8]⟩),
  (⟨0,16,0,0,1⟩,⟨337,[3, 1, 9, 6, 7, 13, 11, 14, 12, 2, 4, 10, 0, 8, 5],[12, 1, 9, 0, 10, 14, 3, 4, 13, 2, 11, 6, 8, 5, 7]⟩),
  (⟨0,64,0,0,1⟩,⟨807,[8, 12, 13, 6, 5, 10, 14, 9, 1, 2, 7, 3, 11, 4, 0],[14, 8, 9, 11, 13, 4, 3, 10, 0, 7, 5, 12, 1, 2, 6]⟩),
  (⟨0,128,0,0,1⟩,⟨807,[8, 12, 13, 7, 5, 10, 14, 9, 1, 2, 6, 3, 11, 4, 0],[14, 8, 9, 11, 13, 4, 10, 3, 0, 7, 5, 12, 1, 2, 6]⟩),
  (⟨14,4240,4821,1,0⟩,⟨374,[8, 11, 6, 1, 10, 12, 0, 3, 13, 9, 7, 5, 14, 2, 4],[6, 3, 13, 7, 14, 11, 2, 10, 0, 9, 4, 1, 5, 8, 12]⟩),
  (⟨14,4176,4821,1,0⟩,⟨374,[8, 11, 7, 1, 10, 12, 0, 3, 13, 9, 6, 5, 14, 2, 4],[6, 3, 13, 7, 14, 11, 10, 2, 0, 9, 4, 1, 5, 8, 12]⟩),
  (⟨14,148,4821,1,0⟩,⟨993,[8, 12, 6, 0, 14, 1, 5, 4, 10, 11, 2, 13, 7, 3, 9],[3, 5, 10, 13, 7, 6, 2, 12, 0, 14, 8, 9, 1, 11, 4]⟩),
  (⟨14,84,4821,1,0⟩,⟨993,[8, 12, 7, 0, 14, 1, 5, 4, 10, 11, 2, 13, 6, 3, 9],[3, 5, 10, 13, 7, 6, 12, 2, 0, 14, 8, 9, 1, 11, 4]⟩),
  (⟨14,4225,4821,1,0⟩,⟨993,[10, 2, 6, 4, 14, 3, 5, 0, 8, 11, 12, 13, 7, 1, 9],[7, 13, 1, 5, 3, 6, 2, 12, 8, 14, 0, 9, 10, 11, 4]⟩),
  (⟨14,4161,4821,1,0⟩,⟨993,[10, 2, 7, 4, 14, 3, 5, 0, 8, 11, 12, 13, 6, 1, 9],[7, 13, 1, 5, 3, 6, 12, 2, 8, 14, 0, 9, 10, 11, 4]⟩),
  (⟨14,133,4821,1,0⟩,⟨374,[10, 11, 6, 3, 8, 2, 4, 1, 13, 9, 7, 5, 14, 12, 0],[14, 7, 5, 3, 6, 11, 2, 10, 4, 9, 0, 1, 13, 8, 12]⟩),
  (⟨14,69,4821,1,0⟩,⟨374,[10, 11, 7, 3, 8, 2, 4, 1, 13, 9, 6, 5, 14, 12, 0],[14, 7, 5, 3, 6, 11, 10, 2, 4, 9, 0, 1, 13, 8, 12]⟩)]
def path7_709 : List (Audit64.Path (Codec64.parse key7_709).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨9,by decide⟩,[⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨12,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨13,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_709 : Quick64.row (Codec64.parse key7_709).rows (cert7_709.map Prod.fst) path7_709 = true := by decide
theorem pass7_709 : test key7_709 keys8 cert7_709 = true := by decide +kernel
theorem row7_709 : ready key7_709 keys8 := bundle _ _ cert7_709 path7_709 audit7_709 pass7_709
def key7_577 : Key := [0, 1, 4, 1, 1, 1, 1, 0, 4, 0, 4, 0, 6, 10, 0, 7, 11, 0, 8, 11, 12, 0, 9, 10, 13]
def cert7_577 : List (Raw64.Move × Ticket) := [
  (⟨4,32,14,0,1⟩,⟨1093,[2, 11, 0, 10, 12, 9, 4, 3, 7, 5, 1, 6, 8],[2, 10, 0, 7, 6, 9, 11, 8, 12, 5, 3, 1, 4]⟩),
  (⟨2,8,2,0,1⟩,⟨1261,[12, 0, 5, 10, 9, 6, 3, 8, 7, 1, 2, 4, 11],[1, 9, 10, 6, 11, 2, 5, 8, 7, 4, 3, 12, 0]⟩),
  (⟨5,0,62,0,2⟩,⟨1576,[2, 12, 13, 5, 11, 6, 9, 4, 3, 7, 0, 10, 8, 1],[10, 13, 0, 8, 7, 3, 5, 9, 12, 6, 11, 4, 1, 2]⟩),
  (⟨4,0,62,0,2⟩,⟨1576,[3, 12, 13, 4, 10, 7, 8, 5, 2, 6, 0, 11, 9, 1],[10, 13, 8, 0, 3, 7, 9, 5, 6, 12, 4, 11, 1, 2]⟩),
  (⟨3,0,62,0,2⟩,⟨1576,[4, 12, 13, 3, 9, 7, 11, 2, 5, 6, 0, 8, 10, 1],[10, 13, 7, 3, 0, 8, 9, 5, 11, 4, 12, 6, 1, 2]⟩),
  (⟨2,0,62,0,2⟩,⟨1576,[5, 12, 13, 2, 8, 6, 10, 3, 4, 7, 0, 9, 11, 1],[10, 13, 3, 7, 8, 0, 5, 9, 4, 11, 6, 12, 1, 2]⟩),
  (⟨1,0,62,0,2⟩,⟨1797,[2, 3, 4, 5, 6, 7, 12, 13, 0, 8, 9, 10, 11, 1],[8, 13, 0, 1, 2, 3, 4, 5, 9, 10, 11, 12, 6, 7]⟩),
  (⟨12,34,62,1,1⟩,⟨1777,[2, 5, 3, 10, 13, 0, 7, 6, 1, 8, 4, 9, 11, 12],[5, 8, 0, 2, 10, 1, 7, 6, 9, 11, 3, 12, 13, 4]⟩),
  (⟨12,18,62,1,1⟩,⟨1777,[3, 4, 2, 11, 13, 0, 6, 7, 1, 9, 5, 8, 10, 12],[5, 8, 2, 0, 1, 10, 6, 7, 11, 9, 12, 3, 13, 4]⟩),
  (⟨12,10,62,1,1⟩,⟨1777,[4, 3, 5, 8, 13, 0, 6, 7, 1, 10, 2, 11, 9, 12],[5, 8, 10, 1, 0, 2, 6, 7, 3, 12, 9, 11, 13, 4]⟩),
  (⟨12,6,62,1,1⟩,⟨1777,[5, 2, 4, 9, 13, 0, 7, 6, 1, 11, 3, 10, 8, 12],[5, 8, 1, 10, 2, 0, 7, 6, 12, 3, 11, 9, 13, 4]⟩),
  (⟨12,32,62,1,2⟩,⟨1767,[4, 2, 1, 6, 0, 12, 5, 7, 8, 9, 3, 13, 14, 11, 10],[4, 2, 1, 10, 0, 6, 3, 7, 8, 9, 14, 13, 5, 11, 12]⟩),
  (⟨12,16,62,1,2⟩,⟨1767,[5, 3, 1, 7, 0, 12, 4, 6, 9, 8, 2, 13, 14, 10, 11],[4, 2, 10, 1, 6, 0, 7, 3, 9, 8, 13, 14, 5, 11, 12]⟩),
  (⟨12,8,62,1,2⟩,⟨1767,[2, 4, 1, 7, 0, 12, 3, 6, 10, 11, 5, 13, 14, 9, 8],[4, 2, 0, 6, 1, 10, 7, 3, 14, 13, 8, 9, 5, 11, 12]⟩),
  (⟨12,4,62,1,2⟩,⟨1767,[3, 5, 1, 6, 0, 12, 2, 7, 11, 10, 4, 13, 14, 8, 9],[4, 2, 6, 0, 10, 1, 3, 7, 13, 14, 9, 8, 5, 11, 12]⟩),
  (⟨12,2,62,1,2⟩,⟨1375,[1, 12, 0, 8, 9, 10, 11, 13, 14, 2, 3, 4, 5, 6, 7],[2, 0, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 1, 7, 8]⟩)]
def path7_577 : List (Audit64.Path (Codec64.parse key7_577).rows) := [⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_577 : Quick64.row (Codec64.parse key7_577).rows (cert7_577.map Prod.fst) path7_577 = true := by decide
theorem pass7_577 : test key7_577 keys8 cert7_577 = true := by decide +kernel
theorem row7_577 : ready key7_577 keys8 := bundle _ _ cert7_577 path7_577 audit7_577 pass7_577
def key7_185 : Key := [0, 0, 1, 1, 132, 0, 5, 1, 8, 1, 8, 0, 4, 0, 4, 11, 0, 5, 6, 12, 0, 5, 7, 11, 1, 4, 132, 133]
def cert7_185 : List (Raw64.Move × Ticket) := [
  (⟨5,64,12,0,1⟩,⟨1478,[6, 12, 0, 5, 11, 7, 8, 1, 2, 3, 4, 9, 10],[2, 7, 8, 9, 10, 3, 0, 5, 6, 11, 12, 4, 1]⟩),
  (⟨6,0,2156,0,2⟩,⟨1296,[11, 1, 12, 13, 4, 2, 3, 0, 6, 9, 10, 5, 7, 8],[7, 1, 5, 6, 4, 11, 8, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨5,0,2156,0,2⟩,⟨1296,[11, 1, 12, 13, 4, 2, 3, 0, 5, 9, 10, 6, 7, 8],[7, 1, 5, 6, 4, 8, 11, 12, 13, 9, 10, 0, 2, 3]⟩),
  (⟨3,0,2156,0,2⟩,⟨285,[0, 10, 12, 13, 4, 8, 3, 5, 6, 2, 11, 9, 7, 1],[0, 13, 9, 6, 4, 7, 8, 12, 5, 11, 1, 10, 2, 3]⟩),
  (⟨2,0,2156,0,2⟩,⟨285,[0, 9, 12, 13, 4, 7, 2, 5, 6, 3, 11, 10, 8, 1],[0, 13, 6, 9, 4, 7, 8, 5, 12, 1, 11, 10, 2, 3]⟩),
  (⟨12,72,2156,1,1⟩,⟨325,[12, 7, 11, 2, 13, 8, 4, 10, 1, 3, 9, 0, 5, 6],[11, 8, 3, 9, 6, 12, 13, 1, 5, 10, 7, 2, 0, 4]⟩),
  (⟨12,40,2156,1,1⟩,⟨325,[12, 7, 11, 2, 13, 8, 4, 10, 1, 3, 9, 0, 6, 5],[11, 8, 3, 9, 6, 13, 12, 1, 5, 10, 7, 2, 0, 4]⟩),
  (⟨12,68,2156,1,1⟩,⟨325,[12, 8, 11, 3, 13, 7, 4, 9, 1, 2, 10, 0, 5, 6],[11, 8, 9, 3, 6, 12, 13, 5, 1, 7, 10, 2, 0, 4]⟩),
  (⟨12,36,2156,1,1⟩,⟨325,[12, 8, 11, 3, 13, 7, 4, 9, 1, 2, 10, 0, 6, 5],[11, 8, 9, 3, 6, 13, 12, 5, 1, 7, 10, 2, 0, 4]⟩),
  (⟨11,0,2156,0,2⟩,⟨855,[1, 12, 13, 4, 9, 10, 7, 8, 5, 6, 0, 11, 2, 3],[10, 0, 12, 13, 3, 8, 9, 6, 7, 4, 5, 11, 1, 2]⟩),
  (⟨12,2048,2156,1,2⟩,⟨1500,[13, 14, 1, 9, 10, 11, 0, 5, 6, 4, 12, 2, 3, 7, 8],[6, 2, 11, 12, 9, 7, 8, 13, 14, 3, 4, 5, 10, 0, 1]⟩),
  (⟨12,64,2156,1,2⟩,⟨131,[4, 0, 1, 2, 3, 11, 9, 10, 12, 5, 7, 8, 13, 14, 6],[1, 2, 3, 4, 0, 9, 14, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,32,2156,1,2⟩,⟨131,[4, 0, 1, 2, 3, 11, 9, 10, 12, 6, 7, 8, 13, 14, 5],[1, 2, 3, 4, 0, 14, 9, 10, 11, 6, 7, 5, 8, 12, 13]⟩),
  (⟨12,8,2156,1,2⟩,⟨1881,[2, 5, 6, 11, 3, 4, 8, 10, 7, 1, 12, 13, 14, 0, 9],[13, 9, 0, 4, 5, 1, 2, 8, 6, 14, 7, 3, 10, 11, 12]⟩),
  (⟨12,4,2156,1,2⟩,⟨1881,[3, 5, 6, 11, 2, 4, 7, 9, 8, 1, 12, 13, 14, 0, 10],[13, 9, 4, 0, 5, 1, 2, 6, 8, 7, 14, 3, 10, 11, 12]⟩)]
def path7_185 : List (Audit64.Path (Codec64.parse key7_185).rows) := [⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨6,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨11,by decide⟩,[⟨4,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_185 : Quick64.row (Codec64.parse key7_185).rows (cert7_185.map Prod.fst) path7_185 = true := by decide
theorem pass7_185 : test key7_185 keys8 cert7_185 = true := by decide +kernel
theorem row7_185 : ready key7_185 keys8 := bundle _ _ cert7_185 path7_185 audit7_185 pass7_185
def key7_299 : Key := [0, 0, 4, 0, 4, 5, 0, 4, 1, 1, 7, 0, 0, 7, 8, 0, 10, 11, 1, 10, 1, 5, 1, 6, 140, 1, 10, 12]
def cert7_299 : List (Raw64.Move × Ticket) := [
  (⟨12,32,0,0,0⟩,⟨1198,[5, 6, 12, 9, 0, 8, 1, 2, 3, 4, 7, 10, 11],[4, 6, 7, 8, 9, 0, 1, 10, 5, 3, 11, 12, 2]⟩),
  (⟨12,0,0,0,1⟩,⟨207,[7, 1, 2, 0, 4, 9, 13, 6, 12, 8, 10, 11, 5, 3],[3, 1, 2, 13, 4, 12, 7, 0, 9, 5, 10, 11, 8, 6]⟩)]
def path7_299 : List (Audit64.Path (Codec64.parse key7_299).rows) := [⟨⟨12,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_299 : Quick64.row (Codec64.parse key7_299).rows (cert7_299.map Prod.fst) path7_299 = true := by decide
theorem pass7_299 : test key7_299 keys8 cert7_299 = true := by decide +kernel
theorem row7_299 : ready key7_299 keys8 := bundle _ _ cert7_299 path7_299 audit7_299 pass7_299
def key7_784 : Key := [1, 1, 0, 0, 4, 6, 0, 1, 1, 135, 0, 4, 5, 8, 0, 6, 8, 0, 7, 10, 0, 8, 9, 13, 1, 6, 1, 12]
def cert7_784 : List (Raw64.Move × Ticket) := [
  (⟨0,4096,0,0,0⟩,⟨104,[0, 8, 3, 4, 1, 11, 9, 10, 5, 6, 2, 7, 12],[0, 4, 10, 2, 3, 8, 9, 11, 1, 6, 7, 5, 12]⟩),
  (⟨0,2,0,0,0⟩,⟨1506,[11, 12, 9, 10, 1, 5, 6, 3, 4, 0, 7, 2, 8],[9, 4, 11, 7, 8, 5, 6, 10, 12, 2, 3, 0, 1]⟩),
  (⟨0,32,0,0,0⟩,⟨849,[9, 12, 1, 0, 11, 10, 8, 3, 7, 5, 2, 4, 6],[3, 2, 10, 7, 11, 9, 12, 8, 6, 0, 5, 4, 1]⟩),
  (⟨0,0,0,0,1⟩,⟨1628,[5, 6, 0, 2, 7, 8, 9, 10, 3, 4, 1, 11, 12, 13],[2, 10, 3, 8, 9, 0, 1, 4, 5, 6, 7, 11, 12, 13]⟩)]
def path7_784 : List (Audit64.Path (Codec64.parse key7_784).rows) := [⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_784 : Quick64.row (Codec64.parse key7_784).rows (cert7_784.map Prod.fst) path7_784 = true := by decide
theorem pass7_784 : test key7_784 keys8 cert7_784 = true := by decide +kernel
theorem row7_784 : ready key7_784 keys8 := bundle _ _ cert7_784 path7_784 audit7_784 pass7_784
def key7_701 : Key := [1, 0, 1, 0, 4, 5, 1, 0, 7, 0, 5, 6, 0, 8, 9, 0, 9, 10, 1, 12, 0, 5, 8, 1, 11, 134, 1, 14]
def cert7_701 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨399,[6, 8, 3, 4, 1, 5, 7, 10, 13, 11, 12, 2, 9, 0],[13, 4, 11, 2, 3, 5, 0, 6, 1, 12, 7, 9, 10, 8]⟩)]
def path7_701 : List (Audit64.Path (Codec64.parse key7_701).rows) := [⟨⟨4,by decide⟩,⟨0,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨2,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_701 : Quick64.row (Codec64.parse key7_701).rows (cert7_701.map Prod.fst) path7_701 = true := by decide
theorem pass7_701 : test key7_701 keys8 cert7_701 = true := by decide +kernel
theorem row7_701 : ready key7_701 keys8 := bundle _ _ cert7_701 path7_701 audit7_701 pass7_701
def key7_383 : Key := [0, 0, 4, 1, 4, 1, 5, 132, 0, 0, 8, 1, 132, 133, 1, 132, 133, 136, 0, 8, 1, 8, 9, 132, 133, 0, 10, 11, 12, 0, 4, 5, 12, 1, 9]
def cert7_383 : List (Raw64.Move × Ticket) := [
  (⟨9,128,0,0,0⟩,⟨1203,[6, 5, 9, 8, 10, 7, 4, 12, 2, 3, 11, 0, 1],[11, 12, 8, 9, 6, 1, 0, 5, 3, 2, 4, 10, 7]⟩),
  (⟨9,64,0,0,0⟩,⟨1203,[7, 5, 9, 8, 10, 6, 4, 12, 2, 3, 11, 0, 1],[11, 12, 8, 9, 6, 1, 5, 0, 3, 2, 4, 10, 7]⟩),
  (⟨9,0,0,0,1⟩,⟨467,[0, 1, 5, 9, 12, 13, 4, 8, 6, 7, 2, 3, 11, 10],[0, 1, 10, 11, 6, 2, 8, 9, 7, 3, 13, 12, 4, 5]⟩)]
def path7_383 : List (Audit64.Path (Codec64.parse key7_383).rows) := [⟨⟨9,by decide⟩,⟨12,by decide⟩,[⟨4,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_383 : Quick64.row (Codec64.parse key7_383).rows (cert7_383.map Prod.fst) path7_383 = true := by decide
theorem pass7_383 : test key7_383 keys8 cert7_383 = true := by decide +kernel
theorem row7_383 : ready key7_383 keys8 := bundle _ _ cert7_383 path7_383 audit7_383 pass7_383
def key7_121 : Key := [0, 0, 1, 0, 4, 5, 1, 5, 1, 0, 4, 9, 1, 10, 135, 0, 11, 0, 4, 6, 12, 0, 5, 7, 12]
def cert7_121 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨202,[9, 1, 3, 10, 5, 11, 0, 8, 4, 2, 6, 7],[6, 1, 9, 2, 8, 4, 10, 11, 7, 0, 3, 5]⟩)]
def path7_121 : List (Audit64.Path (Codec64.parse key7_121).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_121 : Quick64.row (Codec64.parse key7_121).rows (cert7_121.map Prod.fst) path7_121 = true := by decide
theorem pass7_121 : test key7_121 keys8 cert7_121 = true := by decide +kernel
theorem row7_121 : ready key7_121 keys8 := bundle _ _ cert7_121 path7_121 audit7_121 pass7_121
def key7_509 : Key := [0, 1, 1, 4, 1, 131, 132, 1, 0, 1, 0, 5, 9, 1, 131, 132, 133, 136, 0, 7, 8, 9, 0, 4, 12, 0, 9, 10, 14, 0, 4, 7, 11]
def cert7_509 : List (Raw64.Move × Ticket) := [
  (⟨3,64,0,0,0⟩,⟨1280,[1, 0, 6, 10, 8, 4, 5, 12, 2, 9, 7, 11, 3],[1, 0, 8, 12, 5, 6, 2, 10, 4, 9, 3, 11, 7]⟩),
  (⟨3,0,0,0,1⟩,⟨1079,[10, 8, 2, 6, 4, 13, 0, 11, 3, 9, 1, 5, 12, 7],[6, 10, 2, 8, 4, 11, 3, 13, 1, 9, 0, 7, 12, 5]⟩)]
def path7_509 : List (Audit64.Path (Codec64.parse key7_509).rows) := [⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_509 : Quick64.row (Codec64.parse key7_509).rows (cert7_509.map Prod.fst) path7_509 = true := by decide
theorem pass7_509 : test key7_509 keys8 cert7_509 = true := by decide +kernel
theorem row7_509 : ready key7_509 keys8 := bundle _ _ cert7_509 path7_509 audit7_509 pass7_509
def key7_86 : Key := [0, 0, 0, 5, 0, 4, 6, 1, 4, 1, 5, 134, 0, 0, 10, 1, 10, 11, 134, 135, 1, 7, 134, 135, 138, 1, 6, 134, 135, 138, 139, 0, 4, 5, 10, 1, 11]
def cert7_86 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨561,[2, 3, 0, 1, 9, 10, 6, 11, 4, 5, 7, 8, 12, 13],[2, 3, 0, 1, 8, 9, 6, 10, 11, 4, 5, 7, 12, 13]⟩)]
def path7_86 : List (Audit64.Path (Codec64.parse key7_86).rows) := [⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_86 : Quick64.row (Codec64.parse key7_86).rows (cert7_86.map Prod.fst) path7_86 = true := by decide
theorem pass7_86 : test key7_86 keys8 cert7_86 = true := by decide +kernel
theorem row7_86 : ready key7_86 keys8 := bundle _ _ cert7_86 path7_86 audit7_86 pass7_86
def key7_517 : Key := [0, 1, 1, 131, 0, 1, 131, 132, 0, 7, 0, 4, 0, 5, 6, 10, 0, 7, 8, 9, 0, 4, 7, 10, 1, 4, 9, 131, 132]
def cert7_517 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨501,[0, 10, 9, 8, 6, 1, 2, 3, 11, 7, 5, 4],[0, 5, 6, 7, 11, 10, 4, 9, 3, 2, 1, 8]⟩)]
def path7_517 : List (Audit64.Path (Codec64.parse key7_517).rows) := [⟨⟨10,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_517 : Quick64.row (Codec64.parse key7_517).rows (cert7_517.map Prod.fst) path7_517 = true := by decide
theorem pass7_517 : test key7_517 keys8 cert7_517 = true := by decide +kernel
theorem row7_517 : ready key7_517 keys8 := bundle _ _ cert7_517 path7_517 audit7_517 pass7_517
def key7_870 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 9, 0, 10, 0, 8, 13, 0, 7, 12, 0, 5, 12, 14, 0, 6, 13, 15]
def cert7_870 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨334,[7, 8, 2, 4, 6, 5, 10, 13, 11, 12, 9, 14, 1, 3, 0],[14, 12, 2, 13, 3, 5, 4, 0, 1, 10, 6, 8, 9, 7, 11]⟩)]
def path7_870 : List (Audit64.Path (Codec64.parse key7_870).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨13,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_870 : Quick64.row (Codec64.parse key7_870).rows (cert7_870.map Prod.fst) path7_870 = true := by decide
theorem pass7_870 : test key7_870 keys8 cert7_870 = true := by decide +kernel
theorem row7_870 : ready key7_870 keys8 := bundle _ _ cert7_870 path7_870 audit7_870 pass7_870
end Joined64
