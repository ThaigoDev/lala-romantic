# Moranguinho09: uma história de amor

Um jogo de plataforma 2D em pixel art contando a nossa história, em 5 capítulos.

Funciona no celular (botões na tela, tela cheia e "Adicionar à tela inicial") e no computador (setas, espaço para pular, X para desmaiar).

**Jogar:** https://thaigodev.github.io/lala-romantic/

## Arquivos

- `index.html`: o jogo pronto, com as fotos embutidas (é o que o site abre)
- `jogo.html`: o código-fonte do jogo (edite este)
- `fotos/`: as fotos usadas no jogo (1.jpg a 11.jpg)
- `gerar.ps1`: gera o `index.html` a partir de `jogo.html` + `fotos/`
- `manifest.json`, `icon-*.png`: para instalar como app na tela inicial

Depois de editar `jogo.html` ou trocar uma foto, rode:

```powershell
powershell -ExecutionPolicy Bypass -File gerar.ps1
```