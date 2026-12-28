import Routed14
import ExtraTable
/-! Package the old and new general-cut tables with the two finite representative tests. -/
namespace BothLists
theorem remaining {D : BaseCut.Matrix 14 → Prop} {E : BaseCut.Matrix 13 → Prop}
    (covers : Routed14.Covers D) (checked : Routed14.Checked Core14.Extra.table D)
    (covers13 : Routed13.Covers E) (checked13 : Routed13.Checked E)
    (r : CutSeven27.Regular) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  Routed14.remaining Core14.Extra.table_ok covers checked covers13 checked13 r
end BothLists
