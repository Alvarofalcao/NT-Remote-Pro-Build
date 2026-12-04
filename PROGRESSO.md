# NT Desk — Professional Edition

- PROGRESSO.md inexistente na consulta inicial (404); retomado a partir de NT-COMMERCIAL-ROADMAP.md.
- Identidade comercial e slogan aplicados parcialmente; integração do novo ícone pendente.
- Pipeline atualizado (4d2a8ec3) para publicar NTDesk.exe, NTDeskSetup.msi, SHA256SUMS.txt e ZIP de distribuição a partir dos binários compilados.
- MSI mantém identidade interna upstream até migração validada; não é instalador comercial final.
- Reconexão com backoff limitado; testes Windows e causa das desconexões pendentes.
- Servidor próprio: template Docker e diagnóstico TCP disponíveis; VPS, DNS, chave e homologação pendentes.
- Compilação atual não confirmada; nenhum binário novo validado nesta sessão.
- Preservar autenticação, autorização, licenças e créditos upstream.

## Compilação confirmada
- Run 47217788823: cinco jobs concluídos com sucesso, incluindo Windows x64.
- Artefato NT-Desk-Windows-x64: ID 15784255783, disponível e não expirado.
- Download: https://github.com/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47217788823/artifacts/15784255783
- Compilação aprovada não equivale a teste funcional de sessões, instalação ou segurança. Homologação Windows real pendente.

## Referência visual aprovada — painel azul corporativo
- Cabeçalho horizontal (8a204893) e painel responsivo de ações rápidas (37d8843) implementados.
- Preservados controles reais de conexão e transferência; não simular dispositivos, licenças, latência, criptografia ou histórico da imagem.
- Pendente: mover ID/senha para cartão superior, menu lateral integral, grupos em tabela, histórico real, rodapé e logo oficial. Fidelidade visual ainda parcial.
- Nova compilação disparada por push; validar resultado antes de publicar novos artefatos.

## Correção de identidade visual
- Usuário confirmou ícone antigo e baixa fidelidade visual.
- 13e26799: menu navy e cartão real de ID/senha no painel principal.
- e8ffba6b: substituição de recursos de ícone antes da compilação; versão reduzida 32x31 da arte NT Desk, multirresolução e ícones de serviço ainda pendentes.
- Validar layout, instalação, ícone Explorer e bandeja no Windows; não declarar fidelidade integral.

## Referências oficiais atualizadas
- Logo circular neon escolhida para ICO; logo quadrada complementar; painel azul como referência de layout.
- ICO multirresolução gerado localmente (16–256 px); transferência binária exata ao GitHub ainda pendente, conector de conteúdo textual não recebe arquivo local.
- 8abb1dab: cabeçalho com recurso de imagem, título em duas linhas, rodapé corporativo e reatividade do cartão de instalação.
- Fidelidade integral, grupos, histórico e testes Windows pendentes. Não publicar ZIP anterior como versão nova.

## Validação de distribuição
- 83bafc9: validação de tamanho e cabeçalhos PE/MSI antes de gerar checksums e ZIP.
- Estado consultado do workflow: []. Lista vazia não comprova execução nem falha.
- Testes funcionais Windows, servidor ativo e integração integral do ícone continuam pendentes.

## Limites de espera do monitoramento
- 5dcaa8c7: timeout de 5 s para status, 3 s para tipo de servidor e validação de status inteiro. Timeout não cancela necessariamente a operação nativa; validar chamadas pendentes em Windows.
- CI consultada: []. Sem confirmação de novo artefato.
- Prioridades restantes: homologação de sessões, integração do ICO oficial, fidelidade do painel, instalação e servidor próprio ativo.

## Nova solicitação de compilação
- e5fd0d59: alteração do workflow para disparo por push e identificação da revisão no nome da execução.
- Consulta de execuções: []. Sem execução confirmada se lista vazia.
- Conector não oferece workflow_dispatch; alternativa manual: Actions > NT Desk Windows x64 > Run workflow > ci/pin-external-downloads.
- Não publicar novos binários até confirmação de sucesso e artefato.

