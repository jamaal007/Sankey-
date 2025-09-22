# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(leaflet)
library(leaflet.extras)  # enables marker clustering
library(readr)           # for CSV import
library(readxl)        # if using Excel

# ---------------------------------------------------------
# Load your dataset (replace with your own file)
# ---------------------------------------------------------
# Must have columns: Name, Latitude, Longitude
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
# Create interactive clustered map
# ---------------------------------------------------------
leaflet(data) %>%
  addProviderTiles("CartoDB.Positron") %>%   # clean modern basemap
  addCircleMarkers(
    ~Longitude, ~Latitude,
    color = ~pal(Cluster),
    label = ~paste0("<b>Name:</b> ", Name, "<br><b>Cluster:</b> ", Cluster),
    radius = 6,
    stroke = TRUE,
    weight = 2,
    fillOpacity = 0.85,
    clusterOptions = markerClusterOptions()  # <-- clustering enabled here
  ) %>%
  addLegend("bottomright", pal = pal, values = ~Cluster,
            title = "Cluster", opacity = 1)
