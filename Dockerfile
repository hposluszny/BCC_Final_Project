FROM rocker/tidyverse:4.6.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends make pandoc libnode-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /project

COPY .Rprofile renv.lock Makefile ./
COPY renv/activate.R renv/settings.json renv/
RUN make install

COPY BCC_Analysis.Rmd ./
COPY code/ code/
COPY data/BCC_synthetic.csv data/

CMD ["sh", "-c", "make && cp output/BCC_Analysis.html /report/BCC_Analysis.html"]