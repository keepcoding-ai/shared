# tether

O **tether** é onde você trabalha com os seus agentes Soul. Você entra com a sua conta e encontra os seus agentes: eles guardam a sua memória e trabalham para você. Use cada um sozinho ou com as mãos do Claude Code. Quando o trabalho pede código, é o mesmo agente quem abre o Claude Code e o comanda, sem perder o que sabe. Você nunca começa do zero com um assistente que esquece; trabalha sempre com o seu agente, que cresce com você.

## Instalar (Windows 64 bits)

Abra o *PowerShell*, cole a linha abaixo e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/tether/install.ps1 | iex
```

Não precisa de administrador. A linha escolhe sozinha qual das duas versões baixar. Quando terminar, abra o **tether** pelo Menu Iniciar. Ele sobe sozinho o serviço que segura os terminais.

## Antes de instalar

- **Claude Code** instalado. O login na Anthropic só é preciso para usar o Claude Code sozinho: pela Soul, ele usa a conta do agente.
- Só para a versão sem Node: **Node 24 ou mais novo** instalado e no PATH (https://nodejs.org), ou a variável `TETHER_NODE` apontando para o `node.exe`.
- A versão com o Node embutido traz só o `node`, sem `npm` nem `npx`: ferramentas que dependem deles (por exemplo, um servidor MCP iniciado com `npx`) pedem o Node instalado na máquina.

## Atualizar

Encerre o tether (**Arquivo → Sair e encerrar tudo…**) e rode a mesma linha de novo. Seus dados, em `%LOCALAPPDATA%\tether`, ficam como estão; não apague essa pasta.

## Baixar à mão

| | Com o Node embutido | Sem o Node (exige Node 24) |
|---|---|---|
| Instalador | [tether-0.1.4-win-x64-node.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.4/tether-0.1.4-win-x64-node.exe) | [tether-0.1.4-win-x64.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.4/tether-0.1.4-win-x64.exe) | <!-- secret-guard:allow (public download URL) -->
| Sem instalar (descompacte e abra o `tether.exe`) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.4/tether-0.1.4-win-x64-node.zip) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.4/tether-0.1.4-win-x64.zip) | <!-- secret-guard:allow (public download URL) -->

O app ainda **não é assinado**. Ao abrir o `.exe` baixado pelo navegador, o Windows mostra o aviso "O Windows protegeu seu computador": clique em **Mais informações** e depois em **Executar assim mesmo**.

## Fechar e encerrar

Fechar a janela só desconecta: os agentes continuam rodando e voltam ao reabrir o app. Para encerrar tudo, use **Arquivo → Sair e encerrar tudo…** (`Ctrl+Shift+Q`).

## Versões

| Versão | Plataforma | Release |
|---|---|---|
| 0.1.4 | Windows 64 bits (não assinado) — agentes derivados: um agente com nome, ícone, pasta de configuração e comando de lançamento próprios, a partir do Claude Code | `tether-v0.1.4` |
| 0.1.3 | Windows 64 bits (não assinado) — corrige a vista de terminal, que abria em branco no app instalado | `tether-v0.1.3` |
| 0.1.2 | Windows 64 bits (não assinado) — **não use**: a vista de terminal abre em branco | `tether-v0.1.2` |
| 0.1.1 | Windows 64 bits (não assinado) — corrige o tetherd que não subia no app instalado | `tether-v0.1.1` |
| 0.1.0 | Windows 64 bits (não assinado) — **não use**: o tetherd não sobe | `tether-v0.1.0` |
