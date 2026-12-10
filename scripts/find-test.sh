#!/usr/bin/env bash

if [[ -z "$1" ]]; then
  echo "Usage: $0 <exit_code> [-n]" >&2
  exit 1
fi

code="$1"
flag="-l"   # default: files that DO contain the code

if [[ "$2" == "-n" || "$2" == "--neq" ]]; then
  flag="-L"  # files that do NOT contain the code
fi

find . -type f -name '*.exit' -print0 \
  | xargs -0 grep "$flag" -F "$code" \
  | xargs -0 -I{} printf "{}"  