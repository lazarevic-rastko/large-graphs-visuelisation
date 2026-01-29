# Netwok Science
# Decorating Graph Layouts

library(igraph)

library(igraphdata)

data("karate")
karate <- upgrade_graph(karate)
set.seed(42)

l <- layout.kamada.kawai(karate)
igraph_options(vertex.size=10)
plot(karate,layout=l,vertex.labels=V(karate))

# more informative way

# labels
V(karate)$label <- sub("Actor","",V(karate)$name)
# type of vertex shape
V(karate)$shape <- "circle"
V(karate)[c("Mr Hi", "John A")]$shape <- "rectangle"
# colors
V(karate)[Faction == 1]$color <- "red"
V(karate)[Faction == 2]$color <- "dodgerblue"

# vertex area proportional to vertex strength
V(karate)$size <- 4*sqrt(strength(karate))
V(karate)$size2 <- V(karate)$size * .5

# Weight edges by number of common activities
E(karate)$width <- E(karate)$weight

# Color edges by within/between faction.
F1 <- V(karate)[Faction==1]
F2 <- V(karate)[Faction==2]

# color choice
E(karate)[ F1 %--% F1 ]$color <- "pink"
E(karate)[ F2 %--% F2 ]$color <- "lightblue"
E(karate)[ F1 %--% F2 ]$color <- "yellow"

# Offset vertex labels for smaller points (default=0). important for text
V(karate)$label.dist <
  + ifelse(V(karate)$size >= 10, 0, 0.75)
# Plot decorated graph, using same layout.
plot(karate, layout=l)

# node node weight output format
data.frame(
  from   = V(karate)$name[head_of(karate, E(karate))],
  to     = V(karate)$name[tail_of(karate, E(karate))],
  weight = E(karate)$weight
)


