# Archbase Starter

Boilerplate Flutter para apps que usam [`archbase_flutter`](https://github.com/edsonmartins/archbase-flutter) — bootstrap, auth, theme controller, splash/login/home/settings, feature CRUD de exemplo e dashboard com chart, prontos pra clonar.

## O que vem pronto

- ✅ `ArchbaseBootstrap.init` no `main.dart` com config dev/homolog/prod
- ✅ `AppAuthService` (stub mockado — qualquer email + senha `123456`)
- ✅ `ArchbaseThemeController` persistido (light/dark/system, alto contraste, escala de fonte)
- ✅ Roteador `Navigator` named (splash → login | home → settings)
- ✅ `HomeShell` com `ArchbaseFloatingNavBar` (3 tabs)
- ✅ Feature `item` gerada via CLI da archbase (model + repo + controller + 3 telas CRUD)
- ✅ `DashboardPage` com KPIs + `ArchbaseLineChart` + `ArchbasePieChart` (donut)
- ✅ Android: core library desugaring + multiDex configurados
- ✅ iOS: permissões (camera/foto/mic/location/biometria) no Info.plist

## Stack

- Flutter 3.27+
- Dart 3.6+
- `archbase_flutter` ^0.5.3

## Como usar como starter

```bash
# 1. Clone (ou use como template)
git clone https://github.com/edsonmartins/archbase-flutter-boilerplate.git meu-app
cd meu-app

# 2. Renomeie o pacote (substitui em pubspec, gradle, ios, etc.)
#    Exemplo com `rename` package:
dart pub global activate rename
dart pub global run rename setBundleId --value com.minhaempresa.meuapp
dart pub global run rename setAppName --value "Meu App"

# 3. Atualize o git origin pro seu próprio repo
rm -rf .git
git init && git add -A && git commit -m "chore: from archbase starter"

# 4. Instala deps
flutter pub get

# 5. Roda
flutter run
```

## Estrutura

```
lib/
├── main.dart                       ← runApp + MaterialApp
├── bootstrap/
│   ├── app_config.dart             ← endpoints dev/homolog/prod
│   └── app_services.dart           ← inicialização do auth + theme controller
├── auth/
│   └── app_auth_service.dart       ← AuthService (stub — substitua)
├── router/
│   ├── app_router.dart             ← named routes
│   ├── splash_page.dart            ← ArchbaseSplashScreen
│   ├── login_page.dart             ← ArchbaseLoginScreen
│   └── settings_page.dart          ← ArchbaseSettingsScreen
└── features/
    ├── home/
    │   └── home_shell.dart         ← ArchbaseFloatingNavBar (3 tabs)
    ├── dashboard/
    │   └── dashboard_page.dart     ← KPIs + LineChart + PieChart
    └── item/                       ← gerado via `archbase feature item`
        ├── item_controller.dart
        ├── item_repository.dart
        ├── item_list_page.dart
        ├── item_form_page.dart
        ├── item_detail_page.dart
        └── models/
            └── item.dart
```

## Customizações imediatas após clonar

### 1. Endpoints reais

Em `lib/bootstrap/app_config.dart`:

```dart
const appConfig = ArchbaseConfig(
  appName: 'Meu App',
  appVersion: '1.0.0',
  currentEnv: ArchbaseEnv.dev,
  environments: {
    ArchbaseEnv.dev:     'https://api-dev.minhaempresa.com.br',
    ArchbaseEnv.homolog: 'https://api-homolog.minhaempresa.com.br',
    ArchbaseEnv.prod:    'https://api.minhaempresa.com.br',
  },
);
```

### 2. AuthService real

Em `lib/auth/app_auth_service.dart`, substitua o STUB pelo código real (já há um exemplo comentado dentro do `performLogin`). O credentials map vem do `ArchbaseLoginScreen` com chaves `username` + `password`.

### 3. Suas features

Use o CLI da archbase pra criar features rápido:

```bash
dart run archbase_flutter:archbase feature pedido
dart run archbase_flutter:archbase feature cliente --endpoint /api/v2/clientes
```

Cada um gera 6 arquivos prontos em `lib/features/<nome>/`. Plug as rotas em `lib/router/app_router.dart`.

### 4. Remover o que não usar

- Dashboard com chart fake → substitua por dados reais ou remova a aba do `HomeShell`
- Feature `item` → renomeie ou apague se não fizer sentido
- AuthService stub → remova o bloco STUB, deixe só a implementação real

## Comandos úteis

```bash
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --debug      # Android
flutter build ios --simulator  # iOS Simulator
```

## Documentação

- Lib principal: <https://edsonmartins.github.io/archbase-flutter-docs/>
- CLI: <https://edsonmartins.github.io/archbase-flutter-docs/docs/cli>
- Templates de tela: <https://edsonmartins.github.io/archbase-flutter-docs/docs/screens/crud>

## Licença

MIT — fique à vontade.
