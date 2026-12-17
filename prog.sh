#!/bin/bash
# A lancer avec sudo : ajoute rech.sh dans le cron de root, tous les jours à 02h30
(crontab -l 2>/dev/null | grep -v rech.sh; echo "30 2 * * * $PWD/rech.sh 50") | crontab -
