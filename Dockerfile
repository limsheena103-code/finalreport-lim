FROM rocker/tidyverse:4.6.1 AS base

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

FROM rocker/tidyverse:4.6.1

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project
COPY --from=base /home/rstudio/project .

COPY makefile makefile
COPY finalproject2_Lim.Rmd finalproject2_Lim.Rmd

RUN mkdir code output data report
COPY code code
COPY data/trainmap.csv data/trainmap.csv
COPY output/elovl2.rds output/elovl2.rds

CMD ["sh", "-c", "make && mv finalproject2_Lim.html report/"]