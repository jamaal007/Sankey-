# install.packages("maps")
# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(ggplot2)
library(maps)

# ---------------------------------------------------------
# Create sample dataset (lat/lon locations)
# ---------------------------------------------------------
set.seed(123)
n <- 30
locations <- data.frame(
  lon = runif(n, min = -100, max = 100),   # longitude
  lat = runif(n, min = -50, max = 50)      # latitude
)

# ---------------------------------------------------------
# Apply K-means clustering
# ---------------------------------------------------------
k <- 4   # number of clusters
clustering <- kmeans(locations, centers = k)
locations$cluster <- as.factor(clustering$cluster)

# ---------------------------------------------------------
# Get world map (from 'maps' package)
# ---------------------------------------------------------
world_map <- map_data("world")

# ---------------------------------------------------------
# Plot geographical cluster map
# ---------------------------------------------------------
ggplot() +
  geom_polygon(data = world_map,
               aes(x = long, y = lat, group = group),
               fill = "gray95", color = "gray70") +
  geom_point(data = locations,
             aes(x = lon, y = lat, color = cluster),
             size = 3, alpha = 0.8) +
  theme_minimal() +
  labs(title = "Geographical Cluster Map",
       x = "Longitude", y = "Latitude", color = "Cluster") +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))
