# Network science
# Visualizing large networks

library(igraph)
library(sand)

fblog <-upgrade_graph(fblog)
summary(fblog)

# Vertex attributes

party.names <-sort(unique(V(fblog)$PolParty))

# graph is same evry time
set.seed(42)

l = layout_with_kk(fblog)

# make factor for evry vertex

# and give number to evry political option
party.nums.f <- as.factor(V(fblog)$PolParty)
# give numeric value to evry factor (class)
party.nums <- as.numeric(party.nums.f)

plot(fblog, layout=l, vertex.label=NA,vertex.color=party.nums, vertex.size=3)

# upper picture is not very informative (network is large)
# we can't understand structure intuitively
# there are libs. for large nets


# VxOrd for visualizing large networks (Sandia Labs)
# using of edge cuting algorithms for good exploration and visualisation
# both local and global properties

# Other method is DrL method

#we find that the method has clustered blogs in a
#waythat is strongly influenced by certain of the 
#party affiliations, despite not having
#had this information

set.seed(42)
l <- layout_with_drl(fblog)
plot(fblog, layout=l, vertex.size=5, vertex.label=NA,
     vertex.color=party.nums)


# clustering by some criteria

# cotracting vertices
fblog.c <- contract(fblog, party.nums)
# add weights
E(fblog.c)$weight <- 1
# clear network afther contractig of vertices
fblog.c <- simplify(fblog.c)

party.size <- as.vector(table(V(fblog)$PolParty))

set.seed(42)
plot(fblog.c, vertex.size=5*sqrt(party.size),
     vertex.label=party.names,
     vertex.color=V(fblog.c),
     edge.width=sqrt(E(fblog.c)$weight),
     vertex.label.dist=1.5, edge.arrow.size=0)





















