# Песенник — настройка и сборка

## Firebase: общие песни, редактирование и минусовки

Приложение использует Firestore для синхронизации песен и Firebase Storage для аудиофайлов. Чтобы общие изменения и минусовки работали на всех устройствах:

1. В Firebase Console включите **Authentication → Sign-in method → Anonymous**.
2. В **Project settings → General** проверьте `projectId` и Web API key в `www/config.js`.
3. Создайте Firebase Storage и скопируйте имя bucket в `storageBucket` в `www/config.js`.
4. Установите правила Firestore:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /songs/{songId} {
      allow read: if true;
      allow create, update: if request.auth != null
        && request.resource.data.keys().hasOnly(['title','text','ch','lang','n','audioUrl'])
        && request.resource.data.title is string
        && request.resource.data.title.size() < 150
        && request.resource.data.text is string
        && request.resource.data.text.size() < 30000
        && request.resource.data.ch is string
        && request.resource.data.ch.size() < 30000
        && request.resource.data.audioUrl is string
        && request.resource.data.audioUrl.size() < 2000;
      allow delete: if false;
    }
  }
}
```

5. Установите правила Storage:

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /backings/{songId}/{fileName} {
      allow read: if true;
      allow write: if request.auth != null
        && request.resource.size < 40 * 1024 * 1024
        && request.resource.contentType.matches('audio/.*');
    }
  }
}
```

Анонимная авторизация защищает запись от неавторизованных запросов, но любой пользователь приложения сможет добавлять и редактировать песни. Для публичного проекта рекомендуется дополнительно настроить App Check, лимиты и модерацию. Удаление песен из интерфейса не предоставляется.

## Формат аккордов

Для точной привязки аккорда к слову используйте inline-формат:

```text
[G]Великий [D]Бог [Em]сотворил
[C]Небо и [G]землю
```

Аккорд записывается непосредственно перед словом. Старые песни с отдельной строкой аккордов также поддерживаются.

## Сборка

Проект — статическое веб-приложение в `www/`, упакованное через Capacitor 7. Android-сборку выполняйте по существующему workflow `.github/workflows/build.yml`.
