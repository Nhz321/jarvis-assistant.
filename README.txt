JARVIS iPhone — V3.0
======================

O que foi implementado
- Interface mobile responsiva com visual JARVIS.
- PWA: manifest e service worker para instalação após hospedagem HTTPS.
- Conversa com núcleo de IA via backend (OpenAI Responses API).
- Voz: reconhecimento e síntese quando suportados pelo navegador/iOS.
- Alternância PT-BR / English.
- Histórico de conversas local, painel de tarefas e memória configurável.
- Personalidade própria e envio opcional da memória para o núcleo de IA.
- Estados animados de repouso, escuta, processamento e resposta.
- Comandos locais de hora, data, ajuda e limpeza.
- Endpoint de saúde, limite básico de requisições e headers de segurança.

IMPORTANTE — NÃO ESTÁ PUBLICADO
Este projeto é um pacote pronto para configuração. Ainda não está hospedado e a IA só responde após configurar o servidor. Não existe chave de API incluída.

Como executar em computador Windows
1. Instale Node.js 20 ou superior com ajuda de um responsável.
2. Extraia o ZIP.
3. Dê dois cliques em iniciar_no_windows.bat. O script instala as dependências, abre o arquivo de configuração e inicia o servidor.

Execução manual em outros sistemas
1. Instale Node.js 20 ou superior.
2. Extraia o ZIP e abra a pasta no terminal.
3. Execute: npm install
4. Copie .env.example para .env.
5. Configure as variáveis no .env com a ajuda de um responsável. Nunca envie a chave no chat nem no frontend.
6. Execute: npm start
7. Abra http://localhost:3000 no navegador do computador.

Hospedar para usar no iPhone
- Publique o projeto em um host que execute Node.js e configure as variáveis de ambiente no painel do host.
- Configure OPENAI_API_KEY, OPENAI_MODEL e JARVIS_ACCESS_CODE no painel; não faça upload de um .env com segredo. No app, toque em CÓDIGO para informar o mesmo código de acesso.
- Use domínio HTTPS.
- Abra a URL no Safari do iPhone > Compartilhar > Adicionar à Tela de Início.
- O botão ATALHOS SIRI explica como criar um atalho que abre a URL do app.

SEGURANÇA / PRODUÇÃO
- O backend tem rate limit simples e código de acesso opcional/por ambiente.
- Para exposição pública, mantenha JARVIS_ACCESS_CODE obrigatório e implemente autenticação por usuário, quotas e monitoramento. O exemplo não é um serviço multiusuário pronto para produção.
- A memória e histórico da conversa ficam no localStorage deste navegador, sem sincronização entre dispositivos.
- Não guarde senhas, dados bancários, endereço residencial ou outras informações sensíveis na memória.
- Não há escuta contínua em segundo plano. iOS controla permissões e limita execução em background.
- O acesso à API pode gerar custos conforme o uso e a tabela de preços vigente. Combine a configuração de conta e gastos com um responsável.

Documentação oficial da API:
https://platform.openai.com/docs/overview
A integração usa a Responses API, recomendada pela documentação para novos projetos.


LIMITAÇÕES DA V3
- Tarefas, histórico e memória ficam neste navegador; não sincronizam entre aparelhos.
- Atalhos do iPhone precisam ser criados manualmente no app Atalhos. O JARVIS pode abrir por um atalho, mas não controla livremente todos os recursos do iOS.
- O reconhecimento de voz depende do suporte do navegador e das permissões do iPhone; não há escuta contínua em segundo plano.
- Compromissos são organizados no painel local; integração real com Calendário exige configuração adicional.
