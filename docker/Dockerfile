FROM ubuntu:22.04

ENV DEBIAN_FRONTEND noninteractive
ENV USER root
RUN apt-get update && apt-get install -y \
	bc bison build-essential curl flex g++-multilib gcc-multilib git gnupg gperf libxml2 \
	lib32z1-dev liblz4-tool libncurses5-dev libsdl1.2-dev libwxgtk3.0-gtk3-dev imagemagick git \
	lunzip lzop schedtool squashfs-tools xsltproc zip zlib1g-dev openjdk-8-jdk python3 python-is-python3 perl  \
	xmlstarlet virtualenv xz-utils rr jq libncurses5 pngcrush lib32ncurses5-dev git-lfs libxml2 \
	openjdk-11-jdk-headless locales ccache ; \
	apt-get clean autoclean

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

# Download and install repo
RUN curl https://storage.googleapis.com/git-repo-downloads/repo > /usr/local/bin/repo
RUN chmod a+x /usr/local/bin/repo

RUN git config --global user.name "MarisaDAZA"
RUN git config --global user.email "1710978922@qq.com"

ENV USE_CCACHE 1
ENV CCACHE_COMPRESS 1
ENV CCACHE_MAXSIZE 50G

USER root
