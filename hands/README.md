# hands

O **hands** é o terminal dos agentes do Atrium: você conversa com o agente da
sua organização direto da linha de comando, e empresta a ele as pastas deste
computador em que ele pode trabalhar.

> **Usa o tether? Você não precisa instalar o hands.** Desde o tether 0.1.5 o
> hands já vem dentro dele: é só ligar (**Ferramentas → Extensões** no menu **≡**
> do tether) e entrar na sua conta. Veja a página do [tether](../tether/). A
> instalação abaixo é para quem quer o hands sozinho, no terminal.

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

A linha acima instala a **0.2.6**, a versão estável mais nova. Rodar a linha de
novo, a qualquer hora, atualiza a versão instalada.

Para conferir depois de instalar, abra uma janela nova do terminal e digite
`hands --version`: a resposta é `hands 0.2.6`.

Para uma versão exata, cole no PowerShell antes da linha de instalação, na mesma
janela:

```powershell
$env:HANDS_VERSION = '0.2.6'
```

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
Claude Code, falando pelo servidor da sua organização: o programa usa os modelos e
a conta do agente, e não o login próprio dele.

```
hands launch claude -H <endereço do servidor> -a <id do agente>
```

Sem nome, `hands launch` mostra a lista dos programas que sabe abrir, e
`hands launch --help` explica todas as opções.

## Versões

| Versão | Plataforma | Canal | Release |
|---|---|---|---|
| 0.2.6 | Windows 64 bits (assinado) | stable (a que a linha padrão instala) | `hands-v0.2.6` |
| 0.1.184 | Windows 64 bits | latest (pré-lançamento) — só testou o `hands update`; sem mudança de produto | `hands-v0.1.184` |
| 0.1.182 | Windows 64 bits | stable (antiga) | `hands-v0.1.182` |
