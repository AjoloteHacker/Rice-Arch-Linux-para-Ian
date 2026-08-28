# 🐺 Configuración Silver Wolf — Arch Linux + Hyprland

> **Setup por juegolote, para Ian**  
> *Una configuración personal para Hyprland con estética Silver Wolf.*

![Arch Linux](https://img.shields.io/badge/OS-Arch_Linux-blue?logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-blue?logo=hyprland&logoColor=white)
![Shell](https://img.shields.io/badge/Shell-Zsh-cyan?logo=zsh&logoColor=white)
![Terminal](https://img.shields.io/badge/Terminal-Kitty-black?logo=kitty&logoColor=white)

---

Esta es la configuración personal de **Hyprland** con la paleta de colores de **Silver Wolf** (azules, cian, morado y destellos verde neón).  
Sigue las instrucciones **en orden** para asegurar una instalación limpia y correcta.

---

## 🛠️ 1. Dependencias Requeridas

Instala los paquetes principales desde los repositorios oficiales de Arch Linux y AUR antes de copiar las configuraciones.

### 📦 Repositorios Oficiales (`pacman`)
```bash
sudo pacman -S hyprland hyprlock waybar kitty wofi fastfetch \
               thunar swaync blueman pavucontrol \
               brightnessctl wireplumber
```

### 🔮 Desde AUR (`yay` o `paru`)
```bash
yay -S swww hyprshot hyprswitch cava
```

### 🐚 Shell Zsh y Complementos
```bash
sudo pacman -S zsh zsh-autosuggestions zsh-syntax-highlighting
```

### 🔤 Fuente (Requerida para iconos en Kitty y Waybar)
```bash
sudo pacman -S ttf-jetbrains-mono-nerd
```

---

## 📂 2. Estructura del Repositorio

Los archivos de este repositorio deben ubicarse de la siguiente manera en tu sistema:

```text
📁 Rice-Arch-Linux/
├── 📁 hypr/                           → ~/.config/hypr/
│   ├── hyprland.conf
│   └── hyprlock.conf
├── 📁 waybar/                         → ~/.config/waybar/
│   ├── config.jsonc
│   ├── style.css
│   └── 📁 scripts/
│       └── cava.sh
├── 📁 kitty/                          → ~/.config/kitty/
│   └── kitty.conf
├── 📁 wofi/                           → ~/.config/wofi/
│   └── style.css
├── 📁 fastfetch/                      → ~/.config/fastfetch/
│   └── config.jsonc
└── 📄 .zshrc                          → ~/.zshrc (⚠️ Va en tu HOME, no en .config)
```

---

## 🚀 3. Instalación

1. **Clona el repositorio o accede a la carpeta:**
   ```bash
   git clone https://github.com/AjoloteHacker/Rice-Arch-Linux-para-Ian.git
   cd Rice-Arch-Linux-para-Ian
   ```

2. **Copia las carpetas de configuración a tu directorio personal:**
   ```bash
   cp -r hypr waybar kitty wofi fastfetch ~/.config/
   cp .zshrc ~/
   ```

3. **Asigna permisos de ejecución al script de Cava en Waybar:**
   ```bash
   chmod +x ~/.config/waybar/scripts/cava.sh
   ```

---

## 🖼️ 4. Fondo de Pantalla (Wallpaper)

La configuración de **Hyprland** busca el fondo de pantalla por defecto en la siguiente ruta exacta:

```text
~/Documentos/wallpapers/fondosilver.png
```

Para establecer tu fondo:
```bash
mkdir -p ~/Documentos/wallpapers
cp tu-fondo.png ~/Documentos/wallpapers/fondosilver.png
```

> [!TIP]
> Si prefieres usar otra ruta o nombre de archivo, edita la siguiente línea en `~/.config/hypr/hyprland.conf`:
> ```ini
> exec-once = swww img /ruta/a/tu/fondo.png
> ```

---

## 🐚 5. Cambiar Zsh como Shell por Defecto

Si aún utilizas Bash u otro shell:
```bash
chsh -s $(which zsh)
```
*Cierra sesión y vuelve a entrar para aplicar los cambios.*

---

## 💚 6. Configuración de NVIDIA (Opcional)

> [!NOTE]
> Esta configuración incluye variables de entorno para laptops con **NVIDIA PRIME (GPU Híbrida)**.

Si tu equipo **NO** tiene GPU NVIDIA o no utiliza PRIME, comenta o elimina estas líneas en `~/.config/hypr/hyprland.conf` y `~/.zshrc`:

```ini
# env = __NV_PRIME_RENDER_OFFLOAD,1
# env = __GLX_VENDOR_LIBRARY_NAME,nvidia
# env = __VK_LAYER_NV_optimus,NVIDIA_only
```

---

## ⌨️ 7. Atajos de Teclado Principales

| Atajo | Acción |
| :--- | :--- |
| <kbd>SUPER</kbd> + <kbd>Enter</kbd> | Abrir Terminal (**Kitty**) |
| <kbd>SUPER</kbd> + <kbd>Space</kbd> | Lanzador de aplicaciones (**Wofi**) |
| <kbd>SUPER</kbd> + <kbd>E</kbd> | Explorador de archivos (**Thunar**) |
| <kbd>SUPER</kbd> + <kbd>Q</kbd> | Cerrar ventana activa |
| <kbd>SUPER</kbd> + <kbd>F</kbd> | Alternar Pantalla Completa |
| <kbd>SUPER</kbd> + <kbd>N</kbd> | Bloquear pantalla (**Hyprlock**) |
| <kbd>SUPER</kbd> + <kbd>V</kbd> | Centro de Notificaciones (**swaync**) |
| <kbd>SUPER</kbd> + <kbd>M</kbd> | Salir de Hyprland |
| <kbd>ALT</kbd> + <kbd>Tab</kbd> | Cambiador de ventanas (**hyprswitch**) |
| <kbd>SUPER</kbd> + <kbd>H</kbd> / <kbd>J</kbd> / <kbd>K</kbd> / <kbd>L</kbd> | Mover foco (Izq / Abajo / Arriba / Der) |
| <kbd>SUPER</kbd> + <kbd>1</kbd> - <kbd>5</kbd> | Cambiar al workspace 1 - 5 |
| <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>1</kbd> - <kbd>5</kbd> | Mover ventana al workspace 1 - 5 |
| <kbd>PrintScreen</kbd> | Captura de pantalla completa (**hyprshot**) |
| <kbd>SUPER</kbd> + <kbd>PrintScreen</kbd> | Captura por región (**hyprshot**) |

---

## 🖥️ 8. Monitor Secundario

La configuración incluye soporte para un segundo monitor (`HDMI-A-2`) posicionado a la derecha.

Si tienes una disposición distinta o no utilizas monitor externo, ajusta la configuración ejecutando:
```bash
hyprctl monitors
```
Y edita la sección `MONITORES` en `~/.config/hypr/hyprland.conf`.

---

<div align="center">
  <sub>Configuración mantenida con ❤️ para Ian. ¡Disfruta del rice!</sub>
</div>
