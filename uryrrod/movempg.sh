#!/usr/bin/env bash

cd /home/motion
# we use stratford's FQDN here because the filestore CNAME is still inaccessible from outside our network
rsync -a --remove-sent-files --files-from=<(find . -mtime +8m -name "*.mpg") . stratford.ury.york.ac.uk:/filestore/Webcams
