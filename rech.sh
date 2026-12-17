#!/bin/bash
# Usage : ./rech.sh [seuil]   (seuil par défaut : 50)
SEUIL=${1:-50}
N=$(debsecan --suite $(lsb_release -cs) --only-fixed | wc -l)
echo "$(date '+%F %H:%M') : $N CVE corrigeables" >> /var/log/debsecan.log
if [ "$N" -gt "$SEUIL" ]; then
    echo "$N CVE (seuil $SEUIL)" | mail -s "Alerte CVE" root
fi
