from first import distance,legal
s={0}
for i,t in enumerate([9,7,9,7,9,9]):
    d=distance(i,t) if i<5 else 1
    s={x+y for x in s for y in (d+1,t-d+1)}
assert (min(s),max(s))==(14,48) and not s&{16,32}
# An open path of three cells, then an eight-cycle using the same path.
e=[(0,9),(10,18)]
assert legal(e,(7,9,7))
assert not legal(e+[(20,2)],(7,9,7))
assert not legal([(0,9),(2,12)],(7,9))
print("Five-turn miss and graph controls passed")
