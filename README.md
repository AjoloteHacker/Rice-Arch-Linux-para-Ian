
╔══════════════════════════════════════════════════════════════════════╗
║              CONFIGURACIÓN SILVER WOLF — ARCH LINUX                 ║
║                    Setup por juegolote, para Ian                    ║
╚══════════════════════════════════════════════════════════════════════╝

  Esta es mi configuración personal de Hyprland con estética Silver Wolf.
  Sigue los pasos EN ORDEN para que todo funcione correctamente.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 1 ]  DEPENDENCIAS — instala todo esto primero
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Compositor y herramientas principales:
  ┌─────────────────────────────────────────────────────────────────┐
  │  sudo pacman -S hyprland hyprlock waybar kitty wofi fastfetch  │
  │                 thunar swaync blueman pavucontrol               │
  │                 brightnessctl wireplumber                       │
  └─────────────────────────────────────────────────────────────────┘

  Desde AUR (usa yay, paru o el helper que tengas):
  ┌─────────────────────────────────────────────────────────────────┐
  │  yay -S swww hyprshot hyprswitch cava                          │
  └─────────────────────────────────────────────────────────────────┘

  Shell y plugins de Zsh:
  ┌─────────────────────────────────────────────────────────────────┐
  │  sudo pacman -S zsh zsh-autosuggestions zsh-syntax-highlighting│
  └─────────────────────────────────────────────────────────────────┘

  Fuente (requerida por Kitty y Waybar):
  ┌─────────────────────────────────────────────────────────────────┐
  │  sudo pacman -S ttf-jetbrains-mono-nerd                        │
  └─────────────────────────────────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 2 ]  ESTRUCTURA DEL ZIP — qué va dónde
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  El ZIP tiene dos zonas:

  📁 .config/                       →  va en  ~/.config/
  │
  ├── hypr/
  │   ├── hyprland.conf             →  ~/.config/hypr/hyprland.conf
  │   └── hyprlock.conf             →  ~/.config/hypr/hyprlock.conf
  │
  ├── waybar/
  │   ├── config.jsonc              →  ~/.config/waybar/config.jsonc
  │   ├── style.css                 →  ~/.config/waybar/style.css
  │   └── scripts/cava.sh           →  ~/.config/waybar/scripts/cava.sh
  │
  ├── kitty/
  │   └── kitty.conf                →  ~/.config/kitty/kitty.conf
  │
  ├── wofi/
  │   └── style.css                 →  ~/.config/wofi/style.css
  │
  └── fastfetch/
      └── config.jsonc              →  ~/.config/fastfetch/config.jsonc

  📁 lo de aqui va fuera de la carpeta .config/
  │
  └── .zshrc                        →  ~/.zshrc   ⚠️  va en tu HOME, no en .config

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 3 ]  INSTALACIÓN — copia de archivos
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Extrae el ZIP donde quieras y luego copia todo:

  ┌─────────────────────────────────────────────────────────────────┐
  │  cp -r .config/hypr          ~/.config/                        │
  │  cp -r .config/waybar        ~/.config/                        │
  │  cp -r .config/kitty         ~/.config/                        │
  │  cp -r .config/wofi          ~/.config/                        │
  │  cp -r .config/fastfetch     ~/.config/                        │
  │                                                                 │
  │  cp "lo de aqui va fuera de la carpeta .config/.zshrc"  ~/    │
  └─────────────────────────────────────────────────────────────────┘

  Dale permisos de ejecución al script de cava:
  ┌─────────────────────────────────────────────────────────────────┐
  │  chmod +x ~/.config/waybar/scripts/cava.sh                     │
  └─────────────────────────────────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 4 ]  WALLPAPER
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  El config de Hyprland espera el wallpaper en esta ruta exacta:

    ~/Documentos/wallpapers/fondosilver.png

  Crea la carpeta y mete ahí el fondo que quieras usar:
  ┌─────────────────────────────────────────────────────────────────┐
  │  mkdir -p ~/Documentos/wallpapers                              │
  │  cp tu-fondo.png ~/Documentos/wallpapers/fondosilver.png       │
  └─────────────────────────────────────────────────────────────────┘

  O edita la línea en hyprland.conf si prefieres otra ruta:
    exec-once = swww img /ruta/a/tu/fondo.png

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 5 ]  CAMBIAR ZSH COMO SHELL POR DEFECTO
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Si todavía usas bash como shell principal:
  ┌─────────────────────────────────────────────────────────────────┐
  │  chsh -s $(which zsh)                                          │
  └─────────────────────────────────────────────────────────────────┘
  Cierra sesión y vuelve a entrar para que surta efecto.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 6 ]  NOTA SOBRE NVIDIA
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Mi config tiene variables de entorno para NVIDIA PRIME (hybrid GPU).
  Si tu equipo NO tiene NVIDIA o no usa PRIME, comenta o borra estas
  líneas en hyprland.conf y .zshrc:

    # env = __NV_PRIME_RENDER_OFFLOAD,1
    # env = __GLX_VENDOR_LIBRARY_NAME,nvidia
    # env = __VK_LAYER_NV_optimus,NVIDIA_only

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 7 ]  ATAJOS DE TECLADO (los más usados)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  SUPER + Enter        →  Terminal (Kitty)
  SUPER + Space        →  Lanzador de apps (Wofi)
  SUPER + E            →  Explorador de archivos (Thunar)
  SUPER + Q            →  Cerrar ventana
  SUPER + F            →  Pantalla completa
  SUPER + N            →  Bloquear pantalla (Hyprlock)
  SUPER + V            →  Centro de notificaciones (swaync)
  SUPER + M            →  Salir de Hyprland
  ALT  + Tab           →  Cambiar entre ventanas (hyprswitch)

  SUPER + H/J/K/L      →  Mover foco (izq/abajo/arriba/der)
  SUPER + 1-5          →  Cambiar workspace
  SUPER + SHIFT + 1-5  →  Mover ventana al workspace

  PrintScreen          →  Captura de pantalla completa
  SUPER + PrintScreen  →  Captura por región

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ 8 ]  MONITOR SECUNDARIO
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Mi config tiene un segundo monitor en HDMI-A-2 a la derecha.
  Si no tienes segundo monitor, ignora la línea:
    monitor=HDMI-A-2,1920x1080@60,1920x0,1.0

  Si tienes uno diferente, ajusta el nombre con:
  ┌─────────────────────────────────────────────────────────────────┐
  │  hyprctl monitors                                              │
  └─────────────────────────────────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Cualquier duda me preguntas. ¡Suerte con la instalación!

╚══════════════════════════════════════════════════════════════════════╝
