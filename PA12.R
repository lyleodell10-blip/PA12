# Name: Christopher Lyle O'Dell
# Course: COP2073C - R Programming
# Assignment: PA12
# Date: November 28, 2026

# Load ggplot2 (install once with install.packages("ggplot2") if needed).
library(ggplot2)

# Treat cylinder count as a categorical variable for grouping and color.
fuel_efficiency_plot <- ggplot(
  mtcars,
  aes(x = disp, y = mpg, group = factor(cyl), color = factor(cyl))
) +
  geom_line(alpha = 0.8) +
  labs(
    title = "Engine Displacement and Fuel Efficiency",
    subtitle = "Miles per gallon by engine cylinder count",
    x = "Engine displacement (cubic inches)",
    y = "Fuel efficiency (miles per US gallon)",
    caption = "Source: R mtcars dataset (32 automobiles)"
  ) +
  scale_color_discrete(name = "Number of cylinders") +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 12),
    plot.caption = element_text(hjust = 1)
  )

# Display the plot and save it in the current working directory.
print(fuel_efficiency_plot)
ggsave("fuel_efficiency_plot.png", plot = fuel_efficiency_plot,
       width = 9, height = 6, units = "in", dpi = 300, bg = "white")
