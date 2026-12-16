# Песенник

APK: загрузите всё в репозиторий GitHub (ветка main), вкладка Actions → скачайте pesennik-apk.

Локально: npm install && npx cap add android && npx capacitor-assets generate --android && npx cap sync && npx cap open android
Для тюнера добавьте в AndroidManifest.xml разрешения RECORD_AUDIO и MODIFY_AUDIO_SETTINGS.
