print('''import Concrete64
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
''')
bounds=[0,1,2,7,23]
for i in range(4):
 start,end=bounds[i:i+2]
 for j in range(start,end):
  ns='Star64' if j==1 else 'First64' if j<7 else 'Four64'
  args='[Root64.rootMove],[],Root64.verified.1' if not j else f'{ns}.listed{j},{ns}.paths{j},'+('Star64.verified.1' if j==1 else f'{ns}.ok{j}')
  print(f'theorem parent{j} : covered next{i} key{j} := ⟨{args},Edge64.verified ok{j}⟩')
 prev='[[]]' if i==0 else f'next{i-1}'
 print(f'theorem layer{i} : advance {prev} next{i} := ')
 print('  '+''.join(f'cons parent{j} (' for j in range(start,end))+'nil'+')'*(end-start))
print('''theorem verified : advance [[]] next0 ∧ advance next0 next1 ∧
    advance next1 next2 ∧ advance next2 next3 :=
  ⟨layer0,layer1,layer2,layer3⟩
end Join64''')
