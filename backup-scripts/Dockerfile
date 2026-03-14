FROM alpine:latest
RUN apk add --no-cache etcd etcdctl && rm -rf /var/cache/apk/*
WORKDIR /backup
COPY etcd-backup.sh /usr/local/bin/etcd-backup
RUN chmod +x /usr/local/bin/etcd-backup
ENTRYPOINT ["etcd-backup"]