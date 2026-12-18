# RG PET 3D — Nova geração

Jogo web independente em português, inspirado na referência visual RG PET 3D. Não substitui o projeto anterior nem depende de arquivos GLB. O gato e os cômodos são construídos por malhas 3D paramétricas, com animações e câmera orbital. A aparência é estilizada, não fotorrealista.

## Jogar

Abra `public/index.html` no Chrome, Edge ou Firefox. O arquivo contém todo o jogo e não requer internet para funcionar. Em alguns celulares, o visualizador de arquivos não executa JavaScript: nesse caso, abra pelo navegador ou hospede o projeto. Se o WebGL não estiver disponível, o jogo usa um renderizador 3D simplificado em Canvas 2D. Em navegadores que bloqueiam o armazenamento local, use a opção Exportar progresso.

## Publicar no GitHub e Railway

1. Crie um repositório novo no GitHub (por exemplo, `rg-pet-3d-v2`). Não use o repositório antigo se quiser mantê-lo intacto.
2. Extraia o ZIP e envie `public/`, `server.py`, `Dockerfile`, `railway.toml` e os demais arquivos para a raiz do novo repositório. O Dockerfile precisa estar na raiz, e o HTML deve ficar em `public/index.html`.
3. No Railway, crie um novo projeto e selecione o repositório GitHub como origem. O Dockerfile define a execução; não há dependências Python para instalar.
4. Após o deploy, nas configurações de rede do serviço, gere um domínio público HTTPS. O endereço `/health` deve responder `{"status":"ok"}`.
5. No Telegram, se desejar, configure o botão de menu de um bot próprio pelo BotFather (`/setmenubutton`), com o endereço HTTPS do jogo. Também é possível compartilhar o link no grupo. O jogo não contém um bot nem autenticação de Telegram.

Para rodar em um computador com Python 3: execute `python server.py` na raiz e abra `http://localhost:8000`. A variável `PORT` pode alterar a porta. O servidor simples atende arquivos estáticos e o endpoint de saúde; não é um servidor de contas ou pagamentos.

## Funcionalidades

- Gato laranja em 3D com cinco fases, movimentos de cabeça, olhos, cauda, patas e animações de cuidados.
- Sala, cozinha, quarto e jardim, com piscina e móveis; alternância dia/noite.
- Câmera orbital, zoom, tela cheia e suporte a toque.
- Oito necessidades, comportamento contextual, oito ações de cuidado, veterinário virtual.
- Loja com sete itens compráveis, acessórios equipáveis e móveis visíveis no ambiente.
- XP, moeda RG virtual, histórico, níveis, conquistas, missão diária de 200 XP e minijogo.
- Assistente local de conversa com respostas por regras e contexto do gato; não utiliza IA generativa externa.
- Progresso local, exportação/importação JSON, configuração de nome, som e qualidade.

## Regras padrão

O jogo começa com 350 RG virtuais e 0 XP. Cada cuidado que melhora a necessidade em pelo menos 3 pontos pode premiar XP até três vezes por dia por ação. A missão de manter todas as necessidades acima de 80% pode ser resgatada uma vez ao dia. O minijogo recompensa até três vitórias por dia. A evolução usa os limiares de 0, 200, 600, 1500 e 3500 XP. Os dias seguem o horário de São Paulo.

## Limites e segurança

O RG BANK deste jogo é exclusivamente virtual, não tem Pix, saldo real, resgate ou conexão com a carteira do bot anterior. Os dados ficam no navegador e podem ser modificados pelo próprio usuário; por isso, não use este projeto para prêmios em dinheiro, ranking competitivo com valor real ou controle de saldos. Para isso, seria necessário um backend autenticado, validação de Telegram no servidor, banco de dados, regras antifraude e integração autorizada com o sistema existente. O assistente local não substitui apoio profissional.

## Verificação realizada

Sintaxe JavaScript e Python, resposta do endpoint `/health`, renderização 3D alternativa no Chromium, layout de 390 px, oito cuidados, missão, limite de XP, navegação, loja, acessórios, veterinário, minijogo, câmera, configuração, chat e serialização do progresso. O navegador de testes bloqueou WebGL e armazenamento nativo, portanto o WebGL acelerado e a persistência real em um dispositivo devem ser confirmados após a publicação. O teste de armazenamento usou uma simulação local. Não foi publicado em GitHub, Railway ou Telegram.
