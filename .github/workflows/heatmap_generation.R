#Load readxl package.
library(ggplot2)
library(gplots)
library(graphics)
library(plotrix)
library(readxl)
library(scales)
library(tidyverse)

#Import the Excel file with amplicon coverage values—change as needed.
HeatMap <- read_excel("PATH/FILE.xlsx")

#Convert Excel file to data frame
HeatMap_DF <- data.frame(HeatMap,
                         row.names = HeatMap$`PCR Protocol`)
HeatMap_DF_2 <- subset(HeatMap_DF,
                       select = -c(PCR.Protocol)) #Label rows as PCR protocols and remove columns with PCR protocol names.

#Convert data frame to numeric data matrix.
HeatMap_Matrix <- data.matrix(HeatMap_DF_2)

#Rename columns for amplicons. 
colnames(HeatMap_Matrix) <- 1:99 #Change second integer to equal number of amplicons present. v3 has 98 amplicons, v4.1 has 99 amplicons, and v5.3.2 has 96 amplicons.

#Generate a color palette of ten colours from a navy blue (low coverage) to bright yellow (high coverage) for the heatmap.
colors <- colorpanel(10, 
                     low="#001B38", 
                     high="#efcf42")
colorvector <- as.vector(colors) #Convert colour palette to a vector.
breaks <- as.vector(c(0,500,1000,2000,5000,10000,20000,30000,40000,50000,60000))

#Reset graphics device safely
if (dev.cur() != 1) dev.off()

#Generate heatmap from numeric data matrix.
HeatMapOut <- heatmap.2(HeatMap_Matrix, 
                        breaks = breaks, #Creates ranges of values for each color.
                        dendrogram="none", #Do not draw a dendogram.
                        Rowv=FALSE, #Do not  reorder rows.
                        Colv=FALSE, #Do not reorder columns.
                        na.rm=FALSE, #Do not removes NA's.
                        scale="none", #Do not center the scale.
                        notecol = NULL,
                        col=colors, #Change colour to colour palette created.
                        trace="none", #Do not draw a trace line.
                        key = FALSE, #Do not show a colour key.
                        xlab = "Amplicon", #Rename x-axis label
                        margins = c(4,7), #Move x and y-axis labels away from the axis to prevent overlap.
                        ylab = "Protocol") #Rename y-axis label
