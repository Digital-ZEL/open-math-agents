import HalfFifteen
import OddSeed

namespace NumberCube.SignedCore
open Geometry Half Sparse

private def row (data i : ℕ) : Row :=
  let f := field 7 data
  ⟨f (6*i), f (6*i+1), f (6*i+2), f (6*i+3), f (6*i+4), f (6*i+5)⟩

private def checkRow (q data ptr : ℕ) (t : ℤ) (x : ℕ) : Bool :=
  let j := field 3 ptr x
  decide (j < q) && (Half.marks t (row data j)).contains (x:ℤ)

private lemma certified (q : ℕ) (t : ℤ) (data ptr : ℕ)
    (ok : allBelow 7 (12*q) (checkRow q data ptr t) = true) : Covers q t := by
  refine ⟨fun i => row data i.val, ?_⟩
  intro x hx hu
  have h := allBelow_ok ok x.toNat (by omega)
  simp only [checkRow,Bool.and_eq_true,decide_eq_true_eq,List.contains_iff_mem,
    Int.toNat_of_nonneg hx] at h
  exact ⟨⟨_,h.1⟩,h.2⟩

/-- A positive interval ending at m that fits on p hexagons. -/
def Strip (m p : ℕ) : Prop := 0 < p ∧ 12*p ≤ m ∧ Covers p ((m:ℤ)-12*p+1)

