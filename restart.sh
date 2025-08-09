
#!/usr/bin/env bash

cur_dir="$(cd $(dirname $0) && pwd)"
cd $cur_dir
# set -e
"$cur_dir"/stop.sh
"$cur_dir"/start.sh
exit 0