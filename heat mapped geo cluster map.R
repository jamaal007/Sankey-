# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(leaflet)
library(leaflet.extras)  # clustering + heatmaps
library(readr)           # for CSV import
library(readxl)        # if Excel input is used

# ---------------------------------------------------------
# Load dataset (replace with your own file)
# ---------------------------------------------------------
# CSV must have: Name, Latitude, Longitude
# data <- read_csv("mydata.csv")

# Example Excel:
data <- read_excel("mydata.xlsx")

# ---------------------------------------------------------
# Apply K-means clustering
# ---------------------------------------------------------
k <- 4   # number of clusters
clustering <- kmeans(data[, c("Longitude", "Latitude")], centers = k)
data$Cluster <- as.factor(clustering$cluster)

# ---------------------------------------------------------
# Define color palette for clusters
# ---------------------------------------------------------
pal <- colorFactor(palette = "Set2", domain = data$Cluster)

# ---------------------------------------------------------
# Create interactive map with both markers & heatmap
# ---------------------------------------------------------
leaflet(data) %>%
  addProviderTiles("CartoDB.Positron") %>%   # clean background map
  
  # Clustered circle markers
  addCircleMarkers(
    ~Longitude, ~Latitude,
    color = ~pal(Cluster),
    label = ~paste0("<b>Name:</b> ", Name, "<br><b>Cluster:</b> ", Cluster),
    radius = 6,
    stroke = TRUE,
    weight = 2,
    fillOpacity = 0.85,
    clusterOptions = markerClusterOptions()
  ) %>%
  
  # Heatmap layer (hotspots)
  addHeatmap(
    lng = ~Longitude, lat = ~Latitude,
    blur = 20, max = 0.05, radius = 15, 
    gradient = "YlOrRd"   # Yellow → Orange → Red gradient
  ) %>%
  
  # Add legend for clusters
  addLegend("bottomright", pal = pal, values = ~Cluster,
            title = "Cluster", opacity = 1)
