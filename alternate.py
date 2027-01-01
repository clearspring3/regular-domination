"""Separate finite check using direct degree clauses and a different vertex order."""
from itertools import combinations
from pathlib import Path
import sys
n,d=map(int,sys.argv[1:])
assert (n,d) in {(12,6),(14,7),(15,8)}
V=range(n)
C=range(n-2)
edges={p:i for i,p in enumerate(combinations(V,2),1)}
def edge(i,j):return edges[min(i,j),max(i,j)]
last=len(edges)
def fresh():
    global last
    last+=1
    return last
clauses=[]
def put(*args):clauses.append(' '.join(map(str,args))+' 0\n')
a=n-1-d
groups=[list(range(2*d-n)),list(range(2*d-n,n-2-a)),list(range(n-2-a,n-2))]
put(edge(n-2,n-1))
for i in C:
    for h in (0,1):
        put(edge(i,n-2+h)*(-1 if i in groups[1+h] else 1))
    row=[edge(i,j) for j in C if j!=i]
    target=d-1-int(i in groups[0])
    for sub in combinations(row,target+1):put(*(-x for x in sub))
    for sub in combinations(row,len(row)-target+1):put(*sub)
# Lexicographic minimum. A comparison can terminate only on a strict rise.
for group in groups:
    for i,j in combinations(group,2):
        prev=None
        for k in C:
            if k in (i,j):continue
            x,y=edge(k,i),edge(k,j)
            done=fresh()
            prefix=[] if prev is None else [prev]
            put(*prefix,-x,y)
            put(*prefix,-done,-x)
            put(*prefix,-done,y)
            prev=done
# A witness is outside S and avoids at least three of the four vertices.
for S in combinations(V,4):
    opts=[]
    for w in V:
        if w in S:continue
        for triple in combinations(S,3):
            z=fresh()
            opts.append(z)
            for i in triple:put(-z,-edge(w,i))
    put(*opts)
Path(f'alt{n}.cnf').write_text(f'p cnf {last} {len(clauses)}\n'+''.join(clauses))
