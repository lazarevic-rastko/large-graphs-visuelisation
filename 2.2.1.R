# Network science
# graph creation


library(igraph)
g<-graph_from_literal(1-2,1-3,2-3,2-4,3-5,4-5,4-6,4-7,5-6,6-7)

# Vertex or nodes
V = V(g)

# Edge sequence
E = E(g)

print(V)
print(E)

# visual representation
plot(g)

# directed graph
dg<-graph_from_literal(1-+2,1-+3,2++3)
plot(dg)

# directed graphs with labels

dg <- graph_from_literal(Sam-+Marry,Sam-+Tom,Marry++Tom)

# str(dg) short described object structure
str(dg)

plot(dg)

# new names
V(dg)$name <- c("Ana","Marija","Vesna")


#plot(dg)
# some options
plot(dg, edge.arrow.size = 0.05, edge.width = 2)




