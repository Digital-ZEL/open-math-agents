import Joined64
import Chunk064
import Chunk164
import Chunk264
import Chunk364
import Chunk464
import Chunk564
namespace Joined64
open Bundle64 Link64
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000
theorem step4 (k : Key) (mem : k ∈ keys4) : ready k keys5 := by
  change k ∈ [key4_0,key4_1,key4_2,key4_3,key4_4,key4_5,key4_6,key4_7,key4_8,key4_9,key4_10,key4_11,key4_12,key4_13,key4_14,key4_15,key4_16,key4_17,key4_18,key4_19,key4_20,key4_21,key4_22,key4_23,key4_24,key4_25,key4_26,key4_27,key4_28,key4_29,key4_30,key4_31,key4_32,key4_33,key4_34,key4_35,key4_36,key4_37,key4_38,key4_39,key4_40,key4_41,key4_42,key4_43,key4_44,key4_45,key4_46,key4_47,key4_48,key4_49,key4_50,key4_51] at mem
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_0
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_1
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_2
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_3
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_4
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_5
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_6
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_7
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_8
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_9
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_10
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_11
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_12
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_13
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_14
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_15
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_16
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_17
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_18
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_19
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_20
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_21
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_22
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_23
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_24
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_25
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_26
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_27
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_28
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_29
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_30
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_31
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_32
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_33
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_34
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_35
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_36
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_37
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_38
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_39
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_40
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_41
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_42
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_43
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_44
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_45
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_46
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_47
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_48
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_49
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_50
  rcases List.mem_cons.mp mem with h|mem
  · rw [h]; exact row4_51
  contradiction
end Joined64
