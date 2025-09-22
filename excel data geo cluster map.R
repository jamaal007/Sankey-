# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(ggplot2)
library(maps)
library(readr)      # for reading CSV
library(readxl)   # if Excel (.xlsx) is needed

# ---------------------------------------------------------
# Load your dataset (replace "mydata.csv" with your file)
# ---------------------------------------------------------
# CSV file must have at least "Latitude" and "Longitude" columns
# data <- read_csv("mydata.csv")

# Example for Excel:
data <- read_excel("mydata.xlsx")

# ---------------------------------------------------------
# Apply K-means clustering
# ---------------------------------------------------------
k <- 4   # choose number of clusters
clustering <- kmeans(data[, c("Longitude", "Latitude")], centers = k)
data$Cluster <- as.factor(clustering$cluster)

# ---------------------------------------------------------
# Get world map (from 'maps' package)
# ---------------------------------------------------------
world_map <- map_data("world")

# ---------------------------------------------------------
# Plot geographical cluster map (visual enhanced)
# ---------------------------------------------------------
ggplot() +
  # Base map
  geom_polygon(data = world_map,
               aes(x = long, y = lat, group = group),
               fill = "gray90", color = "white") +
  
  # Cluster points
  geom_point(data = data,
             aes(x = Longitude, y = Latitude, color = Cluster),
             size = 4, alpha = 0.85) +
  
  # Cluster labels at centroids
  geom_text(data = aggregate(cbind(Longitude, Latitude) ~ Cluster, data, mean),
            aes(x = Longitude, y = Latitude, label = Cluster, color = Cluster),
            size = 5, fontface = "bold") +
  
  # Theme & styling
  scale_color_brewer(palette = "Set2") +
  coord_fixed(1.3) +
  theme_minimal(base_size = 14) +
  labs(title = "Geographical Cluster Map",
       subtitle = "Clusters visualized using K-means",
       x = "Longitude", y = "Latitude", color = "Cluster") +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 18),
        plot.subtitle = element_text(hjust = 0.5, size = 12),
        panel.grid.major = element_line(color = "gray80", linetype = "dashed"))
