import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_625 : Key := [1, 0, 0, 1, 1, 5, 0, 5, 0, 4, 6, 0, 5, 7, 10, 1, 134, 1, 134, 138, 1, 6, 134, 138, 139, 1, 6, 134, 138, 139, 140, 0, 9, 13, 0, 9, 12, 16]
def cert7_625 : List (Raw64.Move × Ticket) := [
  (⟨3,768,1,0,0⟩,⟨963,[1, 8, 9, 3, 7, 2, 10, 11, 12, 13, 0, 4, 5, 6],[10, 0, 5, 3, 11, 12, 13, 4, 1, 2, 6, 7, 8, 9]⟩),
  (⟨3,1280,1,0,0⟩,⟨1763,[0, 11, 4, 12, 6, 8, 7, 1, 2, 13, 3, 9, 10, 5],[0, 7, 8, 10, 2, 13, 4, 6, 5, 11, 12, 1, 3, 9]⟩),
  (⟨3,1536,1,0,0⟩,⟨1763,[0, 11, 4, 13, 6, 9, 7, 1, 2, 12, 3, 8, 10, 5],[0, 7, 8, 10, 2, 13, 4, 6, 11, 5, 12, 1, 9, 3]⟩),
  (⟨3,2304,1,0,0⟩,⟨1763,[0, 10, 4, 12, 6, 8, 7, 1, 2, 13, 3, 9, 11, 5],[0, 7, 8, 10, 2, 13, 4, 6, 5, 11, 1, 12, 3, 9]⟩),
  (⟨3,2560,1,0,0⟩,⟨1763,[0, 10, 4, 13, 6, 9, 7, 1, 2, 12, 3, 8, 11, 5],[0, 7, 8, 10, 2, 13, 4, 6, 11, 5, 1, 12, 9, 3]⟩),
  (⟨3,256,1,0,1⟩,⟨735,[6, 8, 5, 1, 12, 9, 0, 2, 13, 4, 3, 14, 7, 10, 11],[6, 3, 7, 10, 9, 2, 0, 12, 1, 5, 13, 14, 4, 8, 11]⟩),
  (⟨3,512,1,0,1⟩,⟨735,[6, 9, 5, 1, 13, 8, 0, 2, 12, 4, 3, 14, 7, 10, 11],[6, 3, 7, 10, 9, 2, 0, 12, 5, 1, 13, 14, 8, 4, 11]⟩),
  (⟨3,1024,1,0,1⟩,⟨938,[2, 0, 4, 7, 11, 12, 13, 1, 3, 14, 5, 8, 9, 6, 10],[1, 7, 0, 8, 2, 10, 13, 3, 11, 12, 14, 4, 5, 6, 9]⟩),
  (⟨3,2048,1,0,1⟩,⟨938,[2, 0, 4, 7, 10, 12, 13, 1, 3, 14, 5, 8, 9, 6, 11],[1, 7, 0, 8, 2, 10, 13, 3, 11, 12, 4, 14, 5, 6, 9]⟩),
  (⟨0,16,0,0,1⟩,⟨982,[7, 8, 9, 3, 6, 4, 2, 0, 12, 13, 1, 10, 11, 14, 5],[7, 10, 6, 3, 5, 14, 4, 0, 1, 2, 11, 12, 8, 9, 13]⟩),
  (⟨14,2816,3865,1,0⟩,⟨1627,[0, 4, 7, 2, 6, 14, 3, 10, 12, 13, 5, 8, 9, 11, 1],[0, 14, 3, 6, 1, 10, 4, 2, 11, 12, 7, 13, 8, 9, 5]⟩),
  (⟨14,1792,3865,1,0⟩,⟨1627,[0, 4, 7, 2, 6, 14, 3, 11, 12, 13, 5, 8, 9, 10, 1],[0, 14, 3, 6, 1, 10, 4, 2, 11, 12, 13, 7, 8, 9, 5]⟩),
  (⟨14,2576,3865,1,0⟩,⟨1345,[3, 1, 11, 10, 5, 14, 7, 0, 13, 6, 8, 12, 9, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 10, 12, 3, 2, 11, 8, 5]⟩),
  (⟨14,1552,3865,1,0⟩,⟨1345,[3, 1, 10, 11, 5, 14, 7, 0, 13, 6, 8, 12, 9, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 10, 12, 2, 3, 11, 8, 5]⟩),
  (⟨14,2320,3865,1,0⟩,⟨1345,[3, 1, 11, 10, 5, 14, 7, 0, 12, 6, 9, 13, 8, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 12, 10, 3, 2, 8, 11, 5]⟩),
  (⟨14,1296,3865,1,0⟩,⟨1345,[3, 1, 10, 11, 5, 14, 7, 0, 12, 6, 9, 13, 8, 4, 2],[7, 1, 14, 0, 13, 4, 9, 6, 12, 10, 2, 3, 8, 11, 5]⟩),
  (⟨14,784,3865,1,0⟩,⟨1766,[4, 8, 9, 2, 14, 7, 3, 12, 13, 0, 1, 5, 10, 11, 6],[9, 10, 3, 6, 0, 11, 14, 5, 1, 2, 12, 13, 7, 8, 4]⟩),
  (⟨14,2072,3865,1,0⟩,⟨1619,[8, 9, 2, 14, 1, 3, 7, 12, 13, 5, 6, 10, 11, 4, 0],[14, 4, 2, 5, 13, 9, 10, 6, 0, 1, 11, 12, 7, 8, 3]⟩),
  (⟨14,1048,3865,1,0⟩,⟨1619,[8, 9, 2, 14, 1, 3, 7, 12, 13, 5, 6, 11, 10, 4, 0],[14, 4, 2, 5, 13, 9, 10, 6, 0, 1, 12, 11, 7, 8, 3]⟩),
  (⟨14,2065,3865,1,0⟩,⟨1684,[3, 10, 12, 13, 8, 9, 6, 14, 2, 11, 4, 7, 0, 1, 5],[12, 13, 8, 0, 10, 14, 6, 11, 4, 5, 1, 9, 2, 3, 7]⟩),
  (⟨14,1041,3865,1,0⟩,⟨1684,[3, 11, 12, 13, 8, 9, 6, 14, 2, 10, 4, 7, 0, 1, 5],[12, 13, 8, 0, 10, 14, 6, 11, 4, 5, 9, 1, 2, 3, 7]⟩),
  (⟨14,2057,3865,1,0⟩,⟨1084,[14, 3, 8, 9, 12, 13, 4, 11, 6, 1, 7, 10, 5, 2, 0],[14, 9, 13, 1, 6, 12, 8, 10, 2, 3, 11, 7, 4, 5, 0]⟩),
  (⟨14,1033,3865,1,0⟩,⟨1084,[14, 3, 8, 9, 12, 13, 4, 10, 6, 1, 7, 11, 5, 2, 0],[14, 9, 13, 1, 6, 12, 8, 10, 2, 3, 7, 11, 4, 5, 0]⟩),
  (⟨14,25,3865,1,0⟩,⟨492,[2, 6, 5, 0, 3, 10, 11, 4, 7, 1, 12, 13, 14, 8, 9],[3, 9, 0, 4, 7, 2, 1, 8, 13, 14, 5, 6, 10, 11, 12]⟩)]
