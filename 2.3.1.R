# Network science
# Vertex, Edge and Graph Attributes
library(igraph)

dg <- graph_from_literal(Sam-+Marry,Sam-+Tom,Marry++Tom)

# adding differenet attributes

V(dg)$gender <- c("M","F","M")
V(dg)$money <- c(100,10,200)


# values of atributes for specific vertex
vertex_attr(dg, index = V(dg)[3])


g <- graph_from_literal(1-2,1-3,2-3,2-4,3-5,4-5,4-6,4-7,5-6,6-7)

wg <- g;
is_weighted(wg)
E(wg)$weight <- c(0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1)

E(wg)$weight

