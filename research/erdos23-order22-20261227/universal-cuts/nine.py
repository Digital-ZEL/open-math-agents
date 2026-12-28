from pathlib import Path as P
def excerpt(f,start,end):
 return P(f+'.lean').read_text().split(start,1)[1].split(end,1)[0]
s='''import GraphLift14
/-! Nine bases have enough strict slack to save one further edge. -/
namespace Core14.Universal.Nine
open Finset SimpleGraph Quick14
open scoped Classical
variable {V : Type} [LinearOrder V]
set_option maxHeartbeats 80000000
set_option maxRecDepth 60000

def cert'''+excerpt('Cert14','def cert','end Core14')+'def good'+excerpt('Masks14','def good','end Quick14')+'lemma justify'+excerpt('Just14','lemma justify (r','end Quick14').replace('Core14.cert','cert')
s=s.replace('lemma justify : Row','lemma justify (r : Row')
s+='lemma forOne'+excerpt('Average14','lemma forOne','lemma swapSums')+'lemma average'+excerpt('Average14','lemma average','end Core14')
s=s.replace('36 *','34 *').replace('< 36 :=','< 34 :=')
s+='theorem fromRow'+excerpt('GraphLift14','theorem fromRow','end Core14.Universal').replace('Quick14.','').replace('≤ 17','≤ 16')
s+='def table : List Row := [\n'+P('nine').read_text()+''']
theorem count : table.length = 9 := by decide +kernel
theorem table_ok : table.all good = true := by decide +kernel
theorem cut'''+excerpt('Applications14','theorem cut','end Core14.Universal').replace('≤ 17','≤ 16')+'end Core14.Universal.Nine\n'
P('NineBetter.lean').write_text(s)
