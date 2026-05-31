# Status line Tokyo Night para Claude Code

Mi configuración del status line de **[ccstatusline](https://github.com/sirmalloc/ccstatusline)**
para [Claude Code](https://claude.com/claude-code), con tema **Tokyo Night** (truecolor):

- Layout de 4 líneas con **powerline** y columnas alineadas (`autoAlign`).
- **Barras de progreso** para Session / Weekly / Context.
- Tiempos de reinicio de Session y Weekly alineados justo debajo de cada barra.

> ⚠️ Esto es **solo el archivo de configuración** (`settings.json`). El programa que
> dibuja el status line es **ccstatusline**, de [@sirmalloc](https://github.com/sirmalloc)
> (licencia MIT). Hay que instalarlo primero — ver más abajo.

## 📸 Vista previa

![Status line Tokyo Night para Claude Code](preview.png)

Paleta (Tokyo Night): **Session** = rojo · **Weekly** = morado · **Context / Total** = cian ·
**ruta** = blanco · **git** = verde · **modelo / thinking** = azul. Todo sobre fondo oscuro
`#292E42` con flechas powerline de color.

<details>
<summary>Vista en texto (por si la imagen no carga)</summary>

```text
 Session: [█████░░░░░░░░░] 39.0%   Weekly: [██░░░░░░░░░░░] 10.0%   Context: [███░░░░░] 22k/200k (11%)
 2hr 27m                           2d 16hr 37m
 ~/projects/mi-app                  main
 Model: Opus 4.8  Thinking: high    Total: 43.6k
```

</details>

## ✅ Requisitos

- **[Claude Code](https://claude.com/claude-code)** instalado.
- **[Node.js](https://nodejs.org) 18+** (ccstatusline se ejecuta con `npx`).
- Una terminal con soporte **truecolor** (24-bit). La mayoría lo tienen: Warp,
  Windows Terminal, iTerm2, Kitty, WezTerm, etc.
- Una **Nerd Font / fuente Powerline** en la terminal (para las flechas `` y los
  caps). ccstatusline puede instalarte una con tu permiso durante la configuración.
- *(Opcional, recomendado)* el tema **[Tokyo Night](https://github.com/folke/tokyonight.nvim)**
  en tu terminal, para que los colores combinen con el fondo.

## 1️⃣ Instalar ccstatusline (la herramienta)

No necesita instalación global. Corré el configurador y seguí el TUI:

```bash
npx -y ccstatusline@latest
```

Esto escribe el comando del status line en tu `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "npx -y ccstatusline@latest",
    "padding": 0
  }
}
```

Si te ofrece instalar una fuente Powerline, aceptá (es necesaria para las flechas).
Documentación oficial: <https://github.com/sirmalloc/ccstatusline>.

## 2️⃣ Aplicar esta configuración

Cloná el repo y aplicá el `settings.json`:

```bash
git clone https://github.com/Alequip/ccstatusline-tokyonight.git
cd ccstatusline-tokyonight
```

**Windows (PowerShell):**

```powershell
./install.ps1
```

**macOS / Linux (manual):**

```bash
mkdir -p ~/.config/ccstatusline
cp ccstatusline/settings.json ~/.config/ccstatusline/settings.json
```

Se aplica en el **próximo render** del status line (al escribir el siguiente prompt en
Claude Code). No hace falta reiniciar la terminal.

## 🛠️ Personalizar

Volvé a correr `npx -y ccstatusline@latest` para abrir el TUI y editar widgets, colores,
barras y separadores de forma visual. Todo se guarda en
`~/.config/ccstatusline/settings.json`.

## 🙏 Créditos

- **[ccstatusline](https://github.com/sirmalloc/ccstatusline)** — el motor del status line,
  por Matthew Breedlove ([@sirmalloc](https://github.com/sirmalloc)). Licencia MIT.
- **[Tokyo Night](https://github.com/folke/tokyonight.nvim)** — paleta de colores, por
  [@folke](https://github.com/folke).

## 📄 Licencia

Este repo contiene únicamente archivos de configuración propios y se comparte bajo
licencia **MIT**. ccstatusline y Tokyo Night tienen sus propias licencias (ambas MIT),
respetadas en sus repositorios originales.