set_option maxHeartbeats 5000000 in
theorem positiveStrip (m : ℕ) (h : (24 ≤ m ∧ m ≤ 29) ∨ (36 ≤ m ∧ m ≤ 44) ∨ 48 ≤ m) :
    ∃ p, Strip m p := by
  by_cases large : 75 ≤ m
  · let p := m/15+1
    refine ⟨p,by unfold p; omega,by unfold p; omega,?_⟩
    apply labelings15 p _ <;> unfold p <;> omega
  rcases h with ⟨h,h'⟩|⟨h,h'⟩|h <;> interval_cases m
  · exact ⟨2,by decide,by decide,certified 2 1 0x610091041c6801e14609 0x1208000241241248 (by decide +kernel)⟩
  · exact ⟨2,by decide,by decide,certified 2 2 0xa3040b14087800804683 0x248200041249008040 (by decide +kernel)⟩
  · exact ⟨2,by decide,by decide,certified 2 3 0x1a1411106004090e10581 0x248009008040048241 (by decide +kernel)⟩
  · exact ⟨2,by decide,by decide,certified 2 4 0x1018085061c7841200802 0x240041241248208 (by decide +kernel)⟩
  · exact ⟨2,by decide,by decide,certified 2 5 0xa20502002c08d080c309 0x208049000241208041 (by decide +kernel)⟩
  · exact ⟨2,by decide,by decide,certified 2 6 0x12084010e18184003028b 0x8209240009240048 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 1 0x98d1614786082401c0248c023e0c407 0x10049090291450450448091009 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 2 0x5100424593181041700048872a18d85 0xa402008282442251491001289 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 3 0x50238048040c641871230d801620905 0x5220200940a212409088242290 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 4 0x108183c09b0a2820d0c643802c0c491 0x25240040a20a24048a042049090 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 5 0x8a0e5048b1e101852618412007010e 0x82048051082212209490449210 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 6 0x30f0e5040c262801104147010858189 0x29004248a20220940a042488041 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 7 0x608202c503026010e081c4930018885 0x89402409282042242482201448 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 8 0x1140630312101408d084448a202c007 0xa48a08844a08804a001089488 (by decide +kernel)⟩
  · exact ⟨3,by decide,by decide,certified 3 9 0x585024438c14404821a0018e0c20212 0x25200241104121140a448410051 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 1 0xc9441e0a881201c48504182cf8d38240930640019 0x4cb25b65b4d22d100104008048928b4da080 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 2 0x2a411c0e787061221205363401d0848194186850b 0x29b45861a21b2cb2010904502880126910d9 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 3 0x3c10805260d08814685863838e821a051893e1c600 0x4a08241b0510c969b61264b04848209b648 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 4 0x628813047449818684221a6c01202710070818585 0x4890826936882d929a24065b00a0d20006c9 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 5 0x1a54590301d086241448818781a208391812808500 0x29a24065b05325201b298483059612691200 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 6 0x1c4c58f2e10d8c1a704073c049021214e834418500 0x41308a60b01b44244b6116486d260a40b048 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 7 0x1c2898d2e0cd8c1650888380838124011061214e84 0x8268068b21a68144b6026512da4c2200649 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 8 0x1c2498d3014808243cb84147438b0c0cf014208600 0x29901301b48260a64b40868a4d825a25a200 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 9 0x1a4840c2e107910e38b03125411f0c04e0a3014580 0x530532036912984c06882d149b00b443448 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 10 0x164840a2c0c6910e30a823e14d01201898f2800209 0x2404ca60b6912132530d00d10126c3448688 (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 11 0x184030b280470f0a349802a08b040624d07362088a 0x4ca60825b49301324b4434936080d125a (by decide +kernel)⟩
  · exact ⟨4,by decide,by decide,certified 4 12 0x100c494006c907263c20e2a302900c2888b045808d 0x68a21869004b48960360b48148105b44a603 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 1 0xf19142d50052343a818099011c493860a0ca261068b9b224ce84 0x29471a08328391b44421190006111908269b9096882d4 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 2 0x178a3e591080a0180618085a41e8c1982a4899e1a5c08e3410d99 0x9238122d384c80a25250085000230b24340b51c6d84c3 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 3 0x68818a039922809a50c985a7124052b4814704360d6813408780 0x6d28d35006c14644d984b01222484861a0644948c9200 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 4 0x4261e9c2a520802170e8431a2a581a3182c52912acc021c04680 0x32125b52451328b9224db61028869000380124c6a3400 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 5 0x5a71c9841f2619487220d18a1280605483ce044404aa12008680 0x12181b8918942599094428d961a0806183028946d1608 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 6 0x88f3048e064a10a052e0d489168460746412021c0558a4e20680 0x4a0844846e10541192d36e409464b12184241051b648 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 7 0x8181a44d85062ca17049051f1c844aa1e88016028d408081c606 0x4890828d28dc2888e325344c80465b0242a06900206c9 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 8 0x79a1a48f0822646143a1d4862c145091c941aa08415813008580 0x29c4480e191b05384a403919518483119863094691200 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 9 0x8181a44e85245c613381110e1e8c4884a04b021419203541c580 0x4138114e030381b88848972308c6486e44a3052063048 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 10 0x80c303ce84242cb91380d10e1a64a8946084012c015071419205 0x827100e230b81a7102897230146512dc894611004649 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 11 0x80b303cf062428b913a14a092c4ce04189040d0e0d2815208700 0x29c20270091b4827014e131a04468a4dc8098d131a200 (by decide +kernel)⟩
  · exact ⟨5,by decide,by decide,certified 5 12 0x7971438e85225849038109951048d8316681270e0518c3c18680 0x5380a70812369129c09c0234418d149b90031a223448 (by decide +kernel)⟩
  · exact ⟨6,by decide,by decide,certified 6 1 0x328cb185040da22a6938f3a84a1c4c399925a35013487d28c225c085040c009 0x48972a72956c8da45ca9394d8c9b1a25b92d36348d8d1000000000 (by decide +kernel)⟩
  · exact ⟨6,by decide,by decide,certified 6 2 0x3484a194c38e20266d28d3c7c91d483138f50448175a5571644600880010182 0x24972a729452b646dca4b95256346c6dc96944d8d2563000000000 (by decide +kernel)⟩
  · exact ⟨6,by decide,by decide,certified 6 3 0xed080a56557112c680800cec18d12c07ad0484e054e6d412403160b2838c08 0xa4bb1a54b61d04d8a3310b01282011b2a318528665419158ad46a4 (by decide +kernel)⟩

private def read (v : Row) (i : ℕ) : ℤ :=
  match i%6 with
  | 0 => v.a
  | 1 => v.b
  | 2 => v.c
  | 3 => v.d
  | 4 => v.e
  | _ => v.f

private lemma convertRow (v : Row) (t x : ℤ) (h : x ∈ Half.marks t v) :
    ∃ u : ℕ, u < 6 ∧ (t+read v u = t+x ∨
      (t+read v u)+(t+read v ((u+1)%6)) = t+x) := by
  simp only [Half.marks,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨0,by decide,Or.inl rfl⟩
  · exact ⟨1,by decide,Or.inl rfl⟩
  · exact ⟨2,by decide,Or.inl rfl⟩
  · exact ⟨3,by decide,Or.inl rfl⟩
  · exact ⟨4,by decide,Or.inl rfl⟩
  · exact ⟨5,by decide,Or.inl rfl⟩
  · refine ⟨0,by decide,Or.inr ?_⟩; norm_num [read]; ring
  · refine ⟨1,by decide,Or.inr ?_⟩; norm_num [read]; ring
  · refine ⟨2,by decide,Or.inr ?_⟩; norm_num [read]; ring
  · refine ⟨3,by decide,Or.inr ?_⟩; norm_num [read]; ring
  · refine ⟨4,by decide,Or.inr ?_⟩; norm_num [read]; ring
  · refine ⟨5,by decide,Or.inr ?_⟩; norm_num [read]; ring

/-- Append the strip with all signs reversed. Each step uses exactly p more hexagons. -/
theorem stripRange (j q m p : ℕ) (strip : Strip m p)
    (core : Labeled j q (m-12*p)) : Labeled j (q+p) m := by
  obtain ⟨_,size,rows,hr⟩ := strip
  obtain ⟨w,hw⟩ := core
  let t := (m:ℤ)-12*p+1
  let offset := 37+12*j+6*q
  let a : ℕ → ℤ := fun i =>
    if h : i/6 < p then -(t+read (rows ⟨i/6,h⟩) (i%6)) else 0
  let f : ℕ → ℤ := fun i => if i < offset then w i else a (i-offset)
  have high (i : Fin p) (u : ℕ) (hu : u < 6) :
      f (37+12*j+(6*(q+i.val)+u)) = -(t+read (rows i) u) := by
    have e : 37+12*j+(6*(q+i.val)+u) = offset+(6*i.val+u) := by unfold offset; omega
    simp only [e,f, if_neg (show ¬offset+(6*i.val+u) < offset by omega), Nat.add_sub_cancel_left,
      a, show (6*i.val+u)/6 = i.val by omega, show (6*i.val+u)%6 = u by omega, dif_pos i.isLt]
  refine ⟨f,?_⟩
  intro x lo hi nz
  by_cases mid : -((m-12*p:ℕ):ℤ) ≤ x
  · obtain ⟨i,hi',hs⟩ := hw x mid (by omega) nz
    have e : cycleStep j i < offset := by
      unfold offset cycleStep
      split_ifs <;> omega
    refine ⟨i,by omega,?_⟩
    simpa only [f,if_pos (show i < offset from hi'), if_pos e] using hs
  obtain ⟨i,h⟩ := hr (-x-t) (by unfold t; omega) (by unfold t; omega)
  obtain ⟨u,hu,hit⟩ := convertRow _ _ _ h
  refine ⟨37+12*j+(6*(q+i.val)+u),by omega,?_⟩
  rw [long_next _ _ _ hu, high _ _ hu, high _ _ (by omega)]
  change t+read (rows i) u = t+(-x-t) ∨
    (t+read (rows i) u)+(t+read (rows i) ((u+1)%6)) = t+(-x-t) at hit
  omega

end NumberCube.SignedCore
