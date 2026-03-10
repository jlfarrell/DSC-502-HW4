library(ggplot2)
library(MASS)
library(mgcv)   # needed for method = "gam"

cars93 <- MASS::Cars93

p_lm <- ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "#8fe388"
  ) +
  scale_x_continuous(
    name = "price (USD)",
    breaks = c(20, 40, 60),
    labels = c("$20,000", "$40,000", "$60,000")
  ) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)") +
  labs(title = "Smoothing Method: lm") +
  theme(plot.title = element_text(size = 14, color = "#8fe388"))

p_glm <- ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(
    method = "glm",
    se = TRUE,
    color = "#fe8d6d"
  ) +
  scale_x_continuous(
    name = "price (USD)",
    breaks = c(20, 40, 60),
    labels = c("$20,000", "$40,000", "$60,000")
  ) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)") +
  labs(title = "Smoothing Method: glm") +
  theme(plot.title = element_text(size = 14, color = "#fe8d6d"))

p_gam <- ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(
    method = "gam",
    formula = y ~ s(x),
    se = TRUE,
    color = "#7c6bea"
  ) +
  scale_x_continuous(
    name = "price (USD)",
    breaks = c(20, 40, 60),
    labels = c("$20,000", "$40,000", "$60,000")
  ) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)") +
  labs(title = "Smoothing Method: gam") +
  theme(plot.title = element_text(size = 14, color = "#7c6bea"))

p_lm
p_glm
p_gam