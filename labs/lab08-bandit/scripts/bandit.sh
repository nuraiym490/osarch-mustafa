#!/usr/bin/env bash

if [ "$#" -eq 0 ]; then
    echo "error: level is missing" >&2
    echo "usage: $0 <level>" >&2
    exit 1
fi

if [ "$#" -gt 1 ]; then
    echo "error: expected one argument, got $#" >&2
    echo "usage: $0 <level>" >&2
    exit 1
fi

level="$1"

if ! [[ "$level" =~ ^[0-9]+$ ]]; then
    echo "error: level must be a number, got '$level'" >&2
    echo "usage: $0 <level>" >&2
    exit 1
fi


level=$((10#$level))

if [ "$level" -gt 33 ]; then
    echo "error: level must be between 0 and 33, got $level" >&2
    exit 1
fi

ssh "bandit${level}@bandit.labs.overthewire.org" -p 2220
