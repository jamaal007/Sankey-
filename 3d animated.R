# ---------------------------------------------------------
# Install and load package
# ---------------------------------------------------------
# install.packages("plotly")
library(plotly)

# ---------------------------------------------------------
# Define grid for surface
# ---------------------------------------------------------
x <- seq(-10, 10, length.out = 50)
y <- seq(-10, 10, length.out = 50)

# Time steps (frames of animation)
t_seq <- seq(0, 2*pi, length.out = 30)

# ---------------------------------------------------------
# Build animation frames
# ---------------------------------------------------------
frames <- lapply(1:length(t_seq), function(i) {
  t <- t_seq[i]
  
  # Moving surface (wave evolves with time)
  z <- outer(x, y, function(x, y) cos(sqrt(x^2 + y^2) - t))
  
  # Floating scatter points (slightly noisy, moving up/down)
  set.seed(i)
  points_df <- data.frame(
    x = runif(20, -10, 10),
    y = runif(20, -10, 10)
  )
  points_df$z <- cos(sqrt(points_df$x^2 + points_df$y^2) - t) + rnorm(20, 0, 0.2)
  
  list(
    data = list(
      list(
        type = "surface",
        x = x, y = y, z = z,
        colorscale = "Viridis",
        opacity = 0.8,
        showscale = FALSE
      ),
      list(
        type = "scatter3d",
        mode = "markers",
        x = points_df$x,
        y = points_df$y,
        z = points_df$z,
        marker = list(size = 5, color = "red", opacity = 0.9),
        name = "Observed Points"
      )
    ),
    name = paste("Frame", i)
  )
})

# ---------------------------------------------------------
# Combine into animated plot
# ---------------------------------------------------------
fig <- plot_ly() %>%
  animation_opts(
    frame = 100,    # ms per frame
    redraw = TRUE
  ) %>%
  layout(
    title = "Animated 3D Surface with Floating Points",
    scene = list(
      xaxis = list(title = "X Axis"),
      yaxis = list(title = "Y Axis"),
      zaxis = list(title = "Z Axis"),
      bgcolor = "white"
    )
  )

fig$x$frames <- frames  # add frames to plot

# ---------------------------------------------------------
# Show animation
# ---------------------------------------------------------
fig
