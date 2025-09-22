# install.packages("networkD3")
# ---------------------------------------------------------
# Load required package
# ---------------------------------------------------------
library(networkD3)   # For Sankey diagrams

# ---------------------------------------------------------
# Create nodes (categories/stages)
# ---------------------------------------------------------
nodes <- data.frame(name = c("Source A", "Source B", "Process 1", "Process 2", "Output X", "Output Y"))

# ---------------------------------------------------------
# Create links (flows between nodes)
# Source and target are node indices starting from 0
# ---------------------------------------------------------
links <- data.frame(
  source = c(0, 1, 0, 2, 2, 3),
  target = c(2, 2, 3, 4, 5, 5),
  value  = c(10, 5, 3, 7, 2, 6)
)

# ---------------------------------------------------------
# Draw Sankey diagram
# ---------------------------------------------------------
sankeyNetwork(
  Links = links,
  Nodes = nodes,
  Source = "source",
  Target = "target",
  Value = "value",
  NodeID = "name",
  units = "Tons",        # Unit for flow
  fontSize = 14,         # Node text size
  nodeWidth = 30         # Node thickness
)
