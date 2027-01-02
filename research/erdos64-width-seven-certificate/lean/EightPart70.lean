import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_195 : Key := [0, 0, 1, 1, 132, 1, 132, 133, 0, 4, 5, 0, 6, 7, 8, 1, 132, 133, 134, 0, 11, 1, 4, 1, 5, 0, 4, 12, 0, 5, 12, 15, 1, 9]
def cert7_195 : List (Raw64.Move × Ticket) := [
  (⟨7,8192,28,0,1⟩,⟨1002,[5, 2, 3, 4, 14, 9, 10, 13, 11, 12, 0, 1, 6, 8, 7],[10, 11, 1, 2, 3, 0, 12, 14, 13, 5, 6, 8, 9, 7, 4]⟩),
  (⟨4,512,12,0,1⟩,⟨294,[6, 11, 13, 7, 10, 1, 8, 14, 4, 9, 2, 3, 0, 5, 12],[12, 5, 10, 11, 8, 13, 0, 3, 6, 9, 4, 1, 14, 2, 7]⟩),
  (⟨4,1024,12,0,1⟩,⟨294,[6, 12, 13, 7, 9, 0, 8, 14, 4, 10, 2, 3, 1, 5, 11],[5, 12, 10, 11, 8, 13, 0, 3, 6, 4, 9, 14, 1, 2, 7]⟩),
  (⟨4,8192,12,0,1⟩,⟨1883,[7, 2, 3, 13, 6, 9, 10, 8, 11, 12, 14, 4, 5, 0, 1],[13, 14, 1, 2, 11, 12, 4, 0, 7, 5, 6, 8, 9, 3, 10]⟩),
  (⟨3,512,4,0,1⟩,⟨190,[0, 8, 12, 11, 3, 2, 7, 6, 4, 13, 1, 5, 9, 14, 10],[0, 10, 5, 4, 8, 11, 7, 6, 1, 12, 14, 3, 2, 9, 13]⟩),
  (⟨3,1024,4,0,1⟩,⟨190,[1, 8, 11, 12, 3, 2, 7, 6, 4, 13, 0, 5, 10, 14, 9],[10, 0, 5, 4, 8, 11, 7, 6, 1, 14, 12, 2, 3, 9, 13]⟩),
  (⟨3,8192,4,0,1⟩,⟨1474,[7, 13, 6, 8, 14, 9, 10, 2, 4, 5, 0, 1, 11, 12, 3],[10, 11, 7, 14, 8, 9, 2, 0, 3, 5, 6, 12, 13, 1, 4]⟩),
  (⟨2,512,0,0,1⟩,⟨1000,[5, 3, 4, 7, 10, 6, 12, 13, 14, 1, 2, 0, 9, 8, 11],[11, 9, 10, 1, 2, 0, 5, 3, 13, 12, 4, 14, 6, 7, 8]⟩),
  (⟨2,1024,0,0,1⟩,⟨1000,[5, 3, 4, 7, 9, 6, 11, 13, 14, 0, 2, 1, 10, 8, 12],[9, 11, 10, 1, 2, 0, 5, 3, 13, 4, 12, 6, 14, 7, 8]⟩),
  (⟨2,8192,0,0,1⟩,⟨884,[2, 9, 10, 14, 5, 11, 12, 3, 4, 7, 0, 1, 6, 13, 8],[10, 11, 0, 7, 8, 4, 12, 9, 14, 1, 2, 5, 6, 13, 3]⟩),
  (⟨9,1024,156,0,1⟩,⟨1162,[7, 1, 8, 9, 12, 6, 11, 10, 2, 3, 4, 13, 0, 5, 14],[12, 1, 8, 9, 10, 13, 5, 0, 2, 3, 7, 6, 4, 11, 14]⟩)]
