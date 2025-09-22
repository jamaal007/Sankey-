# ---------------------------------------------------------
# Load required package
# ---------------------------------------------------------
library(networkD3)
library(htmlwidgets)

# ---------------------------------------------------------
# Create nodes (categories/stages) with groups
# ---------------------------------------------------------
nodes <- data.frame(
  name  = c("Source A", "Source B", "Process 1", "Process 2", "Output X", "Output Y"),
  group = c("source", "source", "process", "process", "output", "output")
)

# ---------------------------------------------------------
# Create links (flows between nodes) with groups
# ---------------------------------------------------------
links <- data.frame(
  source = c(0, 1, 0, 2, 2, 3),
  target = c(2, 2, 3, 4, 5, 5),
  value  = c(10, 5, 3, 7, 2, 6),
  group  = c("A", "B", "A", "A", "B", "B")
)

# ---------------------------------------------------------
# Define base color scale
# ---------------------------------------------------------
colourScale <- 'd3.scaleOrdinal()
                .domain(["source","process","output","A","B"])
                .range(["#4e79a7","#59a14f","#e15759","#76b7b2","#f28e2b"])'

# ---------------------------------------------------------
# Build Sankey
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
  fontSize = 16,
  nodeWidth = 35,
  colourScale = colourScale
)

# ---------------------------------------------------------
# Enhance visuals with gradients via D3
# ---------------------------------------------------------
p <- onRender(p, "
  function(el, x) {
    // Define gradients
    var defs = d3.select(el).select('svg').append('defs');

    var gradients = {
      source: ['#4e79a7', '#a6cee3'],
      process: ['#59a14f', '#b2df8a'],
      output: ['#e15759', '#fbb4ae'],
      A: ['#76b7b2', '#ccebc5'],
      B: ['#f28e2b', '#fdd49e']
    };

    Object.keys(gradients).forEach(function(g) {
      var grad = defs.append('linearGradient')
        .attr('id', g + '-grad')
        .attr('x1', '0%').attr('y1', '0%')
        .attr('x2', '100%').attr('y2', '0%');
      grad.append('stop').attr('offset', '0%').attr('stop-color', gradients[g][0]);
      grad.append('stop').attr('offset', '100%').attr('stop-color', gradients[g][1]);
    });

    // Apply gradients to nodes
    d3.select(el).selectAll('.node rect')
      .style('fill', function(d) { return 'url(#' + d.group + '-grad)'; })
      .style('stroke', '#444')
      .style('stroke-width', '1.5px')
      .attr('rx', 8).attr('ry', 8);

    // Apply gradients to links (based on group)
    d3.select(el).selectAll('.link')
      .style('stroke', function(d) { return 'url(#' + d.group + '-grad)'; })
      .style('stroke-opacity', 0.6);

    // Node labels styling
    d3.select(el).selectAll('.node text')
      .style('fill', '#222')
      .style('font-size', '15px')
      .style('font-weight', '600')
      .style('font-family', 'Lato, sans-serif');
  }
")

# ---------------------------------------------------------
# Show Sankey
# ---------------------------------------------------------
p




########
# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(readxl)       # To read Excel files
library(networkD3)    # For Sankey diagrams
library(htmlwidgets)  # To style the Sankey

# ---------------------------------------------------------
# Read your dataset from Excel
# ---------------------------------------------------------
# Example: "mydata.xlsx" with sheets "nodes" and "links"
nodes <- read_excel("mydata.xlsx", sheet = "nodes")
links <- read_excel("mydata.xlsx", sheet = "links")

# ---------------------------------------------------------
# If links use node names, map them to indices
# ---------------------------------------------------------
if(is.character(links$source[1])) {
  links$source <- match(links$source, nodes$name) - 1
  links$target <- match(links$target, nodes$name) - 1
}

# ---------------------------------------------------------
# Define base color scale
# ---------------------------------------------------------
colourScale <- 'd3.scaleOrdinal()
                .domain(["source","process","output","A","B"])
                .range(["#4e79a7","#59a14f","#e15759","#76b7b2","#f28e2b"])'

# ---------------------------------------------------------
# Build Sankey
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
  fontSize = 16,
  nodeWidth = 35,
  colourScale = colourScale
)

# ---------------------------------------------------------
# Enhance visuals with gradients via D3
# ---------------------------------------------------------
p <- onRender(p, "
  function(el, x) {
    var defs = d3.select(el).select('svg').append('defs');

    var gradients = {
      source: ['#4e79a7', '#a6cee3'],
      process: ['#59a14f', '#b2df8a'],
      output: ['#e15759', '#fbb4ae'],
      A: ['#76b7b2', '#ccebc5'],
      B: ['#f28e2b', '#fdd49e']
    };

    Object.keys(gradients).forEach(function(g) {
      var grad = defs.append('linearGradient')
        .attr('id', g + '-grad')
        .attr('x1', '0%').attr('y1', '0%')
        .attr('x2', '100%').attr('y2', '0%');
      grad.append('stop').attr('offset', '0%').attr('stop-color', gradients[g][0]);
      grad.append('stop').attr('offset', '100%').attr('stop-color', gradients[g][1]);
    });

    d3.select(el).selectAll('.node rect')
      .style('fill', function(d) { return 'url(#' + d.group + '-grad)'; })
      .style('stroke', '#444')
      .style('stroke-width', '1.5px')
      .attr('rx', 8).attr('ry', 8);

    d3.select(el).selectAll('.link')
      .style('stroke', function(d) { return 'url(#' + d.group + '-grad)'; })
      .style('stroke-opacity', 0.6);

    d3.select(el).selectAll('.node text')
      .style('fill', '#222')
      .style('font-size', '15px')
      .style('font-weight', '600')
      .style('font-family', 'Lato, sans-serif');
  }
")

# ---------------------------------------------------------
# Show Sankey
# ---------------------------------------------------------
p

