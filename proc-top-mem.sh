#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash proc-top-mem.sh [-n COUNT] [--cpu]"
  echo "Display top processes sorted by memory (default) or CPU usage."
}

count=10
sort_key="-%mem"
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    -n|--count)
      count="${2:-10}"
      shift 2
      ;;
    --cpu)
      sort_key="-%cpu"
      shift
      ;;
    *)
      shift
      ;;
  esac
done

ps -eo pid,user,%mem,%cpu,comm --sort="$sort_key" | head -n "$((count + 1))"
