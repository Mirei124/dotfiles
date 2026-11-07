# im #######################################################
export XMODIFIERS=@im=fcitx
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export SDL_IM_MODULE=fcitx
export GLFW_IM_MODULE=ibus

if [ "$XDG_SESSION_TYPE" = 'wayland' ]; then
  export QT_IM_MODULES='wayland;fcitx'
  unset GTK_IM_MODULE

  if [ "$XDG_CURRENT_DESKTOP" = 'KDE' ]; then
    unset QT_IM_MODULE
    unset SDL_IM_MODULE
  fi
fi

# wm #######################################################
if [ "$XDG_CURRENT_DESKTOP" != 'KDE' ]; then
  export QT_QPA_PLATFORMTHEME=qt6ct
  export QT_QPA_PLATFORMTHEME_QT6=qt6ct
  export _JAVA_AWT_WM_NONREPARENTING=1
fi

# wayland ##################################################
if [ "$XDG_SESSION_TYPE" = 'wayland' ]; then
  export QT_QPA_PLATFORM='wayland;xcb'
  if [ "$XDG_CURRENT_DESKTOP" != 'KDE' ]; then
    # export QT_WAYLAND_FORCE_DPI=120
    export QT_SCREEN_SCALE_FACTORS=eDP-1=1.25
  fi

  # export __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json

  # program
fi

# misc #####################################################
export EDITOR=nvim

export LIBVA_DRIVER_NAME=radeonsi
export VDPAU_DRIVER=radeonsi

# nvidia ###################################################
# export __GLX_VENDOR_LIBRARY_NAME=nvidia
# export LIBVA_DRIVER_NAME=nvidia
# export VDPAU_DRIVER=nvidia

# lang #####################################################
# android
export ANDROID_HOME=~/Android/Sdk

# flutter
export PUB_HOSTED_URL="https://pub.flutter-io.cn"
export FLUTTER_STORAGE_BASE_URL="https://storage.flutter-io.cn"

# golang
export GOPATH=~/.cache/go

# java
export JAVA_HOME=/usr/lib/jvm/default

# npm
export npm_config_prefix=~/.local

# python
export MAMBA_ROOT_PREFIX=~/.conda

# api ######################################################

# path #####################################################
dirs=(
  /usr/lib/ccache/bin
  ~/.cargo/bin
  ~/.local/bin
  ~/.local/share/JetBrains/Toolbox/scripts
  ~/.local/share/pnpm/bin
)
typeset -U path
for d in "${dirs[@]}"; do
  if [[ -e "$d" ]]; then
    # shellcheck disable=SC2206
    path=($d $path)
  else
    printf "zshenv=>PATH: \033[1;31m%s not exists.\033[0m\n" "$d"
  fi
done
unset dirs d

# vim: set ft=zsh ts=2 sw=2 et cc=61:
