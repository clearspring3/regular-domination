"""SAT test for regular graphs with gamma_t=2 and no 2-dominating r-set."""
from itertools import combinations
from pysat.formula import IDPool,CNF
from pysat.card import CardEnc
import sys
n,d=map(int,sys.argv[1:3])
r=3 if n==8 else 4
assert 8<=n<=16 and n//2<=d<n
v=list(range(n))
p=IDPool()
F=CNF()
def e(i,j):return p.id(tuple(sorted((i,j))))
def aux():return p.id()
def add(*lits):F.append(list(lits))
a=n-d-1
groups=[list(range(2,2+a)),list(range(2+a,2+2*a)),list(range(2+2*a,n))]
add(e(0,1))
for h in [0,1]:
    for i in v[2:]:
        add(-e(h,i) if i in groups[1-h] else e(h,i))
for i in v[2:]:
    F.extend(CardEnc.equals([e(i,j) for j in v if i!=j],d,vpool=p))
# Lexicographically greatest upper triangle in each orbit of within-group permutations.
for group in groups:
    for i,j in combinations(group,2):
        guard=[]
        for k in v[2:]:
            if k in (i,j):continue
            x,y=e(i,k),e(j,k)
            add(*guard,x,-y)
            t=aux()
            add(*guard,x,y,t)
            add(*guard,-x,-y,t)
            guard=[-t]
# Every r-subset has an outside witness with at most one neighbour in it.
for D in combinations(v,r):
    witnesses=[]
    for i in v:
        if i in D:continue
        hits=sum(i>=2 and i not in groups[1-h] for h in (0,1) if h in D)
        if hits>=2:continue
        w=aux()
        witnesses.append(w)
        for x,y in combinations(D,2):add(-w,-e(i,x),-e(i,y))
    add(*witnesses)
F.to_file(f'test{n}_{d}.cnf')
if len(sys.argv)>3:
    import networkx as nx
    model={int(k) for line in open(sys.argv[3]) if line.startswith('v ') for k in line.split()[1:]}
    G=nx.Graph()
    G.add_nodes_from(v)
    G.add_edges_from((i,j) for i,j in combinations(v,2) if e(i,j) in model)
    assert all(len(G[i])==d for i in v)
    for i in v:print(i,sorted(G[i]))
    for k in (2,r,r+1):
        sets=[D for D in combinations(v,k) if all(len(set(G[i])&set(D))>=(1 if k==2 else 2) for i in v if k==2 or i not in D)]
        print(k,len(sets),sets[:5])
    nx.write_graph6(G,f'witness{n}.g6',header=False)
