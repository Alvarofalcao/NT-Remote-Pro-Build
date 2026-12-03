# NT Remote Pro — servidor próprio

Modelo para Linux com Docker Compose v2. Não foi executado nem homologado.

Defina NT_SERVER_IMAGE com a imagem oficial rustdesk/rustdesk-server e uma versão ou digest aprovado. Defina NT_RELAY_ADDRESS com o DNS público do servidor e porta 21117. Execute docker compose config e docker compose up -d. Verifique docker compose logs e os arquivos gerados em data.

Firewall: avaliar TCP 21115–21117 e UDP 21116 para clientes desktop; não publicar portas administrativas desnecessárias. Configure DNS e NAT conforme a infraestrutura.

Distribua somente id_ed25519.pub aos clientes autorizados. Proteja id_ed25519 e faça backup seguro do diretório data. Não publique dados ou chaves no Git. Configure ID Server, Relay Server e Key na interface de rede do cliente. Valide conexão direta e relay entre dois dispositivos autorizados antes de produção.

O parâmetro -k _ exige clientes configurados com a chave do servidor nas versões compatíveis; confirme com a versão selecionada. Não desative a exigência de chave para contornar falhas.

## Diagnóstico Windows
Execute `powershell -File .\Test-NTServer.ps1 -Server seu-dns -Relay seu-relay` a partir do diretório do script. Código de saída 1 indica pelo menos uma falha TCP. O teste não comprova UDP, identidade criptográfica ou autenticação. Não altere firewall ou segurança automaticamente.
