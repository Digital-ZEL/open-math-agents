import Range64_00
import Range64_01
import Range64_02
import Range64_03
import Range64_04
import Range64_05
import Range64_06
import Range64_07
import Range64_08
import Range64_09
import Range64_10
import Range64_11
import Range64_12
import Range64_13
import Range64_14
import Range64_15
import Range64_16
import Range64_17
import Range64_18
import Range64_19
import Range64_20
import Range64_21
import Range64_22
import Range64_23
import Range64_24
import Range64_25
import Range64_26
import Range64_27
/-! All new entries plus the previously checked 3,045. -/
namespace Mass64
set_option maxRecDepth 12000
set_option maxHeartbeats 9000000
def additional := ((((Range64_00.rows ++ (Range64_01.rows ++ Range64_02.rows)) ++ ((Range64_03.rows ++ Range64_04.rows) ++ (Range64_05.rows ++ Range64_06.rows))) ++ ((Range64_07.rows ++ (Range64_08.rows ++ Range64_09.rows)) ++ ((Range64_10.rows ++ Range64_11.rows) ++ (Range64_12.rows ++ Range64_13.rows)))) ++ (((Range64_14.rows ++ (Range64_15.rows ++ Range64_16.rows)) ++ ((Range64_17.rows ++ Range64_18.rows) ++ (Range64_19.rows ++ Range64_20.rows))) ++ ((Range64_21.rows ++ (Range64_22.rows ++ Range64_23.rows)) ++ ((Range64_24.rows ++ Range64_25.rows) ++ (Range64_26.rows ++ Range64_27.rows)))))
theorem checked : Bounds64.Good additional 293064992556107 302231454903657293676544 63027 :=
  (Bounds64.join (Bounds64.join (Bounds64.join (Bounds64.join Range64_00.checked (Bounds64.join Range64_01.checked Range64_02.checked (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_03.checked Range64_04.checked (by decide) (by decide)) (Bounds64.join Range64_05.checked Range64_06.checked (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_07.checked (Bounds64.join Range64_08.checked Range64_09.checked (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_10.checked Range64_11.checked (by decide) (by decide)) (Bounds64.join Range64_12.checked Range64_13.checked (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join (Bounds64.join Range64_14.checked (Bounds64.join Range64_15.checked Range64_16.checked (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_17.checked Range64_18.checked (by decide) (by decide)) (Bounds64.join Range64_19.checked Range64_20.checked (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_21.checked (Bounds64.join Range64_22.checked Range64_23.checked (by decide) (by decide)) (by decide) (by decide)) (Bounds64.join (Bounds64.join Range64_24.checked Range64_25.checked (by decide) (by decide)) (Bounds64.join Range64_26.checked Range64_27.checked (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

def rows := additional ++ Census79.rows
theorem verified : rows.length = 66072 ∧ (rows.map Prod.fst).Nodup ∧
    rows.all Aligned.valid = true :=
  Bounds64.combine checked Census79.verified Bounds64.earlier
end Mass64
