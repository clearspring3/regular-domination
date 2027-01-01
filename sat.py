"""Each omitted neighbour leaves at least one chosen neighbour, unless v is chosen."""
from pysat.solvers import Solver
from pysat.card import CardEnc
import networkx as nx
for m in range(3,6):
    g=nx.read_graph6(f'regular{m}.g6')
    clauses=[[v+1]+[u+1 for u in g[v] if u!=w] for v in g for w in g[v]]
    for k in (m+1,m):
        cap=CardEnc.atmost(list(range(1,len(g)+1)),k)
        with Solver(name='cadical195',bootstrap_with=clauses+cap.clauses) as s:
            ok=s.solve()
            print(len(g),k,ok,flush=True)
            assert ok==(k==m+1)
