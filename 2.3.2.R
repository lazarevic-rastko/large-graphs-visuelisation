# Network science
# Using Data Frames

library(igraph)
# library for course
library(sand)

g <- graph_from_literal(1-2,1-3,2-3,2-4,3-5,4-5,4-6,4-7,5-6,6-7)

# point in variable name is allowed

g.lazega <-graph.data.frame(elist.lazega,
                            directed=FALSE,
                            vertices=v.attr.lazega )

# graph name
g.lazega$name <- "Lazega Lawyers"

# attributes of vertices
vertex_attr_names(g.lazega)
# values of atributes for specific vertex
vertex_attr(g.lazega, index = V(g.lazega)[3])
