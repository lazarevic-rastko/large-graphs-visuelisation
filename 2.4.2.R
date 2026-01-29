# Network Science
# Special Types of Graphs

library(igraph)

g.full <- make_full_graph(7) # full graph
g.ring <- make_ring(7)       # ring graph
g.tree <- make_tree(7,children = 2, mode = "undirected") # tree
g.star <- make_star(7, mode = "undirected") # star

# complete - evry vertex is connected to evry other by an edge
# regular - evry vertex has same degree

# tree - connected graph with no cycles
# DU of trees is forest

# directed tree - digraph which underlying graph is tree
# rooted tree
# k-star (one root with k leaves)

# DAG (not same as directed tree)

# is_dag(dg) check is it DAG

# Very important, bipartite 

g.bip <- graph_from_literal(actor1:actor2:actor3,
                       movie1:movie2, actor1:actor2-movie1,
                       actor2:actor3 - movie2)
