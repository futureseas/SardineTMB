library(tidyverse)
library(data.table)
library(sf)
library(here)

sf_use_s2(TRUE)

dir <- here(getwd())
source(here("functions.R"))

# Create data frame with dummy longitude = 0
CapeBlanco <- data.frame(lon = -134.1163, lat = 42.5)

# Convert to sf object (WGS84)
sf_wgs84 <- st_as_sf(df, coords = c("lon", "lat"), crs = 4326)

unfilteredCPSData <- fread(
  here(dir, "Data",
       "AllYears.Unfiltered.Canada.and.CPS.ATM.Survey.Data.csv"),
  sep = ",")

unfilteredCPSData.sf <- make_transect_sf(unfilteredCPSData, crs = 4326) 

splitArea.unfilteredCPSData.df <- unfilteredCPSData.sf |>
  mutate(mid_lat = st_coordinates(st_centroid(geometry))[, "Y"], 
         region = ifelse(mid_lat > CapeBlanco[,2], "North", "South")
  )

fwrite(splitArea.unfilteredCPSData.df,
       here(dir, 
            "splitArea.unfilteredCPSData.csv"), 
       sep = ",")
