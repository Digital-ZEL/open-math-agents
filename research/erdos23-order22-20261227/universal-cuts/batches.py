from pathlib import Path as P
for n in [13,14]:
 rows=P(f'rows{n}').read_text().splitlines()
 for i in range(0,len(rows),96):
    k=f'Uni{n}B{i//96:03}'
    P(k+'.lean').write_text(f'''import Masks{n}
namespace Core{n}.Universal
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def {k} : List Row := [
'''+',\n'.join(rows[i:i+96])+f''']
theorem {k}_ok : {k}.all Quick{n}.good = true := by decide +kernel
end Core{n}.Universal
''')
