# ---------------------------------------------------------
# Load required package
# ---------------------------------------------------------
library(networkD3)

# ---------------------------------------------------------
# Create nodes (categories/stages) with groups
# ---------------------------------------------------------
nodes <- data.frame(
  name  = c("Source A", "Source B", "Process 1", "Process 2", "Output X", "Output Y"),
  group = c("source", "source", "process", "process", "output", "output")  # Node groups
)

# ---------------------------------------------------------
# Create links (flows between nodes) with groups
# ---------------------------------------------------------
links <- data.frame(
  source = c(0, 1, 0, 2, 2, 3),
  target = c(2, 2, 3, 4, 5, 5),
  value  = c(10, 5, 3, 7, 2, 6),
  group  = c("A", "B", "A", "A", "B", "B")  # Flow groups
)

# ---------------------------------------------------------
# Define color scale for both nodes & links
# ---------------------------------------------------------
colourScale <- 'd3.scaleOrdinal()
                .domain(["source","process","output","A","B"])
                .range(["#1f77b4","#2ca02c","#d62728","#1f77b4","#ff7f0e"])'

# ---------------------------------------------------------
# Draw Sankey diagram with colored nodes & flows
# ---------------------------------------------------------
sankeyNetwork(
  Links = links,
  Nodes = nodes,
  Source = "source",
  Target = "target",
  Value = "value",
  NodeID = "name",
  NodeGroup = "group",   # Assign colors to nodes
  LinkGroup = "group",   # Assign colors to links
  units = "Tons",
  fontSize = 14,
  nodeWidth = 30,
  colourScale = colourScale
)
