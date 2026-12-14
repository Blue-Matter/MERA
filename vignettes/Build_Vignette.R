library(knitr)
library(rmarkdown)

setwd("C:/Github/MERA/vignettes")
setwd("C:/Users/tcarruth/Documents/Github/MERA/vignettes")

render(input=paste0(getwd(),"/MERA.Rmd"), output_file="MERA-User-Guide.html", output_dir="../docs") # served by GitHub Pages from docs/



