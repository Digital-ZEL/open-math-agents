from pathlib import Path as P
files=sorted(p.stem for p in P('.').glob('RowMeet*.lean'))
assert len(files)==29
out=P('OrderedCases.lean')
s=out.read_text().split('def impossible')[0].split('def listMeet')[0].replace(',Bool.and_true]',',Bool.and_self]')
s+='''
def impossible (m : Nat) := ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack m

theorem join {a b : List Nat} (ha : ∀ m ∈ a, impossible m)
    (hb : ∀ m ∈ b, impossible m) : ∀ m ∈ a ++ b, impossible m := by
  intro m hm
  exact (List.mem_append.mp hm).elim (ha m) (hb m)

theorem viaMeet {xs : List Nat}
    (h : xs.all (fun m => OrderedMeet.reject 0 7 36 12 (unpack m)) = true) :
    ∀ m ∈ xs, impossible m :=
  fun m hm => OrderedMeet.exclude 0 rfl 12 _ (List.all_eq_true.mp h m hm)

'''
s+='def listMeet := '+' ++ '.join(m+'.masks' for m in files)+'\n'
terms=[m+'.checked' if 'import DeepRows' in P(m+'.lean').read_text() else '(viaMeet '+m+'.checked)' for m in files]
t=terms[0]
for x in terms[1:]:t='(join '+t+'\n    '+x+')'
s+='theorem okMeet : ∀ m ∈ listMeet, impossible m :=\n  '+t+'\n'
s+='def corners'+out.read_text().split('def corners')[1].replace('exact OrderedMeet.exclude 0 rfl 12 _ (List.all_eq_true.mp okMeet m h)','exact okMeet m h')
out.write_text(s)
