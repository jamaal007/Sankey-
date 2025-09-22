# ---------------------------------------------------------
# Load required package
# ---------------------------------------------------------
library(networkD3)

# ---------------------------------------------------------
# Create nodes (categories/stages)
# ---------------------------------------------------------
nodes <- data.frame(name = c("Source A", "Source B", "Process 1", "Process 2", "Output X", "Output Y"))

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
# Define color scale for groups
# ---------------------------------------------------------
colourScale <- 'd3.scaleOrdinal()
                .domain(["A", "B"])
                .range(["#1f77b4", "#ff7f0e"])'

# ---------------------------------------------------------
# Draw Sankey diagram with colored flows
# ---------------------------------------------------------
sankeyNetwork(
  Links = links,
  Nodes = nodes,
  Source = "source",
  Target = "target",
  Value = "value",
  NodeID = "name",
  LinkGroup = "group",   # Assign link colors by group
  units = "Tons",
  fontSize = 14,
  nodeWidth = 30,
  colourScale = colourScale
)
