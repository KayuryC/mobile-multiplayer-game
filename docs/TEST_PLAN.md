# Plano de testes

| Área | Estratégia e evidência esperada |
|---|---|
| Widgets de entrada (M01) | Iniciar pelo bootstrap real, verificar ProviderScope e o roteador de /, localizar os quatro textos. Repetir em viewport 280 × 320 com texto a 200%, alcançar o rodapé por rolagem e verificar exceções de layout. |
| Android (M01) | Gerar APK debug, instalar no Pixel_7, lançar a atividade, conferir conteúdo renderizado e erros de execução separadamente do resultado da compilação. |
| Unidade e motor de regras | Exercitar estados e transições permitidos e inválidos, limites da arena e vitória conforme o GDD aprovado. Usar Dart puro e dados determinísticos. |
| CPU | Simular decisões em estados conhecidos, verificar legalidade das ações e completar partidas com o mesmo motor. |
| Integração | Percorrer os fluxos reais de entrada, sala, partida e resultado conforme cada módulo existir. |
| Concorrência multiplayer | Disparar jogadas concorrentes sobre a mesma versão com clientes independentes. Verificar que apenas a transição válida persiste e os dois clientes convergem. |
| Reconexão | Desconectar um participante durante uma partida, reconectar e conferir restauração do turno e da versão confirmada. |
| Persistência e ranking | Reiniciar a aplicação e conferir perfil e classificação. Reprocessar o mesmo resultado e verificar uma única alteração de pontuação, nos filtros geral e regional. |
| Crashlytics | Provocar uma ocorrência controlada em ambiente de teste, reabrir o app e conferir versão, pilha e horário no console. |
| Demonstração acadêmica | Usar duas instâncias com usuários distintos, criar e ingressar em uma sala, alternar turnos até o resultado e comparar o estado final nas duas telas. Registrar a demonstração e relacioná-la aos requisitos. |

Registrar em PROGRESS.md o comando, ambiente, resultado observado e motivo de cada verificação pendente. Manter as evidências de demonstração livres de dados pessoais e segredos.
