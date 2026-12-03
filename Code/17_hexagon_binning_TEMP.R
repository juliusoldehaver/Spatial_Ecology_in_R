# Plotting data in scatterplots with hexagon binning
library(terra)
library(imageRy)
# install.packages("hexbin")
library(hexbin)
library(ggplot2)
library(viridis)

im.list()

sentdol <- im.import("sentinel.dolomites")
n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l

# common plot
plot(sentdol[[1]], sentdol[[2]])
plot(sentdol[[1]], sentdol[[4]])

# passing data to a dataframe
blu <- as.data.frame(sentdol[[1]])
NIR <- as.data.frame(sentdol[[4]])

# checking the set 
head(blu)
head(NIR)

# hexagon binning
hb <- hexbin(blu[[1]], NIR[[4]], xbins=100)
plot(hb)

# using ggplot2 to create hexagon binning
rn <- data.frame(x=rnorm(10000), y=rnorm(10000))

# checking the dataset
pairs(rn)
hist(rn$x)
hist(rn$y)
head(rn)

# Applying the ggplot() funtion
#commong ggplot plot
ggplot(rn, aes(x=x, y=y)) + 
  geom_point() +
  coord_fixed()

#hexagon binning plot
ggplot(rn, aes(x=x, y=y)) + 
  geom_hex() +
  coord_fixed()
