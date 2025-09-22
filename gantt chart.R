# ---------------------------------------------------------
# Load required packages
# ---------------------------------------------------------
# install.packages("gapminder")
library(gapminder)
library(ggplot2)

# ---------------------------------------------------------
# Static plot of GDP vs Life Expectancy
# ---------------------------------------------------------
ggplot(gapminder, aes(gdpPercap, lifeExp, size = pop, colour = country)) +
  geom_point(alpha = 0.7, show.legend = FALSE) +
  scale_size(range = c(2, 12)) +
  scale_x_log10() +
  facet_wrap(~continent) +
  labs(
    title = 'GDP vs Life Expectancy',
    x = 'GDP per capita',
    y = 'Life Expectancy'
  )
