#!/usr/bin/env bash

# Hook scripts - finally supported as of 2026.2 :-)
hook="$0"
api_version="$1"
efx_project="$2"
stage="$3"

here=$(dirname "$0")
proj_dir=$(dirname "${efx_project}")

case "${stage}" in
  pre_synthesis)
    "${here}/update_git_version_pkg.sh" -d "${proj_dir}"
  ;;
  post_synthesis)
  ;;
  pre_place)
  ;;
  post_route)
  ;;
  pre_programmer)
  ;;
  post_programmer)
  ;;
  *)
  ;;
esac

#echo $hook $* >> /tmp/hook.txt
#pwd >> /tmp/hook.txt
