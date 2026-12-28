import TopSmallTable
import Cap28Table
import DenseTopTable
import HighDegreeTable

/-! Total number and Boolean validity of the additional packed witnesses.
The counts are lengths of lists. This theorem does not count isomorphism classes
or assert that a graph enumeration is complete. -/
namespace NewRows

theorem certified :
    Core13.TopSmall.table.length + Core14.Cap28.table.length +
        Core14.DenseTop.table.length + Core14.HighDegree.table.length = 79296 ∧
    Core13.TopSmall.table.all Quick13.good = true ∧
    Core14.Cap28.table.all Quick14.good = true ∧
    Core14.DenseTop.table.all Quick14.good = true ∧
    Core14.HighDegree.table.all Quick14.good = true := by
  refine ⟨?_, Core13.TopSmall.table_ok, Core14.Cap28.table_ok,
    Core14.DenseTop.table_ok, Core14.HighDegree.table_ok⟩
  rw [Core13.TopSmall.count, Core14.Cap28.count, Core14.DenseTop.count, Core14.HighDegree.count]
end NewRows
