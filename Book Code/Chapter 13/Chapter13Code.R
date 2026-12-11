# R From Scratch: An Intro to Data Analytics
# Chapter 13: Advanced Data Visualization and Communication

library(ggplot2)
library(dplyr)
library(stringr)

# Advanced Customization ----

## Customizing Themes ----
# Load the RPG dataset
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# Create a scatter plot of Magic vs. Level (x = Level, y = Magic)
p <- ggplot(RPG, aes(x = Level, y = Magic)) +
  geom_point() +
  labs(title = "Magic vs. Level",
       x = "Level",
       y = "Magic")

# Display the plot
p

# Customize the text appearance in the plot
p + theme(
  text = element_text(size = 20, family = "sans")
)

## Modifying Background and Gridlines ----
# Customize the background color and remove gridlines with element_blank()
p + theme(
  panel.background = element_rect(fill = "lightblue"),
  panel.grid = element_blank()
)

## Combining Theme Elements and Theme Order ----
# Combine multiple theme elements to create a custom theme
p + theme(
  text = element_text(size = 18, family = "mono"),
  panel.background = element_rect(fill = "lightblue"),
  panel.grid = element_blank(),
  plot.background = element_rect(fill = "gray")
)

# Order matters: always place a complete theme (like theme_minimal()) BEFORE theme().
# Putting theme_minimal() AFTER theme() silently erases your customizations!
p +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    panel.grid.minor = element_blank()
  )

## Customizing Axes ----
# Customize the appearance of axis tick labels
p + theme(
  axis.text = element_text(size = 14, color = "red", angle = 45)
)

# Customize the appearance of axis titles
p + theme(
  axis.title.x = element_text(size = 16, color = "blue", angle = 30),
  axis.title.y = element_text(size = 16, color = "blue", angle = 45)
)

# Customize the axis limits and ticks
p +
  scale_x_continuous(limits = c(0, 100), breaks = seq(0, 100, by = 20)) +
  scale_y_continuous(limits = c(0, 120), breaks = seq(0, 120, by = 20))

## Advanced Faceting ----
# Create a faceted plot by Class
p_facet <- ggplot(RPG, aes(x = Level, y = Magic)) +
  geom_point() +
  facet_grid(Class ~ .) +
  labs(title = "Magic vs. Level by Class",
       x = "Level",
       y = "Magic")

# Customize the appearance of facet strips
p_facet + theme(
  strip.text = element_text(size = 7, color = "red"),
  strip.background = element_rect(fill = "lightyellow")
)

# Create a faceted plot by Class and Final Boss outcome (FBoss)
p_multi_facet <- ggplot(RPG, aes(x = Level, y = Magic)) +
  geom_point() +
  facet_grid(Class ~ FBoss) +
  labs(title = "Magic vs. Level by Class and Final Boss",
       x = "Level",
       y = "Magic")

p_multi_facet + theme(
  strip.text = element_text(size = 6, color = "red"),
  strip.background = element_rect(fill = "lightyellow")
)

# Communication: Highlighting, Titles, and annotate() ----
# Use gray for context, color for the highlight, a title stating the finding,
# and annotate() (NOT geom_text()) for hand-placed callout labels.
# Note: geom_text() on a plot with data draws one copy of the label per row!
corvettes <- mpg |>
  filter(class == "2seater")

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(color = "gray70") +
  geom_point(data = corvettes, color = "red") +
  geom_point(data = corvettes, color = "red", shape = 1, size = 3) +
  annotate("text", x = 6.25, y = 30,
           label = "Corvettes: big engines,\naverage highway mileage",
           color = "red", size = 3.2) +
  annotate("segment", x = 6.3, xend = 6.25, y = 28.2, yend = 26.5,
           color = "red", arrow = arrow(length = unit(0.15, "cm"))) +
  annotate("rect", xmin = 1.7, xmax = 2.1, ymin = 39.5, ymax = 45,
           fill = NA, color = "darkgreen") +
  labs(
    title = "Big engines usually mean poor highway mileage. Not for the Corvette.",
    subtitle = "The five Corvettes get 23-26 mpg; other 5.7L+ cars get 14-18 mpg",
    x = "Engine displacement (litres)",
    y = "Highway miles per gallon",
    caption = "Source: fueleconomy.gov, 1999 and 2008 models (ggplot2::mpg)"
  ) +
  theme_minimal()

