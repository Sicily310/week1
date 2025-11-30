library(sf)
library(tidyverse)
# week 1 practical

shape <- st_read("/Users/sicily/Documents/CASA/GIS/week1/statsnz-territorial-authority-2018-generalised-SHP/territorial-authority-2018-generalised.shp")
summary(shape)
plot(shape)
data <- read_csv("/Users/sicily/Documents/CASA/GIS/week1/2018-SA1.csv")
shape2 <- shape%>%
  merge(.,
        employed_2018,
        by.x="TA2018_V_1", 
        by.y="Area_Description")
library(tmap)
tmap_mode("plot")
# change the fill to your column name if different
my_map<-shape2 %>%
  qtm(.,fill = "Paid employee")

my_map