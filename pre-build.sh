# script is run before the build
# e.g.:
# sudo apt install <pkg>

#echo "=== Pre-build start: $(date) ==="
# 1. Timezone Москва
#ln -snf /usr/share/zoneinfo/Europe/Moscow /etc/localtime
#apt update
#DEBIAN_FRONTEND=noninteractive apt install tzdata -y
#export TZ=Europe/Moscow
#date  # Проверка: Thu Mar 26 14:27:00 MSK 2026
#====================================================================

#!/bin/bash
set -e

echo "=== Pre-build start: $(date) ==="

# 1. Часовой пояс Москва (MSK, UTC+3)
export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends tzdata

ln -snf /usr/share/zoneinfo/Europe/Moscow /etc/localtime
echo "Europe/Moscow" > /etc/timezone
dpkg-reconfigure -f noninteractive tzdata

export TZ=Europe/Moscow

echo "=== Timezone: $(cat /etc/timezone) ==="
date # Проверка: Thu Mar 26 14:27:00 MSK 2026
