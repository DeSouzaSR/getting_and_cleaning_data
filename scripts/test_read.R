# # Check if the data/raw directory exists, if not create it
# if(!file.exists("data/raw")) {
#   dir.create("data/raw", recursive = TRUE)
# }
# 
# # Download
# fileUrl <- "https://data.baltimorecity.gov/api/views/dz54-2aru/rows.csv?accessType=DOWNLOAD"
# download.file(fileUrl, destfile = "data/raw/Baltimore_ATVES_Speed_Camera_-_Fixed.csv", method = "curl")
# list.files("data/raw")

path_file <- "data/raw/Baltimore_ATVES_Speed_Camera_-_Fixed.csv"
cameraData <- read.csv(path_file)



