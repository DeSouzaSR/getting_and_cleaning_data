library(XML)

fileUrl <- "https://www.w3schools.com/xml/simple.xml"
destino <- tempfile(fileext = ".xml")

download.file(fileUrl, destfile = destino, method = "libcurl", mode = "wb")
doc <- xmlTreeParse(destino, useInternal = TRUE)

rootNode <- xmlRoot(doc)
xmlName(rootNode)
names(rootNode)

rootNode[[1]]

rootNode[[1]][[1]]
rootNode[[1]][[2]]

# Programtically extract the data from the XML file
xmlSApply(rootNode, xmlValue)

# Only names
xpathSApply(rootNode, "//name", xmlValue)

# Only price
xpathSApply(rootNode, "//price", xmlValue)

