import RootLive0
set_option maxHeartbeats 900000000
open RootLive0
def kept : List Nat := [14103439438971979,590564191742395467,1167024944045818955,38060513091464922187]
example : LiveBranch.check 11 14103439438971979 kept.tail moves = false := by decide +kernel
example : LiveBranch.check 11 14103439438971979 kept moves.tail = false := by decide +kernel
example : LiveBranch.check 11 14103439438971979 kept ((48,[])::moves.tail) = false := by decide +kernel
