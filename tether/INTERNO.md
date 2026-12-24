# tether — notas internas (time)

Não referenciado pela página do `tether`. É aqui que mora o que o time precisa
saber e o usuário final não. O código vive no repositório do tether.

## Como os arquivos são gerados

A partir do repositório do tether, com a saída FORA dele:

```sh
npm ci
npm run app:build
npx electron-builder --win --x64 --config electron-builder.yml \
  -c.directories.output=<pasta fora do repo> -c.extraMetadata.version=<v>
```

Saem `tether-<v>-win-x64.exe` (NSIS, por usuário, sem escolha de pasta) e
`tether-<v>-win-x64.zip`, que exigem Node 24 na máquina. A variante com o Node
embutido (`tether-<v>-win-x64-node.exe` e `.zip`) sai na mesma pasta:

```sh
node scripts/fetch-node.mjs
npx electron-builder --win --x64 --config electron-builder.node.yml \
  -c.directories.output=<pasta fora do repo> -c.extraMetadata.version=<v>
```

## O hands embutido

O instalador carrega o `hands.exe` dentro (em `resources/hands`), nas duas
variantes (com e sem Node). A versão vem de um lugar só: `handsVersion` no
`package.json` do tether (hoje 0.2.9). `scripts/fetch-hands.mjs` baixa o
`hands-windows-x64.exe` da release pública `hands-v<handsVersion>` deste
repositório, confere com o `SHA256SUMS` dela e guarda em `.tmp/hands-cache/`;
rode-o antes do `electron-builder`, nas duas variantes. Se o hands daquela versão não tem
release própria (é o caso do 0.2.9), use um arquivo local conferido: `TETHER_HANDS_FILE=<hands.exe>`
com `TETHER_HANDS_SHA256=<soma>`; o 0.2.9 está no zip da release `tether-v0.1.9`, em
`resources/hands`. O `electron-builder.yml`
tem o `extraResources` do hands; o `electron-builder.node.yml` **não o repete**
(só soma o Node): como os `extraResources` de uma configuração estendida são
concatenados, repetir copia o hands duas vezes e o build falha com EBUSY. Para
subir a versão do hands, mude `handsVersion`, publique a nova release do hands
antes e gere uma versão nova do tether: o hands embutido não se atualiza sozinho.
Em tempo de execução o tether copia o programa para
`%LOCALAPPDATA%\tether\hands\bin\<versão>\` e usa `...\hands\data` como dados.

A configuração é o `electron-builder.yml`; o
`scripts/installer.nsh` para a instalação quando a pasta instalada contém os
dados do tether (`%LOCALAPPDATA%\tether`), que nunca se apagam.

## SHA256SUMS

Formato `sha256sum` (dois espaços, um arquivo por linha). Gerar na pasta de
saída, depois do build (e depois de assinar, quando houver assinatura):

```powershell
$v = '<v>'
$linhas = foreach ($f in "tether-$v-win-x64.exe", "tether-$v-win-x64.zip", "tether-$v-win-x64-node.exe", "tether-$v-win-x64-node.zip") {
  "{0}  {1}" -f (Get-FileHash $f -Algorithm SHA256).Hash.ToLower(), $f
}
[IO.File]::WriteAllText("$PWD\SHA256SUMS", ($linhas -join "`n") + "`n")
```

## Publicar

**Publicar é decisão e gesto do dono.** Uma tag nunca é reescrita: conserto é
versão nova.

```sh
gh release create tether-v<v> --repo keepcoding-ai/shared --prerelease --latest=false \
  --title "tether <v>" --notes "<o que muda>" \
  tether-<v>-win-x64.exe tether-<v>-win-x64.zip \
  tether-<v>-win-x64-node.exe tether-<v>-win-x64-node.zip SHA256SUMS
```

`--latest=false` porque o repositório `shared` guarda outros projetos.

Depois de publicar, atualizar o `tether/README.md` (links do download manual, tabela
de versões e, se a versão traz novidade para quem usa, a seção que a explica). O `install.ps1` não muda: ele pega a maior `tether-v*` não
rascunho (pré-lançamento vale) que tenha o `.exe` que vai baixar (com ou sem
`-node`, conforme a máquina; `TETHER_WITH_NODE=1` força o `-node`) e o `SHA256SUMS`. Releases sem
`SHA256SUMS` (0.1.0 e 0.1.1) são ignoradas por ele. `TETHER_VERSION` fixa uma versão.

## Estado da 0.1.10

Montada e provada só na máquina local; **ainda não publicada**. Traz o hands 0.2.9, o mesmo da
0.1.9. Quem entra na conta pela Nova guia liga o hands na hora, sem reiniciar. O "Claude pela
Soul" (`claude-soul`) está aposentado: só segue ligado para quem já o tinha ligado. Publique a
release antes de levar o `README.md` ao `main`: os links dele já apontam para a 0.1.10.

## Estado da 0.1.5

Pré-lançamento `tether-v0.1.5`, com os cinco arquivos (os quatro e o
`SHA256SUMS`). Traz o hands 0.2.6 embutido e o padrão novo de extensões: em
instalação nova só o Claude Code e o Codex vêm ligados (o resto, hands e
"Claude pela Soul" inclusos, liga-se na tela Extensões). O login antigo do
hands (`%USERPROFILE%\.hands`) não migra para a pasta do tether. O
`install.ps1` não avisa mais sobre o Claude Code.

## Assinatura (pendência a decidir)

Hoje o tether sai **sem assinatura** (`signExecutable: false` no
`electron-builder.yml`), da 0.1.0 à 0.1.5, e o `README.md` diz isso. A regra da casa é
que executável sai assinado (o hands já sai); a decisão de assinar o tether segue em
aberto. Quem baixa pelo navegador vê o aviso do SmartScreen.

## Lição da 0.1.0

A 0.1.0 saiu defeituosa: o tetherd não subia no app instalado. Ele roda no
**node do sistema**, que não lê dentro do `app.asar`. Tudo o que o tetherd carrega
(código e dependências) precisa estar no `asarUnpack`. Antes de publicar, provar
com o app **instalado** que o tetherd sobe e um terminal abre.

## O instalador (`install.ps1`)

- ASCII puro, sem BOM, sem `exit` (fecharia a janela em `irm | iex`), sem administrador.
- Origem fixa em `keepcoding-ai/shared`; o `.exe` só roda se o sha256 bater.
- Com um processo `tether` rodando, ou outro que cite a pasta de instalação (o
  `tether-ptyd` dura até 5 min depois de sair), ele para sem matar nada: o NSIS em modo
  silencioso poderia fechar os agentes da pessoa.
- Com um tether rodando do código-fonte na mesma pasta de dados, ele também para. O `.exe` faz a
  mesma pergunta (`scripts/installer.nsh`, saída 3), para quem o baixa à mão. O zip não tem
  instalador, então não avisa.
