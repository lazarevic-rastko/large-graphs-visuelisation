# Network Science
# Graph Layouts

library(igraph)
library(sand)

g.l <- graph.lattice(c(5,5,5));

# second way to load graph
data("aidsblog")
summary(aidsblog)
aidsblog <- upgrade_graph(aidsblog)

# graph options

igraph_options(
  vertex.size = 3,
  vertex.label = NA,
  edge.arrow.size = 0.01
)

# there is a lot layout options
# ex. of different picture information 

plot(g.l,layout=layout.circle)
title("5x5x5 Lattice")
plot(aidsblog, layout=layout.circle)
title("Blog Network")

# force spread and interaction model
# defined by conecttions in real space and force spread
# update vertex position until it does not converge
plot(g.l, layout=layout.fruchterman.reingold)
title("5x5x5 Lattice")
plot(aidsblog, layout=layout.fruchterman.reingold)
title("Blog Network")


# energy distribution
# energy is function of vertex position
# method minimize energy (relaxed state)
# visually appealing 

plot(g.l, layout=layout.kamada.kawai)
title("5x5x5 Lattice")
plot(aidsblog, layout=layout.kamada.kawai)
title("Blog Network")

# drawing trees, it depends on aplication
# some usual way to describe

g.tree <- graph_from_literal(1-+2,1-+3,1-+4,2-+5,
                             2-+6,2-+7,3-+8,3-+9,4-+10)
V(g.tree)$name <- c(1,2,3,4,5,6,7,8,9,10)

igraph_options(
  vertex.size = 15,
  vertex.label = NA,
  edge.arrow.size = 0.01
)


par(mfrow=c(1,3))g.r
plot(g.tree, layout=layout.circle, vertex.label=V(g.tree)$name,
     vertex.color="skyblue")
plot(g.tree, layout=layout.reingold.tilford(g.tree,circular=T))
plot(g.tree, layout=layout.reingold.tilford)

g.bip <-graph_from_literal(actor1:actor2:actor3,
                           movie1:movie2, actor1:actor2-movie1,
                           actor2:actor3-movie2)
V(g.bip)$type <- grepl("^movie",V(g.bip)$name)

# bipartite graph
# special way to draw
plot(g.bip,
     vertex.label=V(g.bip)$name,
     layout = layout_as_bipartite(g.bip)[,2:1],
     vertex.size = 30, 
     vertex.shape = ifelse(V(g.bip)$type, "rectangle", "circle"),
     vertex.color = ifelse(V(g.bip)$type, "red", "cyan"))





