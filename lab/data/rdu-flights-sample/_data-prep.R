# Lab 8 data prep: a single random sample of RDU flights from 2024
#
# Population: all flights out of RDU in 2024 (the data used in Lab 7),
# stored outside this repo at admin/ghclass/lab/files-to-add/rdu-flights.csv
#
# Output: rdu-flights-sample.csv -- 100 randomly sampled flights that departed
# (i.e., have a non-missing departure delay)

library(tidyverse)
library(here)

rdu_flights <- read_csv(
  here("..", "admin", "ghclass", "lab", "files-to-add", "rdu-flights.csv")
)

set.seed(199)
rdu_flights_sample <- rdu_flights |>
  filter(!is.na(dep_delay)) |>
  slice_sample(n = 100)

write_csv(
  rdu_flights_sample,
  here("lab", "data", "rdu-flights-sample", "rdu-flights-sample.csv")
)

# For reference (not shared with students): population slope for predicting
# dep_delay from distance, among flights that departed
rdu_flights |>
  filter(!is.na(dep_delay)) |>
  lm(dep_delay ~ distance, data = _) |>
  coef()
