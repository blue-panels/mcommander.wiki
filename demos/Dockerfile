# Image that records the demo GIFs used in the wiki and in the repo README.
#
# It pins the mc revision being demoed, so a tape keeps rendering the demo of
# that revision instead of following whatever HEAD looks like today.
#
#   docker build --build-arg MC_REF=v6.0.1 -t mcdev-demos .
#
# The base image already ships ttyd, ffmpeg, chromium and the JetBrains Mono
# fonts that the tapes ask for; only the mc build toolchain is added here.

FROM ghcr.io/charmbracelet/vhs:latest

ARG MC_REPO=https://github.com/blue-panels/mc6.git
ARG MC_REF=master

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        autoconf \
        automake \
        libtool \
        gettext \
        autopoint \
        pkg-config \
        gcc \
        make \
        git \
        ca-certificates \
        libglib2.0-dev \
        libslang2-dev \
        libarchive-dev \
        libmagic-dev \
        p7zip-full \
    && rm -rf /var/lib/apt/lists/*

# The tree is kept after the build: git-panel.tape browses it as a real
# repository, and several tapes show src/ in a panel.
RUN git clone --depth 200 --single-branch --branch "$MC_REF" "$MC_REPO" /src/mc

WORKDIR /src/mc

# Plugin set is pinned explicitly rather than autodetected, so the plugin
# drive menu has the same entries on every build.
RUN ./autogen.sh \
    && ./configure \
        --prefix=/usr \
        --sysconfdir=/etc \
        --libexecdir=/usr/libexec \
        --enable-mclib \
        --with-internal-edit \
        --with-diff-viewer \
        --with-screen=slang \
        --enable-mcterm=yes \
        --enable-panel-plugin-arcmc=yes \
        --enable-panel-plugin-ftp=no \
        --enable-panel-plugin-s3=no \
        --enable-panel-plugin-mongo=no \
    && make -j"$(nproc)" \
    && make install

# git-panel.tape needs an uncommitted change to show. Keep this to a single
# file so the panel has exactly one modified entry.
RUN printf '/* demo: local modification shown by the git panel */\n' \
        > /tmp/demo-hunk \
    && cat src/panel-plugins/arcmc/arcmc.c >> /tmp/demo-hunk \
    && mv /tmp/demo-hunk src/panel-plugins/arcmc/arcmc.c

WORKDIR /demo

# aspell keeps the mcedit spell plugin quiet: without it the plugin pops an
# "Aspell is not installed" dialog on open, which the fold demo would hit.
# Installed after the mc build so that build layer stays cached.
RUN apt-get update \
    && apt-get install -y --no-install-recommends aspell aspell-en \
    && rm -rf /var/lib/apt/lists/*

# A plain prompt for the embedded-terminal demo, so mcterm.tape shows "$ "
# instead of the base image's coloured prompt with escaped bracket codes.
ENV SHELL=/bin/bash
RUN printf 'PS1="\\$ "\n' > /root/.bashrc

COPY demo.keymap sample.json sample.log sample.c sample.dbf /demo/
COPY arcmc.tape git-panel.tape panel-hide.tape viewer-filter.tape viewer-tree.tape mcterm.tape fold.tape mcstruct.tape skineditor.tape /demo/tapes/

ENV MC_KEYMAP=/demo/demo.keymap \
    TERM=xterm-256color
