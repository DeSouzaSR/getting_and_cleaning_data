fileUrl <- "https://data.baltimorecity.gov/api/views/dz54-2aru/rows.csv?accessType=DOWNLOAD"

download.file(fileUrl, destfile = "data/raw/Baltimore_ATVES_Speed_Camera_-_Fixed.csv", method = "curl")
list.files("data/raw")

#path_file <- "data/raw/Baltimore_ATVES_Speed_Camera_-_Fixed.csv"

#df <- read.csv(path_file)



