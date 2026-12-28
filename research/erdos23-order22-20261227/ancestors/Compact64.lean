import Aligned
/-! Fixed-width fields keep the serialized proof inputs small. Each decoded
row still has to pass the original validity check in the kernel. -/
namespace Compact64
def cuts (m : Nat) : Nat → List (Nat × Nat)
 | 0 => []
 | n+1 => (m % 8192, (m >>> 13) % 4294967296) :: cuts (m >>> 45) n
def sets (m : Nat) : Nat → List Nat
 | 0 => []
 | n+1 => m % 8192 :: sets (m >>> 13) n
def unpack (z : Nat) : Nat × Core13.Row :=
 let n := (z >>> 247) % 256
 let k := (z >>> 255) % 256
 (z % 302231454903657293676544,
  ⟨(z >>> 78) % 748288838313422294120286634350736906063837462003712,
   cuts (z >>> 263) n, sets (z >>> (263+45*n)) k⟩)
end Compact64
