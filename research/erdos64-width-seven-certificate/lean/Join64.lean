import Concrete64
import Step64
namespace Join64
open Step64 Concrete64 Edge64
set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

theorem cons {k : Link64.Key} {ks ns : List Link64.Key}
    (h : covered ns k) (r : advance ks ns) : advance (k::ks) ns := by
  intro x hx
  rcases List.mem_cons.mp hx with rfl|m
  · exact h
  · exact r x m

theorem nil {ns : List Link64.Key} : advance [] ns := by simp [advance]
theorem missing : check next0 key0 [Root64.rootMove] [] = false := by decide
theorem wrongDest : check next0 key0 [Root64.rootMove] [⟨1,[1,2,3,0],[3,0,1,2]⟩] = false := by decide
theorem wrongInverse : check next0 key0 [Root64.rootMove] [⟨0,[1,2,3,0],[0,1,2,3]⟩] = false := by decide
theorem wrongChild : check [[]] key0 [Root64.rootMove] t0 = false := by decide

theorem parent0 : covered next0 key0 := ⟨[Root64.rootMove],[],Root64.verified.1,Edge64.verified ok0⟩
theorem layer0 : advance [[]] next0 := 
  cons parent0 (nil)
theorem parent1 : covered next1 key1 := ⟨Star64.listed1,Star64.paths1,Star64.verified.1,Edge64.verified ok1⟩
theorem layer1 : advance next0 next1 := 
  cons parent1 (nil)
theorem parent2 : covered next2 key2 := ⟨First64.listed2,First64.paths2,First64.ok2,Edge64.verified ok2⟩
theorem parent3 : covered next2 key3 := ⟨First64.listed3,First64.paths3,First64.ok3,Edge64.verified ok3⟩
theorem parent4 : covered next2 key4 := ⟨First64.listed4,First64.paths4,First64.ok4,Edge64.verified ok4⟩
theorem parent5 : covered next2 key5 := ⟨First64.listed5,First64.paths5,First64.ok5,Edge64.verified ok5⟩
theorem parent6 : covered next2 key6 := ⟨First64.listed6,First64.paths6,First64.ok6,Edge64.verified ok6⟩
theorem layer2 : advance next1 next2 := 
  cons parent2 (cons parent3 (cons parent4 (cons parent5 (cons parent6 (nil)))))
theorem parent7 : covered next3 key7 := ⟨Four64.listed7,Four64.paths7,Four64.ok7,Edge64.verified ok7⟩
theorem parent8 : covered next3 key8 := ⟨Four64.listed8,Four64.paths8,Four64.ok8,Edge64.verified ok8⟩
theorem parent9 : covered next3 key9 := ⟨Four64.listed9,Four64.paths9,Four64.ok9,Edge64.verified ok9⟩
theorem parent10 : covered next3 key10 := ⟨Four64.listed10,Four64.paths10,Four64.ok10,Edge64.verified ok10⟩
theorem parent11 : covered next3 key11 := ⟨Four64.listed11,Four64.paths11,Four64.ok11,Edge64.verified ok11⟩
theorem parent12 : covered next3 key12 := ⟨Four64.listed12,Four64.paths12,Four64.ok12,Edge64.verified ok12⟩
theorem parent13 : covered next3 key13 := ⟨Four64.listed13,Four64.paths13,Four64.ok13,Edge64.verified ok13⟩
theorem parent14 : covered next3 key14 := ⟨Four64.listed14,Four64.paths14,Four64.ok14,Edge64.verified ok14⟩
theorem parent15 : covered next3 key15 := ⟨Four64.listed15,Four64.paths15,Four64.ok15,Edge64.verified ok15⟩
theorem parent16 : covered next3 key16 := ⟨Four64.listed16,Four64.paths16,Four64.ok16,Edge64.verified ok16⟩
theorem parent17 : covered next3 key17 := ⟨Four64.listed17,Four64.paths17,Four64.ok17,Edge64.verified ok17⟩
theorem parent18 : covered next3 key18 := ⟨Four64.listed18,Four64.paths18,Four64.ok18,Edge64.verified ok18⟩
theorem parent19 : covered next3 key19 := ⟨Four64.listed19,Four64.paths19,Four64.ok19,Edge64.verified ok19⟩
theorem parent20 : covered next3 key20 := ⟨Four64.listed20,Four64.paths20,Four64.ok20,Edge64.verified ok20⟩
theorem parent21 : covered next3 key21 := ⟨Four64.listed21,Four64.paths21,Four64.ok21,Edge64.verified ok21⟩
theorem parent22 : covered next3 key22 := ⟨Four64.listed22,Four64.paths22,Four64.ok22,Edge64.verified ok22⟩
theorem layer3 : advance next2 next3 := 
  cons parent7 (cons parent8 (cons parent9 (cons parent10 (cons parent11 (cons parent12 (cons parent13 (cons parent14 (cons parent15 (cons parent16 (cons parent17 (cons parent18 (cons parent19 (cons parent20 (cons parent21 (cons parent22 (nil))))))))))))))))
theorem verified : advance [[]] next0 ∧ advance next0 next1 ∧
    advance next1 next2 ∧ advance next2 next3 :=
  ⟨layer0,layer1,layer2,layer3⟩
end Join64