def path7_195 : List (Audit64.Path (Codec64.parse key7_195).rows) := [⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨13,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨13,by decide⟩,[⟨1,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_195 : Quick64.row (Codec64.parse key7_195).rows (cert7_195.map Prod.fst) path7_195 = true := by decide
theorem pass7_195 : test key7_195 keys8 cert7_195 = true := by decide +kernel
theorem row7_195 : ready key7_195 keys8 := bundle _ _ cert7_195 path7_195 audit7_195 pass7_195
def key7_537 : Key := [0, 1, 1, 131, 1, 131, 132, 0, 4, 1, 8, 0, 1, 133, 1, 10, 131, 132, 133, 137, 0, 4, 10, 1, 4, 0, 5, 6, 10, 0, 11, 13, 0, 7, 8, 16]
def cert7_537 : List (Raw64.Move × Ticket) := [
  (⟨5,384,14,0,0⟩,⟨814,[11, 8, 6, 12, 13, 10, 4, 1, 2, 9, 3, 5, 0, 7],[12, 7, 8, 10, 6, 11, 2, 13, 1, 9, 5, 0, 3, 4]⟩),
  (⟨2,1152,2,0,0⟩,⟨718,[4, 8, 2, 0, 9, 13, 1, 10, 12, 6, 5, 11, 7, 3],[3, 6, 2, 13, 0, 10, 9, 12, 1, 4, 7, 11, 8, 5]⟩),
  (⟨1,1152,0,0,0⟩,⟨1435,[10, 0, 2, 1, 7, 8, 6, 4, 5, 11, 3, 12, 13, 9],[1, 3, 2, 10, 7, 8, 6, 4, 5, 13, 0, 9, 11, 12]⟩),
  (⟨7,1024,46,0,1⟩,⟨847,[9, 3, 14, 4, 7, 8, 0, 10, 13, 5, 1, 2, 6, 11, 12],[6, 10, 11, 1, 3, 9, 12, 4, 5, 0, 7, 13, 14, 8, 2]⟩),
  (⟨5,256,14,0,1⟩,⟨1657,[1, 2, 6, 0, 3, 7, 12, 10, 11, 9, 5, 13, 4, 8, 14],[3, 0, 1, 4, 12, 10, 2, 5, 13, 9, 7, 8, 6, 11, 14]⟩),
  (⟨5,128,14,0,1⟩,⟨1779,[8, 1, 2, 13, 3, 9, 0, 4, 14, 5, 12, 11, 7, 6, 10],[6, 1, 2, 4, 7, 9, 13, 12, 0, 5, 14, 11, 10, 3, 8]⟩),
  (⟨3,1024,6,0,1⟩,⟨63,[4, 9, 3, 7, 8, 0, 6, 11, 14, 1, 2, 12, 5, 13, 10],[5, 9, 10, 2, 0, 12, 6, 3, 4, 1, 14, 7, 11, 13, 8]⟩),
  (⟨2,1024,2,0,1⟩,⟨762,[2, 8, 0, 10, 11, 4, 14, 9, 5, 7, 6, 3, 1, 12, 13],[2, 12, 0, 11, 5, 8, 10, 9, 1, 7, 3, 4, 13, 14, 6]⟩),
  (⟨2,128,2,0,1⟩,⟨1592,[8, 14, 3, 4, 0, 2, 12, 5, 10, 13, 7, 1, 9, 6, 11],[4, 11, 5, 2, 3, 7, 13, 10, 0, 12, 8, 14, 6, 9, 1]⟩),
  (⟨1,1024,0,0,1⟩,⟨783,[0, 8, 4, 11, 5, 7, 3, 10, 1, 6, 2, 12, 14, 9, 13],[0, 8, 10, 6, 2, 4, 9, 5, 1, 13, 7, 3, 11, 14, 12]⟩),
  (⟨1,128,0,0,1⟩,⟨1307,[2, 1, 10, 3, 14, 5, 0, 6, 7, 11, 13, 12, 8, 9, 4],[6, 1, 0, 3, 14, 5, 7, 8, 12, 13, 2, 9, 11, 10, 4]⟩),
  (⟨14,1408,1454,1,0⟩,⟨1410,[8, 6, 14, 7, 10, 9, 4, 13, 3, 5, 0, 12, 1, 2, 11],[10, 12, 13, 8, 6, 9, 1, 3, 0, 5, 4, 14, 11, 7, 2]⟩),
  (⟨14,1284,1454,1,0⟩,⟨174,[14, 6, 9, 13, 10, 4, 0, 7, 3, 11, 1, 2, 12, 5, 8],[6, 10, 11, 8, 5, 13, 1, 7, 14, 2, 4, 9, 12, 3, 0]⟩),
  (⟨14,1156,1454,1,0⟩,⟨1190,[2, 9, 14, 3, 5, 1, 7, 10, 8, 11, 0, 12, 4, 13, 6],[10, 5, 0, 3, 12, 4, 14, 6, 8, 1, 7, 9, 11, 13, 2]⟩),
  (⟨14,388,1454,1,0⟩,⟨174,[14, 6, 9, 4, 7, 13, 12, 10, 5, 11, 1, 2, 0, 3, 8],[12, 10, 11, 13, 3, 8, 1, 4, 14, 2, 7, 9, 6, 5, 0]⟩),
  (⟨14,1282,1454,1,0⟩,⟨174,[14, 6, 9, 13, 10, 4, 0, 7, 3, 11, 2, 1, 12, 5, 8],[6, 11, 10, 8, 5, 13, 1, 7, 14, 2, 4, 9, 12, 3, 0]⟩),
  (⟨14,1154,1454,1,0⟩,⟨1190,[1, 9, 14, 3, 5, 2, 7, 10, 8, 11, 0, 12, 4, 13, 6],[10, 0, 5, 3, 12, 4, 14, 6, 8, 1, 7, 9, 11, 13, 2]⟩),
  (⟨14,386,1454,1,0⟩,⟨174,[14, 6, 9, 4, 7, 13, 12, 10, 5, 11, 2, 1, 0, 3, 8],[12, 11, 10, 13, 3, 8, 1, 4, 14, 2, 7, 9, 6, 5, 0]⟩)]
def path7_537 : List (Audit64.Path (Codec64.parse key7_537).rows) := [⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨7,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨13,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_537 : Quick64.row (Codec64.parse key7_537).rows (cert7_537.map Prod.fst) path7_537 = true := by decide
theorem pass7_537 : test key7_537 keys8 cert7_537 = true := by decide +kernel
theorem row7_537 : ready key7_537 keys8 := bundle _ _ cert7_537 path7_537 audit7_537 pass7_537
def key7_583 : Key := [0, 1, 4, 1, 4, 1, 1, 133, 0, 0, 9, 0, 7, 0, 9, 10, 0, 8, 9, 11, 0, 4, 11, 12, 1, 10, 133, 134]
def cert7_583 : List (Raw64.Move × Ticket) := [
  (⟨1,4,0,0,1⟩,⟨595,[10, 7, 4, 8, 5, 2, 0, 12, 6, 3, 1, 9, 11],[6, 10, 5, 9, 2, 4, 8, 1, 3, 11, 0, 12, 7]⟩),
  (⟨4,0,2078,0,2⟩,⟨1728,[1, 2, 0, 4, 9, 5, 3, 6, 8, 11, 12, 13, 10, 7],[2, 0, 1, 6, 3, 5, 7, 13, 8, 4, 12, 9, 10, 11]⟩),
  (⟨3,0,2078,0,2⟩,⟨1564,[11, 12, 13, 5, 0, 9, 4, 1, 2, 3, 8, 10, 6, 7],[4, 7, 8, 9, 6, 3, 12, 13, 10, 5, 11, 0, 1, 2]⟩),
  (⟨2,0,2078,0,2⟩,⟨357,[7, 0, 3, 9, 5, 1, 6, 12, 13, 8, 2, 10, 11, 4],[1, 5, 10, 2, 13, 4, 6, 0, 9, 3, 11, 12, 7, 8]⟩),
  (⟨1,0,2078,0,2⟩,⟨357,[7, 0, 3, 9, 5, 2, 6, 12, 13, 8, 1, 10, 11, 4],[1, 10, 5, 2, 13, 4, 6, 0, 9, 3, 11, 12, 7, 8]⟩),
  (⟨12,12,2078,1,1⟩,⟨1882,[3, 4, 2, 11, 1, 0, 7, 12, 8, 5, 9, 10, 6, 13],[5, 4, 2, 0, 1, 9, 12, 6, 8, 10, 11, 3, 7, 13]⟩),
  (⟨12,10,2078,1,1⟩,⟨1882,[3, 4, 1, 11, 2, 0, 7, 12, 8, 5, 9, 10, 6, 13],[5, 2, 4, 0, 1, 9, 12, 6, 8, 10, 11, 3, 7, 13]⟩),
  (⟨11,0,2078,0,2⟩,⟨571,[11, 6, 8, 4, 12, 13, 5, 7, 10, 1, 2, 0, 3, 9],[11, 9, 10, 12, 3, 6, 1, 7, 2, 13, 8, 0, 4, 5]⟩),
  (⟨12,2048,2078,1,2⟩,⟨516,[5, 9, 8, 11, 3, 1, 2, 7, 0, 4, 6, 12, 10, 13, 14],[8, 5, 6, 4, 9, 0, 10, 7, 2, 1, 12, 3, 11, 13, 14]⟩),
  (⟨12,16,2078,1,2⟩,⟨624,[6, 8, 4, 13, 14, 3, 1, 2, 10, 11, 9, 0, 5, 12, 7],[11, 6, 7, 5, 2, 12, 0, 14, 1, 10, 8, 9, 13, 3, 4]⟩),
  (⟨12,8,2078,1,2⟩,⟨1678,[1, 2, 10, 8, 0, 5, 6, 12, 4, 13, 14, 7, 11, 3, 9],[4, 0, 1, 13, 8, 5, 6, 11, 3, 14, 2, 12, 7, 9, 10]⟩),
  (⟨12,4,2078,1,2⟩,⟨705,[12, 3, 9, 0, 7, 10, 13, 14, 2, 5, 4, 11, 8, 1, 6],[3, 13, 8, 1, 10, 9, 14, 4, 12, 2, 5, 11, 0, 6, 7]⟩),
  (⟨12,2,2078,1,2⟩,⟨705,[12, 3, 9, 0, 7, 10, 13, 14, 1, 5, 4, 11, 8, 2, 6],[3, 8, 13, 1, 10, 9, 14, 4, 12, 2, 5, 11, 0, 6, 7]⟩)]
def path7_583 : List (Audit64.Path (Codec64.parse key7_583).rows) := [⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨2,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨11,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_583 : Quick64.row (Codec64.parse key7_583).rows (cert7_583.map Prod.fst) path7_583 = true := by decide
theorem pass7_583 : test key7_583 keys8 cert7_583 = true := by decide +kernel
theorem row7_583 : ready key7_583 keys8 := bundle _ _ cert7_583 path7_583 audit7_583 pass7_583
def key7_462 : Key := [0, 1, 0, 5, 0, 0, 6, 1, 1, 8, 131, 1, 1, 4, 1, 7, 131, 0, 4, 6, 8, 0, 4, 7, 11, 0, 7, 9, 12]
def cert7_462 : List (Raw64.Move × Ticket) := [
  (⟨8,32,0,0,0⟩,⟨335,[10, 11, 1, 6, 9, 4, 5, 0, 3, 7, 12, 2, 8],[7, 2, 11, 8, 5, 6, 3, 9, 12, 4, 0, 1, 10]⟩),
  (⟨8,0,0,0,1⟩,⟨1556,[1, 7, 11, 6, 0, 3, 9, 2, 12, 8, 4, 13, 5, 10],[4, 0, 7, 5, 10, 12, 3, 1, 9, 6, 13, 2, 8, 11]⟩)]
def path7_462 : List (Audit64.Path (Codec64.parse key7_462).rows) := [⟨⟨8,by decide⟩,⟨1,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨12,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_462 : Quick64.row (Codec64.parse key7_462).rows (cert7_462.map Prod.fst) path7_462 = true := by decide
theorem pass7_462 : test key7_462 keys8 cert7_462 = true := by decide +kernel
theorem row7_462 : ready key7_462 keys8 := bundle _ _ cert7_462 path7_462 audit7_462 pass7_462
def key7_856 : Key := [1, 1, 1, 131, 1, 131, 132, 0, 6, 0, 7, 8, 0, 4, 1, 0, 4, 10, 11, 0, 8, 9, 0, 5, 13, 1, 0, 10, 14, 15]
def cert7_856 : List (Raw64.Move × Ticket) := [
  (⟨0,2,0,0,0⟩,⟨1655,[2, 3, 6, 9, 1, 10, 0, 8, 4, 5, 12, 7, 11],[6, 4, 0, 1, 8, 9, 2, 11, 7, 3, 5, 12, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨219,[6, 4, 5, 11, 10, 2, 3, 1, 0, 8, 9, 12, 7, 13],[8, 7, 5, 6, 1, 2, 0, 12, 9, 10, 4, 3, 11, 13]⟩)]
def path7_856 : List (Audit64.Path (Codec64.parse key7_856).rows) := [⟨⟨0,by decide⟩,⟨2,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨4,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨7,by decide⟩,[⟨6,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_856 : Quick64.row (Codec64.parse key7_856).rows (cert7_856.map Prod.fst) path7_856 = true := by decide
theorem pass7_856 : test key7_856 keys8 cert7_856 = true := by decide +kernel
theorem row7_856 : ready key7_856 keys8 := bundle _ _ cert7_856 path7_856 audit7_856 pass7_856
def key7_792 : Key := [1, 1, 0, 0, 6, 1, 1, 6, 134, 0, 7, 8, 0, 9, 10, 0, 11, 0, 7, 12, 1, 12, 1, 6, 0, 4, 5, 13]
def cert7_792 : List (Raw64.Move × Ticket) := [
  (⟨5,2048,0,0,0⟩,⟨68,[12, 6, 8, 0, 1, 5, 2, 10, 9, 7, 3, 11, 4],[3, 4, 6, 10, 12, 5, 1, 9, 2, 8, 7, 11, 0]⟩),
  (⟨5,2,0,0,0⟩,⟨1294,[0, 9, 1, 4, 12, 6, 2, 7, 8, 3, 5, 10, 11],[0, 2, 6, 9, 3, 10, 5, 7, 8, 1, 11, 12, 4]⟩),
  (⟨5,1,0,0,0⟩,⟨1294,[1, 9, 0, 4, 12, 6, 2, 7, 8, 3, 5, 10, 11],[2, 0, 6, 9, 3, 10, 5, 7, 8, 1, 11, 12, 4]⟩),
  (⟨5,0,0,0,1⟩,⟨869,[8, 4, 13, 5, 9, 10, 6, 12, 3, 7, 2, 11, 0, 1],[12, 13, 10, 8, 1, 3, 6, 9, 0, 4, 5, 11, 7, 2]⟩)]
def path7_792 : List (Audit64.Path (Codec64.parse key7_792).rows) := [⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_792 : Quick64.row (Codec64.parse key7_792).rows (cert7_792.map Prod.fst) path7_792 = true := by decide
theorem pass7_792 : test key7_792 keys8 cert7_792 = true := by decide +kernel
theorem row7_792 : ready key7_792 keys8 := bundle _ _ cert7_792 path7_792 audit7_792 pass7_792
def key7_530 : Key := [0, 1, 1, 131, 1, 0, 7, 1, 131, 132, 0, 0, 4, 6, 0, 4, 5, 11, 0, 9, 10, 0, 4, 8, 13, 1, 8, 10, 131, 132, 1, 10, 131, 132]
def cert7_530 : List (Raw64.Move × Ticket) := [
  (⟨11,4096,0,0,0⟩,⟨759,[4, 5, 6, 3, 7, 8, 9, 0, 10, 11, 12, 1, 2],[7, 11, 12, 3, 0, 1, 2, 4, 5, 6, 8, 9, 10]⟩),
  (⟨11,8,0,0,0⟩,⟨344,[0, 6, 1, 2, 5, 12, 4, 10, 7, 8, 3, 9, 11],[0, 2, 3, 10, 6, 4, 1, 8, 9, 11, 7, 12, 5]⟩),
  (⟨11,0,0,0,1⟩,⟨933,[0, 1, 2, 9, 3, 11, 4, 13, 6, 7, 8, 10, 5, 12],[0, 1, 2, 4, 6, 12, 8, 9, 10, 3, 11, 5, 13, 7]⟩)]
def path7_530 : List (Audit64.Path (Codec64.parse key7_530).rows) := [⟨⟨11,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩]⟩]
theorem audit7_530 : Quick64.row (Codec64.parse key7_530).rows (cert7_530.map Prod.fst) path7_530 = true := by decide
theorem pass7_530 : test key7_530 keys8 cert7_530 = true := by decide +kernel
theorem row7_530 : ready key7_530 keys8 := bundle _ _ cert7_530 path7_530 audit7_530 pass7_530
def key7_219 : Key := [0, 0, 1, 5, 0, 0, 5, 7, 0, 5, 0, 4, 7, 8, 1, 7, 1, 9, 132, 137, 0, 4, 9, 11, 1, 4, 132, 138]
def cert7_219 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨614,[6, 3, 2, 11, 1, 0, 8, 4, 10, 7, 9, 5],[5, 4, 2, 1, 7, 11, 0, 9, 6, 10, 8, 3]⟩)]
def path7_219 : List (Audit64.Path (Codec64.parse key7_219).rows) := [⟨⟨7,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨6,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_219 : Quick64.row (Codec64.parse key7_219).rows (cert7_219.map Prod.fst) path7_219 = true := by decide
theorem pass7_219 : test key7_219 keys8 cert7_219 = true := by decide +kernel
theorem row7_219 : ready key7_219 keys8 := bundle _ _ cert7_219 path7_219 audit7_219 pass7_219
def key7_649 : Key := [1, 0, 0, 5, 0, 1, 6, 0, 7, 0, 6, 1, 0, 4, 9, 10, 1, 9, 137, 1, 5, 137, 139, 1, 7, 10, 137, 139, 140, 0, 5, 7, 11]
def cert7_649 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨216,[6, 12, 1, 0, 5, 3, 7, 10, 9, 8, 11, 13, 2, 4],[3, 2, 12, 5, 13, 4, 0, 6, 9, 8, 7, 10, 1, 11]⟩)]
def path7_649 : List (Audit64.Path (Codec64.parse key7_649).rows) := [⟨⟨11,by decide⟩,⟨0,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨11,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩]⟩]
theorem audit7_649 : Quick64.row (Codec64.parse key7_649).rows (cert7_649.map Prod.fst) path7_649 = true := by decide
theorem pass7_649 : test key7_649 keys8 cert7_649 = true := by decide +kernel
theorem row7_649 : ready key7_649 keys8 := bundle _ _ cert7_649 path7_649 audit7_649 pass7_649
def key7_218 : Key := [0, 0, 1, 5, 0, 0, 0, 4, 8, 1, 7, 8, 0, 5, 8, 9, 0, 4, 5, 7, 1, 7, 136, 1, 4, 132, 136, 139]
def cert7_218 : List (Raw64.Move × Ticket) := [
  (⟨6,0,0,0,1⟩,⟨714,[8, 10, 5, 1, 6, 9, 0, 11, 3, 2, 7, 4],[6, 3, 9, 8, 11, 2, 4, 10, 0, 5, 1, 7]⟩)]
def path7_218 : List (Audit64.Path (Codec64.parse key7_218).rows) := [⟨⟨6,by decide⟩,⟨2,by decide⟩,[⟨3,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨2,by decide⟩]⟩]
theorem audit7_218 : Quick64.row (Codec64.parse key7_218).rows (cert7_218.map Prod.fst) path7_218 = true := by decide
theorem pass7_218 : test key7_218 keys8 cert7_218 = true := by decide +kernel
theorem row7_218 : ready key7_218 keys8 := bundle _ _ cert7_218 path7_218 audit7_218 pass7_218
def key7_674 : Key := [1, 0, 0, 5, 0, 5, 0, 1, 8, 130, 1, 8, 130, 135, 0, 4, 7, 0, 6, 8, 1, 12, 130, 135, 136, 1, 7, 11, 0, 4, 5, 6]
def cert7_674 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨1318,[9, 7, 10, 4, 3, 2, 5, 6, 8, 12, 0, 1, 11],[10, 11, 5, 4, 3, 6, 7, 1, 8, 0, 2, 12, 9]⟩)]
def path7_674 : List (Audit64.Path (Codec64.parse key7_674).rows) := [⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_674 : Quick64.row (Codec64.parse key7_674).rows (cert7_674.map Prod.fst) path7_674 = true := by decide
theorem pass7_674 : test key7_674 keys8 cert7_674 = true := by decide +kernel
theorem row7_674 : ready key7_674 keys8 := bundle _ _ cert7_674 path7_674 audit7_674 pass7_674
def key7_94 : Key := [0, 0, 0, 5, 0, 5, 6, 0, 0, 8, 0, 8, 9, 1, 6, 1, 5, 137, 1, 7, 137, 138, 1, 4, 9, 137, 138, 139, 1, 4, 8, 137, 138, 139, 140, 1, 4, 10, 137, 138, 139, 140, 141]
def cert7_94 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨675,[10, 0, 13, 4, 6, 7, 8, 9, 11, 12, 5, 1, 2, 3],[1, 11, 12, 13, 3, 10, 4, 5, 6, 7, 0, 8, 9, 2]⟩)]
def path7_94 : List (Audit64.Path (Codec64.parse key7_94).rows) := []
theorem audit7_94 : Quick64.row (Codec64.parse key7_94).rows (cert7_94.map Prod.fst) path7_94 = true := by decide
theorem pass7_94 : test key7_94 keys8 cert7_94 = true := by decide +kernel
theorem row7_94 : ready key7_94 keys8 := bundle _ _ cert7_94 path7_94 audit7_94 pass7_94
end Joined64
