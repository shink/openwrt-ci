#!/bin/bash

# add helloworld feed source (ssr-plus)
sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default