# Complex Plot Types ----

## Dual-Axis Plot ----
# Count characters who defeated the final boss at each level among magic classes
# Note: FBoss is logical (TRUE/FALSE) and the class spelling is "Battlemage" (lowercase m).
fboss_count <- RPG |>
  filter(FBoss == TRUE, Class %in% c("Magician", "Sorcerer", "Battlemage")) |>
  group_by(Level) |>
  summarise(n = n())

# Note: the scaling multiplier (here 5) is a visual choice that decides how the
# two axes align; always state it clearly or consider two separate panels.
scale_factor <- 5
p_dual_axis <- ggplot(
  RPG |> filter(Class %in% c("Magician", "Sorcerer", "Battlemage")),
  aes(x = Level, y = Magic)
) +
  geom_point(alpha = 0.5) +
  geom_col(data = fboss_count, aes(y = n * scale_factor),
           fill = "red", color = "red", alpha = 0.2) +
  scale_y_continuous(
    sec.axis = sec_axis(~ . / scale_factor, name = "Num. Defeated Final Boss")
  ) +
  labs(title = "Magic vs. Level and Final Boss Defeats",
       subtitle = "Classes: Magician, Sorcerer, and Battlemage",
       x = "Level",
       y = "Magic") +
  theme_minimal()

p_dual_axis

## Annotation and Inset Plots ----
# Find the lowest-level character among those with maximum Magic (Magic = 100)
top_magic_lowest_level <- RPG |>
  filter(Magic == max(Magic)) |>
  arrange(Level) |>
  head(1)

p_annotate <- ggplot(RPG, aes(x = Level, y = Magic)) +
  geom_point(color = "gray60") +
  geom_point(data = top_magic_lowest_level, color = "red", size = 3, shape = "circle open") +
  labs(title = "Magic vs. Level",
       x = "Level",
       y = "Magic") +
  theme_minimal()

p_annotate +
  annotate("text",
           x = top_magic_lowest_level$Level,
           y = top_magic_lowest_level$Magic + 5,
           label = "Lowest Level at Max Magic (Lvl 25)",
           color = "red", size = 3)

# Filter to the three magic classes (exact spelling: "Battlemage")
RPG_subset <- RPG |>
  filter(Class %in% c("Magician", "Sorcerer", "Battlemage"))

p_inset <- ggplot(RPG_subset, aes(x = Level, y = Magic)) +
  geom_point(alpha = 0.6) +
  labs(title = "Magic vs. Level",
       subtitle = "Classes: Magician, Sorcerer, Battlemage",
       x = "Level",
       y = "Magic") +
  theme_minimal()

# Create an inset histogram of the Level attribute
hist_level <- ggplot(RPG_subset, aes(x = Level)) +
  geom_histogram(bins = 20, fill = "lightblue", color = "black") +
  labs(title = "Distribution of Levels",
       x = "Level",
       y = "Frequency") +
  theme_minimal(base_size = 8)

# Add the inset plot using xmin/xmax/ymin/ymax to set all four boundaries
p_inset + annotation_custom(ggplotGrob(hist_level), xmin = 50, xmax = 100, ymin = 0, ymax = 40)

## Map Plots ----
# map_data() requires the `maps` package (install once with install.packages("maps"))
library(maps)

# Load map data for Florida counties
florida_map <- map_data("county", region = "florida") |>
  rename(County.Name = subregion, Longitude = long, Latitude = lat)
head(florida_map)

# Draw Florida counties (group = group keeps each county polygon separate)
ggplot(florida_map, aes(x = Longitude, y = Latitude, group = group)) +
  geom_polygon(fill = "lightgray", color = "black") +
  labs(title = "Map of Florida Counties",
       x = "Longitude",
       y = "Latitude") +
  theme_minimal() +
  coord_quickmap()

