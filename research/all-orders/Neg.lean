import Case5
namespace NumberCube.Sparse
def broken : Data := { data5 with w := fun i => data5.w i + if i = 0 then 1 else 0 }
def reused : Data := { data5 with right := data5.left }
example : check 5 37 broken 7 = false := by decide +kernel
example : check 5 37 reused 7 = false := by decide +kernel
example : check 5 37 data5 6 = false := by decide +kernel
example : check 5 37 data5 7 = true := by decide +kernel
end NumberCube.Sparse
