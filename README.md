# Paywall App

Простое Flutter приложение с онбордингом и paywall экраном.

## Архитектура

**MVVM Light** - минималистичная реализация без DI:
- `ViewModel` - бизнес-логика через `ValueNotifier`
- `View` - UI с `ValueListenableBuilder`
- `Model` - data классы
- `Storage` - персистентность через `SharedPreferences`

Навигация: прямая через `Navigator.push/pop`, без роутинга.

## Структура

```
lib/
├── main.dart                    # Entry point, проверка подписки
├── models/
│   └── subscription_plan.dart   # Модель тарифа
├── screens/
│   ├── onboarding/              # Онбординг с PageView
│   ├── paywall/                 # Экран покупки + ViewModel
│   └── home/                    # Главный экран после покупки
└── storage/
    └── subscription_storage.dart # SharedPreferences обертка
```

**Флоу**: `OnboardingScreen` → `PaywallScreen` → `HomeScreen`

## Что улучшить

При большем времени:
- **DI** (get_it) вместо прямого создания `SubscriptionStorage()`
- **Роутинг** (go_router) вместо императивной навигации
- **State management** (Riverpod/Bloc) вместо голых `ValueNotifier`
- **Реальный IAP** (in_app_purchase) вместо заглушки
- **Тесты** - unit для ViewModel, widget для UI
- **Локализация** (intl) вместо хардкода строк
- **Анимации** между экранами
