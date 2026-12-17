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

## Assinatura (pendência a decidir)

Hoje o tether sai **sem assinatura** (`signExecutable: false` no
`electron-builder.yml`), da 0.1.0 à 0.1.4, e o `README.md` diz isso. A regra da casa é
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
