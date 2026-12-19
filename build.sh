#!/bin/bash
# Builds SkylineLobbers.apk with Ubuntu's android-sdk packages (android-sdk-platform-23 aapt zipalign apksigner dalvik-exchange)
set -e
cd "$(dirname "$0")"
AJ=/usr/lib/android-sdk/platforms/android-23/android.jar
rm -rf build && mkdir -p build/obj build/dex
javac -nowarn --release 8 -classpath "$AJ" -d build/obj app/src/com/skylinelobbers/game/*.java 2>&1 | grep -v "^warning\|Picked up" || true
dalvik-exchange --dex --output=build/dex/classes.dex build/obj
aapt package -f -0 arsc -M app/AndroidManifest.xml -S app/res -A app/assets -I "$AJ" -F build/unsigned.apk
(cd build/dex && aapt add ../unsigned.apk classes.dex)
zipalign -f -p 4 build/unsigned.apk build/aligned.apk
if [ ! -f keystore/release.jks ]; then
  mkdir -p keystore; PW=$(head -c 18 /dev/urandom | base64 | tr -d '/+='); echo "$PW" > keystore/password.txt
  keytool -genkeypair -keystore keystore/release.jks -alias lobbers -keyalg RSA -keysize 2048 -validity 10000 -storepass "$PW" -keypass "$PW" -dname "CN=Skyline Lobbers" 2>&1 | grep -v "Picked up"
fi
PW=$(cat keystore/password.txt)
apksigner sign --ks keystore/release.jks --ks-pass pass:"$PW" --out SkylineLobbers.apk build/aligned.apk
apksigner verify --verbose SkylineLobbers.apk
