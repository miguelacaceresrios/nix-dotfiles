# Paleta — loto glass

Única paleta "oficial" para toda la torre (terminal, barra, rofi, dunst, btop, VS Code vía Newt).
Nada de azules — el único acento cálido es el rosa loto.

| Rol | Hex | Uso |
|---|---|---|
| Fondo | `#131513` | Carbón frío |
| Superficie | `#1d201d` | Barras, paneles, rofi |
| Selección | `#2a2f2a` | Hover/selected |
| Texto | `#e6e8e3` | Texto principal |
| Texto apagado | `#6f756e` | Info secundaria |
| Verde hoja | `#7fa37f` | Principal / éxito |
| Verde profundo | `#2f4a36` | Activos / hover |
| Rosa loto | `#e8b4c2` | Acento único (cursor, prompt, bordes activos) |
| Oro viejo | `#d4c08e` | Aviso |
| Rosa polvo | `#d08a96` | Error |
| Cian pálido | `#8fb8a4` | Secundario frío |

## ANSI (16 colores, terminal/btop)
```
color0  #1d201d   color8  #6f756e
color1  #d08a96   color9  #dea2ac
color2  #7fa37f   color10 #9dbd9a
color3  #d4c08e   color11 #e2d2a8
color4  #c7a7b4   color12 #d8bdc8
color5  #e8b4c2   color13 #f2c9d4
color6  #8fb8a4   color14 #a9cbb9
color7  #e6e8e3   color15 #f5f6f3
```

## Vidrio (fase glass, picom/xfwm4)
- Fondo: `rgba(20,24,21,0.5)`
- Borde: `1px rgba(255,255,255,0.10)`
- Highlight interior: `inset 0 1px rgba(255,255,255,0.14)`
- Brillo glossy: gradiente blanco 9%→3% en la mitad superior, corte a 0 en el 50%
- Radios: barra 16px · ventanas 12px · widgets 18px · dock 20px
- Fuentes: Manrope (UI) · JetBrains Mono (terminal/números)
