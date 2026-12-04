# Progresso do NEXUS DUEL

## Ponto de retomada — 4 de dezembro de 2026

M00 concluída e aprovada. A M01 entregou o bootstrap Android validado, com tela inicial em português na versão 0.1.0+1. A M02 aguarda autorização do Tech Lead. Todos os requisitos de jogabilidade, backend, perfil, ranking e Crashlytics em REQUIREMENTS.md continuam pendentes.

A entrega reúne ProviderScope na raiz, GoRouter em /, tema Material 3 e a funcionalidade home. Riverpod 3.5.0 e GoRouter 18.1.5 foram resolvidos pelo Flutter e fixados no lockfile. O repositório local foi iniciado na main e vinculado ao origin oficial após confirmar que o remoto estava vazio. Para identificar a revisão exata desta entrega, consulte o primeiro commit da main com a mensagem `chore: bootstrap Nexus Duel Flutter project`.

## Verificações aprovadas

| Verificação | Resultado observado |
|---|---|
| flutter pub get | Resolução concluída no Flutter 3.47.0 e Dart 3.13.0 |
| dart format --output=none --set-exit-if-changed lib test | Sete arquivos verificados, zero alterações |
| flutter analyze | Nenhum problema de análise estática |
| flutter test | Dois testes de widget aprovados. Bootstrap, rota, escopo, textos e layout compacto com fonte ampliada |
| flutter analyze --suggestions | Relatou compatibilidade de Java, Gradle, Kotlin e AGP. O Flutter usa o JBR 25.0.3 do Android Studio. Wrapper 9.3.1, AGP 9.1.0, plugin Kotlin declarado 2.4.0 e alvo JVM 17 |
| flutter build apk --debug | APK gerado em build/app/outputs/flutter-apk/app-debug.apk. Avisos de acesso nativo da JVM e de leitura de XML do SDK sem falha de build |
| ADB e flutter devices | Pixel_7, emulator-5554, ARM64, Android 17 API 37. Boot concluído, rede validada pelo Android e 7,9 GB livres em /data na verificação anterior à instalação |
| Execução no Pixel_7 | O APK compilado foi instalado e iniciado via flutter run. MainActivity apareceu em primeiro plano. A hierarquia da tela continha os quatro textos esperados. O log consultado do processo teve zero ocorrências dos filtros de exceção fatal, erro Flutter e overflow |
| Inspeção visual | Tela inicial completa na captura de 1080 × 2400. [Ver captura do Pixel_7](evidence/home-pixel-7.png) |
| Ferramentas Firebase | Firebase CLI 15.38.1 em ~/.local/bin e FlutterFire CLI 1.5.0 em ~/.pub-cache/bin responderam à consulta de versão |

## Falhas, avisos e limites

- Testes automatizados reprovados: nenhum. A compilação e o teste em dispositivo também passaram.
- O instalador oficial do Google instalou as Command-line Tools 24.0 ARM64. O pacote de bootstrap foi conferido com o checksum do catálogo oficial. Nenhum termo foi aceito pelo agente. Ao executar `flutter doctor --android-licenses`, o Android CLI informou que a opção deixou de ser necessária. O Flutter 3.47.0 continua informando estado de licença desconhecido em `flutter doctor -v`. A compilação e a execução comprovaram o funcionamento da cadeia Android usada na M01. Se um componente futuro pedir novo aceite, o Product Owner deverá ler e responder interativamente.
- O npm aceitou o requisito de Node da Firebase CLI com Node 26.0.0. A dependência transitiva superstatic 10.0.0 declarou suporte a Node 20, 22 ou 24 e gerou aviso EBADENGINE. Apenas a disponibilidade da CLI foi validada nesta missão. Para fluxos que usem essa dependência, preferir uma sessão com Node 24 compatível.
- Verificações não executadas: iOS e segundo AVD estão fora do escopo Android desta entrega. Testes do motor, CPU, multiplayer, ranking e Crashlytics aguardam implementação. Nenhum projeto ou serviço Firebase foi provisionado.
- O PATH persistente e o JDK global da máquina foram preservados. O procedimento de sessão para localizar as CLIs está em ARCHITECTURE.md.

## Próxima missão

Após autorização, seguir a M02 do ROADMAP.md. O Product Owner deverá identificar o projeto Firebase Spark real e autenticar pelo navegador. O procedimento de registro Android e a evidência esperada de uma falha controlada estão em ARCHITECTURE.md e TEST_PLAN.md.
