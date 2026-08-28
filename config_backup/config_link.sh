#!/bin/bash

config_list=$(find . -maxdepth 1 -type f | grep -E '^\./\..*$' | sed 's/\.\///g')

for config_contents in ${config_list}
do
	ln -s ~/OSOC/config_backup/${config_contents} ~/Desktop/${config_contents}_link
done
