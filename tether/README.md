# tether

Cada terminal do **tether** lembra qual sessão do Claude Code (ou do soul-cli) está rodando nele e a retoma depois de qualquer reinício: fechou a janela, reiniciou o computador, o agente volta de onde parou.

## Instalar (Windows 64 bits)

Abra o *PowerShell*, cole a linha abaixo e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/tether/install.ps1 | iex
```

Não precisa de administrador. A linha escolhe sozinha qual das duas versões baixar. Quando terminar, abra o **tether** pelo Menu Iniciar. Ele sobe sozinho o serviço que segura os terminais.

## Antes de instalar

- **Claude Code** instalado e com login feito: os terminais abrem o `claude`.
- Só para a versão sem Node: **Node 24 ou mais novo** instalado e no PATH (https://nodejs.org), ou a variável `TETHER_NODE` apontando para o `node.exe`.
- A versão com o Node embutido traz só o `node`, sem `npm` nem `npx`: ferramentas que dependem deles (por exemplo, um servidor MCP iniciado com `npx`) pedem o Node instalado na máquina.

## Atualizar

Encerre o tether (**Arquivo → Sair e encerrar tudo…**) e rode a mesma linha de novo. Seus dados, em `%LOCALAPPDATA%\tether`, ficam como estão; não apague essa pasta.

## Baixar à mão

| | Com o Node embutido | Sem o Node (exige Node 24) |
|---|---|---|
| Instalador | [tether-0.1.2-win-x64-node.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.2/tether-0.1.2-win-x64-node.exe) | [tether-0.1.2-win-x64.exe](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.2/tether-0.1.2-win-x64.exe) | <!-- secret-guard:allow (public download URL) -->
| Sem instalar (descompacte e abra o `tether.exe`) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.2/tether-0.1.2-win-x64-node.zip) | [.zip](https://github.com/keepcoding-ai/shared/releases/download/tether-v0.1.2/tether-0.1.2-win-x64.zip) | <!-- secret-guard:allow (public download URL) -->

O app ainda **não é assinado**. Ao abrir o `.exe` baixado pelo navegador, o Windows mostra o aviso "O Windows protegeu seu computador": clique em **Mais informações** e depois em **Executar assim mesmo**.

## Fechar e encerrar

Fechar a janela só desconecta: os agentes continuam rodando e voltam ao reabrir o app. Para encerrar tudo, use **Arquivo → Sair e encerrar tudo…** (`Ctrl+Shift+Q`).

## Versões

| Versão | Plataforma | Release |
|---|---|---|
| 0.1.2 | Windows 64 bits (não assinado) — instalação por uma linha no PowerShell, com ou sem o Node embutido | `tether-v0.1.2` |
| 0.1.1 | Windows 64 bits (não assinado) — corrige o tetherd que não subia no app instalado | `tether-v0.1.1` |
| 0.1.0 | Windows 64 bits (não assinado) — **não use**: o tetherd não sobe | `tether-v0.1.0` |
