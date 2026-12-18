Criei o gist. Ele é secreto: só quem tem o link consegue ver.

**https://gist.github.com/gugacoder/55d386791417e35f6a3b19a624a0971d** <!-- secret-guard:allow -->

É um roteiro passo a passo pra um agente seguir na máquina do cliente:
1. Confere se o tether e o Claude Code estão instalados.
2. Acha a pasta da extensão do KeepCodium instalada, que é a origem do agente. Se o KeepCodium não estiver instalado, usa a extensão avulsa (`.vsix`) da 0.1.2, extraída numa pasta.
3. Pergunta ao cliente qual é a pasta do projeto.
4. Cria o perfil `keepcodium` com `tether profile add`, confere com `tether profiles` e abre com `tether new claude --profile keepcodium`.

O gist também explica o formato do perfil, como ajustar depois, o que falta pra existir um agente `keepcodium` de verdade no tether e as regras pro agente que executa: não tocar em segredos e não alterar a instalação do KeepCodium.

Duas coisas que você precisa saber antes de mandar:
- **Ainda é o Claude que conversa.** Como no perfil que criei aqui, o cliente fica com a mesma forma de trabalho, mas não com o agente dele.
- **O caminho da extensão no cliente é um palpite.** O roteiro procura a pasta, porque não sei onde o instalador põe as extensões. O agente vai precisar confirmar o caminho lá.