def path7_625 : List (Audit64.Path (Codec64.parse key7_625).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨11,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨10,by decide⟩,[⟨6,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨13,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨13,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_625 : Quick64.row (Codec64.parse key7_625).rows (cert7_625.map Prod.fst) path7_625 = true := by decide
theorem pass7_625 : test key7_625 keys8 cert7_625 = true := by decide +kernel
theorem row7_625 : ready key7_625 keys8 := bundle _ _ cert7_625 path7_625 audit7_625 pass7_625
def key7_261 : Key := [0, 0, 4, 0, 0, 6, 1, 6, 1, 7, 134, 1, 134, 135, 1, 134, 135, 136, 0, 4, 10, 11, 0, 4, 1, 13, 1, 13, 0, 5, 6, 7, 1, 5, 134, 135, 136, 137]
def cert7_261 : List (Raw64.Move × Ticket) := [
  (⟨10,10240,240,0,0⟩,⟨217,[1, 2, 3, 11, 8, 10, 0, 4, 5, 9, 6, 7, 12, 13],[6, 0, 1, 2, 7, 8, 10, 11, 4, 9, 5, 3, 12, 13]⟩),
  (⟨7,1024,112,0,1⟩,⟨1426,[13, 1, 0, 11, 14, 10, 8, 6, 7, 2, 3, 4, 5, 9, 12],[2, 1, 9, 10, 11, 12, 7, 8, 6, 13, 5, 3, 14, 0, 4]⟩),
  (⟨7,2048,112,0,1⟩,⟨1426,[13, 1, 0, 10, 14, 11, 8, 6, 7, 2, 3, 4, 5, 9, 12],[2, 1, 9, 10, 11, 12, 7, 8, 6, 13, 3, 5, 14, 0, 4]⟩),
  (⟨6,1024,48,0,1⟩,⟨744,[6, 11, 2, 3, 4, 5, 7, 14, 8, 1, 9, 12, 13, 0, 10],[13, 9, 2, 3, 4, 5, 0, 6, 8, 10, 14, 1, 11, 12, 7]⟩),
  (⟨6,2048,48,0,1⟩,⟨744,[6, 10, 2, 3, 4, 5, 7, 14, 8, 1, 9, 12, 13, 0, 11],[13, 9, 2, 3, 4, 5, 0, 6, 8, 10, 1, 14, 11, 12, 7]⟩),
  (⟨14,10368,11504,1,0⟩,⟨1254,[13, 2, 3, 6, 10, 4, 5, 0, 7, 11, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 3, 8, 10, 11, 4, 9, 13, 0, 14]⟩),
  (⟨14,9344,11504,1,0⟩,⟨1254,[13, 2, 3, 6, 11, 4, 5, 0, 7, 10, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 3, 8, 10, 11, 9, 4, 13, 0, 14]⟩),
  (⟨14,10304,11504,1,0⟩,⟨1254,[13, 2, 3, 7, 10, 4, 5, 0, 6, 11, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 8, 3, 10, 11, 4, 9, 13, 0, 14]⟩),
  (⟨14,9280,11504,1,0⟩,⟨1254,[13, 2, 3, 7, 11, 4, 5, 0, 6, 10, 8, 9, 1, 12, 14],[7, 12, 1, 2, 5, 6, 8, 3, 10, 11, 9, 4, 13, 0, 14]⟩),
  (⟨14,8240,11504,1,0⟩,⟨1836,[6, 7, 10, 11, 1, 4, 5, 14, 8, 9, 0, 2, 3, 13, 12],[10, 4, 11, 12, 5, 6, 0, 1, 8, 9, 2, 3, 14, 13, 7]⟩),
  (⟨11,8192,1264,0,1⟩,⟨340,[12, 9, 13, 6, 7, 11, 14, 8, 1, 4, 5, 2, 3, 0, 10],[13, 8, 11, 12, 9, 10, 3, 4, 7, 1, 14, 5, 0, 2, 6]⟩),
  (⟨10,2048,240,0,1⟩,⟨833,[0, 14, 10, 13, 2, 3, 1, 12, 4, 5, 9, 6, 7, 8, 11],[0, 6, 4, 5, 8, 9, 11, 12, 13, 10, 2, 14, 7, 3, 1]⟩),
  (⟨10,8192,240,0,1⟩,⟨168,[8, 10, 9, 2, 3, 1, 13, 12, 4, 5, 6, 7, 0, 11, 14],[12, 5, 3, 4, 8, 9, 10, 11, 0, 2, 1, 13, 7, 6, 14]⟩)]
def path7_261 : List (Audit64.Path (Codec64.parse key7_261).rows) := [⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨7,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨10,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨11,by decide⟩,[⟨9,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_261 : Quick64.row (Codec64.parse key7_261).rows (cert7_261.map Prod.fst) path7_261 = true := by decide
theorem pass7_261 : test key7_261 keys8 cert7_261 = true := by decide +kernel
theorem row7_261 : ready key7_261 keys8 := bundle _ _ cert7_261 path7_261 audit7_261 pass7_261
def key7_403 : Key := [0, 1, 0, 0, 4, 6, 1, 0, 1, 1, 9, 0, 4, 9, 10, 1, 4, 134, 136, 137, 0, 5, 6, 7, 0, 6, 8, 9]
def cert7_403 : List (Raw64.Move × Ticket) := [
  (⟨7,0,722,0,2⟩,⟨1338,[9, 8, 4, 11, 7, 3, 1, 12, 13, 10, 0, 2, 5, 6],[10, 6, 11, 5, 2, 12, 13, 4, 1, 0, 9, 3, 7, 8]⟩),
  (⟨6,0,722,0,2⟩,⟨1338,[4, 5, 9, 0, 6, 2, 1, 12, 13, 10, 11, 3, 8, 7],[3, 6, 5, 11, 0, 1, 4, 13, 12, 2, 9, 10, 7, 8]⟩),
  (⟨4,0,722,0,2⟩,⟨868,[10, 12, 13, 4, 11, 9, 0, 8, 7, 6, 1, 3, 5, 2],[6, 10, 13, 11, 3, 12, 9, 8, 7, 5, 0, 4, 1, 2]⟩),
  (⟨1,0,722,0,2⟩,⟨1498,[12, 13, 5, 8, 1, 2, 3, 6, 7, 0, 11, 10, 4, 9],[9, 4, 5, 6, 12, 2, 7, 8, 3, 13, 11, 10, 0, 1]⟩),
  (⟨12,576,722,1,1⟩,⟨1332,[7, 8, 9, 3, 1, 12, 13, 11, 0, 2, 10, 6, 4, 5],[8, 4, 9, 3, 12, 13, 11, 0, 1, 2, 10, 7, 5, 6]⟩),
  (⟨12,192,722,1,1⟩,⟨666,[5, 8, 4, 9, 6, 7, 13, 1, 10, 0, 11, 2, 3, 12],[9, 7, 11, 12, 2, 0, 4, 5, 1, 3, 8, 10, 13, 6]⟩),
  (⟨12,144,722,1,1⟩,⟨1332,[6, 5, 4, 2, 1, 12, 13, 0, 11, 3, 10, 7, 9, 8],[7, 4, 3, 9, 2, 1, 0, 11, 13, 12, 10, 8, 5, 6]⟩),
  (⟨12,514,722,1,1⟩,⟨866,[3, 13, 9, 0, 1, 6, 4, 10, 12, 7, 5, 8, 11, 2],[3, 4, 13, 0, 6, 10, 5, 9, 11, 2, 7, 12, 8, 1]⟩),
  (⟨12,18,722,1,1⟩,⟨866,[2, 13, 4, 11, 1, 7, 9, 10, 12, 6, 8, 5, 0, 3],[12, 4, 0, 13, 2, 11, 9, 5, 10, 6, 7, 3, 8, 1]⟩),
  (⟨9,0,722,0,2⟩,⟨868,[10, 12, 13, 9, 0, 4, 11, 5, 6, 7, 1, 2, 8, 3],[4, 10, 11, 13, 5, 7, 8, 9, 12, 3, 0, 6, 1, 2]⟩),
  (⟨12,512,722,1,2⟩,⟨1252,[6, 3, 0, 4, 11, 13, 14, 5, 7, 2, 1, 12, 8, 10, 9],[2, 10, 9, 1, 3, 7, 0, 8, 12, 14, 13, 4, 11, 5, 6]⟩),
  (⟨12,128,722,1,2⟩,⟨811,[5, 6, 11, 9, 13, 14, 12, 0, 10, 7, 1, 3, 2, 4, 8],[7, 10, 12, 11, 13, 0, 1, 9, 14, 3, 8, 2, 6, 4, 5]⟩),
  (⟨12,64,722,1,2⟩,⟨811,[8, 7, 0, 4, 13, 14, 12, 11, 10, 6, 1, 2, 3, 9, 5],[2, 10, 11, 12, 3, 14, 9, 1, 0, 13, 8, 7, 6, 4, 5]⟩),
  (⟨12,16,722,1,2⟩,⟨1252,[7, 2, 11, 9, 0, 13, 14, 8, 6, 3, 1, 12, 5, 10, 4],[4, 10, 1, 9, 14, 12, 8, 0, 7, 3, 13, 2, 11, 5, 6]⟩),
  (⟨12,2,722,1,2⟩,⟨39,[10, 12, 5, 8, 2, 3, 0, 11, 1, 13, 14, 6, 7, 4, 9],[6, 8, 4, 5, 13, 2, 11, 12, 3, 14, 0, 7, 1, 9, 10]⟩)]
def path7_403 : List (Audit64.Path (Codec64.parse key7_403).rows) := [⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨9,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨7,by decide⟩,[⟨8,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨7,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨8,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨5,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_403 : Quick64.row (Codec64.parse key7_403).rows (cert7_403.map Prod.fst) path7_403 = true := by decide
theorem pass7_403 : test key7_403 keys8 cert7_403 = true := by decide +kernel
theorem row7_403 : ready key7_403 keys8 := bundle _ _ cert7_403 path7_403 audit7_403 pass7_403
def key7_120 : Key := [0, 0, 1, 0, 4, 5, 0, 1, 5, 1, 5, 135, 0, 7, 8, 1, 11, 1, 4, 135, 136, 0, 4, 8, 0, 6, 12, 14, 1, 8]
def cert7_120 : List (Raw64.Move × Ticket) := [
  (⟨8,4,0,0,0⟩,⟨86,[3, 10, 7, 1, 9, 12, 2, 4, 8, 11, 5, 6, 0],[12, 3, 6, 0, 7, 10, 11, 2, 8, 4, 1, 9, 5]⟩),
  (⟨8,0,0,0,1⟩,⟨1703,[5, 6, 8, 13, 12, 10, 9, 11, 3, 7, 2, 4, 1, 0],[13, 12, 10, 8, 11, 0, 1, 9, 2, 6, 5, 7, 4, 3]⟩)]
def path7_120 : List (Audit64.Path (Codec64.parse key7_120).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨11,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨3,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_120 : Quick64.row (Codec64.parse key7_120).rows (cert7_120.map Prod.fst) path7_120 = true := by decide
theorem pass7_120 : test key7_120 keys8 cert7_120 = true := by decide +kernel
theorem row7_120 : ready key7_120 keys8 := bundle _ _ cert7_120 path7_120 audit7_120 pass7_120
def key7_642 : Key := [1, 0, 0, 4, 1, 5, 0, 0, 4, 5, 1, 0, 5, 8, 0, 6, 10, 1, 9, 1, 8, 133, 1, 8, 133, 140, 0, 6, 11, 12]
def cert7_642 : List (Raw64.Move × Ticket) := [
  (⟨0,1024,0,0,0⟩,⟨250,[7, 8, 9, 0, 4, 5, 6, 11, 1, 10, 12, 3, 2],[3, 8, 12, 11, 4, 5, 6, 0, 1, 2, 9, 7, 10]⟩),
  (⟨0,2048,0,0,0⟩,⟨250,[7, 8, 9, 0, 4, 5, 6, 10, 1, 11, 12, 3, 2],[3, 8, 12, 11, 4, 5, 6, 0, 1, 2, 7, 9, 10]⟩),
  (⟨0,0,0,0,1⟩,⟨1132,[9, 7, 0, 3, 13, 10, 11, 6, 1, 4, 8, 12, 5, 2],[2, 8, 13, 3, 9, 12, 7, 1, 10, 0, 5, 6, 11, 4]⟩)]
def path7_642 : List (Audit64.Path (Codec64.parse key7_642).rows) := [⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨8,by decide⟩,⟨12,by decide⟩,⟨7,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_642 : Quick64.row (Codec64.parse key7_642).rows (cert7_642.map Prod.fst) path7_642 = true := by decide
theorem pass7_642 : test key7_642 keys8 cert7_642 = true := by decide +kernel
theorem row7_642 : ready key7_642 keys8 := bundle _ _ cert7_642 path7_642 audit7_642 pass7_642
def key7_424 : Key := [0, 1, 0, 1, 4, 1, 4, 133, 0, 4, 0, 5, 6, 9, 0, 6, 0, 6, 11, 1, 12, 1, 11, 0, 9, 13, 14]
def cert7_424 : List (Raw64.Move × Ticket) := [
  (⟨9,0,0,0,1⟩,⟨1302,[1, 7, 12, 10, 11, 3, 4, 5, 6, 8, 0, 9, 2],[10, 0, 12, 5, 6, 7, 8, 1, 9, 11, 3, 4, 2]⟩)]
def path7_424 : List (Audit64.Path (Codec64.parse key7_424).rows) := [⟨⟨9,by decide⟩,⟨1,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨3,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨0,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨9,by decide⟩,⟨10,by decide⟩,[⟨8,by decide⟩,⟨7,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_424 : Quick64.row (Codec64.parse key7_424).rows (cert7_424.map Prod.fst) path7_424 = true := by decide
theorem pass7_424 : test key7_424 keys8 cert7_424 = true := by decide +kernel
theorem row7_424 : ready key7_424 keys8 := bundle _ _ cert7_424 path7_424 audit7_424 pass7_424
def key7_239 : Key := [0, 0, 4, 0, 0, 1, 4, 5, 1, 6, 0, 5, 7, 1, 7, 1, 137, 0, 6, 10, 12, 0, 4, 6, 7]
def cert7_239 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1540,[5, 11, 2, 10, 0, 4, 3, 8, 1, 7, 9, 6],[4, 8, 2, 6, 5, 0, 11, 9, 7, 10, 3, 1]⟩)]
def path7_239 : List (Audit64.Path (Codec64.parse key7_239).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨0,by decide⟩,⟨1,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨7,by decide⟩,[⟨0,by decide⟩,⟨10,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩,⟨7,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨6,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_239 : Quick64.row (Codec64.parse key7_239).rows (cert7_239.map Prod.fst) path7_239 = true := by decide
theorem pass7_239 : test key7_239 keys8 cert7_239 = true := by decide +kernel
theorem row7_239 : ready key7_239 keys8 := bundle _ _ cert7_239 path7_239 audit7_239 pass7_239
def key7_854 : Key := [1, 1, 1, 131, 1, 131, 1, 131, 132, 133, 0, 0, 4, 9, 1, 10, 131, 134, 0, 11, 0, 7, 12, 0, 8, 12, 0, 5, 9, 14, 0, 6, 9, 13]
def cert7_854 : List (Raw64.Move × Ticket) := [
  (⟨7,4,0,0,0⟩,⟨57,[8, 6, 11, 3, 10, 7, 12, 2, 5, 1, 0, 9, 4],[10, 9, 7, 3, 12, 8, 1, 5, 0, 11, 4, 2, 6]⟩),
  (⟨7,1,0,0,0⟩,⟨1512,[2, 3, 10, 11, 1, 4, 9, 12, 5, 8, 6, 7, 0],[12, 4, 0, 1, 5, 8, 10, 11, 9, 6, 2, 3, 7]⟩),
  (⟨7,0,0,0,1⟩,⟨1539,[0, 13, 6, 7, 2, 3, 5, 8, 10, 11, 9, 12, 1, 4],[0, 12, 4, 5, 13, 6, 2, 3, 7, 10, 8, 9, 11, 1]⟩)]
def path7_854 : List (Audit64.Path (Codec64.parse key7_854).rows) := [⟨⟨7,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_854 : Quick64.row (Codec64.parse key7_854).rows (cert7_854.map Prod.fst) path7_854 = true := by decide
theorem pass7_854 : test key7_854 keys8 cert7_854 = true := by decide +kernel
theorem row7_854 : ready key7_854 keys8 := bundle _ _ cert7_854 path7_854 audit7_854 pass7_854
def key7_569 : Key := [0, 1, 4, 0, 0, 6, 0, 7, 1, 6, 131, 1, 6, 131, 135, 0, 4, 1, 8, 11, 131, 0, 4, 11, 0, 7, 8, 13]
def cert7_569 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨501,[4, 8, 10, 0, 3, 5, 6, 9, 11, 2, 7, 1],[3, 11, 9, 4, 0, 5, 6, 10, 1, 7, 2, 8]⟩)]
def path7_569 : List (Audit64.Path (Codec64.parse key7_569).rows) := [⟨⟨8,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨6,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_569 : Quick64.row (Codec64.parse key7_569).rows (cert7_569.map Prod.fst) path7_569 = true := by decide
theorem pass7_569 : test key7_569 keys8 cert7_569 = true := by decide +kernel
theorem row7_569 : ready key7_569 keys8 := bundle _ _ cert7_569 path7_569 audit7_569 pass7_569
def key7_143 : Key := [0, 0, 1, 1, 0, 0, 6, 8, 0, 6, 7, 9, 1, 4, 132, 1, 4, 132, 137, 1, 5, 132, 137, 138, 1, 5, 132, 137, 138, 139, 0, 4, 8, 0, 5, 8, 15]
def cert7_143 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨1456,[3, 13, 0, 1, 11, 12, 5, 2, 6, 4, 7, 8, 9, 10],[2, 3, 7, 0, 9, 6, 8, 10, 11, 12, 13, 4, 5, 1]⟩)]
def path7_143 : List (Audit64.Path (Codec64.parse key7_143).rows) := [⟨⟨2,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_143 : Quick64.row (Codec64.parse key7_143).rows (cert7_143.map Prod.fst) path7_143 = true := by decide
theorem pass7_143 : test key7_143 keys8 cert7_143 = true := by decide +kernel
theorem row7_143 : ready key7_143 keys8 := bundle _ _ cert7_143 path7_143 audit7_143 pass7_143
def key7_570 : Key := [0, 1, 4, 0, 1, 131, 0, 1, 6, 131, 133, 1, 6, 131, 133, 135, 0, 6, 8, 1, 0, 12, 1, 8, 13, 131, 133, 135, 136, 0, 4, 7, 13, 0, 4, 8, 11]
def cert7_570 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1727,[5, 6, 2, 11, 0, 7, 4, 13, 1, 3, 10, 12, 8, 9],[4, 8, 2, 9, 6, 0, 1, 5, 12, 13, 10, 3, 11, 7]⟩)]
def path7_570 : List (Audit64.Path (Codec64.parse key7_570).rows) := [⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨4,by decide⟩,⟨7,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_570 : Quick64.row (Codec64.parse key7_570).rows (cert7_570.map Prod.fst) path7_570 = true := by decide
theorem pass7_570 : test key7_570 keys8 cert7_570 = true := by decide +kernel
theorem row7_570 : ready key7_570 keys8 := bundle _ _ cert7_570 path7_570 audit7_570 pass7_570
def key7_881 : Key := [1, 1, 1, 131, 1, 131, 132, 1, 131, 132, 133, 1, 131, 132, 133, 134, 1, 131, 132, 133, 134, 135, 0, 4, 9, 10, 0, 10, 0, 9, 0, 8, 12, 0, 7, 12, 0, 6, 13, 15, 0, 5, 13, 14]
def cert7_881 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨334,[7, 9, 3, 4, 6, 5, 10, 11, 12, 13, 8, 14, 1, 2, 0],[14, 12, 13, 2, 3, 5, 4, 0, 10, 1, 6, 7, 8, 9, 11]⟩)]
def path7_881 : List (Audit64.Path (Codec64.parse key7_881).rows) := [⟨⟨5,by decide⟩,⟨0,by decide⟩,[⟨9,by decide⟩,⟨12,by decide⟩,⟨11,by decide⟩,⟨8,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_881 : Quick64.row (Codec64.parse key7_881).rows (cert7_881.map Prod.fst) path7_881 = true := by decide
theorem pass7_881 : test key7_881 keys8 cert7_881 = true := by decide +kernel
theorem row7_881 : ready key7_881 keys8 := bundle _ _ cert7_881 path7_881 audit7_881 pass7_881
end Joined64
