# Decisões técnicas iniciais

| Decisão | Justificativa e consequência |
|---|---|
| Android primeiro | É a plataforma prioritária para validação acadêmica. O projeto gera apenas a aplicação Android. |
| Organização por funcionalidade | Cada módulo concentra suas mudanças e introduz camadas conforme a necessidade. |
| Flutter sem motor adicional | A interface e a futura arena por turnos podem evoluir sem uma dependência de motor na fundação. |
| Firebase Spark | Manter o projeto no plano gratuito e respeitar suas cotas. Qualquer recurso que exija faturamento precisa de alternativa gratuita. |
| Domínio independente | O motor em Dart puro poderá ser testado isoladamente e usado nas partidas locais e remotas. |
| Riverpod | O escopo raiz controla o ciclo de vida das dependências, hoje o roteador, e admite substituições em testes. |
| GoRouter | Uma rota declarativa define a entrada e permite evoluir a navegação por funcionalidade. |
| Validação antecipada do Crashlytics | A M02 deve demonstrar o recebimento de uma ocorrência no console antes do desenvolvimento da arena. |
| Commits por missão | Cada entrega validada fica associada a uma revisão recuperável para o Tech Lead. |
| Identidade de pacote separada | O pacote Dart é nexus_duel. O namespace, Application ID e pacote Kotlin usam com.kayuryc.nexusduel para preservar a identidade de registro no Android e no futuro Firebase. |
