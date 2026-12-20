# Песенник

## Сборка и обновления
Каждый push в `main` собирает APK и публикует Release `vN` на GitHub. Приложение при запуске смотрит последний Release и предлагает скачать новую версию. Репозиторий должен быть публичным. Обновление ставится поверх старого, потому что все сборки подписаны одним ключом из `keystore/`.

## Firebase (песни в реальном времени)
1. console.firebase.google.com → создать проект → Firestore Database (режим production).
2. Project settings → вставить Project ID и Web API Key в `www/config.js`.
3. Firestore → Rules:
```
rules_version='2';service cloud.firestore{match /databases/{d}/documents{match /songs/{id}{
allow read:if true;
allow create:if request.resource.data.keys().hasOnly(['title','text','ch','lang','n'])&&request.resource.data.title.size()<150&&request.resource.data.text.size()<8000&&request.resource.data.ch.size()<10000;
allow update,delete:if false;}}}
```
Удалять и править облачные песни можно в консоли Firebase (коллекция `songs`: поля title, text, ch, lang, n). Без интернета приложение работает с сохранёнными песнями.
