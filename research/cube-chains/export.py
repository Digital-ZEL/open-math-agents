from chains import TABLE,catalog,path
import json
ids={}
print(sum(len(b['templates']) for b in TABLE))
for i,d in enumerate(TABLE):
    for j,(fixed,mv) in enumerate(d['templates']):
        ids[i,j]=len(ids)
        print(len(fixed),len(mv),*(x for row in fixed+mv for pair in row for x in pair))
allstarts={}
for k in range(3,106):
    choices=catalog(k)
    allstarts[2*k]=sorted(choices)
    for a,(q,t,w) in choices.items():
        rows=list(path(q,t))
        for b in (a,1-12*k*k-a):
            print(2*k,b,w,a,len(rows),*(x for u,i,j in rows for x in [ids[i,j],u]))
with open('starts.json','w') as f:
    json.dump(allstarts,f,separators=(',',':'))
