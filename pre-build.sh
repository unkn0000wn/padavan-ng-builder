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

#====================================================================

PPPD_H="padavan-ng/trunk/user/accel-pptpd/pptpd-1.3.3/pppd.h"

if [ -f "$PPPD_H" ]; then
  if grep -q 'typedef unsigned char.*bool;' "$PPPD_H"; then
    echo "Patching pppd.h for GCC 15 / C23..."
    perl -0pi -e 's/typedef unsigned char\s+bool;/#if !defined(__cplusplus) \&\& (!defined(__STDC_VERSION__) || __STDC_VERSION__ < 202311L)\ntypedef unsigned char   bool;\n#endif/' "$PPPD_H"
  fi
fi
