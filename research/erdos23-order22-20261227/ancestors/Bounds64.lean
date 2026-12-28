import Census79
/-! Linear checks within blocks. Numeric intervals separate the blocks and
a parent predicate separates new records from the earlier census. -/
namespace Bounds64
abbrev Rows := List (Nat × Core13.Row)
def prior (m : Nat) : Bool :=
  let x := m % 73786976294838206464
  (if x < 15299592430039794763 then (if x < 6067775316062307403 then (if x < 1156301282684732491 then (if x < 303169992051328075 then (if x < 302052888203953227 then (if x < 302035299239134283 then decide (x = 293591046716589131) else decide (x = 302035299239134283)) else (if x < 303167793028072523 then decide (x = 302052888203953227) else decide (x = 303167793028072523))) else (if x < 589433893820597323 then (if x < 505460759067657291 then decide (x = 303169992051328075) else decide (x = 505460759067657291)) else (if x < 590564191742395467 then decide (x = 589433893820597323) else (if x < 1081921511371080779 then decide (x = 590564191742395467) else decide (x = 1081921511371080779))))) else (if x < 4923860736873006155 then (if x < 4914836219269416011 then (if x < 4041147791996027979 then decide (x = 1156301282684732491) else decide (x = 4041147791996027979)) else (if x < 4914853810381718603 then decide (x = 4914836219269416011) else (if x < 4914853811455460427 then decide (x = 4914853810381718603) else decide (x = 4914853811455460427)))) else (if x < 6053703766250030155 then (if x < 5485546251921851467 then decide (x = 4923860736873006155) else decide (x = 5485546251921851467)) else (if x < 6062710965504771147 then decide (x = 6053703766250030155) else (if x < 6067757723876262987 then decide (x = 6062710965504771147) else decide (x = 6067757723876262987)))))) else (if x < 13260033816577639499 then (if x < 9526522240884474955 then (if x < 9395214857953805387 then (if x < 6072831750416177227 then decide (x = 6067775316062307403) else decide (x = 6072831750416177227)) else (if x < 9516400133617943627 then decide (x = 9395214857953805387) else (if x < 9517534829651362891 then decide (x = 9516400133617943627) else decide (x = 9517534829651362891)))) else (if x < 10674966530989425739 then (if x < 9526531036977497163 then decide (x = 9526522240884474955) else decide (x = 9526531036977497163)) else (if x < 10679461334489695307 then decide (x = 10674966530989425739) else (if x < 10967674118455362635 then decide (x = 10679461334489695307) else decide (x = 10967674118455362635))))) else (if x < 14147231680691635275 then (if x < 14124160895534171211 then (if x < 13282541645305676875 then decide (x = 13260033816577639499) else decide (x = 13282541645305676875)) else (if x < 14124163094557426763 then decide (x = 14124160895534171211) else (if x < 14147213951066637387 then decide (x = 14124163094557426763) else decide (x = 14147213951066637387)))) else (if x < 15286080803336291403 then (if x < 14413226909130228811 then decide (x = 14147231680691635275) else decide (x = 14413226909130228811)) else (if x < 15286083002359546955 then decide (x = 15286080803336291403) else (if x < 15299590231016539211 then decide (x = 15286083002359546955) else decide (x = 15299590231016539211))))))) else (if x < 39790731524835837003 then (if x < 22510257717293548619 then (if x < 19331420341615494219 then (if x < 15588384654486340683 then (if x < 15574734217627501643 then decide (x = 15299592430039794763) else decide (x = 15574734217627501643)) else (if x < 17880717138638341195 then decide (x = 15588384654486340683) else (if x < 18754959589312070731 then decide (x = 17880717138638341195) else decide (x = 18754959589312070731)))) else (if x < 19909571043290809419 then (if x < 19334817696163759179 then decide (x = 19331420341615494219) else decide (x = 19334817696163759179)) else (if x < 21048436252718859339 then decide (x = 19909571043290809419) else (if x < 22195710804134757451 then decide (x = 21048436252718859339) else decide (x = 22195710804134757451))))) else (if x < 31435970242228028491 then (if x < 24500867579563672651 then (if x < 23806452184060724299 then decide (x = 22510257717293548619) else decide (x = 23806452184060724299)) else (if x < 29419483506958959691 then decide (x = 24500867579563672651) else (if x < 30841004713557656651 then decide (x = 29419483506958959691) else decide (x = 30841004713557656651)))) else (if x < 34040176447583093835 then (if x < 32887254942976246859 then decide (x = 31435970242228028491) else decide (x = 32887254942976246859)) else (if x < 37475879125934081099 then decide (x = 34040176447583093835) else (if x < 37493893250639397963 then decide (x = 37475879125934081099) else decide (x = 37493893250639397963)))))) else (if x < 49005096362435871819 then (if x < 42379034399340954699 then (if x < 40929006478535623755 then (if x < 39921386356255786059 then decide (x = 39790731524835837003) else decide (x = 39921386356255786059)) else (if x < 40933510048098223179 then decide (x = 40929006478535623755) else (if x < 42092077531526005835 then decide (x = 40933510048098223179) else decide (x = 42092077531526005835)))) else (if x < 45549708453102421067 then (if x < 42380158100224541771 then decide (x = 42379034399340954699) else decide (x = 42380158100224541771)) else (if x < 47274877929064957003 then decide (x = 45549708453102421067) else (if x < 47853302990573353035 then decide (x = 47274877929064957003) else decide (x = 47853302990573353035))))) else (if x < 52458229177683739723 then (if x < 49869080782988051531 then (if x < 49580994164819952715 then decide (x = 49005096362435871819) else decide (x = 49580994164819952715)) else (if x < 50156898564172088395 then decide (x = 49869080782988051531) else (if x < 50156899663717270603 then decide (x = 50156898564172088395) else decide (x = 50156899663717270603)))) else (if x < 56782159673689146443 then (if x < 52458231376705946699 then decide (x = 52458229177683739723) else decide (x = 52458231376705946699)) else (if x < 57935644128249414731 then decide (x = 56782159673689146443) else (if x < 57936066340714480715 then decide (x = 57935644128249414731) else decide (x = 57936066340714480715))))))))

