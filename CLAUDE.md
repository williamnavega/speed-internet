# Speed.Internet para Claude Code

A instrucao operacional e a mesma que o Codex usa — importada, nao apenas citada:

@AGENTS.md

O `AGENTS.md` tem 38 linhas (1388 bytes) e cabe no orcamento do Codex.

Este projeto nao tem git proprio, entao o `AGENTS.md` da raiz tambem vale aqui —
os dois agentes o carregam.

## Especifico do Claude

Use subagente quando a investigacao for grande o bastante para poluir o contexto
principal; nao para o que cabe em tres leituras. Os papeis estao em
`../.claude/agents/`.

Um arquivo tem um dono por vez, e Claude e Codex nunca escrevem juntos neste
repositorio — ver `../.claude/rules/single-writer.md`.

Antes de alterar, leia tambem `REGRESSION_LOCKS.md` quando existir e a
documentacao do modulo que voce for tocar. Nao carregue `docs/` inteiro.