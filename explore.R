library(sf)
library(dplyr)
library(readr)



data <- readr::read_csv2("data/external/datatran2026.csv",locale=locale(encoding = "LATIN1"))


data <- sf::st_as_sf(data,coords = c("longitude","latitude"), crs = sf::st_crs("EPSG:4674"))


#install.packages("ggiraph")
library(ggiraph)
library(ggplot2)
#library(tmap)


ggplot(data ) +
  geom_sf_interactive(aes(fill = classificacao_acidente, col=classificacao_acidente),show.legend = "point") -> mapa
    #fill = "causa_acidente",
             #size = "mortos",
             #shape = "tipo_acidente",
             #fill_alpha = 0.7
              


#mapa <- tmap_leaflet(mapa)
mapa
