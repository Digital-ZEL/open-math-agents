"""Check every incidence in all bands from sides 18 to 54 and the two large samples."""
import json
from pathlib import Path
from audit import lower
from bands import parameters, band, build, verify_tile, layout
from verify import check, require


def audit():
    for n in list(range(18,361))+[10**35+x for x in range(6)]:
        g,h = divmod(n,6)
        J,c0 = parameters(n)
        N = 3*n*n
        require(N-2*band(n,J)[2] == [18,108*g+9,18,180*g+45,18,252*g+81][h],
                "upper index")
        for j in {0,1,J-1,J//2,J}:
            t,s,c = band(n,j)
            require(t>13 and lower(N,t-13)==lower(N,t)==s, "band endpoints")
            require(lower(N,t+1)==s+1 and lower(N,t-14)==s-1, "adjoining bounds")
    for n,t in ((108,8762),(108,8789)):
        cells = json.loads(Path(__file__).with_name(f"Cube-{n}-{t}.json").read_text())
        require(build(n,t)[1]==cells and check(n,t,cells)==lower(3*n*n,t), "large sample")
    print("Band limits, adjoining lower bounds and both side-108 exports passed.",flush=True)
    count = 0
    for n in range(18,55):
        J,_ = parameters(n)
        N = 3*n*n
        if n%2==0:
            require([band(n,j)[1] for j in reversed(range(J+1))] ==
                    list(range(N//2+1,(5*N+8)//9,2)), "missing odd support")
        for j in range(J+1):
            _,s,c = band(n,j)
            rows,frame,ordinary,modified = layout(n,j)
            verify_tile(n,0,[rows,frame],[len(rows[0])]+[6]*(len(rows)-1))
            require(sum(map(len,rows))==c and c+sum(map(len,frame))==s, "layout size")
            count += 1
    print(f"Checked every incidence in {count} layouts on sides 18 through 54.")


if __name__ == "__main__":
    audit()
