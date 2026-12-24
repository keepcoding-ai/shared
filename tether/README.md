# tether

O **tether** é onde você trabalha com os seus agentes Soul. Você entra com a sua conta e encontra os seus agentes: eles guardam a sua memória e trabalham para você. Use cada um sozinho ou com as mãos do Claude Code. Quando o trabalho pede código, é o mesmo agente quem abre o Claude Code e o comanda, sem perder o que sabe. Você nunca começa do zero com um assistente que esquece; trabalha sempre com o seu agente, que cresce com você.

## Instalar (Windows 64 bits)

Abra o *PowerShell*, cole a linha abaixo e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/tether/install.ps1 | iex
```

Não precisa de administrador. A linha escolhe sozinha qual das duas versões baixar. Quando terminar, abra o **tether** pelo Menu Iniciar. Ele sobe sozinho o serviço que segura os terminais. A primeira abertura pode levar até um minuto.

## Entrar na sua conta e encontrar os seus agentes

Você precisa do **endereço da sua organização**. Quem cuida dela passa para você.

1. Aperte `Ctrl+N`. Abre uma guia nova, com a lista do que você pode abrir. Nesta página, ela se chama **Nova guia**.
2. No grupo **Seus agentes**, em **Entrar na sua conta**, clique em **Entrar**.
3. Escreva o endereço da organização e continue. O tether mostra um código e abre o navegador: confira se o código é o mesmo e confirme ali.
4. Volte ao tether. Os seus agentes já estão na lista.

Não é preciso ligar nada antes nem reiniciar. Para trocar de conta ou sair, use **Trocar de conta** e **Sair**, logo abaixo dos seus agentes.

## Trabalhar com um agente

Na **Nova guia**, clique no agente. Ele mostra dois jeitos de trabalhar:

- **Conversar**: a guia abre com o agente, e você fala com ele.
- **Trabalhar com o Claude Code**: o agente comanda o Claude Code, para mexer em arquivos e em código. Quem pensa, lembra e decide é o seu agente.

Pelo teclado, a seta para a direita passa de um jeito para o outro, e `Enter` abre. Um clique duplo no agente começa a conversa.

**Trabalhar com o Claude Code** pede que ele esteja instalado na máquina; se não estiver, o tether avisa e mostra como instalar. Você não precisa de conta na Anthropic para isso: o Claude Code usa a conta do seu agente.

Antes de abrir, o tether pergunta se você permite. Ao permitir, o agente comanda as suas guias do tether sem perguntar a cada vez, só naquela guia. Para mexer em arquivos e rodar comandos, o Claude Code continua pedindo a sua licença.

Ao reabrir uma guia dessas, a conversa do Claude Code volta de onde parou.

## Antes de instalar

- Os agentes de linha de comando que você já usa (Claude Code, Codex e outros): o tether abre os que estiverem instalados na máquina. Instale o que for usar. O login na Anthropic só é preciso para usar o Claude Code sozinho: com um dos seus agentes no comando, ele usa a conta do agente.
- O **hands** já vem dentro do tether: é uma instalação só. Você não instala o hands à parte e nada é colocado no PATH. O tether guarda o programa em `%LOCALAPPDATA%\tether\hands\bin\<versão>\` e o login e a conta do hands em `%LOCALAPPDATA%\tether\hands\data`. O hands embutido não se atualiza sozinho: a versão dele vem com a do tether.
- Só para a versão sem Node: **Node 24 ou mais novo** instalado e no PATH (https://nodejs.org), ou a variável `TETHER_NODE` apontando para o `node.exe`.
- A versão com o Node embutido traz só o `node`, sem `npm` nem `npx`: ferramentas que dependem deles (por exemplo, um servidor MCP iniciado com `npx`) pedem o Node instalado na máquina.

## Ligar outros agentes

Os agentes da sua organização não precisam deste passo: basta entrar na conta. Isto é para usar outros programas de agente que você já tem na máquina.

Em uma instalação nova, só o **Claude Code** e o **Codex** vêm ligados. Estes vêm **desligados** até você ligar: soul, CodeWhale, Hermes, oh-my-pi, OpenCode, OpenClaude, OpenClaw, Qwen Code, Grok Build, Crush e Aider.

Para ligar:

1. Abra o menu **≡** do app e escolha **Ferramentas → Extensões**.
2. Ache o agente na lista e clique no botão **Desligada**, que passa a **Ligada**.
3. Aperte `Ctrl+Shift+P`, escreva **Reiniciar tudo** e escolha o comando. Os agentes que estão rodando são encerrados e retomam as conversas deles em seguida.

Depois disso, o agente aparece na **Nova guia**. Para desligar, o caminho é o mesmo.

## Atualizar

Encerre o tether (**Arquivo → Sair e encerrar tudo…**) e rode a mesma linha de novo. Seus dados, em `%LOCALAPPDATA%\tether`, ficam como estão; não apague essa pasta.

**Quem atualiza para a 0.1.10, leia:**

- O **Claude pela Soul** saiu. No lugar dele, escolha o seu agente na **Nova guia** e use **Trabalhar com o Claude Code**. Quem já tinha o Claude pela Soul ligado continua com as guias e os perfis que criou, agora com o agente no comando; em **Extensões**, ele aparece como **Claude Code pelo hands**. Se você o desligar ali, essas guias param de abrir e não dá para ligar de novo.
- O perfil "Claude modo dev" já gravado numa instalação antiga continua no arquivo; apague-o em **Perfis de lançamento** se não o usa.

**Quem vem de versão anterior à 0.1.5, leia também:**

- Quem já tinha uma escolha de agentes gravada continua como estava. Quem via hands, soul, CodeWhale, Hermes, oh-my-pi, OpenCode, OpenClaude e OpenClaw só por serem o padrão deixa de vê-los ao atualizar, até ligar em **Ferramentas → Extensões** (veja "Ligar outros agentes").
- Quem já usava o hands entra de novo na conta: o login antigo, em `%USERPROFILE%\.hands`, não é levado para a pasta nova do tether.

## Baixar à mão

| | Com o Node embutido | Sem o Node (exige Node 24) |
|---|---|---|
| Instalador | [tether-0.1.10-win-x64-node.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.10/tether-0.1.10-win-x64-node.exe) | [tether-0.1.10-win-x64.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.10/tether-0.1.10-win-x64.exe) | <!-- secret-guard:allow (public download URL) -->
| Sem instalar (descompacte e abra o `tether.exe`) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.10/tether-0.1.10-win-x64-node.zip) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.10/tether-0.1.10-win-x64.zip) | <!-- secret-guard:allow (public download URL) -->

O app ainda **não é assinado**. Ao abrir o `.exe` baixado pelo navegador, o Windows mostra o aviso "O Windows protegeu seu computador": clique em **Mais informações** e depois em **Executar assim mesmo**.

## Agentes derivados

Um **agente derivado** é um agente seu, com nome, ícone e comando de lançamento próprios, que herda do Claude Code tudo o que o tether já faz com ele: retomar a sessão, medidor de contexto, aviso de fim de turno, skills e MCP. Só muda o que você preencher. Hoje o Claude Code é o único agente de onde se pode derivar.

**Criar**

1. Abra **Exibir → Perfis de lançamento…**.
2. Na lista, no título do **Claude**, clique em **Derivar agente**.
3. Preencha:
   - **Derivado de**: o agente base (Claude).
   - **Nome**: como ele aparece na lista, no campo *Agente* e na aba da guia.
   - **Quem conduz**: **O próprio Claude Code**, com a conta da Anthropic desta máquina, ou **Um dos seus agentes**, que comanda o Claude Code. Com um dos seus agentes, os campos **Comando** e **Pasta de config** somem: o tether cuida deles.
   - **Comando**: o programa que roda no lugar do `claude.exe`. Use **Procurar…** para escolher um `.exe` ou `.cmd`. Ele recebe os mesmos argumentos que o tether passaria ao Claude Code.
   - **Pasta de config**: onde esse agente guarda sessões e login. O tether olha ali para retomar a conversa e medir o contexto. Vazio vale `~/.claude`. O tether não passa essa pasta ao programa: quem define a pasta de verdade continua sendo o comando.
   - **Ícone**: escolha um da grade ou use **Enviar…** com um SVG ou PNG seu.
   - **Cor** do ícone.
4. Confira a **Prévia** e clique em **Criar agente** (`Ctrl+Enter` também salva).

**Usar.** O agente derivado aparece como uma seção própria na lista de perfis, marcada com "derivado de Claude". Dali você cria perfis para ele, como faz com qualquer agente. Ele também aparece no campo *Agente* ao abrir um painel novo, e a aba mostra o ícone dele.

**Editar, duplicar, apagar.** Clique no agente derivado na lista: o mesmo formulário abre com **Salvar agente**, **Duplicar** (começa uma cópia, "(cópia)" no nome) e **Apagar agente…**. Apagar também apaga os perfis dele, e o tether pergunta antes; painéis que o usavam ficam na lista como "Agente indisponível".

Os agentes derivados ficam no arquivo `agents.json`, em `%LOCALAPPDATA%\tether`, junto dos seus outros dados.

## Fechar e encerrar

Fechar a janela só desconecta: os agentes continuam rodando e voltam ao reabrir o app. Para encerrar tudo, use **Arquivo → Sair e encerrar tudo…** (`Ctrl+Shift+Q`).

## Versões

| Versão | Plataforma | Release |
|---|---|---|
| 0.1.10 | Windows 64 bits (não assinado) — entre na sua conta e encontre os seus agentes direto na Nova guia, sem ligar nada antes; converse com um agente ou ponha-o para comandar o Claude Code; o agente derivado ganha "Quem conduz"; o "Claude pela Soul" sai, e quem já o usava continua com as suas guias | `tether-v0.1.10` |
| 0.1.9 | Windows 64 bits (não assinado) — o hands 0.2.9 vem dentro do tether (uma instalação só); todo agente é editável, inclusive os originais (Claude, Codex, hands): comando, pasta de configuração, linha de comando e variáveis de ambiente; o derivado pode ser excluído, o original tem "Voltar ao padrão"; em instalação nova só o Claude Code e o Codex vêm ligados, e agente de extensão desligada some dos perfis, dos menus de nova guia e da lista de agentes; "Claude pela Soul" vem desligado e não acompanha mais o hands; o perfil "Claude modo dev" deixa de ser criado; Qwen Code, Grok Build, Crush e Aider como extensões, desligadas de fábrica; controles do agente no chat (modelo, esforço, modo, rápido) | `tether-v0.1.9` |
| 0.1.5 | Windows 64 bits (não assinado) — o hands já vem dentro do tether (uma instalação só); em instalação nova só o Claude Code e o Codex vêm ligados e os outros agentes se ligam em Ferramentas → Extensões (veja "Ligar outros agentes"); a lista de agentes do gerenciador de perfis quebra em linhas e cabe na janela | `tether-v0.1.5` |
| 0.1.4 | Windows 64 bits (não assinado) — agentes derivados: um agente com nome, ícone, pasta de configuração e comando de lançamento próprios, a partir do Claude Code (veja "Agentes derivados") | `tether-v0.1.4` |
| 0.1.3 | Windows 64 bits (não assinado) — corrige a vista de terminal, que abria em branco no app instalado | `tether-v0.1.3` |
| 0.1.2 | Windows 64 bits (não assinado) — **não use**: a vista de terminal abre em branco | `tether-v0.1.2` |
| 0.1.1 | Windows 64 bits (não assinado) — corrige o tetherd que não subia no app instalado | `tether-v0.1.1` |
| 0.1.0 | Windows 64 bits (não assinado) — **não use**: o tetherd não sobe | `tether-v0.1.0` |

Todas as versões são pré-lançamentos. A linha de instalação instala sempre a mais nova que tem instalador e `SHA256SUMS`; as releases 0.1.0 e 0.1.1 não têm `SHA256SUMS`, então a linha as ignora.
