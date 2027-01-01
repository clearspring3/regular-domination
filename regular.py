"""Explicit dense regular graphs with two universal-partition hubs."""
import networkx as nx
from itertools import combinations
from math import comb
import sys

def build(m):
    assert m>=3
    N=2**m
    def swap(x):
        return ((x&((N-1)//3))<<1)|((x&(2*(N-1)//3))>>1)
    def edge(x,y):
        return ((swap(x) if m%2==0 else x)&y).bit_count()%2
    V=range(1,N)
    basis={1<<i for i in range(m)}
    G=nx.Graph()
    G.add_nodes_from(range(2*N))
    G.add_edge(0,N)
    for x in V:
        G.add_edge(0,x)
        G.add_edge(N,x+N)
    # In odd dimensions the dot product pairs odd-weight labels with
    # themselves. Only the opposite-layer copy is a valid neighbour.
    if m%2:
        G.add_edges_from((x,x+N) for x in V if edge(x,x))
    H=nx.Graph()
    R=[x for x in V if not edge(x,x)]
    for x,y in combinations(V,2):
        if edge(x,y):
            G.add_edges_from([(x,y),(x+N,y+N),(x+N,y),(x,y+N)])
            if not edge(x,x) and not edge(y,y) and not (x in basis and y in basis):
                H.add_edges_from([(x,y+N),(y,x+N)])
    P=nx.bipartite.maximum_matching(H,top_nodes=R)
    assert len(P)==2*len(R)
    G.remove_edges_from((x,P[x]) for x in R)
    assert nx.is_connected(G) and set(dict(G.degree()).values())=={N}
    assert all(G.has_edge(x,0) or G.has_edge(x,N) for x in G)
    D={N}|basis
    assert all(len(D.intersection(G[x]))>=2 for x in set(G)-D)
    return G,D

def verify_small(G,k):
    # Exhaust k-subsets by bit masks. Supersets preserve 2-domination.
    U=(1<<len(G))-1
    adj=[sum(1<<y for y in G[x]) for x in G]
    count=0
    for S in combinations(G,k):
        one=two=chosen=0
        for x in S:
            two|=one&adj[x]
            one|=adj[x]
            chosen|=1<<x
        assert two|chosen!=U
        count+=1
    assert count==comb(len(G),k)
    print('Exhausted',count,'sets of size',k)
if __name__=='__main__':
    if not __debug__:raise RuntimeError
    for m in range(3,9):
        G,D=build(m)
        print('m',m,'n',len(G),'degree',G.degree[0],'witness',sorted(D))
        nx.write_graph6(G,'regular%d.g6'%m,header=False)
        if m<=5:verify_small(G,m)
