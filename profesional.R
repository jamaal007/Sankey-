# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(networkD3)
library(htmlwidgets)

# ---------------------------------------------------------
# Create nodes with groups and tooltips
# ---------------------------------------------------------
nodes <- data.frame(
  name    = c("Source A", "Source B", "Process 1", "Process 2", "Output X", "Output Y"),
  group   = c("source", "source", "process", "process", "output", "output"),
  tooltip = c("Main input A", "Main input B", 
              "Processing step 1", "Processing step 2", 
              "Final product X", "Final product Y")
)

# ---------------------------------------------------------
# Create links with groups and tooltips
# ---------------------------------------------------------
links <- data.frame(
  source  = c(0, 1, 0, 2, 2, 3),
  target  = c(2, 2, 3, 4, 5, 5),
  value   = c(10, 5, 3, 7, 2, 6),
  group   = c("A", "B", "A", "A", "B", "B"),
  tooltip = c("Flow: A → Process 1 (10 tons)",
              "Flow: B → Process 1 (5 tons)",
              "Flow: A → Process 2 (3 tons)",
              "Flow: Process 1 → Output X (7 tons)",
              "Flow: Process 1 → Output Y (2 tons)",
              "Flow: Process 2 → Output Y (6 tons)")
)

# ---------------------------------------------------------
# Define improved color palette
# ---------------------------------------------------------
colourScale <- 'd3.scaleOrdinal()
                .domain(["source","process","output","A","B"])
                .range(["#4e79a7","#59a14f","#e15759","#76b7b2","#f28e2b"])'

# ---------------------------------------------------------
# Draw Sankey diagram with styling
# ---------------------------------------------------------
p <- sankeyNetwork(
  Links = links,
  Nodes = nodes,
  Source = "source",
  Target = "target",
  Value = "value",
  NodeID = "name",
  NodeGroup = "group",   
  LinkGroup = "group",   
  units = "Tons",
  fontSize = 16,       # Larger text
  nodeWidth = 40,      # Thicker nodes
  sinksRight = FALSE,  # Align outputs neatly
  colourScale = colourScale
)

# ---------------------------------------------------------
# Add custom JavaScript for better visuals
# ---------------------------------------------------------
p <- htmlwidgets::onRender(p, "
  function(el, x) {
    // Rounded node rectangles
    d3.select(el).selectAll('.node rect')
      .attr('rx', 10).attr('ry', 10)
      .style('stroke', '#333')
      .style('stroke-width', '1.5px')
      .style('opacity', 0.9);

    // Make text bold & darker
    d3.select(el).selectAll('.node text')
      .style('font-weight', '600')
      .style('fill', '#222');

    // Tooltip for nodes
    d3.selectAll('.node rect').append('title')
      .text(function(d) { return d.tooltip; });

    // Tooltip for links
    d3.selectAll('.link').append('title')
      .text(function(d) { return d.tooltip; });
  }
")

# ---------------------------------------------------------
# Show Sankey
# ---------------------------------------------------------
p
