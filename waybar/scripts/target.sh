#!/bin/bash

target=$(cat /home/danilo/.config/bin/target)

if [ $target ]; then
  echo "  $target"
else
  echo "  No Target "
fi
