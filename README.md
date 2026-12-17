# 🎮 Pico Payloads

Coleção de *payloads* de brincadeira para o **Raspberry Pi Pico 2 W** atuando como **BadUSB / HID** — ou seja, um teclado USB programável que digita uma sequência de ações sozinho quando plugado. Feito para automação e pegadinhas leves.

> ⚠️ **Uso responsável:** são pegadinhas inofensivas e removíveis — nada de malware. As tarefas ficam **visíveis** no Agendador de Tarefas e têm antídoto. Use só em máquinas suas ou de quem está na brincadeira.

---

## 📦 Payloads

| Payload | O que faz |
|---------|-----------|
| **rickroll** | A cada 15 min, com 25% de chance, abre o clássico *Rick Astley — Never Gonna Give You Up* no navegador e joga o volume no máximo. |
| **wallpaper-flash** | A cada 2 min troca o papel de parede por **5 segundos** por uma imagem sorteada de uma pasta, e depois restaura o original. |
| **code.py** (raiz) | **Seletor via Wi-Fi.** O Pico sobe uma rede própria; você abre uma página no celular e escolhe na hora qual payload disparar na máquina. |

Cada pasta traz o *miolo* (`.ps1`), o `code.py` do Pico (versão de um payload só) e um `comandos.txt` com **instalar / testar / remover**.

> 🪟 Os payloads são para **Windows** (usam PowerShell + Agendador de Tarefas).

---

## 🔧 Montando o Pico (setup)

**1. Grave o CircuitPython**
Baixe o `.uf2` do Pico 2 W na página oficial e grave:
- 🔗 https://circuitpython.org/board/raspberry_pi_pico2_w/ (versão **estável**)
- Com o Pico **desconectado**, segure o botão **BOOTSEL**, plugue o USB e só então solte. Vai aparecer um drive `RPI-RP2`.
- Arraste o `.uf2` pra dentro. O Pico reinicia e surge um novo drive: `CIRCUITPY`.

**2. Copie as bibliotecas**
Este repo já traz as libs necessárias em [`lib/`](lib) (`adafruit_hid` e `adafruit_httpserver`). Copie a pasta `lib/` inteira para dentro de `CIRCUITPY/lib/`.
> As libs são da Adafruit (licença MIT) e vão versionadas aqui pra facilitar. Pra atualizar, pegue o bundle oficial em https://circuitpython.org/libraries.

**3. (Opcional) Layout pt-br**
O `KeyboardLayoutUS` manda os scancodes do teclado US. Se o Windows-alvo for **ABNT2**, acentos e símbolos (`$ " \ / :`) saem trocados. Nesse caso, pegue um layout pt-br da comunidade, copie pra `lib/` e troque no `code.py`:
```python
from keyboard_layout_win_br import KeyboardLayout
from keyboard_layout_win_br import KeyboardLayout as KeyboardLayoutUS
```

**4. Escolha o modo e copie o `code.py`**
- **Menu Wi-Fi:** copie o `code.py` da **raiz** deste repo pra raiz do `CIRCUITPY`.
- **Payload único:** copie o `code.py` de dentro de `rickroll/` ou `wallpaper-flash/`.

**5. (Só pro wallpaper-flash) Imagens**
Crie uma pasta `imgs/` no `CIRCUITPY` e jogue lá suas imagens (`.jpg`/`.png`, pequenas — o Pico tem 4 MB de flash). O payload copia essas imagens pro PC automaticamente na instalação.

---

## 🕹️ Como usar

**Modo menu Wi-Fi** (`code.py` da raiz):
1. Plugue o Pico no PC. Ele vira teclado **e** sobe a rede Wi-Fi `PicoMenu`.
2. No celular, conecte na rede `PicoMenu` (senha no `code.py`).
3. Abra `http://192.168.4.1` no navegador.
4. Toque no payload desejado — o Pico o instala na máquina.

**Modo payload único:** é só plugar; ele instala sozinho.

---

## 🧹 Removendo (antídoto)

Cada `comandos.txt` tem o comando de remoção. Geral, pros dois:
```powershell
schtasks /delete /tn "RickRollPrank" /f; schtasks /delete /tn "WallFlash" /f
Remove-Item "$env:APPDATA\rr.ps1","$env:APPDATA\wpflash" -Recurse -Force
```

---

## 📁 Estrutura

```
pico-payloads/
├── code.py                 ← seletor via Wi-Fi (menu)
├── lib/                       bibliotecas CircuitPython (copie pro CIRCUITPY/lib)
│   ├── adafruit_hid/
│   └── adafruit_httpserver/
├── rickroll/
│   ├── rr.ps1                 miolo (sorteio + volume + abre o vídeo)
│   ├── code.py                payload standalone
│   └── comandos.txt           instalar / testar / remover
└── wallpaper-flash/
    ├── wpflash.ps1            miolo (troca + restaura o papel de parede)
    ├── code.py                payload standalone
    └── comandos.txt           instalar / testar / remover
```

---

## ⚖️ Aviso

Projeto educativo e de brincadeira. Os payloads **não** contêm técnicas de evasão de antivírus nem persistência que resista à remoção — as tarefas aparecem no Agendador de Tarefas e saem com o antídoto acima. Rode apenas em equipamentos seus ou com consentimento de quem vai ser "vítima" da pegadinha.

As bibliotecas em `lib/` são de terceiros (Adafruit, licença MIT) e mantêm suas respectivas licenças.
