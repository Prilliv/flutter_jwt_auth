# Практична робота 11 (Частина 2): Розширені можливості мережевої взаємодії


## Опис

Повноцінна Flutter-апка з JWT авторизацією використовуючи **Dio**, interceptors (Auth, Logging, Error), secure storage для токенів, Provider для state management.

API: [ReqRes](https://reqres.in/)

## Функціонал

- Реєстрація / Логін з валідацією
- Remember me + Auto-login
- Автоматичне додавання Bearer token через AuthInterceptor
- Обробка 401 + логіка refresh token (симульована, бо ReqRes не підтримує повноцінний refresh)
- Захищений профіль (GET/PUT user, change password - симульовано)
- Logout з очищенням токенів
- Централізована обробка помилок
- Logging interceptor


## Тестові дані (ReqRes)

- Email: `eve.holt@reqres.in`
- Password: `cityslicka` (або `pistol`)


## Структура

```
lib/
├── main.dart
├── core/
│   ├── network/
│   │   ├── dio_client.dart
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       ├── logging_interceptor.dart
│   │       └── error_interceptor.dart
│   └── storage/
│       └── token_storage.dart
├── features/
│   ├── auth/
│   │   ├── providers/auth_provider.dart
│   │   ├── services/auth_service.dart
│   │   └── screens/
│   │       ├── login_screen.dart
│   │       └── register_screen.dart
│   └── profile/
│       └── screens/profile_screen.dart
└── ...
```

