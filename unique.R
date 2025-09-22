# install.packages("ggalluvial")
# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
library(ggplot2)
library(ggalluvial)

# ---------------------------------------------------------
# Create dataset for flows
# ---------------------------------------------------------
data <- data.frame(
  Source   = c("Source A", "Source B", "Source A", "Process 1", "Process 1", "Process 2"),
  Target   = c("Process 1", "Process 1", "Process 2", "Output X", "Output Y", "Output Y"),
  Value    = c(10, 5, 3, 7, 2, 6)
)

# ---------------------------------------------------------
# Build Sankey (alluvial) plot
# ---------------------------------------------------------
ggplot(data = data,
       aes(axis1 = Source, axis2 = Target, y = Value)) +
  geom_alluvium(aes(fill = Source), width = 0.25, alpha = 0.8, knot.pos = 0.4) +
  geom_stratum(width = 0.4, fill = "gray80", color = "gray40") +
  geom_text(stat = "stratum", aes(label = after_stat(stratum)),
            size = 5, fontface = "bold", color = "black") +
  scale_x_discrete(limits = c("Source", "Target"), expand = c(.05, .05)) +
  scale_fill_brewer(type = "qual", palette = "Set2") +
  theme_minimal(base_size = 14) +
  theme(
    legend.position = "none",
    panel.grid = element_blank(),
    axis.title = element_blank(),
    axis.text.y = element_blank(),
    axis.ticks = element_blank()
  )
