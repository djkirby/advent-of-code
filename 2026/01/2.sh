#!/bin/bash

awk '{c[$0]++}END{for (i in c) print c[i], i}' input | sort -n | head -n 3 | awk 'BEGIN{t=1}{t*=$2}END{print t}'
