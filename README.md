# shared

Arquivos públicos compartilhados da equipe.

## Projetos

- **[hands](hands/)** — o terminal dos agentes do Atrium para quem usa: conversar com o agente pela linha de comando e emprestar a ele as pastas do computador (Windows).
- **[eitri-desktop](eitri-desktop/)** — app de computador da Eitri (Mac).
- **[tether](tether/)** — onde você trabalha com os seus agentes Soul, sozinhos ou com as mãos do Claude Code, sem começar do zero (Windows).
- **[processa-desktop](processa-desktop/)** — app de computador da Processa OS (Windows).
- **[portia-desktop](portia-desktop/)** — app de computador da Portia (Windows).

## Como funciona

Cada projeto tem uma pasta com o nome dele e publica suas versões em releases
com o mesmo prefixo — `hands/` publica em `hands-v0.2.6`. Uma tag nunca é
reescrita: versão nova, tag nova.

```
https://github.com/keepcoding-ai/shared/releases/download/<tag>/<arquivo>
```

O link é estável e aberto — navegador, `curl`, `wget`, `gh release download`.

```
gh release create <tag> --repo keepcoding-ai/shared --title "<titulo>" --notes "<o que e>"
gh release upload <tag> --repo keepcoding-ai/shared <arquivo>
```

## Limites

2 GB por arquivo, sem teto de banda, sem login para baixar.

**É público.** Nada de segredo, credencial ou dado de cliente aqui.
