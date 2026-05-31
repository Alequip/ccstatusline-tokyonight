# dotfiles

Mis archivos de configuración personal.

## ccstatusline

Configuración del status line de [ccstatusline](https://github.com/sirmalloc/ccstatusline)
para Claude Code, con tema **Tokyo Night** (truecolor):

- Layout en 4 líneas con **powerline** y columnas alineadas (`autoAlign`).
- **Barras de progreso** para Session / Weekly / Context.
- Tiempos de reinicio de Session y Weekly alineados debajo de cada barra.
- Paleta Tokyo Night: Session = rojo · Weekly = morado · Context/Total = cian ·
  ruta = blanco · git = verde · modelo/thinking = azul.

| Archivo | Destino |
|---|---|
| `ccstatusline/settings.json` | `~/.config/ccstatusline/settings.json` |

### Instalación

En Windows (PowerShell), desde la carpeta del repo:

```powershell
./install.ps1
```

O manualmente: copiá `ccstatusline/settings.json` a `~/.config/ccstatusline/settings.json`.
Se aplica en el próximo render del status line (no hace falta reiniciar).
