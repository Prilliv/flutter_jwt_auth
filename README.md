# Практична робота 11 (Частина 2): Розширені можливості мережевої взаємодії

**Варіант 1: Система авторизації з JWT**

## Опис

Повноцінна Flutter-апка з JWT авторизацією використовуючи **Dio**, interceptors (Auth, Logging, Error), secure storage для токенів, Provider для state management.

API: [ReqRes](https://reqres.in/) (безкоштовний mock API)

## Функціонал

- Реєстрація / Логін з валідацією
- Remember me + Auto-login
- Автоматичне додавання Bearer token через AuthInterceptor
- Обробка 401 + логіка refresh token (симульована, бо ReqRes не підтримує повноцінний refresh)
- Захищений профіль (GET/PUT user, change password - симульовано)
- Logout з очищенням токенів
- Централізована обробка помилок
- Logging interceptor

## Архітектура

Відповідає вимогам завдання (core/network, interceptors, storage, features/auth, profile).

## Як запустити

1. Переконайтесь, що встановлено Flutter SDK (3.x+).

2. Якщо це не повний Flutter-проект (немає android/ios папок повністю), виконайте:

```bash
flutter create .
```

(це створить платформенні папки, не перезапише lib/)

3. Встановіть залежності:

```bash
flutter pub get
```

4. Запустіть:

```bash
flutter run
```

Або на емуляторі/пристрої.

## Тестові дані (ReqRes)

- Email: `eve.holt@reqres.in`
- Password: `cityslicka` (або `pistol`)

Після логіну ви побачите профіль користувача #2 з ReqRes.

## Примітки

- Для production потрібно реальний backend з refresh token endpoint.
- Token expiration перевірка спрощена (можна додати jwt_decoder).
- Biometric — опціонально, не реалізовано.
- Auto-logout після неактивності — можна додати через Timer.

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

Готово до здачі. Додайте свій GitHub і демо відео за бажанням.
