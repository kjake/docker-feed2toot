# syntax=docker/dockerfile:1

# Base image pinned by digest for reproducibility and supply chain security
FROM cgr.dev/chainguard/wolfi-base@sha256:b703df354bf5476e0acc2480d13de2fd91515d2fb817820ccadc7bc5585917d0

# set version label
ARG BUILD_DATE
ARG VERSION
# Pin feed2toot-oauth version for supply chain security
ARG FEED2TOOT_VERSION=1.0.2
LABEL build_version="docker-feed2toot version:- ${VERSION} Build-date:- ${BUILD_DATE}"
LABEL maintainer="community"

# environment settings
ENV PYTHONIOENCODING=utf-8 \
    PYTHONUNBUFFERED=1 \
    TZ=Etc/UTC

# packages track the latest Wolfi builds; only python is held to its major version
RUN \
  echo "**** install packages ****" && \
  apk add -U --no-cache \
    python-3 \
    su-exec \
    supercronic \
    tzdata && \
  echo "**** install feed2toot-oauth ****" && \
  python3 -m venv /lsiopy && \
  /lsiopy/bin/pip install --no-cache-dir \
    "feed2toot-oauth==${FEED2TOOT_VERSION}" && \
  echo "**** remove pip from the runtime venv ****" && \
  /lsiopy/bin/pip uninstall -y pip && \
  echo "**** cleanup ****" && \
  rm -rf \
    /tmp/* \
    /root/.cache

# add local files
COPY root/ /

# ports and volumes
VOLUME /config

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["supercronic", "-passthrough-logs", "/etc/crontabs/abc"]
