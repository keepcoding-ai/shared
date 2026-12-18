# tether

O **tether** é onde você trabalha com os seus agentes Soul. Você entra com a sua conta e encontra os seus agentes: eles guardam a sua memória e trabalham para você. Use cada um sozinho ou com as mãos do Claude Code. Quando o trabalho pede código, é o mesmo agente quem abre o Claude Code e o comanda, sem perder o que sabe. Você nunca começa do zero com um assistente que esquece; trabalha sempre com o seu agente, que cresce com você.

## Instalar (Windows 64 bits)

Abra o *PowerShell*, cole a linha abaixo e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/tether/install.ps1 | iex
```

Não precisa de administrador. A linha escolhe sozinha qual das duas versões baixar. Quando terminar, abra o **tether** pelo Menu Iniciar. Ele sobe sozinho o serviço que segura os terminais.

## Antes de instalar

- Os agentes de linha de comando que você já usa (Claude Code, Codex e outros): o tether abre os que estiverem instalados na máquina. Instale o que for usar. O login na Anthropic só é preciso para usar o Claude Code sozinho: pela Soul, ele usa a conta do agente.
- O **hands** já vem dentro do tether: é uma instalação só. Você não instala o hands à parte e nada é colocado no PATH. O tether guarda o programa em `%LOCALAPPDATA%\tether\hands\bin\<versão>\` e o login e a conta do hands em `%LOCALAPPDATA%\tether\hands\data`. O hands embutido não se atualiza sozinho: a versão dele vem com a do tether.
- Só para a versão sem Node: **Node 24 ou mais novo** instalado e no PATH (https://nodejs.org), ou a variável `TETHER_NODE` apontando para o `node.exe`.
- A versão com o Node embutido traz só o `node`, sem `npm` nem `npx`: ferramentas que dependem deles (por exemplo, um servidor MCP iniciado com `npx`) pedem o Node instalado na máquina.

## Ligar um agente

Em uma instalação nova, só o **Claude Code** e o **Codex** vêm ligados. Estes vêm **desligados** até você ligar:

- **hands**
- **Claude pela Soul** (segue o hands: liga e desliga junto com ele)
- **soul**
- **CodeWhale**
- **Hermes**
- **oh-my-pi**
- **OpenCode**
- **OpenClaude**
- **OpenClaw**

**Para usar os agentes da sua organização, ligue o hands e entre na sua conta.**

Para ligar:

1. Abra o menu **≡** do app e escolha **Ferramentas → Extensões**.
2. Na lista, ache o agente (por exemplo, **hands**) e clique no botão dele, que mostra **Desligada**: passa a mostrar **Ligada**.
3. Clique em **Reiniciar o app** (aparece no alto da tela depois da mudança). Os agentes que estão rodando continuam rodando.

Depois do reinício, o agente aparece na lista de agentes ao abrir um painel novo. Para desligar, o mesmo caminho: clique em **Ligada** e reinicie o app. No hands, a conta é a do hands embutido: na primeira vez, ele pede o endereço do servidor e a sua entrada, como descreve a página do [hands](../hands/).

## Atualizar

Encerre o tether (**Arquivo → Sair e encerrar tudo…**) e rode a mesma linha de novo. Seus dados, em `%LOCALAPPDATA%\tether`, ficam como estão; não apague essa pasta.

**Quem atualiza para a 0.1.9, leia:**

- Os perfis "Claude modo dev" e "Claude pela Soul" já gravados numa instalação antiga continuam no arquivo; apague-os em **Perfis de lançamento** se não os usa.

**Quem vem de versão anterior à 0.1.5, leia também:**

- Quem já tinha uma escolha de agentes gravada continua como estava. Quem via hands, soul, CodeWhale, Hermes, oh-my-pi, OpenCode, OpenClaude e OpenClaw só por serem o padrão deixa de vê-los ao atualizar, até ligar em **Ferramentas → Extensões** (veja "Ligar um agente").
- Quem já usava o hands entra de novo na conta: o login antigo, em `%USERPROFILE%\.hands`, não é levado para a pasta nova do tether.

## Baixar à mão

| | Com o Node embutido | Sem o Node (exige Node 24) |
|---|---|---|
| Instalador | [tether-0.1.9-win-x64-node.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.9/tether-0.1.9-win-x64-node.exe) | [tether-0.1.9-win-x64.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.9/tether-0.1.9-win-x64.exe) | <!-- secret-guard:allow (public download URL) -->
| Sem instalar (descompacte e abra o `tether.exe`) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.9/tether-0.1.9-win-x64-node.zip) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.9/tether-0.1.9-win-x64.zip) | <!-- secret-guard:allow (public download URL) -->

O app ainda **não é assinado**. Ao abrir o `.exe` baixado pelo navegador, o Windows mostra o aviso "O Windows protegeu seu computador": clique em **Mais informações** e depois em **Executar assim mesmo**.

## Agentes derivados

Um **agente derivado** é um agente seu, com nome, ícone e comando de lançamento próprios, que herda do Claude Code tudo o que o tether já faz com ele: retomar a sessão, medidor de contexto, aviso de fim de turno, skills e MCP. Só muda o que você preencher. Hoje o Claude Code é o único agente de onde se pode derivar.

**Criar**

1. Abra **Exibir → Perfis de lançamento…**.
2. Na lista, no título do **Claude**, clique em **Derivar agente**.
3. Preencha:
   - **Derivado de**: o agente base (Claude).
   - **Nome**: como ele aparece na lista, no campo *Agente* e na aba da guia.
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
| 0.1.9 | Windows 64 bits (não assinado) — o hands 0.2.9 vem dentro do tether (uma instalação só); todo agente é editável, inclusive os originais (Claude, Codex, hands): comando, pasta de configuração, linha de comando e variáveis de ambiente; o derivado pode ser excluído, o original tem "Voltar ao padrão"; em instalação nova só o Claude Code e o Codex vêm ligados, e agente de extensão desligada some dos perfis, dos menus de nova guia e da lista de agentes; "Claude pela Soul" vem desligado e não acompanha mais o hands; o perfil "Claude modo dev" deixa de ser criado; Qwen Code, Grok Build, Crush e Aider como extensões, desligadas de fábrica; controles do agente no chat (modelo, esforço, modo, rápido) | `tether-v0.1.9` |
| 0.1.5 | Windows 64 bits (não assinado) — o hands já vem dentro do tether (uma instalação só); em instalação nova só o Claude Code e o Codex vêm ligados e os outros agentes se ligam em Ferramentas → Extensões (veja "Ligar um agente"); a lista de agentes do gerenciador de perfis quebra em linhas e cabe na janela | `tether-v0.1.5` |
| 0.1.4 | Windows 64 bits (não assinado) — agentes derivados: um agente com nome, ícone, pasta de configuração e comando de lançamento próprios, a partir do Claude Code (veja "Agentes derivados") | `tether-v0.1.4` |
| 0.1.3 | Windows 64 bits (não assinado) — corrige a vista de terminal, que abria em branco no app instalado | `tether-v0.1.3` |
| 0.1.2 | Windows 64 bits (não assinado) — **não use**: a vista de terminal abre em branco | `tether-v0.1.2` |
| 0.1.1 | Windows 64 bits (não assinado) — corrige o tetherd que não subia no app instalado | `tether-v0.1.1` |
| 0.1.0 | Windows 64 bits (não assinado) — **não use**: o tetherd não sobe | `tether-v0.1.0` |

Todas as versões são pré-lançamentos. A linha de instalação instala sempre a mais nova que tem instalador e `SHA256SUMS`; as releases 0.1.0 e 0.1.1 não têm `SHA256SUMS`, então a linha as ignora.
