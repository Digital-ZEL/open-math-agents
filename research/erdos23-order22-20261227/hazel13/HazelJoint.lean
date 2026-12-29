import DuoSeven
/-! These additional budget rejections overlap the earlier intersection scan. -/
namespace HazelJoint
open PrefixTree DuoSeven
set_option maxHeartbeats 1200000000
set_option maxRecDepth 200000
def overlap : List Nat := [18454625923895461963,18461381874166073419,55341364719187462219,55341364720261204043,55341364722417141835,55341369117233973323,55341369118307715147,55342495017140815947,55342495018214557771,55343610471687194699,55344742418907990091,55344742419981731915,55344742422137669707,55344746818028243019,55344749023552669771,55344749023552735307,55344762211191031883,55344762217633482827,55344762217692203083,55344762217692268619,55344762226282137675,55344762226282203211,55344762226350229579,55345862271500879947,55349250417655613515,55349252623180040267,55349521171316017227,55350365596246149195,55350365871124056139,55351493427818727499,55351493427827181643,55353744121678334027,55353745221189961803,55353745227632412747,55353747426655668299,55353747426714388555,55353747426714454091,55353747435305306187,55353747435371370571]
def both (m : Nat) : Bool :=
  let E := unpack m
  Duo.reject 0 7 36 12 E (pick E) && Crown.reject 0 7 36 12 E
def part0 : List Nat := [18454625923895461963,18461381874166073419,55341364719187462219]
theorem ok0 : part0.all both = true := by decide +kernel
def part3 : List Nat := [55341364720261204043,55341364722417141835,55341369117233973323]
theorem ok3 : part3.all both = true := by decide +kernel
def part6 : List Nat := [55341369118307715147,55342495017140815947,55342495018214557771]
theorem ok6 : part6.all both = true := by decide +kernel
def part9 : List Nat := [55343610471687194699,55344742418907990091,55344742419981731915]
theorem ok9 : part9.all both = true := by decide +kernel
def part12 : List Nat := [55344742422137669707,55344746818028243019,55344749023552669771]
theorem ok12 : part12.all both = true := by decide +kernel
def part15 : List Nat := [55344749023552735307,55344762211191031883,55344762217633482827]
theorem ok15 : part15.all both = true := by decide +kernel
def part18 : List Nat := [55344762217692203083,55344762217692268619,55344762226282137675]
theorem ok18 : part18.all both = true := by decide +kernel
def part21 : List Nat := [55344762226282203211,55344762226350229579,55345862271500879947]
theorem ok21 : part21.all both = true := by decide +kernel
def part24 : List Nat := [55349250417655613515,55349252623180040267,55349521171316017227]
theorem ok24 : part24.all both = true := by decide +kernel
def part27 : List Nat := [55350365596246149195,55350365871124056139,55351493427818727499]
theorem ok27 : part27.all both = true := by decide +kernel
def part30 : List Nat := [55351493427827181643,55353744121678334027,55353745221189961803]
theorem ok30 : part30.all both = true := by decide +kernel
def part33 : List Nat := [55353745227632412747,55353747426655668299,55353747426714388555]
theorem ok33 : part33.all both = true := by decide +kernel
def part36 : List Nat := [55353747426714454091,55353747435305306187,55353747435371370571]
theorem ok36 : part36.all both = true := by decide +kernel
theorem checked : overlap.all both = true := by
  change (part0 ++ part3 ++ part6 ++ part9 ++ part12 ++ part15 ++ part18 ++ part21 ++ part24 ++ part27 ++ part30 ++ part33 ++ part36).all both = true
  simp only [List.all_append,ok0,ok3,ok6,ok9,ok12,ok15,ok18,ok21,ok24,ok27,ok30,ok33,ok36,Bool.and_self]

theorem positions : ∀ k : Fin 66, ∃ i j : Fin 14, i.val < 12 ∧ j < i ∧
    i.val*(i.val-1)/2+j.val = k.val := by decide +kernel

theorem inject {x y : Nat} (a : x < 2^66) (b : y < 2^66)
    (e : unpack x = unpack y) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro k
  by_cases h : k < 66
  · obtain ⟨i,j,u,v,w⟩ := positions ⟨k,h⟩
    change i.val*(i.val-1)/2+j.val = k at w
    have mem : (i,j) ∈ unpack x ↔ (i,j) ∈ unpack y := by rw [e]
    simpa [unpack,u,v,w] using mem
  · have le : (2:Nat)^66 ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_eq_false_of_lt (a.trans_le le),Nat.testBit_eq_false_of_lt (b.trans_le le)]
theorem distinct {xs : List Nat} (nd : xs.Nodup)
    (bound : xs.all (fun m => decide (m < 2^66)) = true) :
    (xs.map unpack).Nodup := by
  apply List.Nodup.map_on _ nd
  intro x hx y hy
  exact inject (of_decide_eq_true (List.all_eq_true.mp bound x hx))
    (of_decide_eq_true (List.all_eq_true.mp bound y hy))

def combined := (DuoSeven.masks ++ overlap).map unpack
theorem exclusions :
    overlap.length = 39 ∧ combined.length = 46 ∧ combined.Nodup ∧
    ∀ E ∈ combined, ¬ ∃ H : BaseCut.Matrix 14,
      RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 12 = E := by
  refine ⟨rfl,rfl,distinct (by decide +kernel) (by decide +kernel),?_⟩
  intro E he
  rw [combined,List.map_append] at he
  rcases List.mem_append.mp he with old|fresh
  · exact DuoSeven.exclusions.2.2 E old
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp fresh
  have ok := List.all_eq_true.mp checked m hm
  exact Duo.exclude 0 rfl 12 _ (pick _) (Bool.and_eq_true_iff.mp ok).1
end HazelJoint
