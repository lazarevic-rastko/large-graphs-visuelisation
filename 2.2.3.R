# Network science
# Operations on graphs
library(igraph)
# subgraph (part of graph)

# 1) induced subgraph
# we define (sub)set of vertices
# and we get defined vertices and edges

h <- induced_subgraph(g,1:5)

# removing of edges
# c(1,2,3) form a vektor [1 2 3]
h <- g - vertices(c(6,7));

# adding vertices and edges

h <- h + vertices(c(6,7))
g <- h + edges(c(4,6),c(4,7),c(5,6),c(6,7))

plot(g)

h1 <- h
h2 <- graph_from_literal(4-6,4-7,5-6,6-7)
g1 <- union(h1,h2)

plot(g1)

# Similarity in graphs

# isomorphic(g,g1)
# identical(g,g1)




