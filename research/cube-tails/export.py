from trees import TABLE,covered,flat,path,starts
import json
ids={}
print(sum(len(b['templates']) for b in TABLE))
for i,d in enumerate(TABLE):
    for j,(fixed,mv) in enumerate(d['templates']):
        ids[i,j]=len(ids)
        print(len(fixed),len(mv),*(x for row in fixed+mv for pair in row for x in pair))
for q in range(1,11026):
    assert flat(q)==covered(q),q
allstarts={}
for k in range(3,106):
    allstarts[2*k]=list(starts(flat(k*k)))
    for a in allstarts[2*k]:
        rows=list(path(k*k,a))
        for b in (a,1-12*k*k-a):
            print(2*k,b,a,len(rows),*(x for u,i,j,w in rows for x in [ids[i,j],u,w]))
with open('starts.json','w') as f:
    json.dump(allstarts,f,separators=(',',':'))
