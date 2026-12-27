import Levin
import OddChain
import FourTerms
example : ¬ (1 < Levin.gap 7) := by norm_num [Levin.gap,Levin.d6,Levin.d7]
example : ¬ FourTerms.rule 2 2 1 4 := by unfold FourTerms.rule FourTerms.leastPair; decide
example : ¬ OddChain.Path 5 [4,2] := by
  rw [OddChain.classify]
  simp [OddChain.allowed]
