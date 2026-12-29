from audit import audit, Path, sys
def block(name):
    return Path(name).read_text().split('def entries : List Bundle := [\n')[1].split(']\n')[0]
def table(name):
    return 'def entries : List Bundle := [\n'+block(name)+']\n\ntheorem'
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    inv=Path(sys.argv[1]).read_text()
    assert block('BenchGrouped.lean')==block('DensePoolPilot.lean')
    a=audit(table('BenchGrouped.lean'),inv)
    b=audit(table('BenchFull.lean'),inv)
    assert a['graphs']==b['graphs']==225 and (a['reps'],b['reps'])==(81,225)
    assert (a['links'],b['links'])==(144,0)
    print('Matched graphs',a['graphs'],'grouped and direct independent sets',a['independent_sets'],b['independent_sets'])
