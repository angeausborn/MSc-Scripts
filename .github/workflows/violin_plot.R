#Load libraries
library(ggplot2)
library(dplyr)
library(tidyr)
library(forcats)
library(viridis)
library(readxl)

#Load excel dataset.
data <- read_excel("PATH/FILE.xlsx")

#Convert dataset to a long form. 
data <- data %>% 
  gather(key="text", value="value") %>%
  mutate(text = gsub("\\.", " ",text)) %>%
  filter(text %in% c("WWGEN", "G1", "G2"))

#Plot the dataset as a violin plot.
p <- data %>%
  ggplot(aes(x=text, y=value, fill=text, color=text)) +
  geom_violin(width=1, size=0.5) +
  scale_fill_viridis(discrete=TRUE, option = "H") +
  scale_color_viridis(discrete=TRUE, option = "H") +
  theme(
    legend.position="none", #Do not show the legend.
    panel.grid.major = element_blank(), #Remove major gridlines.
    panel.grid.minor = element_blank(), #Remove minor gridlines.
    panel.background = element_rect(fill = NA, colour = "black"), #Remove background colour and make the outlines black.
    axis.text = element_text(colour = "black"), #Change the colour of the axis text.
    axis.title = element_text(colour = "black"), #Change the colour of the title text.
    axis.ticks.y = element_blank() #Remove tickmarks from the Y-axis.
  ) +
  coord_flip() + #Switch the X- and Y- axes to make the plot horizontal.
  xlab("PCR Protocol") + #Rename the X-axis.
  scale_x_discrete(limits = c("G2", "G1", "WWGEN"), #Label the violin plots by protocol.
                   position = "top") + #Place the violin plot labels at the top of the panel.
  ylab("Breadth of Genome Coverage (%)") #Rename the Y-axis.

p
