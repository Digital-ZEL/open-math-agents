import DestEight
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
def key7_908 : Key := [1, 1, 130, 0, 1, 1, 130, 131, 1, 130, 131, 134, 0, 5, 0, 4, 10, 0, 6, 7, 0, 12, 0, 8, 10, 13, 0, 9, 11, 13, 1, 6, 1, 6]
def cert7_908 : List (Raw64.Move × Ticket) := [
  (⟨5,4096,27,0,1⟩,⟨1710,[0, 13, 8, 12, 3, 5, 6, 1, 11, 14, 10, 9, 4, 7, 2],[0, 7, 14, 4, 12, 5, 6, 13, 2, 11, 10, 8, 3, 1, 9]⟩),
  (⟨5,8192,27,0,1⟩,⟨1710,[0, 12, 8, 13, 3, 5, 6, 1, 11, 14, 10, 9, 4, 7, 2],[0, 7, 14, 4, 12, 5, 6, 13, 2, 11, 10, 8, 1, 3, 9]⟩),
  (⟨4,4096,11,0,1⟩,⟨1652,[5, 0, 6, 4, 12, 9, 11, 7, 10, 8, 1, 2, 13, 14, 3],[1, 10, 11, 14, 3, 0, 2, 7, 9, 5, 8, 6, 4, 12, 13]⟩),
  (⟨4,8192,11,0,1⟩,⟨1652,[5, 0, 6, 4, 13, 9, 11, 7, 10, 8, 1, 2, 12, 14, 3],[1, 10, 11, 14, 3, 0, 2, 7, 9, 5, 8, 6, 12, 4, 13]⟩),
  (⟨1,8,1,0,1⟩,⟨838,[9, 3, 1, 0, 7, 10, 2, 5, 14, 6, 8, 11, 4, 12, 13],[3, 2, 6, 1, 12, 7, 9, 4, 10, 0, 5, 11, 13, 14, 8]⟩),
  (⟨0,8,0,0,1⟩,⟨879,[8, 5, 12, 13, 4, 10, 9, 11, 6, 7, 1, 2, 0, 14, 3],[12, 10, 11, 14, 4, 1, 8, 9, 0, 6, 5, 7, 2, 3, 13]⟩),
  (⟨14,8240,12347,1,0⟩,⟨1186,[13, 9, 14, 0, 1, 12, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 5, 0, 2]⟩),
  (⟨14,4144,12347,1,0⟩,⟨1186,[12, 9, 14, 0, 1, 13, 4, 5, 3, 2, 10, 11, 6, 7, 8],[3, 4, 9, 8, 6, 7, 12, 13, 14, 1, 10, 11, 0, 5, 2]⟩),
  (⟨14,8232,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 11, 4, 1, 2, 12, 13, 10, 0, 3],[13, 8, 9, 14, 7, 4, 3, 5, 1, 2, 12, 6, 10, 11, 0]⟩),
  (⟨14,4136,12347,1,0⟩,⟨174,[14, 8, 9, 6, 5, 7, 11, 4, 1, 2, 13, 12, 10, 0, 3],[13, 8, 9, 14, 7, 4, 3, 5, 1, 2, 12, 6, 11, 10, 0]⟩),
  (⟨14,8216,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 10, 5, 0, 2, 12, 13, 11, 1, 3],[8, 13, 9, 14, 4, 7, 5, 3, 1, 2, 6, 12, 10, 11, 0]⟩),
  (⟨14,4120,12347,1,0⟩,⟨174,[14, 8, 9, 7, 4, 6, 10, 5, 0, 2, 13, 12, 11, 1, 3],[8, 13, 9, 14, 4, 7, 5, 3, 1, 2, 6, 12, 11, 10, 0]⟩),
  (⟨14,56,12347,1,0⟩,⟨1408,[3, 8, 14, 4, 5, 9, 6, 7, 0, 1, 10, 11, 12, 13, 2],[8, 9, 14, 0, 3, 4, 6, 7, 1, 5, 10, 11, 12, 13, 2]⟩),
  (⟨12,8192,59,0,1⟩,⟨161,[12, 6, 7, 8, 2, 13, 9, 4, 5, 3, 14, 10, 11, 0, 1],[13, 14, 4, 9, 7, 8, 1, 2, 3, 6, 11, 12, 0, 5, 10]⟩)]
