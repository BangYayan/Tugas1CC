#!/bin/sh

docker rm -f case4_web case4_generator 2>/dev/null || true

# Run nginx to serve files from case4/files on host port 8080
docker container run \
    -d \
    --name case4_web \
    -p 8089:80 \
    -v $(pwd)/files:/usr/share/nginx/html:ro \
    nginx:1.25-alpine

# Run a small generator (based on case1/run_process.sh) that writes jokes into the mounted files dir
docker container run \
    -dit \
    --name case4_generator \
    -e DELAY=10 \
    -v $(pwd)/files:/data \
    -v $(pwd)/script:/script \
    --workdir /data \
    alpine:3.18 \
    /bin/sh /script/getjokes.sh

echo "case4 stack started. Web: http://localhost:8089"