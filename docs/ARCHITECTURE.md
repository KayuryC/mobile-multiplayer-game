# Arquitetura

## Composição atual

main.dart chama bootstrap(), que inicia ProviderScope e NexusDuelApp. MaterialApp.router observa o provedor do GoRouter. O roteador abre HomeScreen em `/`; o escopo descarta o roteador ao terminar. O tema escuro fica em app/theme. A tela inicial apresenta conteúdo local e não precisa de controlador de negócio.

## Módulos planejados

A organização segue Feature First. Apresentação consome estado e envia intenções a controladores ou casos de uso na camada de aplicação. Domínio contém regras e tipos em Dart puro. Infraestrutura (data) implementa os contratos necessários com SDKs externos. As dependências de Firebase e Flutter não entram no domínio do jogo.

| Módulo futuro | Responsabilidade |
|---|---|
| game/domain, application, presentation | Regras comuns, coordenação de partida e arena |
| multiplayer/domain, data, application, presentation | Salas, participação, sincronização e estado da partida online |
| singleplayer/application | Escolha de ações da CPU pelo mesmo motor de regras |
| authentication e profile | Identidade, foto e região mediante consentimento |
| ranking e settings | Classificação geral e regional, preferências |
| core | Constantes, erros, serviços, utilitários e widgets de uso compartilhado, à medida que surgirem |
| assets e integration_test | Imagens, ícones, animações, áudio, fontes e testes em dispositivo quando houver conteúdo real |

No modo online o estado remoto será a fonte compartilhada de verdade. Uma jogada deve validar atomicamente a versão e o turno correntes e gravar o novo estado. Em uma reconexão, o cliente deve recuperar a versão confirmada. O processamento do resultado final deverá ser idempotente por identificador de partida para impedir crédito duplo no ranking. No modo local, a aplicação poderá testar o mesmo domínio sem conexão.

## Integração Firebase planejada para a M02

1. O Product Owner deverá criar ou selecionar um projeto no Firebase Console no plano gratuito Spark, sem vincular faturamento. Definir região e acesso antes de criar o banco.
2. No próximo terminal, disponibilizar as ferramentas da máquina auditada com `export PATH="$HOME/.local/bin:$HOME/.pub-cache/bin:$PATH"`. Autenticar com `firebase login` pelo navegador. Nenhuma credencial deve ser transmitida por mensagem.
3. Adicionar conforme o escopo `firebase_core`, `firebase_auth`, `cloud_firestore` e `firebase_crashlytics`. Executar `flutterfire configure --platforms=android` e escolher o projeto real. Selecionar ou registrar o aplicativo com o identificador exato `com.kayuryc.nexusduel`. Conferir o registro no console e os plugins Gradle gerados.
4. Inicializar o Firebase com as opções geradas antes de usar os serviços. Habilitar no Authentication o provedor aprovado. Criar o Cloud Firestore com regras de acesso restritas e validar isolamento entre usuários antes de armazenar dados reais.
5. Encaminhar os erros do framework e os erros assíncronos ao Crashlytics. Em uma instalação de teste, provocar uma falha controlada, reabrir o aplicativo conectado e conferir a ocorrência no console. Registrar versão, instante, pilha e evidência anonimizada. Remover o disparador antes da entrega.
6. Os arquivos de configuração de cliente identificam o aplicativo. Revisá-los segundo o destino e o projeto reais. Chaves privadas de conta de serviço, credenciais de sessão e material de assinatura ficam fora do Git. Para a M08, prever `image_picker` e, somente se a medição justificar, `flutter_image_compress`.

Referências oficiais para execução da integração. [Configurar o Firebase no Flutter](https://firebase.google.com/docs/flutter/setup) · [Primeiros passos com Crashlytics](https://firebase.google.com/docs/crashlytics/flutter/get-started) · [Firebase CLI](https://firebase.google.com/docs/cli)