## Execução 26 confirmada
- GitHub confirmou run 47242759309, revisão e5fd0d59, em andamento.
- URL: https://github.com/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47242759309
- Aguardar conclusão e verificar artefatos; não confundir compilação com homologação funcional.

## Execução 26 concluída
- Cinco jobs concluídos com sucesso; artefato NT-Desk-Windows-x64 ID 15792749497, 103552899 bytes, não expirado.
- Download: https://github.com/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47242759309/artifacts/15792749497
- Digest do artefato informado pelo GitHub: sha256:1a107567a3319d91e4a03db384aba8c5b1ac3010370ce1d90e7225bc15b40579.
- Conteúdo interno não inspecionado; testes funcionais, assinatura comercial, fidelidade visual e servidor ativo ainda pendentes.

## Referências visuais obrigatórias atualizadas
- Painel corporativo (segunda imagem) como referência principal; primeira imagem complementar para controles de conexão. Não utilizar screenshot como fundo.
- 7f8c871d: cabeçalho 82px, slogan corporativo, identificação NT, sidebar gradiente adaptável, área operacional clara.
- 1c3d9978: espaçamento e borda do cartão remoto, botões de 36px, ação azul; handlers preservados.
- CI consultada: [{"id":47251499231,"status":"queued","conclusion":null}].
- Não houve execução visual Windows nem captura comparativa. Grupos, histórico, modos de acesso, logo oficial, DPI e fidelidade pixel a pixel pendentes. Não declarar aceitação visual.

## Revisão de regressões visuais
- e3df679f: contexto Builder sob tema claro para controles locais; rodapé com textos flexíveis e ellipsis para evitar overflow horizontal.
- Run 28: três jobs aprovados, bridge Flutter 3.44 em andamento; nenhum artefato final na consulta.
- Nova revisão CI: [{"id":47252941961,"status":"queued","conclusion":null}].
- Revisão estática apenas; execução Windows, comparação de screenshots, testes de sessão/instalação e identidade oficial pendentes.

## Regressão crítica relatada pelo usuário
- Usuário informa senha de conexão ausente e interface divergente em todas as compilações testadas.
- a08ccaab5: substituição do campo de senha por SelectableText reativo ao controlador real; copiar, renovar e configurar autenticação; estado explícito quando desativada. Causa raiz ainda não comprovada.
- Priorizar teste de senha e conexão antes de novas alterações cosméticas. Aceitação visual exige captura real comparada às referências.
- CI: [{"id":47258549249,"status":"in_progress","conclusion":null}].

## Correções após captura reprovada
- 93b4ddd: sincronização de senha antes da consulta de status, proteção contra sobreposição e timeout; não comprova geração nativa.
- f6872cb: evita preencher ID local como destino e bloqueia autoconexão no botão principal; superfície branca atrás da lista real, sem comprovar renderização.
- CI: [].
- Pendente diagnóstico nativo, captura Windows, logo, atualização e homologação integral. Não liberar comercialmente.

