# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
# install.packages("gapminder")
# install.packages("gganimate")
library(gapminder)
library(ggplot2)
library(gganimate)

# ---------------------------------------------------------
# Animated plot of GDP vs Life Expectancy
# ---------------------------------------------------------
p <- ggplot(gapminder, aes(gdpPercap, lifeExp, size = pop, colour = country)) +
  geom_point(alpha = 0.7, show.legend = FALSE) +
  scale_size(range = c(2, 12)) +
  scale_x_log10() +
  facet_wrap(~continent) +
  labs(
    title = 'Year: {frame_time}',
    x = 'GDP per capita',
    y = 'Life Expectancy'
  ) +
  transition_time(year) +
  ease_aes('linear')

# ---------------------------------------------------------
# Render animation
# ---------------------------------------------------------
animate(p, nframes = 200, fps = 20, width = 800, height = 600, renderer = gifski_renderer())

# Save to file (optional)
# anim_save("gapminder_animation.gif", animation = last_animation())
