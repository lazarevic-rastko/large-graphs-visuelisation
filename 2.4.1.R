# Network Science
# Basic Graph Concepts

library(igraph)

g <- graph_from_literal(1-2,1-3,2-3,2-4,3-5,4-5,4-6,4-7,5-6,6-7)

# multi-graph
mg <- g + edge(2,3)

print(mg)
str(mg)

print(is_simple(mg))
print(is_simple(g))

# simplification of multi-graph using weighted graph

E(mg)$weight <- 1
wg2 <- simplify(mg)

# neighbors of vertex (adjecent)

neighbors(g, 5)

# degree of vertex

# undirected
degree(g)

# directed
dg <- graph_from_literal(Sam-+Tom,Sam-+Marry, Tom-+Marry)

degree(dg,mode="in")
degree(dg,mode="out")

# walk -> trail -> path
# trail -> circuit
# walk -> cycle

# G is connected
is_connected(g)

# G component -> maximaly connected subgraph of G
components(g)


# same and intuitively for digraphs

# weak connctedness (directions are not important)
is_connected(dg,mode="weak")

#strong connectedness (direction are not importan)

is_connected(dg, mode="strong")


# distance between vertices is length of shortest path(s)
# diameter is longest distance in a graph (longest shortest path in graph)
 
diameter(g,weights = NA)

# for weighted graph
#diameter(g, directed = FALSE, weights = E(g)$weight)







