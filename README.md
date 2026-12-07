# nix-dotfiles

<p align="center">
  <img src="assets/buda.png" alt="loto glass" width="320">
</p>

Dotfiles de mi torre (**NixOS + Xfce**). Estética **"loto glass"**: fría, minimalista,
negro/verde/rosa, sin azules. Los hex exactos están en [`PALETTE.md`](PALETTE.md).

## Estructura

```text
assets/buda.png               imagen del logo (fondo ya transparente)
kitty/kitty.conf              terminal: paleta, transparencia, opción de imagen de fondo
fastfetch/config.jsonc        banner al abrir la terminal
fastfetch/lotus.txt           logo ASCII alternativo
scripts/process-buda-image.sh quita el fondo liso de una imagen para usarla de logo
PALETTE.md                    paleta completa + valores de "vidrio"
```

## Dependencias

- [kitty](https://sw.kovidgoyal.net/kitty/)
- [fastfetch](https://github.com/fastfetch-cli/fastfetch)
- Fuente JetBrains Mono (`jetbrains-mono` en nixpkgs)
- Un compositor (picom o el de xfwm4) para que funcione la transparencia de kitty
- ImageMagick, solo si vas a procesar otra imagen con el script

## Instalación

```bash
mkdir -p ~/.config/kitty ~/.config/fastfetch
cp kitty/kitty.conf ~/.config/kitty/
cp fastfetch/config.jsonc fastfetch/lotus.txt assets/buda.png ~/.config/fastfetch/
```

Para que el banner salga al abrir la terminal, agrega `fastfetch` al final de `~/.bashrc`
(o en NixOS: `programs.bash.interactiveShellInit = "fastfetch";`).

### Usar otra imagen

```bash
./scripts/process-buda-image.sh mi-imagen.png            # fondo negro
./scripts/process-buda-image.sh mi-imagen.png "" white   # fondo blanco
```

### Usar el loto ASCII en vez de la imagen

En `fastfetch/config.jsonc`, reemplaza el bloque `"logo"` por el que está comentado al final del archivo.

## Pendiente

- [ ] Fase 0: arreglar la resolución (~1024x768, revisar `xrandr` / driver de la GPU)
- [ ] picom con blur
- [ ] Tema xfwm4 propio
- [ ] Barra con eww
- [ ] rofi, dunst, btop
- [ ] Kvantum/Qt, LightDM, Plymouth

## Licencia

[MIT](LICENSE)
