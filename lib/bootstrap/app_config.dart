import 'package:archbase_flutter/archbase_flutter.dart';

/// Edite aqui o appName, versionados e endpoints reais do seu app.
const appConfig = ArchbaseConfig(
  appName: 'Archbase Starter',
  appVersion: '1.0.0',
  currentEnv: ArchbaseEnv.dev,
  environments: {
    ArchbaseEnv.dev: 'https://api-dev.exemplo.com.br',
    ArchbaseEnv.homolog: 'https://api-homolog.exemplo.com.br',
    ArchbaseEnv.prod: 'https://api.exemplo.com.br',
  },
  tenantId: 'tenant-exemplo',
);
