# Libraries
library(ggplot2)
library(dplyr)
library(tidyr)
library(forcats)
library(viridis)

# Load dataset from github
data <- read_excel("Desktop/R Data/Input/BreadthCoverage/Breadth of Coverage Manual.xlsx")

# Data is at wide format, we need to make it 'tidy' or 'long'
data <- data %>% 
  gather(key="text", value="value") %>%
  mutate(text = gsub("\\.", " ",text)) %>%
  mutate(value = round(as.numeric(value),0)) %>%
  filter(text %in% c("Almost Certainly","Very Good Chance","We Believe","Likely","About Even", "Little Chance", "Chances Are Slight", "Almost No Chance"))

# Plot
p <- data %>%
  mutate(text = fct_reorder(text, value)) %>% # Reorder data
  ggplot( aes(x=text, y=value, fill=text, color=text)) +
  geom_violin(width=1, size=0.5) +
  scale_fill_viridis(discrete=TRUE, option = "H") +
  scale_color_viridis(discrete=TRUE, option = "H") +
  theme(
    legend.position="none"
  ) +
  coord_flip() + # This switch X and Y axis and allows to get the horizontal version
  xlab("") +
  ylab("Breadth of Genome Coverage (%)")

p

