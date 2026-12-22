#!/bin/bash

set -e

docker run -d --name test-app -p 8080:80 my-app:test
sleep 3

if curl -sf http://localhost:8080 | grep -q "Hello"; then
	echo "Smoke Test passed"
else
	echo "Smoke Test failed"; exit 1
fi

docker rm -f test-app