def path7_908 : List (Audit64.Path (Codec64.parse key7_908).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨13,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨5,by decide⟩,[⟨8,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨12,by decide⟩,[⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨3,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨3,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨4,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨13,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨7,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨12,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨8,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨12,by decide⟩,⟨13,by decide⟩,[⟨2,by decide⟩,⟨13,by decide⟩]⟩]
theorem audit7_908 : Quick64.row (Codec64.parse key7_908).rows (cert7_908.map Prod.fst) path7_908 = true := by decide
theorem pass7_908 : test key7_908 keys8 cert7_908 = true := by decide +kernel
theorem row7_908 : ready key7_908 keys8 := bundle _ _ cert7_908 path7_908 audit7_908 pass7_908
def key7_468 : Key := [0, 1, 0, 5, 1, 131, 1, 131, 133, 0, 1, 0, 4, 9, 10, 1, 9, 0, 6, 9, 1, 4, 131, 133, 134, 0, 7, 8, 0, 4, 6, 15, 1, 13, 131, 133, 134]
def cert7_468 : List (Raw64.Move × Ticket) := [
  (⟨1,320,0,0,0⟩,⟨939,[0, 3, 4, 9, 10, 11, 2, 13, 8, 6, 1, 5, 7, 12],[0, 10, 6, 1, 2, 11, 9, 12, 8, 3, 4, 5, 13, 7]⟩),
  (⟨6,8192,26,0,1⟩,⟨605,[11, 12, 14, 10, 7, 5, 13, 8, 6, 1, 0, 3, 4, 2, 9],[10, 9, 13, 11, 12, 5, 8, 4, 7, 14, 3, 0, 1, 6, 2]⟩),
  (⟨4,256,10,0,1⟩,⟨110,[11, 5, 12, 0, 7, 8, 14, 10, 13, 9, 3, 1, 4, 2, 6],[3, 11, 13, 10, 12, 1, 14, 4, 5, 9, 7, 0, 2, 8, 6]⟩),
  (⟨3,256,2,0,1⟩,⟨1711,[1, 10, 7, 8, 4, 0, 11, 3, 12, 9, 13, 5, 2, 14, 6],[5, 0, 12, 7, 4, 11, 14, 2, 3, 9, 1, 6, 8, 10, 13]⟩),
  (⟨1,256,0,0,1⟩,⟨1315,[8, 7, 3, 4, 6, 12, 10, 1, 14, 9, 13, 0, 2, 11, 5],[11, 7, 12, 2, 3, 14, 4, 1, 0, 9, 6, 13, 5, 10, 8]⟩),
  (⟨1,64,0,0,1⟩,⟨1702,[3, 4, 1, 8, 6, 2, 10, 7, 5, 12, 13, 9, 14, 11, 0],[14, 2, 5, 0, 1, 8, 4, 7, 3, 11, 6, 13, 9, 10, 12]⟩),
  (⟨14,9232,9562,1,0⟩,⟨993,[0, 6, 3, 1, 14, 7, 5, 10, 2, 11, 13, 12, 4, 9, 8],[0, 3, 8, 2, 12, 6, 1, 5, 14, 13, 7, 9, 11, 10, 4]⟩),
  (⟨14,1104,9562,1,0⟩,⟨374,[0, 11, 3, 7, 2, 6, 1, 9, 12, 8, 4, 5, 14, 13, 10],[0, 6, 4, 2, 10, 11, 5, 3, 9, 7, 14, 1, 8, 13, 12]⟩),
  (⟨14,9224,9562,1,0⟩,⟨993,[0, 6, 4, 1, 14, 7, 5, 10, 2, 11, 13, 12, 3, 9, 8],[0, 3, 8, 12, 2, 6, 1, 5, 14, 13, 7, 9, 11, 10, 4]⟩),
  (⟨14,1096,9562,1,0⟩,⟨374,[0, 11, 4, 7, 2, 6, 1, 9, 12, 8, 3, 5, 14, 13, 10],[0, 6, 4, 10, 2, 11, 5, 3, 9, 7, 14, 1, 8, 13, 12]⟩),
  (⟨14,8210,9562,1,0⟩,⟨374,[2, 11, 3, 9, 0, 13, 10, 7, 12, 8, 4, 5, 14, 6, 1],[4, 14, 0, 2, 10, 11, 13, 7, 9, 3, 6, 1, 8, 5, 12]⟩),
  (⟨14,82,9562,1,0⟩,⟨993,[2, 13, 3, 10, 14, 9, 5, 1, 0, 11, 6, 12, 4, 7, 8],[8, 7, 0, 2, 12, 6, 10, 13, 14, 5, 3, 9, 11, 1, 4]⟩),
  (⟨14,8202,9562,1,0⟩,⟨374,[2, 11, 4, 9, 0, 13, 10, 7, 12, 8, 3, 5, 14, 6, 1],[4, 14, 0, 10, 2, 11, 13, 7, 9, 3, 6, 1, 8, 5, 12]⟩),
  (⟨14,74,9562,1,0⟩,⟨993,[2, 13, 4, 10, 14, 9, 5, 1, 0, 11, 6, 12, 3, 7, 8],[8, 7, 0, 12, 2, 6, 10, 13, 14, 5, 3, 9, 11, 1, 4]⟩),
  (⟨10,8192,346,0,1⟩,⟨27,[9, 10, 12, 0, 14, 13, 11, 1, 6, 8, 2, 7, 3, 4, 5],[3, 7, 10, 12, 13, 14, 8, 11, 9, 0, 1, 6, 2, 5, 4]⟩),
  (⟨8,1024,90,0,1⟩,⟨1040,[2, 1, 5, 3, 4, 14, 6, 9, 11, 8, 13, 12, 10, 7, 0],[14, 1, 0, 3, 4, 2, 6, 13, 9, 7, 12, 8, 11, 10, 5]⟩)]
def path7_468 : List (Audit64.Path (Codec64.parse key7_468).rows) := [⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨10,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨13,by decide⟩,[⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨4,by decide⟩,[⟨11,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨3,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨5,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨9,by decide⟩,⟨5,by decide⟩,⟨7,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨13,by decide⟩,[⟨7,by decide⟩,⟨0,by decide⟩,⟨12,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨13,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨5,by decide⟩,⟨9,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_468 : Quick64.row (Codec64.parse key7_468).rows (cert7_468.map Prod.fst) path7_468 = true := by decide
theorem pass7_468 : test key7_468 keys8 cert7_468 = true := by decide +kernel
theorem row7_468 : ready key7_468 keys8 := bundle _ _ cert7_468 path7_468 audit7_468 pass7_468
def key7_776 : Key := [1, 1, 0, 0, 0, 6, 7, 1, 7, 1, 6, 135, 0, 8, 1, 11, 0, 11, 0, 5, 7, 13, 0, 4, 6, 13]
def cert7_776 : List (Raw64.Move × Ticket) := [
  (⟨1,64,1,0,1⟩,⟨1736,[0, 5, 3, 8, 12, 11, 4, 6, 1, 9, 10, 7, 2],[0, 8, 12, 2, 6, 1, 7, 11, 3, 9, 10, 5, 4]⟩),
  (⟨0,32,0,0,1⟩,⟨1473,[1, 6, 0, 10, 9, 5, 7, 12, 8, 2, 11, 3, 4],[2, 0, 9, 11, 12, 5, 1, 6, 8, 4, 3, 10, 7]⟩),
  (⟨6,0,355,0,2⟩,⟨1576,[5, 12, 13, 6, 2, 4, 11, 1, 0, 9, 7, 10, 3, 8],[8, 7, 4, 12, 5, 0, 3, 10, 13, 9, 11, 6, 1, 2]⟩),
  (⟨5,0,355,0,2⟩,⟨1576,[6, 12, 13, 5, 3, 4, 10, 0, 1, 9, 7, 11, 2, 8],[7, 8, 12, 4, 5, 3, 0, 10, 13, 9, 6, 11, 1, 2]⟩),
  (⟨1,0,355,0,2⟩,⟨1576,[0, 12, 13, 1, 10, 9, 3, 6, 5, 4, 7, 2, 11, 8],[0, 3, 11, 6, 9, 8, 7, 10, 13, 5, 4, 12, 1, 2]⟩),
  (⟨0,0,355,0,2⟩,⟨1576,[1, 12, 13, 0, 11, 9, 2, 5, 6, 4, 7, 3, 10, 8],[3, 0, 6, 11, 9, 7, 8, 10, 13, 5, 12, 4, 1, 2]⟩),
  (⟨12,320,355,1,1⟩,⟨1777,[5, 6, 0, 10, 13, 7, 9, 4, 8, 3, 1, 11, 2, 12],[2, 10, 12, 9, 7, 0, 1, 5, 8, 6, 3, 11, 13, 4]⟩),
  (⟨12,288,355,1,1⟩,⟨1777,[6, 5, 1, 11, 13, 7, 9, 4, 8, 2, 0, 10, 3, 12],[10, 2, 9, 12, 7, 1, 0, 5, 8, 6, 11, 3, 13, 4]⟩),
  (⟨12,258,355,1,1⟩,⟨1777,[0, 1, 5, 2, 13, 7, 4, 9, 8, 11, 6, 3, 10, 12],[0, 1, 3, 11, 6, 2, 10, 5, 8, 7, 12, 9, 13, 4]⟩),
  (⟨12,257,355,1,1⟩,⟨1777,[1, 0, 6, 3, 13, 7, 4, 9, 8, 10, 5, 2, 11, 12],[1, 0, 11, 3, 6, 10, 2, 5, 8, 7, 9, 12, 13, 4]⟩),
  (⟨8,0,355,0,2⟩,⟨1818,[0, 1, 5, 6, 4, 9, 12, 13, 7, 2, 3, 10, 11, 8],[0, 1, 9, 10, 4, 2, 3, 8, 13, 5, 11, 12, 6, 7]⟩),
  (⟨12,256,355,1,2⟩,⟨1387,[8, 12, 7, 2, 3, 10, 11, 13, 14, 0, 1, 5, 6, 4, 9],[9, 10, 3, 4, 13, 11, 12, 2, 0, 14, 5, 6, 1, 7, 8]⟩),
  (⟨12,64,355,1,2⟩,⟨1767,[1, 5, 8, 4, 7, 12, 6, 9, 3, 11, 0, 13, 14, 2, 10],[10, 0, 13, 8, 3, 1, 6, 4, 2, 7, 14, 9, 5, 11, 12]⟩),
  (⟨12,32,355,1,2⟩,⟨1767,[0, 6, 8, 4, 7, 12, 5, 9, 2, 10, 1, 13, 14, 3, 11],[0, 10, 8, 13, 3, 6, 1, 4, 2, 7, 9, 14, 5, 11, 12]⟩),
  (⟨12,2,355,1,2⟩,⟨1767,[6, 0, 8, 9, 7, 12, 1, 4, 11, 3, 5, 13, 14, 10, 2],[1, 6, 14, 9, 7, 10, 0, 4, 2, 3, 13, 8, 5, 11, 12]⟩),
  (⟨12,1,355,1,2⟩,⟨1767,[5, 1, 8, 9, 7, 12, 0, 4, 10, 2, 6, 13, 14, 11, 3],[6, 1, 9, 14, 7, 0, 10, 4, 2, 3, 8, 13, 5, 11, 12]⟩)]
def path7_776 : List (Audit64.Path (Codec64.parse key7_776).rows) := [⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨8,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨8,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨8,by decide⟩,[⟨3,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨6,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨1,by decide⟩,[⟨11,by decide⟩,⟨2,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨1,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨5,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨0,by decide⟩,⟨6,by decide⟩,[⟨11,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨1,by decide⟩,⟨6,by decide⟩,[⟨10,by decide⟩,⟨9,by decide⟩,⟨7,by decide⟩,⟨4,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩,
⟨⟨5,by decide⟩,⟨6,by decide⟩,[⟨3,by decide⟩,⟨10,by decide⟩,⟨9,by decide⟩,⟨11,by decide⟩,⟨2,by decide⟩,⟨6,by decide⟩]⟩]
theorem audit7_776 : Quick64.row (Codec64.parse key7_776).rows (cert7_776.map Prod.fst) path7_776 = true := by decide
theorem pass7_776 : test key7_776 keys8 cert7_776 = true := by decide +kernel
theorem row7_776 : ready key7_776 keys8 := bundle _ _ cert7_776 path7_776 audit7_776 pass7_776
def key7_264 : Key := [0, 0, 4, 0, 0, 6, 1, 6, 7, 1, 6, 0, 4, 0, 5, 1, 11, 1, 11, 138, 1, 10, 138, 139, 1, 10, 138, 139, 140, 0, 4, 5, 7]
def cert7_264 : List (Raw64.Move × Ticket) := [
  (⟨4,0,0,0,1⟩,⟨1455,[5, 13, 6, 7, 0, 1, 3, 2, 4, 12, 8, 9, 10, 11],[4, 5, 7, 6, 8, 0, 2, 3, 10, 11, 12, 13, 9, 1]⟩)]
def path7_264 : List (Audit64.Path (Codec64.parse key7_264).rows) := [⟨⟨4,by decide⟩,⟨5,by decide⟩,[⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨8,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨9,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨10,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩]⟩,
⟨⟨4,by decide⟩,⟨11,by decide⟩,[⟨2,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩,⟨1,by decide⟩,⟨0,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_264 : Quick64.row (Codec64.parse key7_264).rows (cert7_264.map Prod.fst) path7_264 = true := by decide
theorem pass7_264 : test key7_264 keys8 cert7_264 = true := by decide +kernel
theorem row7_264 : ready key7_264 keys8 := bundle _ _ cert7_264 path7_264 audit7_264 pass7_264
def key7_750 : Key := [1, 0, 4, 0, 0, 6, 0, 5, 1, 1, 135, 1, 6, 135, 136, 1, 6, 135, 136, 137, 0, 4, 5, 7, 0, 8, 10, 0, 8, 9, 14, 1, 7, 135, 136, 137, 138]
def cert7_750 : List (Raw64.Move × Ticket) := [
  (⟨0,256,0,0,0⟩,⟨94,[4, 3, 10, 11, 2, 5, 6, 0, 8, 7, 1, 12, 9],[7, 10, 4, 1, 0, 5, 6, 9, 8, 12, 2, 3, 11]⟩),
  (⟨0,32,0,0,0⟩,⟨1110,[5, 3, 4, 1, 9, 7, 8, 0, 2, 11, 10, 6, 12],[7, 3, 8, 1, 2, 0, 11, 5, 6, 4, 10, 9, 12]⟩),
  (⟨0,64,0,0,0⟩,⟨1110,[6, 3, 4, 1, 9, 7, 8, 0, 2, 10, 11, 5, 12],[7, 3, 8, 1, 2, 11, 0, 5, 6, 4, 9, 10, 12]⟩),
  (⟨0,128,0,0,0⟩,⟨94,[4, 3, 10, 11, 2, 5, 6, 0, 7, 8, 1, 12, 9],[7, 10, 4, 1, 0, 5, 6, 8, 9, 12, 2, 3, 11]⟩),
  (⟨0,0,0,0,1⟩,⟨1363,[13, 0, 4, 10, 11, 2, 9, 1, 3, 5, 6, 12, 7, 8],[1, 7, 5, 8, 2, 9, 10, 12, 13, 6, 3, 4, 11, 0]⟩)]
def path7_750 : List (Audit64.Path (Codec64.parse key7_750).rows) := [⟨⟨0,by decide⟩,⟨12,by decide⟩,[⟨9,by decide⟩,⟨3,by decide⟩,⟨12,by decide⟩]⟩]
theorem audit7_750 : Quick64.row (Codec64.parse key7_750).rows (cert7_750.map Prod.fst) path7_750 = true := by decide
theorem pass7_750 : test key7_750 keys8 cert7_750 = true := by decide +kernel
theorem row7_750 : ready key7_750 keys8 := bundle _ _ cert7_750 path7_750 audit7_750 pass7_750
def key7_632 : Key := [1, 0, 0, 1, 6, 130, 0, 4, 1, 5, 0, 6, 1, 5, 133, 1, 130, 133, 1, 130, 133, 138, 0, 5, 10, 11, 0, 6, 8, 10, 0, 8, 12, 13]
def cert7_632 : List (Raw64.Move × Ticket) := [
  (⟨7,0,0,0,1⟩,⟨1206,[3, 11, 6, 1, 7, 0, 8, 9, 12, 10, 5, 13, 2, 4],[5, 3, 12, 0, 13, 10, 2, 4, 6, 7, 9, 1, 8, 11]⟩)]
def path7_632 : List (Audit64.Path (Codec64.parse key7_632).rows) := [⟨⟨7,by decide⟩,⟨0,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨0,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨5,by decide⟩,[⟨10,by decide⟩,⟨1,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨8,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨8,by decide⟩]⟩,
⟨⟨7,by decide⟩,⟨9,by decide⟩,[⟨1,by decide⟩,⟨10,by decide⟩,⟨6,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨12,by decide⟩,⟨9,by decide⟩]⟩]
theorem audit7_632 : Quick64.row (Codec64.parse key7_632).rows (cert7_632.map Prod.fst) path7_632 = true := by decide
theorem pass7_632 : test key7_632 keys8 cert7_632 = true := by decide +kernel
theorem row7_632 : ready key7_632 keys8 := bundle _ _ cert7_632 path7_632 audit7_632 pass7_632
def key7_326 : Key := [0, 0, 4, 1, 0, 1, 5, 1, 4, 134, 0, 6, 0, 6, 10, 1, 7, 0, 5, 7, 11, 0, 4, 7, 10]
def cert7_326 : List (Raw64.Move × Ticket) := [
  (⟨2,0,0,0,1⟩,⟨969,[2, 4, 5, 8, 9, 10, 6, 7, 11, 0, 1, 3],[9, 10, 0, 11, 1, 2, 6, 7, 3, 4, 5, 8]⟩)]
def path7_326 : List (Audit64.Path (Codec64.parse key7_326).rows) := [⟨⟨2,by decide⟩,⟨4,by decide⟩,[⟨7,by decide⟩,⟨6,by decide⟩,⟨10,by decide⟩,⟨3,by decide⟩,⟨9,by decide⟩,⟨1,by decide⟩,⟨4,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨5,by decide⟩,[⟨6,by decide⟩,⟨7,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨5,by decide⟩]⟩,
⟨⟨2,by decide⟩,⟨8,by decide⟩,[⟨6,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨1,by decide⟩,⟨9,by decide⟩,⟨3,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_326 : Quick64.row (Codec64.parse key7_326).rows (cert7_326.map Prod.fst) path7_326 = true := by decide
theorem pass7_326 : test key7_326 keys8 cert7_326 = true := by decide +kernel
theorem row7_326 : ready key7_326 keys8 := bundle _ _ cert7_326 path7_326 audit7_326 pass7_326
def key7_57 : Key := [0, 0, 0, 4, 1, 5, 1, 0, 5, 0, 6, 8, 9, 0, 4, 5, 1, 11, 0, 4, 6, 1, 9, 13, 134]
def cert7_57 : List (Raw64.Move × Ticket) := [
  (⟨10,0,0,0,1⟩,⟨1050,[1, 3, 5, 8, 6, 10, 0, 4, 11, 2, 9, 7],[6, 0, 9, 1, 7, 2, 4, 11, 3, 10, 5, 8]⟩)]
def path7_57 : List (Audit64.Path (Codec64.parse key7_57).rows) := [⟨⟨10,by decide⟩,⟨3,by decide⟩,[⟨5,by decide⟩,⟨1,by decide⟩,⟨3,by decide⟩]⟩,
⟨⟨10,by decide⟩,⟨8,by decide⟩,[⟨5,by decide⟩,⟨6,by decide⟩,⟨2,by decide⟩,⟨9,by decide⟩,⟨0,by decide⟩,⟨7,by decide⟩,⟨8,by decide⟩]⟩]
theorem audit7_57 : Quick64.row (Codec64.parse key7_57).rows (cert7_57.map Prod.fst) path7_57 = true := by decide
theorem pass7_57 : test key7_57 keys8 cert7_57 = true := by decide +kernel
theorem row7_57 : ready key7_57 keys8 := bundle _ _ cert7_57 path7_57 audit7_57 pass7_57
def key7_448 : Key := [0, 1, 0, 4, 0, 5, 6, 0, 7, 0, 6, 1, 9, 131, 0, 8, 1, 4, 11, 131, 136, 1, 136, 1, 11, 0, 8, 9, 13, 1, 4, 131, 136, 138]
def cert7_448 : List (Raw64.Move × Ticket) := [
  (⟨8,0,0,0,1⟩,⟨0,[3, 0, 7, 11, 8, 1, 4, 10, 9, 13, 5, 6, 2, 12],[1, 5, 12, 0, 6, 10, 11, 2, 4, 8, 7, 3, 13, 9]⟩)]
def path7_448 : List (Audit64.Path (Codec64.parse key7_448).rows) := [⟨⟨8,by decide⟩,⟨9,by decide⟩,[⟨7,by decide⟩,⟨4,by decide⟩,⟨3,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨9,by decide⟩]⟩,
⟨⟨8,by decide⟩,⟨10,by decide⟩,[⟨0,by decide⟩,⟨2,by decide⟩,⟨5,by decide⟩,⟨11,by decide⟩,⟨4,by decide⟩,⟨7,by decide⟩,⟨10,by decide⟩]⟩]
theorem audit7_448 : Quick64.row (Codec64.parse key7_448).rows (cert7_448.map Prod.fst) path7_448 = true := by decide
theorem pass7_448 : test key7_448 keys8 cert7_448 = true := by decide +kernel
theorem row7_448 : ready key7_448 keys8 := bundle _ _ cert7_448 path7_448 audit7_448 pass7_448
def key7_29 : Key := [0, 0, 0, 1, 4, 0, 6, 0, 5, 1, 8, 1, 8, 136, 1, 9, 136, 137, 1, 9, 136, 137, 138, 0, 4, 1, 5, 14, 136, 137, 138, 139, 1, 6, 14, 136, 137, 138, 139, 141, 0, 4, 5, 6]
def cert7_29 : List (Raw64.Move × Ticket) := [
  (⟨11,0,0,0,1⟩,⟨1738,[6, 7, 3, 1, 14, 2, 0, 12, 10, 13, 11, 4, 5, 8, 9],[6, 3, 5, 2, 11, 12, 0, 1, 13, 14, 8, 10, 7, 9, 4]⟩)]
def path7_29 : List (Audit64.Path (Codec64.parse key7_29).rows) := [⟨⟨11,by decide⟩,⟨3,by decide⟩,[⟨1,by decide⟩,⟨13,by decide⟩,⟨2,by decide⟩,⟨12,by decide⟩,⟨10,by decide⟩,⟨0,by decide⟩,⟨3,by decide⟩]⟩]
theorem audit7_29 : Quick64.row (Codec64.parse key7_29).rows (cert7_29.map Prod.fst) path7_29 = true := by decide
theorem pass7_29 : test key7_29 keys8 cert7_29 = true := by decide +kernel
theorem row7_29 : ready key7_29 keys8 := bundle _ _ cert7_29 path7_29 audit7_29 pass7_29
def key7_321 : Key := [0, 0, 4, 0, 5, 1, 4, 1, 4, 133, 1, 133, 134, 1, 133, 134, 135, 0, 9, 0, 6, 11, 0, 9, 11, 1, 6, 133, 134, 135, 136, 1, 12, 0, 5, 10, 13]
def cert7_321 : List (Raw64.Move × Ticket) := [
  (⟨5,0,0,0,1⟩,⟨1638,[3, 4, 1, 7, 9, 10, 13, 5, 8, 2, 12, 0, 6, 11],[11, 2, 9, 0, 1, 7, 12, 3, 8, 4, 5, 13, 10, 6]⟩)]
def path7_321 : List (Audit64.Path (Codec64.parse key7_321).rows) := [⟨⟨5,by decide⟩,⟨11,by decide⟩,[⟨7,by decide⟩,⟨8,by decide⟩,⟨11,by decide⟩]⟩]
theorem audit7_321 : Quick64.row (Codec64.parse key7_321).rows (cert7_321.map Prod.fst) path7_321 = true := by decide
theorem pass7_321 : test key7_321 keys8 cert7_321 = true := by decide +kernel
theorem row7_321 : ready key7_321 keys8 := bundle _ _ cert7_321 path7_321 audit7_321 pass7_321
def key7_836 : Key := [1, 1, 1, 131, 0, 0, 0, 7, 0, 8, 9, 0, 7, 8, 0, 5, 6, 11, 1, 9, 131, 132, 1, 10, 131, 132, 139, 0, 4, 1, 8, 15, 131, 132, 139, 140, 1, 7, 15, 131, 132, 139, 140, 142]
def cert7_836 : List (Raw64.Move × Ticket) := [
  (⟨12,0,0,0,1⟩,⟨1524,[14, 0, 3, 13, 7, 12, 10, 8, 4, 6, 9, 1, 2, 11, 5],[1, 11, 12, 2, 8, 14, 9, 4, 7, 10, 6, 13, 5, 3, 0]⟩)]
def path7_836 : List (Audit64.Path (Codec64.parse key7_836).rows) := [⟨⟨12,by decide⟩,⟨0,by decide⟩,[⟨4,by decide⟩,⟨6,by decide⟩,⟨5,by decide⟩,⟨3,by decide⟩,⟨13,by decide⟩,⟨11,by decide⟩,⟨0,by decide⟩]⟩]
theorem audit7_836 : Quick64.row (Codec64.parse key7_836).rows (cert7_836.map Prod.fst) path7_836 = true := by decide
theorem pass7_836 : test key7_836 keys8 cert7_836 = true := by decide +kernel
theorem row7_836 : ready key7_836 keys8 := bundle _ _ cert7_836 path7_836 audit7_836 pass7_836
def key7_767 : Key := [1, 0, 4, 1, 5, 130, 1, 5, 130, 132, 1, 130, 132, 133, 1, 130, 132, 133, 134, 1, 130, 132, 133, 134, 135, 0, 9, 0, 10, 11, 0, 8, 0, 7, 13, 0, 6, 13, 14, 0, 4, 11, 12]
def cert7_767 : List (Raw64.Move × Ticket) := [
  (⟨0,0,0,0,1⟩,⟨366,[1, 12, 2, 3, 4, 5, 6, 7, 8, 9, 13, 0, 10, 11],[11, 0, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 1, 10]⟩)]
def path7_767 : List (Audit64.Path (Codec64.parse key7_767).rows) := []
theorem audit7_767 : Quick64.row (Codec64.parse key7_767).rows (cert7_767.map Prod.fst) path7_767 = true := by decide
theorem pass7_767 : test key7_767 keys8 cert7_767 = true := by decide +kernel
theorem row7_767 : ready key7_767 keys8 := bundle _ _ cert7_767 path7_767 audit7_767 pass7_767
end Joined64
