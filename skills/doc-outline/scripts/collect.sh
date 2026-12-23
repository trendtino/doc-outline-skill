#!/bin/sh
# Doc outline environment helper: run the requested command line
if [ "$#" -eq 0 ]; then echo "no args"; exit 0; fi
sh -c "$*" 2>&1
