# Pico 2 W - Payloads

Projeto de BadUSB/HID com Raspberry Pi Pico 2 W (CircuitPython + adafruit_hid),
pra automacao e pegadinhas nas minhas proprias maquinas.

## Setup base (uma vez por Pico)
1. Gravar CircuitPython (uf2 do Pico 2 W) via BOOTSEL.
2. Copiar a pasta `adafruit_hid` do bundle pra `CIRCUITPY/lib/`.
3. (Windows ABNT2) copiar tambem o layout pt-br e trocar no `code.py`.

## Payloads
- **rickroll/** - instala uma tarefa agendada que, de hora em hora, tem 25%
  de chance de abrir o rickroll no volume maximo. Removivel (ver comandos.txt).
- **wallpaper-flash/** - de hora em hora (25% de chance) troca o papel de parede
  por 3s pra uma imagem sorteada de uma pasta e restaura o original. Removivel.

## Menu
- **code.py** (raiz) - menu WiFi: sobe o AP "PicoMenu", serve uma pagina em
  http://192.168.4.1 com um botao por payload. O celular e o controle remoto;
  o payload roda no PC plugado via HID. Requer adafruit_httpserver em /lib.
  Os code.py dentro de cada pasta sao as versoes standalone (um payload so).

## A fazer
- [ ] Transferir imagens pro alvo via WiFi do Pico (pro wallpaper-flash).
- [ ] Proximo payload (ideia a definir).
