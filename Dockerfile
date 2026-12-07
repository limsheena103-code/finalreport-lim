FROM rocker/r-ver:4.6.1

RUN apt-get update && apt-get install -y --no-install-recommends pandoc make curl libuv1-dev && rm -rf /var/lib/apt/lists/*

WORKDIR /project

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json
RUN Rscript -e "renv::restore(prompt = FALSE)"

COPY makefile makefile
COPY finalproject2_Lim.Rmd finalproject2_Lim.Rmd
COPY code code
COPY data/trainmap.csv data/trainmap.csv
COPY output/elovl2.rds output/elovl2.rds

RUN mkdir -p report

CMD ["sh", "-c", "make && mv finalproject2_Lim.html report/"]