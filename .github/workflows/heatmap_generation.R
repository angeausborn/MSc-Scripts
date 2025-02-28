#Load readxl package.
library(readxl)

#Import excel file with amplicon coverage values.
KP_3_1_Heat_Map <- read_excel("Desktop/KP.3.1 Heat Map.xlsx")
View(KP_3_1_Heat_Map)  

#Convert excel file to data frame, label rows as PCR protocols, and remove column with PCR protocol names.
KP31_DF <- data.frame(KP_3_1_Heat_Map, row.names = KP_3_1_Heat_Map$`PCR Protocol`)
KP31_DF_2 <- subset(KP31_DF, select = -c(PCR.Protocol))
View(KP31_DF_2)

#Convert data frame to numeric data matrix.
KP31_matrix <- data.matrix(KP31_DF_2)
View(KP31_matrix)

#Create colour palette for heatmap.
color <- colorRampPalette(c("#001B3B", "#809a03", "#b2bc00", "#efcf42", "#f5b01a", "#ff9900"))(256)

#Generate heatmap from numeric data matrix.
KP31_HeatMap2 <- heatmap(KP31_matrix, na.rm = FALSE, keep.dendro = FALSE, Rowv = NA, Colv = NA, scale = "row", col = color)
