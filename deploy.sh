#!/bin/sh
# 버전 번호를 새로 찍고(index.html·version.json·sw.js) 커밋할 준비
V=$(TZ=Asia/Seoul date +%Y%m%d-%H%M%S)
sed -i "s/const APP_VERSION=\"[^\"]*\"/const APP_VERSION=\"$V\"/" index.html
printf '{"v":"%s"}\n' "$V" > version.json
sed -i "s/const CACHE = 'gull1300-[^']*'/const CACHE = 'gull1300-$V'/" sw.js
echo "$V"
