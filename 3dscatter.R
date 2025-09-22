# ---------------------------------------------------------
# Install and load package
# ---------------------------------------------------------
# install.packages("plotly")
library(plotly)

# ---------------------------------------------------------
# Generate surface data (e.g., 3D wave surface)
# ---------------------------------------------------------
x <- seq(-10, 10, length.out = 50)
y <- seq(-10, 10, length.out = 50)
z <- outer(x, y, function(x, y) cos(sqrt(x^2 + y^2)))  # wave-like surface

# ---------------------------------------------------------
# Generate scatter data (points floating above surface)
# ---------------------------------------------------------
set.seed(123)
points_df <- data.frame(
  x = runif(30, -10, 10),
  y = runif(30, -10, 10)
)
points_df$z <- cos(sqrt(points_df$x^2 + points_df$y^2)) + rnorm(30, 0, 0.3) # noisy points

# ---------------------------------------------------------
# Combine surface + scatter
# ---------------------------------------------------------
fig <- plot_ly(
  x = x, y = y, z = z,
  type = "surface",
  colorscale = "Viridis",
  opacity = 0.8
) %>%
  add_trace(
    data = points_df,
    x = ~x, y = ~y, z = ~z,
    type = "scatter3d",
    mode = "markers",
    marker = list(size = 5, color = "red", symbol = "circle", opacity = 0.9),
    name = "Observed Points"
  ) %>%
  layout(
    title = "3D Surface with Floating Scatter Points",
    scene = list(
      xaxis = list(title = "X Axis"),
      yaxis = list(title = "Y Axis"),
      zaxis = list(title = "Z Axis"),
      bgcolor = "white"
    ),
    legend = list(title = list(text = "Legend"))
  )

# ---------------------------------------------------------
# Show interactive plot
# ---------------------------------------------------------
fig
