#!/bin/bash

if [ -z "${1}" ]; then
	echo 'Please enter your specified path!'
	exit 1
fi

mkdir -p "${1}"

config_list=$(find . -maxdepth 1 -type f | grep -E '^\./\..*$' | sed 's/\.\///g')
file_location=$(pwd -P)

for config_contents in ${config_list}
do
	ln -fs ${file_location}/${config_contents} ${1}/${config_contents}
done
