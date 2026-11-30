#!/bin/bash
docker network create netLB
docker build -t im-nginx-lb tp-A
mkdir -p shared1 shared2

echo '<h1>Salut 1</h1>' > shared1/index.html
echo '<h1>Salut 2</h1>' > shared2/index.html

docker run -d  --rm \
	--name nginx1\
	-v $(pwd)/shared1:/usr/share/nginx/html:ro \
	-p 81:80 \
	--network netLB \
	nginx:latest

docker run -d --rm \
	--name nginx2\
	-v $(pwd)/shared2:/usr/share/nginx/html \
	-p 82:80 \
	--network netLB \
	nginx:latest

docker run -d --rm \
	-p83:80 \
	-v $(pwd):/srv \
	--network netLB \
	im-nginx-lb

