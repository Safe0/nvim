# Installer ma config Neovim sur Windows

## 1. Installer les programmes necessaires

Ouvre PowerShell et lance :

```powershell
winget install Neovim.Neovim
winget install Git.Git
winget install OpenJS.NodeJS.LTS
winget install Rustlang.Rustup
winget install BurntSushi.ripgrep.MSVC
winget install sharkdp.fd
winget install MSYS2.MSYS2
winget install LuaLS.lua-language-server
```

Redemarre PowerShell apres l'installation.

## 2. Installer `gcc` et `make`

Ouvre **MSYS2 UCRT64**, puis lance :

```bash
pacman -Syu
pacman -S --needed mingw-w64-ucrt-x86_64-gcc make
```

Ajoute ensuite ces dossiers au `PATH` Windows :

```text
C:\msys64\ucrt64\bin
C:\msys64\usr\bin
```

Le premier rend notamment `gcc` accessible, et le second rend `make`
accessible depuis PowerShell et Neovim.

Redemarre encore PowerShell.

## 3. Installer les outils utilises par les plugins

Dans PowerShell :

```powershell
npm install -g prettier typescript typescript-language-server vscode-langservers-extracted
cargo install stylua
```

## 4. Mettre la config au bon endroit

La config doit etre dans :

```text
C:\Users\{User}\AppData\Local\nvim
```

Avec GitHub, clone le repo directement dans ce dossier :

```powershell
git clone <URL_DU_REPO> $env:LOCALAPPDATA\nvim
```

Tu dois avoir cette structure :

```text
nvim
|-- init.lua
|-- lazy-lock.json
|-- lua
|   `-- faith
`-- queries
```

## 5. Lancer Neovim

Dans PowerShell :

```powershell
nvim
```

Au premier lancement, les plugins s'installent automatiquement.

Quand Neovim est ouvert, lance :

```vim
:Lazy sync
:TSUpdate
:checkhealth
```

## 6. Verifier l'installation

Dans PowerShell, ces commandes doivent fonctionner :

```powershell
nvim --version
git --version
node --version
npm --version
cargo --version
gcc --version
make --version
rg --version
fd --version
prettier --version
stylua --version
typescript-language-server --version
lua-language-server --version
```

Si une commande n'est pas reconnue, redemarre PowerShell ou verifie que le programme est bien dans le `PATH`.

Si un plugin echoue pendant l'installation, ouvre Neovim et relance :

```vim
:Lazy sync
```
