FROM debian:latest

RUN apt-get update
RUN apt-get install -y luarocks
RUN luarocks install busted

WORKDIR /work
