#!/bin/bash

export timestamp=$(date +%Y%m%d_%H%M%S) && \
export volume_path=$(pwd)/jmeter-scripts && \
export jmeter_path=/mnt/jmeter && \
docker run \
  --volume "${volume_path}":${jmeter_path} \
  jmeter \
  -n \
  -t ${jmeter_path}/$1 \
  -JINFLUXDB_HOST="host.docker.internal" \
  -JBACKEND_HOST="host.docker.internal" \
  -JBACKEND_PORT="5000" \
  -JLOGIN_PATH="/api/users/login" \
  -JCURRENT_PATH="/api/users/current" \
  -l ${jmeter_path}/results/result_${timestamp}.jtl \
  -j ${jmeter_path}/results/jmeter_${timestamp}.log 
