FROM rocker/shiny

# add the maintainer of this Docker image (this should be you in this case)
LABEL maintainer "Adrian Hordyk <adrian@bluematterscience.com>"

# system libraries of general use
# # RUN apt-get update && apt-get install -y \
#     sudo \
#     build-essential \
#     pandoc \
#     openssl 
#     
# RUN apt-get update && apt-get install -y \
#     libssl-dev 
# 
# RUN apt-get update && apt-get install -y \
#     libcairo2-dev 
#     
# RUN apt-get update && apt-get install -y \
#     libxt-dev 
# 
# RUN apt-get update && apt-get install -y \
#     libxml2-dev \ 
#     libssl-dev \
#     libssh2-1-dev \
#     libfontconfig1-dev 
# 
# pandoc-citeproc \ removed from below pandoc May 2024 when migrating to AWS Graviton

# install basic shiny functionality to R
# RUN R -e "install.packages(c('shiny', 'rmarkdown', 'remotes', 'openMSE'), repos='https://cloud.r-project.org/')"
RUN R -e "install.packages(c('remotes', 'openMSE'), repos='https://cloud.r-project.org/')"

# install Github versions of openMSE packages	 
RUN R -e "remotes::install_github(c('blue-matter/MSEtool', 'blue-matter/DLMtool', 'blue-matter/SAMtool', 'blue-matter/MSEextra'))"

# install R package from shiny_live branch
RUN R -e "remotes::install_github('blue-matter/MERA', 'shiny_live')"

# instruct Docker to expose port 3838 to the outside world
# (otherwise it will not be possible to connect to the Shiny application)
EXPOSE 3838

# finally, instruct how to launch the Shiny app when the container is started
CMD ["R", "-e", "MERA::MERA(host='0.0.0.0', port=3838)"]