## Correção de extensões do tema
- b4141c81: restaurado MyTheme.lightTheme com extensões ColorThemeExtension e TabbarTheme usadas pela lista de computadores. Possível causa da área cinza; confirmar em execução.
- CI: [{"id":47316788856,"name":"NT Desk Windows x64 - b4141c810b4302e94000aceede45617befbcf1ec","status":"queued","conclusion":null,"run_number":33,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47316788856/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47316788856/logs","workflow_id":437540615}].
- Não houve teste Windows; senha nativa, servidor, ícone e fidelidade visual seguem pendentes.

## Proteção de credenciais na interface
- 70d0ec47: não copiar placeholder de geração ou marcador de senha desativada; mensagem de espera explícita.
- Run 33: quatro jobs aprovados, Windows em andamento, sem pacote final na consulta.
- CI da nova revisão: [{"id":47318062714,"name":"NT Desk Windows x64 - 70d0ec47c31cb80ff711afba4bd3043e4a286448","status":"in_progress","conclusion":null,"run_number":34,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47318062714/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47318062714/logs","workflow_id":437540615}].
- Geração nativa e fidelidade visual ainda não validadas; não liberar comercialmente.

## Recuperação IPC e invalidação de senha
- 7658ccac: reconexão nativa após EOF/falha de envio, limpeza de cache e estado de sincronização.
- 6d467bcd: interface substitui senha antiga pelo estado de espera quando cache nativo está vazio. Não altera política de autenticação.
- CI: [{"id":47325078839,"name":"NT Desk Windows x64 - 6d467bcdef94ce7d68dae3647edc76e3d4de9060","status":"queued","conclusion":null,"run_number":36,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47325078839/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47325078839/logs","workflow_id":437540615}].
- Teste real Windows, servidor próprio, identidade visual e pacote comercial pendentes.

## Senha ainda ausente — diagnóstico nativo
- 03cd6880: proteção polling da tela inicial.
- 60eb5eea: getter de senha inicializa worker IPC autoritativo mesmo sem hook de status. Não gera senha local fictícia.
- CI: [].
- Confirmar resposta IPC do daemon e autenticação em dois Windows; usuário ainda relata senha ausente.

## Recuperação do host portátil
- fdb2db5c: teste real MSI de instalação e remoção no CI.
- eab43fb0: nova tentativa de inicialização após falha do listener IPC local, sem contornar autenticação.
- Screenshot do usuário confirma lista de computadores restaurada, senha ausente, status indisponível, aviso de atualização e identidade visual incompleta.
- CI: [{"id":47386565314,"name":"NT Desk Windows x64 - eab43fb056d99595e715c3ad4579deda98dd7b9a","status":"in_progress","conclusion":null,"run_number":40,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47386565314/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47386565314/logs","workflow_id":437540615}].
- Não homologado: teste Windows real e ZIP atualizado pendentes.

## Correções posteriores à build 40
- a9fb2f19: modo portátil baseado no executável atual.
- 71f04984: evita aviso de atualização por metadados vazios ou execução portátil.
- 7c2fedd2: destino remoto inicialmente vazio, sem corrida com sincronização do ID local.
- Build 40 concluída; alterações posteriores ainda sem homologação funcional.
- CI: [{"id":47397601285,"name":"NT Desk Windows x64 - 7c2fedd21e1e95a0286dbd12ac5cd95326e29bbe","status":"queued","conclusion":null,"run_number":44,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47397601285/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47397601285/logs","workflow_id":437540615}].

## Recuperação de sincronização IPC
- d045383c: consulta direta da senha ao daemon quando cache vazio.
- f5d83361: timeout de 10 segundos sem resposta de status, reconexão e limpeza de cache pelo fluxo existente.
- CI: [{"id":47399511213,"name":"NT Desk Windows x64 - f5d8336133a6d3a471e4e4b9d6cdc1186698e5bf","status":"in_progress","conclusion":null,"run_number":46,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47399511213/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47399511213/logs","workflow_id":437540615}].
- Pendente: comprovar senha, sessão remota e instalação em Windows real; não homologado.

## Validação obrigatória da distribuição Windows
- 60f43c5e: diagnóstico --nt-host-health, sem expor credenciais.
- 96c8dcbb: teste do portátil antes da instalação.
- a57a0451: teste IPC do serviço instalado antes da remoção.
- CI: [].
- Testes ainda não comprovados; sessão entre dois computadores e identidade visual pendentes.

## Correção do ciclo de vida IPC portátil
- Build 49: compilação Rust, EXE e MSI aprovados; teste IPC portátil falhou.
- b111e504: reparo do script duplicado e baseline de serviços.
- 00ef321a: mantém runtime IPC GUI ativo após retorno do mediador; hipótese ainda não comprovada em Windows.
- CI: [{"id":47410934128,"name":"NT Desk Windows x64 - 00ef321aa3972ef16647b9357f0d5a4617a19593","status":"in_progress","conclusion":null,"run_number":52,"jobs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47410934128/jobs","logs_url":"https://api.github.com/repos/Alvarofalcao/NT-Remote-Pro-Build/actions/runs/47410934128/logs","workflow_id":437540615}].
