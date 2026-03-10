library(tidyverse)
library(lubridate)
library(ggplot2)

load("preprint_growth.rda")

head(preprint_growth)

# part (a): create preprint_full
preprint_full <- preprint_growth %>%
  drop_na() %>%
  filter(count > 0, year(date) > 2004)

head(preprint_full)

# part (b): keep only bioRxiv and F1000Research
preprint_two <- preprint_full %>%
  filter(archive %in% c("bioRxiv", "F1000Research"))

head(preprint_two)

# parts (c) through (f): create the graph
ggplot(preprint_two, aes(x = date, y = count, color = archive)) +
  geom_line(linewidth = 1) +
  scale_color_manual(
    values = c("bioRxiv" = "#7c6bea", "F1000Research" = "#fe8d6d")
  ) +
  scale_x_date(limits = c(as.Date("2014-02-01"), NA)) +
  labs(
    title = "Preprint Counts",
    x = "date",
    y = "count",
    color = "archive"
  ) +
  theme(legend.position = "right")