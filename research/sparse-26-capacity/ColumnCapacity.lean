import Std

/- Capacity bounds for any number of slots. The graph counts and
   enumeration are external hypotheses. -/
namespace ColumnCapacity

theorem hits (slots least used available : Nat)
    (lower : slots*least ≤ used) (cap : used ≤ available) :
    slots*least ≤ available := by
  omega

theorem sizes (slots outside paid inside extra available : Nat)
    (upper : extra ≤ slots*outside) (cap : inside ≤ available)
    (total : 51 ≤ paid+inside+extra) :
    51 ≤ paid+available+slots*outside := by
  omega

theorem adjacent (m n : Nat) (least : 39 ≤ n) (bound : m+n ≤ 80) :
    m ≤ 41 := by
  omega

theorem deficits (m n deficit : Nat) (least : 39 ≤ m) (other : 39 ≤ n)
    (count : m+n+deficit = 80) : deficit ≤ 2 := by
  omega

#print axioms hits
#print axioms sizes
#print axioms adjacent
#print axioms deficits
end ColumnCapacity
