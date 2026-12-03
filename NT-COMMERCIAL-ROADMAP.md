# NT Remote Pro — finalização comercial

## Ordem de execução
1. Interface: finalizar navegação, cartões e filtros usando dados reais.
2. Estabilidade: investigar logs de sessões interrompidas; recuperar sessões somente com autenticação e autorização existentes.
3. Infraestrutura: configurar HBBS/HBBR, chave pública e testar conectividade.
4. Computadores e grupos: reutilizar modelos existentes; testar persistência.
5. Convites: consentimento explícito, expiração e revogação.
6. Windows: personalizar ícone, metadados, instalador e serviço; preservar UAC e permissões.
7. Atualizações: verificar integridade e assinatura antes da instalação.
8. Homologação: compilar Windows x64, testar conexão entre dois computadores autorizados, transferência, reinicialização, acesso não supervisionado e recuperação de falhas.

## Estado
- Primeira compilação abriu no Windows conforme captura do usuário.
- Personalizações posteriores registradas, ainda sem validação integrada.
- Navegação de segurança, rede e qualidade de imagem integrada.
- Causa das desconexões ainda não determinada.
- Servidor próprio depende de infraestrutura e chave pública.
- Não declarar versão comercial pronta antes de validar artefato e testes.
- Preservar licença AGPL-3.0 e avisos de autoria.

## Validação de estabilidade — próxima compilação
- Monitoramento de status: consultas não sobrepostas, tolerância a falhas transitórias e consulta de tipo de servidor a cada 15 segundos (commit f6ce8eb8).
- Testar dois computadores autorizados na mesma LAN e depois em redes distintas, registrando versão, horário, duração e mensagem de erro.
- Comparar conexão direta e relay quando disponíveis; registrar o modo efetivamente utilizado.
- Testar interrupção temporária da rede, recuperação manual e reinício do computador remoto com serviço instalado e acesso permanente autorizado.
- Não registrar senhas, chaves privadas ou conteúdo de sessões nos relatórios.
- Critério de aceitação: distinguir perda de sessão de falha do indicador; confirmar recuperação sem contornar autenticação ou revogação.
- Reconexão automática e causa raiz continuam pendentes de evidência de execução.

## Evolução da reconexão
- Identificado mecanismo nativo de reconexão em flutter/lib/models/model.dart.
- Intervalo exponencial limitado a 30 segundos (bb437141), preservando elegibilidade, cancelamento e autenticação existentes.
- Testes pendentes: perda de rede, cancelamento pelo operador, revogação de acesso e recuperação após reinício.
- Não confundir intervalo máximo entre tentativas com garantia de recuperação da sessão.