### Analyzing CO Levels by County (Florida, Jan-Jul 2023) ----
fl_co <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2012/FL_CO_MIN_D.csv")

co_by_county <- fl_co |>
  group_by(County.Name) |>
  summarise(Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE))

# Audit join keys before joining: 7 of 7 fail to match due to capitalization
co_by_county |>
  anti_join(florida_map, join_by(County.Name)) |>
  distinct(County.Name)

# Standardize to lowercase and re-audit (0 unmatched)
co_by_county <- co_by_county |>
  mutate(County.Name = tolower(County.Name))

co_by_county |>
  anti_join(florida_map, join_by(County.Name)) |>
  distinct(County.Name)

co_map <- florida_map |>
  left_join(co_by_county, join_by(County.Name))

# Use gray85 (not white) for NA so unmeasured counties do not look "clean/zero"
ggplot(co_map, aes(x = Longitude, y = Latitude, group = group, fill = Avg.CO)) +
  geom_polygon(color = "black", linewidth = 0.2) +
  scale_fill_viridis_c(option = "plasma", na.value = "gray85", name = "CO (ppm)") +
  labs(title = "Only 7 of Florida's 67 Counties Have a CO Monitor",
       subtitle = "Average daily carbon monoxide, Jan-Jul 2023",
       x = "Longitude",
       y = "Latitude",
       caption = "Gray: no CO monitor in county. Source: EPA daily CO data.") +
  theme_minimal() +
  coord_quickmap()

### For the Whole United States (Jan-Oct 2023) ----
us_map <- map_data("state") |>
  rename(State.Name = region, Longitude = long, Latitude = lat)

us_co <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2013/daily_42101_2023.csv")

# Check monitor counts per state: Arkansas's state-leading average comes from 1 monitor!
# Also note: both South Dakota and Delaware have zero rows in this file.
us_co |>
  group_by(State.Name) |>
  summarise(
    monitors = n_distinct(paste(County.Code, Site.Num)),
    Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE)
  ) |>
  arrange(desc(Avg.CO)) |>
  head(10)

co_by_state <- us_co |>
  group_by(State.Name) |>
  summarise(Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE)) |>
  mutate(State.Name = tolower(State.Name)) |>
  filter(!State.Name %in% c("alaska", "hawaii", "puerto rico"))

co_map_us <- us_map |>
  left_join(co_by_state, join_by(State.Name))

ggplot(co_map_us, aes(x = Longitude, y = Latitude, group = group, fill = Avg.CO)) +
  geom_polygon(color = "black", linewidth = 0.2) +
  scale_fill_viridis_c(option = "plasma", na.value = "gray85", name = "CO (ppm)") +
  labs(title = "Average CO Levels by State (Contiguous U.S., Jan-Oct 2023)",
       subtitle = "Caution: coloring whole states hides sparse monitor coverage",
       x = "Longitude",
       y = "Latitude",
       caption = "Gray: no data (Delaware, South Dakota). Source: EPA daily CO data.") +
  theme_minimal() +
  coord_quickmap()

### Better Alternative: Plot the Monitors as Points ----
# Because CO is measured at specific stations (not uniformly across a state),
# plotting individual monitor sites shows both CO levels and coverage gaps honestly.
sites <- us_co |>
  filter(!State.Name %in% c("Alaska", "Hawaii", "Puerto Rico")) |>
  group_by(State.Name, County.Code, Site.Num, Latitude, Longitude) |>
  summarise(Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE), .groups = "drop")

nrow(sites)

ggplot() +
  geom_polygon(data = us_map, aes(x = Longitude, y = Latitude, group = group),
               fill = "gray95", color = "gray60", linewidth = 0.2) +
  geom_point(data = sites, aes(x = Longitude, y = Latitude, color = Avg.CO), size = 1.8) +
  scale_color_viridis_c(option = "plasma", name = "CO (ppm)") +
  labs(title = "U.S. Carbon Monoxide Monitors Cluster in Cities and Coasts",
       subtitle = "228 contiguous U.S. monitoring sites, Jan-Oct 2023",
       caption = "Source: EPA daily CO data (daily_42101_2023.csv)") +
  coord_quickmap() +
  theme_void()