structure Good (xs : Rows) (lo hi n : Nat) : Prop where
  size : xs.length = n
  checked : xs.all Aligned.valid = true
  unique : (xs.map Prod.fst).Nodup
  limits : ∀ x ∈ xs.map Prod.fst, lo ≤ x ∧ x < hi ∧ prior x = false

variable {xs ys : Rows} {lo hi mid n k : Nat}
theorem block (h : xs.length = n) (ok : xs.all Aligned.valid = true)
    (inc : Census79.increasing lo (xs.map Prod.fst) = true)
    (fresh : (xs.map Prod.fst).all (fun x => decide (x < hi) && !prior x) = true) :
    Good xs lo hi n := by
  obtain ⟨lower,nd⟩ := Census79.ordered inc
  refine ⟨h,ok,nd,fun x hx => ⟨lower x hx,?_⟩⟩
  have pass := List.all_eq_true.mp fresh x hx
  simpa using pass

theorem join (left : Good xs lo mid n) (right : Good ys mid hi k)
    (a : lo ≤ mid) (b : mid ≤ hi) : Good (xs ++ ys) lo hi (n+k) := by
  constructor
  · rw [List.length_append,left.size,right.size]
  · rw [List.all_append,left.checked,right.checked]; rfl
  · rw [List.map_append]
    refine List.nodup_append.mpr ⟨left.unique,right.unique,fun x hx y hy => ?_⟩
    exact Nat.ne_of_lt (Nat.lt_of_lt_of_le (left.limits x hx).2.1 (right.limits y hy).1)
  · rw [List.map_append]
    intro x hx
    rcases List.mem_append.mp hx with h|h
    · obtain ⟨l,u,f⟩ := left.limits x h
      exact ⟨l,Nat.lt_of_lt_of_le u b,f⟩
    obtain ⟨l,u,f⟩ := right.limits x h
    exact ⟨Nat.le_trans a l,u,f⟩

set_option maxRecDepth 32000
set_option maxHeartbeats 30000000
theorem earlier : (Census79.rows.map Prod.fst).all prior = true := by decide +kernel

theorem combine (g : Good xs lo hi n) (other : ys.length = 3045 ∧ (ys.map Prod.fst).Nodup ∧ ys.all Aligned.valid = true) (past : (ys.map Prod.fst).all prior = true) :
    (xs ++ ys).length = n+3045 ∧
    ((xs ++ ys).map Prod.fst).Nodup ∧
    (xs ++ ys).all Aligned.valid = true := by
  obtain ⟨len,nd,valid⟩ := other
  rw [List.length_append,g.size,len,List.map_append,List.all_append,g.checked,valid]
  refine ⟨rfl,List.nodup_append.mpr ⟨g.unique,nd,?_⟩,rfl⟩
  intro x hx y hy eq
  subst y
  have h := List.all_eq_true.mp past x hy
  rw [(g.limits x hx).2.2] at h
  contradiction
end Bounds64
