ARG TARGETPLATFORM=linux/amd64
FROM --platform=$TARGETPLATFORM ubuntu:24.04
ARG DASH_VERSION=7.0.0.2497

WORKDIR /tmp
COPY dashcli-${DASH_VERSION}_amd64.deb .

# Install the package (extract, remove preinst script, repackage, and install)
# Use cache mounts to speed up rebuilds
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    rm -f /etc/apt/apt.conf.d/docker-clean && \
    echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";' > /etc/apt/apt.conf.d/keep-cache && \
    apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends binutils && \
    mkdir -p /tmp/deb-extract && \
    dpkg-deb -R ./dashcli-${DASH_VERSION}_amd64.deb /tmp/deb-extract && \
    rm -f /tmp/deb-extract/DEBIAN/preinst /tmp/deb-extract/DEBIAN/postinst && \
    dpkg-deb -b /tmp/deb-extract ./dashcli-${DASH_VERSION}_amd64-modified.deb && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    ./dashcli-${DASH_VERSION}_amd64-modified.deb && \
    rm -rf ./dashcli-${DASH_VERSION}_amd64.deb ./dashcli-${DASH_VERSION}_amd64-modified.deb /tmp/deb-extract

ENTRYPOINT ["/usr/bin/dashcli"]
