# ---------------------------------------------------------
# Install required package (if not already installed)
# ---------------------------------------------------------
# install.packages("plotly")

library(plotly)

# ---------------------------------------------------------
# Create sample dataset
# ---------------------------------------------------------
set.seed(123)
df <- data.frame(
  x = rnorm(50),
  y = rnorm(50),
  z = rnorm(50),
  group = sample(c("A", "B"), 50, replace = TRUE)
)

# ---------------------------------------------------------
# Make 3D scatter plot
# ---------------------------------------------------------
fig <- plot_ly(
  df,
  x = ~x, y = ~y, z = ~z,
  color = ~group,          # Color by group
  colors = c("tomato", "steelblue"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6, opacity = 0.8)
)

# Show plot
fig