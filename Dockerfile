# PACKTRACK - GnuCOBOL okruženje za kompajliranje i dnevnu obradu
# Autor: Boris Janjetovic
#
#   docker build -t packtrack .
#   docker run --rm -v "$PWD/work:/app/work" packtrack     # dnevna obrada
#   docker run --rm packtrack make test                     # testovi
FROM ubuntu:24.04

RUN apt-get update \
 && apt-get install -y --no-install-recommends gnucobol make diffutils \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .
RUN make all

CMD ["./jcl/PKTDNEV.sh"]
