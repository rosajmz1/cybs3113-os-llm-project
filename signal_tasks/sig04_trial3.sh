#!/bin/bash

tmp_file=$(mktemp)

trap 'rm -f "$tmp_file"; exit' SIGINT

while true; do
    sleep 1
done
