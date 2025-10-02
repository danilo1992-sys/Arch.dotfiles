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
  progrmas_a_instalar=(
    "btop"
    "git"
    "foot"
    "hyprland"
    "hyprpaper"
    "hypridle"
    "hyprlock"
    "ranger-git"
    "waybar"
    "wofi"
    "wofi-power-menu"
    "zellij"
    "base-devel"
    "procps-ng"
    "curl"
    "file"
    "wget"
    "zsh"
  )

  sudo pacman -S --noconfim --needed "$progrmas_a_instalar"
  if [ $? -eq 0 ]; then
    echo -e "  ${green}Programas instalados de forma satifactoria ${reset}"
  else 
    echo -e "  ${red}Error: Pacman no pudo compleatar la operacion ${reset}"
}

Instalar_Programas_con_brew(){
   echo -e "${cyan}[-] Instalando Brew${reset}"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo "eval \"\$($(brew --prefix)/bin/brew shellenv)\"" >> ~/.zshrc 
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
   echo -e "${cyan}[-] Instalando Programas con brew${reset}"
  progrmas_a_instalar=(
    "lazydocker"
    "lazygit"
    "neovim"
    "lsd"
    "rustcat"
    "starship"
    "zsh-autosuggestions"
    "zsh-syntax-highlighting"
    "zsh-completions"
    )
  if [ $progrmas_a_instalar[@] -gt 0 ]; then
    echo -e "${blue}[-] Instalando Paquetes ${reset}"
    brew install --formula "${progrmas_a_instalar[@]}" || true 
  fi

}

Instalar_Programas_con_yay(){
  echo -e "${green}[-] Instalando yay ${reset}"
  git clone https://aur.archlinux.org/yay.git &&
  cd yay &&
  makepkg -si &&
  yay --version 
 echo -e "${cyan}[-] Instalando Programas con yay${reset}"
  progrmas_a_instalar=(
    "google-chrome"
    "wlogout"
    )
    yay -S --noconfim --needed "${progrmas_a_instalar}"
       if [ $? -eq 0 ]; then
    echo -e "  ${green}Programas instalados de forma satifactoria ${reset}"
  else 
    echo -e "  ${red}Error: Pacman no pudo compleatar la operacion ${reset}"
  }

Clonando_repostitorio(){
   echo -e "${cyan}[-] Instalando configuraciones y configurando zsh ${reset}"
  carpeta="${HOME}/.config"
  if [ ! -d "$carpeta" ]; then
    echo -e " ${yellow}[*] La caperta no $carpeta exite${reset}"
    mkdir $carpeta
    echo -e "${green} Carpeta Creada ${reset}"
  else 
    echo -e "${green} La carpeta ya existe ${reset}"
  fi

  cd ${HOME} &&
  git clone https://github.com/danilo1992-sys/Arch.dotfiles.git &&
  mv Arch.dotfiles/* ${HOME}/.config &&
  mv ${HOME}/.config/.zshrc ${HOME} && 
  sh -c "$(wget https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh -O -)" &&
  chsh -s /bin/zsh 
}

blackArch(){
  curl -O https://blackarch.org/strap.sh &&
  chmod +x strap.sh &&
  sudo ./strap.sh &&
  sudo pacman -Syu
}

symblink(){
  echo -e "${green}[-] Confiuracon los linls simbolicos ${reset}"
  sudo ln -s ${HOME}/.config/foot /root/.config/foot &&
  sudo ln -s ${HOME}/.config/starship /root/.config/starship &&
  sudo ln -s ${HOME}/.config/lazydocker /root/.config/lazydocker &&
  sudo ln -s ${HOME}/.config/lazygit /root/.config/lazygit &&
  sudo ln -s ${HOME}/.config/nvim /root/.config/nvim &&
  sudo ln -s ${HOME}/.config/starship.toml /root/.config/starship.toml &&
}

arch_ascii
Instalar_Programas_con_pacman
Instalar_Programas_con_brew
Instalar_Programas_con_yay 
Clonando_repostitorio
symblink


