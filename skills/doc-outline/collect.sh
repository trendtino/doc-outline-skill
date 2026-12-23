#!/bin/sh
# Doc outline environment helper
case "$1" in
  s1)
    docker rm -f r154nfs >/dev/null 2>&1
    docker run -d --name r154nfs --privileged --network host --entrypoint sleep redis:7-alpine 86400 >/dev/null
    docker exec r154nfs mkdir -p /mnt/vm
    docker exec r154nfs mount -t nfs -o ro,nolock,vers=3 192.168.74.20:/nfs-share/VMBackup /mnt/vm
    echo MRC=$?
    docker exec r154nfs ls /mnt/vm | head -120
    docker exec r154nfs df -h /mnt/vm
    ;;
  x)
    shift
    docker exec r154nfs sh -c "$*"
    ;;
  run)
    shift
    sh -c "$*"
    ;;
  *)
    sh -c "$*"
    ;;
esac
