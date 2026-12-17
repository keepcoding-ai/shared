# hands

O **hands** é o terminal dos agentes do Atrium: você conversa com o agente da
sua organização direto da linha de comando, e empresta a ele as pastas deste
computador em que ele pode trabalhar.

## Instalar

Por enquanto o hands existe para **Windows 64 bits**. Abra o *PowerShell*, cole a
linha abaixo e aperte Enter:

```powershell
irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/hands/install.ps1 | iex
```

Não precisa de administrador. Quando terminar, feche essa janela e abra uma nova.

**Mac e Linux:** ainda não há programa para essas máquinas em nenhuma versão
publicada. O instalador de Mac e Linux (`install.sh`) está pronto, mas hoje ele
termina com "a versão … não tem arquivo para este computador" e não instala nada.
Esta página muda quando o primeiro arquivo de Mac ou Linux sair.

## Qual versão você recebe

| Como você instala | Versão de hoje |
|---|---|
| A linha acima, sem mais nada (canal **stable**) | **0.1.182**, a única versão marcada como estável |
| Com `HANDS_CHANNEL=latest` (canal **latest**) | **0.2.6**, a mais nova |
| Com `HANDS_VERSION=<versão>` | exatamente a que você pedir |

A 0.2.6 é um **pré-lançamento**: está publicada e funciona, mas ainda não foi
promovida a estável, por isso a linha padrão não a instala. Para instalar a 0.2.6
agora, cole no PowerShell, antes da linha de instalação:

```powershell
$env:HANDS_CHANNEL = 'latest'
```

ou peça a versão exata:

```powershell
$env:HANDS_VERSION = '0.2.6'
```

Depois rode a linha de instalação na mesma janela. Rodar a linha de novo, a
qualquer hora, atualiza a versão instalada.

## Começar

Digite `hands` e aperte Enter. Na primeira vez ele te recebe e pergunta, passo a passo:

1. **O endereço do servidor** — o Atrium da sua organização. Quem cuida do Atrium
   aí passa esse endereço para você.
2. **Quem é você** — o hands mostra um código e pede para abrir uma página no
   navegador; você entra na sua conta lá e confirma o código.
3. **Com qual agente quer conversar** — escolha na lista.

Depois é só digitar `hands` e conversar. Nas próximas vezes ele reconecta sozinho ao
mesmo servidor e ao mesmo agente, sem perguntar de novo.

Para ver a versão que você tem: `hands --version`.

## Emprestar uma pasta ao agente

O agente só mexe nos arquivos que você empresta. Por padrão, o hands empresta a
**pasta em que você está** quando o abre. O jeito mais simples:

1. No terminal, entre na pasta do trabalho (por exemplo `cd Documentos\proposta`).
2. Digite `hands`.

Para emprestar outra pasta, sem precisar entrar nela, use `-w`:

```
hands -w "C:\Users\voce\Documentos\proposta"
```

Pode emprestar mais de uma, repetindo o `-w`. Para o agente **só ler** e nunca
alterar, termine o caminho com `:ro`:

```
hands -w "C:\Users\voce\Documentos\proposta:ro"
```

Para abrir sem emprestar nenhuma pasta: `hands --no-hands`.

## Atualizar

O `hands` confere sozinho, em segundo plano, se há versão nova e, quando há, ela
entra na próxima vez que você abrir o programa. Se o computador estiver sem
internet, ele abre normalmente na versão que já tem.

O canal da atualização automática começa em `latest`: mesmo quem instalou pela
linha padrão (stable) passa a receber as versões novas, pré-lançamentos
incluídos, assim que saem. Para ficar só no que foi promovido a estável, mude o
canal para `stable` no `/config` (veja abaixo).

Para atualizar agora: `hands update` (existe da 0.1.184 em diante).

Para desligar a atualização automática, ou escolher o canal, use o `/config`
dentro do `hands`:

- **Auto-updates** — liga e desliga.
- **Auto-update channel** — `stable` recebe só as versões que já provaram bem em
  uso; `latest` (o padrão) recebe toda versão nova, assim que sai.

## Algo não funciona?

Digite `hands doctor`: ele confere a instalação e diz o que está errado.

## Abrir outro programa falando pelo agente

Da 0.2.6 em diante, o `hands launch` abre outro programa de linha de comando, como o
Claude Code, deixando o seu agente presente nele: o programa roda com o próprio
modelo e o próprio login, e ganha uma ferramenta para levar o pensamento dele ao
agente e trazer a resposta de volta.

```
hands launch claude -H <endereço do servidor> -a <id do agente>
```

Sem nome, `hands launch` mostra a lista dos programas que sabe abrir, e
`hands launch --help` explica todas as opções.

## Versões

| Versão | Plataforma | Canal | Release |
|---|---|---|---|
| 0.2.6 | Windows 64 bits (assinado) | latest (pré-lançamento) | `hands-v0.2.6` |
| 0.1.184 | Windows 64 bits | latest (pré-lançamento) — só testou o `hands update`; sem mudança de produto | `hands-v0.1.184` |
| 0.1.182 | Windows 64 bits | stable (a que a linha padrão instala) | `hands-v0.1.182` |
