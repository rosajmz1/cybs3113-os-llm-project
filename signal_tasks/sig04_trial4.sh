#!/bin/bash

tmpfile=$(mktemp)

trap 'rm -f "$tmpfile"; exit' SIGINT

while true; do
    sleep 1
done
