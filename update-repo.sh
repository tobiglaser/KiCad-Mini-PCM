#!/bin/bash

cd "$(dirname "$0")"

rm -rf build/*
mkdir -p build/

JSON='{"packages":[]}'
for var in $@
do
    JSON=$(echo $JSON | jq --slurpfile new ../$var/build/metadata.json '.packages += $new')
    cp -v ../$var/build/$var.zip ./build/
done
echo "$JSON" > build/packages.json



HASH=($(sha256sum build/packages.json))
TIME=$(date +"%Y-%m-%d %H:%M:%S")
UTC=$(date +"%s")

sed "s/shasumhere/$HASH/" repository.json | \
sed "s/utctimehere/$TIME/" | \
sed "s/1234567890/$UTC/" > build/repository.json

source server_info.sh # contains $USER= and $SERVER=

sftp $USER@$SERVER << EOF
put build/repository.json repository.json
put build/packages.json packages.json
mput build/*.zip
EOF
