import AlderMasks
import PineUnion
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace AlderUnion
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := PineUnion.masks ++ AlderMasks.masks
def excluded := masks.map Joint.unpack
def pick (x : Nat) : Bool := (if x < 11261241075179915 then (if x < 4508023611725899 then (if x < 4504734577132619 then (if x < 2282590451275851 then (if x < 2254037508557195 then decide (x = 1135797735131275) else (if x < 2274340951361611 then decide (x = 2254037508557195) else decide (x = 2274340951361611))) else (if x < 2282594746243147 then decide (x = 2282590451275851) else (if x < 4504184821318731 then decide (x = 2282594746243147) else decide (x = 4504184821318731)))) else (if x < 4505839465432139 then (if x < 4505284332684363 then decide (x = 4504734577132619) else (if x < 4505820276529227 then decide (x = 4505284332684363) else decide (x = 4505820276529227))) else (if x < 4508019299784779 then decide (x = 4505839465432139) else (if x < 4508023586363467 then decide (x = 4508019299784779) else decide (x = 4508023586363467))))) else (if x < 4510216100055115 then (if x < 4508582867567691 then (if x < 4508033112015947 then decide (x = 4508023611725899) else (if x < 4508040657568843 then decide (x = 4508033112015947) else decide (x = 4508040657568843))) else (if x < 4509107998492747 then decide (x = 4508582867567691) else (if x < 4510215026313291 then decide (x = 4509107998492747) else decide (x = 4510215026313291)))) else (if x < 10142996922763403 then (if x < 4516802407241803 then decide (x = 4510216100055115) else (if x < 7882401023920523 then decide (x = 4516802407241803) else decide (x = 7882401023920523))) else (if x < 10144096434391179 then decide (x = 10142996922763403) else (if x < 11261241058265483 then decide (x = 10144096434391179) else decide (x = 11261241058265483)))))) else (if x < 24789591382886475 then (if x < 20276096226367563 then (if x < 13515205536516491 then (if x < 11289793992398923 then decide (x = 11261241075179915) else (if x < 13515201240508811 then decide (x = 11289793992398923) else decide (x = 13515201240508811))) else (if x < 13515205669623883 then decide (x = 13515205536516491) else (if x < 13532797721450571 then decide (x = 13515205669623883) else decide (x = 13532797721450571)))) else (if x < 22522439149885515 then (if x < 22520235831662667 then decide (x = 20276096226367563) else (if x < 22522434854918219 then decide (x = 22520235831662667) else decide (x = 22522434854918219))) else (if x < 22522447739820107 then decide (x = 22522439149885515) else (if x < 22522447790151755 then decide (x = 22522447739820107) else decide (x = 22522447790151755))))) else (if x < 31529612626429003 then (if x < 31529604095215691 then (if x < 31529604036495435 then decide (x = 24789591382886475) else (if x < 31529604045998155 then decide (x = 31529604036495435) else decide (x = 31529604045998155))) else (if x < 31529604095281227 then decide (x = 31529604095215691) else (if x < 31529612622234699 then decide (x = 31529604095281227) else decide (x = 31529612622234699)))) else (if x < 31529612651796555 then (if x < 31529612626434123 then decide (x = 31529612626429003) else (if x < 31529612634822731 then decide (x = 31529612626434123) else decide (x = 31529612634822731))) else (if x < 31529612685154379 then decide (x = 31529612651796555) else (if x < 31529612685350987 then decide (x = 31529612685154379) else decide (x = 31529612685350987)))))))

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map Joint.unpack PineUnion.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : PineUnion.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : AlderMasks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    AlderMasks.masks.length = 48 ∧ excluded.length = 3935 ∧ excluded.Nodup ∧
    (∀ P ∈ excluded, ¬ ∃ H : BaseCut.Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [excluded,List.length_map]; decide +kernel,?_,?_⟩
  · exact Joint.distinct unique (by decide +kernel)
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact PineUnion.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact AlderMasks.reject v fresh
end AlderUnion
