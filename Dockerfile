FROM alpine:3.17 as downloader

ARG HCLOUD_VERSION=1.72.1

RUN apk update &&       \
    apk add --no-cache curl

RUN curl -fSsL https://github.com/hetznercloud/cli/releases/download/v$HCLOUD_VERSION/hcloud-linux-amd64.tar.gz -o /tmp/hcloud-linux-amd64.tar.gz && \
    tar xzf /tmp/hcloud-linux-amd64.tar.gz -C /tmp && \
    ls -la /tmp/ && \
    chmod +x /tmp/hcloud

FROM alpine:3.17

COPY --from=downloader /tmp/hcloud /hcloud

LABEL "name"="action-hcloud"
LABEL "version"="$HCLOUD_VERSION"
LABEL "maintainer"="Jawher Moussa"
LABEL "repository"="https://github.com/jawher/action-hcloud"
LABEL "homepage"="https://github.com/jawher/action-hcloud"

COPY entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
CMD [ "help" ]
