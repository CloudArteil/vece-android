#!/bin/bash
M=android/app/src/main/AndroidManifest.xml
sed -i 's|<uses-permission android:name="android.permission.INTERNET" />|&\n    <uses-permission android:name="android.permission.CAMERA" />\n    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />|' "$M"
grep -q RECORD_AUDIO "$M" && echo "permissions ok" || echo "WARNING: permissions not added"
S=android/app/src/main/res/values/styles.xml
sed -i 's|<item name="windowNoTitle">true</item>|&\n        <item name="android:windowOptOutEdgeToEdgeEnforcement">true</item>\n        <item name="android:statusBarColor">#0c1220</item>\n        <item name="android:navigationBarColor">#0c1220</item>|' "$S"
grep -q windowOptOut "$S" && echo "styles ok" || echo "WARNING: styles not patched"
cp -r resources/res/. android/app/src/main/res/
echo "icons copied"
