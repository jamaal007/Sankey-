# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(leaflet)
library(readr)    # for CSV import
library(readxl) # if using Excel

# ---------------------------------------------------------
# Load your dataset (replace "mydata.csv" with your file)
# ---------------------------------------------------------
# Example CSV should have: Name, Latitude, Longitude
# data <- read_csv("mydata.csv")

# Example Excel:
data <- read_excel("mydata.xlsx")

# ---------------------------------------------------------
# Apply K-means clustering
# ---------------------------------------------------------
k <- 4   # choose number of clusters
clustering <- kmeans(data[, c("Longitude", "Latitude")], centers = k)
data$Cluster <- as.factor(clustering$cluster)

# ---------------------------------------------------------
# Define color palette for clusters
# ---------------------------------------------------------
pal <- colorFactor(palette = "Set2", domain = data$Cluster)

# ---------------------------------------------------------
# Create interactive leaflet map
# ---------------------------------------------------------
leaflet(data) %>%
  addProviderTiles("CartoDB.Positron") %>%   # nice clean background
  addCircleMarkers(
    ~Longitude, ~Latitude,
    color = ~pal(Cluster),
    label = ~paste0("Name: ", Name, "<br>Cluster: ", Cluster),
    radius = 6,
    stroke = TRUE,
    weight = 2,
    fillOpacity = 0.8
  ) %>%
  addLegend("bottomright", pal = pal, values = ~Cluster,
            title = "Cluster", opacity = 1)
