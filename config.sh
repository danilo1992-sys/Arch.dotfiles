#!/bin/bash

blue='\e[0;34m'
red='\e[0;31m'
cyan='\e[0;36m'
green='\e[0;32m'
reset='\e[0m'
yellow='\e[0;33m'
arch_ascii() {
  local ascii_art1="
        ++                                                 
                                                +++                                                 
                                               +++++                                                
                                              +++++++                                               
                                              ++++++++                                              
                                             +++++++++*                                             
                                            ++++++++++++                                            
                                           +++++++++++++                                            
                                           ++++++++++++++                                           
                                         *+ ++++++++++++++                                          
                                         ++++++++++++++++++                                         
                                        ++++++++++++++++++++                                        
                                       ++++++++++++++++++++++                                       
                                      ++++++++++++++++++++++++                                      
                                     ++++++++++++++++++++++++++                                     
                                    ++++++++++++++++++++++++++++                                    
                                   ++++++++++++++++++++++++++++++                                   
                                  ++++++++++++++++++++++++++++++++                                  
                                 ++++++++++++++      ++++++++++++++                                 
                                +++++++++++++         ++++++++++++++                                
                               +++++++++++++*          +++++++++++++*                               
                              ++++++++++++++           *++++++++++++++                              
                             +++++++++++++++            ++++++++++++++*                             
                            ++++++++++++++++            ++++++++++++++                              
                           +++++++++++++++++           +++++++++++++++++                            
                          ++++++++++++++                    +++++++++++++*                          
                         +++++++++*                              ++++++++++                         
                        +++++++                                      ++++++                         
                       ++++*                                            ++++*                       
                      ++                                                   ++*
  "
  local ascii_art2="
                                   #####           ++  ++*                                          
                                   #####           ++                                               
  ##########  ######### #########  ###########     ++   +   *  +++++      *                         
 ###########  ###################################  ++  ++  ++++++*++++  +++       ++  ++*    ++*    
  ########### #####  #######   ##  #####    #####  ++  ++  +++       ++ *++       ++   +++ *++*     
############# ####   #####         #####     ####  ++  ++  ++        ++ +++       ++    +++++       
####    ##### ####   #####         #####     ####  ++  ++  ++        ++ +++       ++     ++++       
####    ##### ####   ######    ##  #####     ####  ++  ++  ++        ++ +++       ++    ++**++      
############# ####     #################     ####  ++  ++  ++        ++ +++      +++  +++    ++   ++
  ########### ####       ########  #####     ####  ++  ++  ++        +* ++++++++++++ +++      ++  
  "
  echo -e "${blue}$ascii_art1${reset}$ascii_art2"
}

Instalar_Programas_con_pacman() {
  echo -e "${cyan}[-] Instalando Programas con pacman${reset}"
  local progrmas_a_instalar=(
    "btop" "git" "foot" "hyprland" "hyprpaper" "hypridle" 
    "hyprlock" "waybar" "wofi" "zellij" "base-devel" 
    "procps-ng" "curl" "file" "wget" "zsh"
  )

  # Error corregido: --noconfirm y expansión del array [@]
  sudo pacman -S --noconfirm --needed "${progrmas_a_instalar[@]}"
  
  if [ $? -eq 0 ]; then
    echo -e " ✅ ${green}Programas instalados de forma satisfactoria${reset}"
  else 
    echo -e " ❌ ${red}Error: Pacman no pudo completar la operación${reset}"
  fi
}

Instalar_Programas_con_brew(){
  echo -e "${cyan}[-] Instalando Brew${reset}"
  if ! command -v brew &> /dev/null; then
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi
  
  echo -e "${cyan}[-] Instalando Programas con brew${reset}"
  local progrmas_a_instalar=(
    "lazydocker" "lazygit" "neovim" "lsd" "rustcat" 
    "starship" "zsh-autosuggestions" "zsh-syntax-highlighting" "zsh-completions"
  )
  
  if [ ${#progrmas_a_instalar[@]} -gt 0 ]; then
    echo -e "${blue}[-] Instalando Paquetes Brew${reset}"
    brew install --formula "${progrmas_a_instalar[@]}"
  fi
}

Instalar_Programas_con_yay(){
  echo -e "${green}[-] Instalando yay${reset}"
  if ! command -v yay &> /dev/null; then
      git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si --noconfirm && cd .. && rm -rf yay
  fi

  echo -e "${cyan}[-] Instalando Programas con yay${reset}"
  local progrmas_a_instalar=("google-chrome" "wlogout")
  
  yay -S --noconfirm --needed "${progrmas_a_instalar[@]}"
  
  if [ $? -eq 0 ]; then
    echo -e " ✅ ${green}Programas AUR instalados correctamente${reset}"
  else 
    echo -e " ❌ ${red}Error en yay${reset}"
  fi
}

Clonando_repostitorio(){
  echo -e "${cyan}[-] Configurando dotfiles y zsh${reset}"
  local carpeta="${HOME}/.config"
  
  if [ ! -d "$carpeta" ]; then
    mkdir -p "$carpeta"
    echo -e "${green}Carpeta Creada${reset}"
  fi

  cd "${HOME}" || exit
  git clone https://github.com/danilo1992-sys/Arch.dotfiles.git
  cp -r Arch.dotfiles/* "${HOME}/.config/"
  [ -f "${HOME}/.config/.zshrc" ] && mv "${HOME}/.config/.zshrc" "${HOME}/"
  
  # Instalación de Oh My Zsh
  if [ ! -d "${HOME}/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  fi
  sudo chsh -s /bin/zsh "$USER"
}

symblink(){
  echo -e "${green}[-] Configurando links simbólicos para root${reset}"
  # Se asegura de que la carpeta de config de root exista
  sudo mkdir -p /root/.config
  
  local configs=("foot" "starship" "lazydocker" "lazygit" "nvim")
  for conf in "${configs[@]}"; do
    if [ -d "${HOME}/.config/$conf" ]; then
        sudo ln -sf "${HOME}/.config/$conf" "/root/.config/$conf"
    fi
  done
  # Archivo específico
  [ -f "${HOME}/.config/starship.toml" ] && sudo ln -sf "${HOME}/.config/starship.toml" "/root/.config/starship.toml"
}

# Ejecución
arch_ascii
Instalar_Programas_con_pacman
Instalar_Programas_con_brew
Instalar_Programas_con_yay 
Clonando_repostitorio
symblink

echo -e "${green}--- Proceso Finalizado ---${reset}"

