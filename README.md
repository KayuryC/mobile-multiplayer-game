# NEXUS DUEL

Projeto final de Programação Mobile. A proposta é um combate tático por turnos para dois jogadores, com modo contra CPU, perfil, ranking e diagnóstico de falhas. A versão 0.1.0 apresenta a tela inicial em português. O andamento das entregas está em [Progresso](docs/PROGRESS.md).

## Executar no Android

Use Flutter 3.47.0 com Dart 3.13.0 e um SDK Android funcional. O aplicativo usa o identificador `com.kayuryc.nexusduel`. Na raiz do repositório, resolva as dependências e localize o dispositivo desejado.

```sh
flutter pub get
flutter emulators
flutter emulators --launch Pixel_7
flutter devices
flutter run -d emulator-5554
```

Se o emulador já estiver ligado, pule a inicialização. Substitua o identificador de dispositivo pelo valor retornado por `flutter devices`. Para preparar uma segunda instância em uma missão futura, use o Device Manager do Android Studio, crie outro dispositivo virtual com imagem ARM64 e dados próprios, inicialize ambos e confira os dois identificadores com `adb devices`. Um aparelho físico com depuração autorizada também pode ocupar a segunda vaga.

## Verificar a entrega

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
flutter analyze --suggestions
flutter build apk --debug
```

O APK de depuração fica em `build/app/outputs/flutter-apk/app-debug.apk`. A tela inicial funciona sem conta, rede ou configuração Firebase.

## Organização

| Caminho | Responsabilidade |
|---|---|
| lib/main.dart e lib/app/ | Entrada, ProviderScope do Riverpod, GoRouter e tema Material 3 |
| lib/features/home/ | Apresentação da tela inicial |
| android/ | Aplicativo nativo, atividade Kotlin e configuração Gradle |
| test/ | Testes de inicialização, rota e layout |
| docs/ | Requisitos, proposta de jogo, arquitetura, design, decisões, roteiro e evidências |

Consulte [Arquitetura](docs/ARCHITECTURE.md) para o fluxo de integração Firebase previsto e [Plano de testes](docs/TEST_PLAN.md) para a estratégia de demonstração.
