# Mi config de vim

Config de vim con fzf, barra de estado (lightline), tema distinguished y LSP para Rust y Python.
Los atajos están en [ATAJOS.md](ATAJOS.md).

**Requisito:** Vim 9 o más nuevo, porque el plugin de LSP no funciona en Vim 8.
Revisalo con `vim --version | head -1`.

---

## Instalar en Debian / Ubuntu (o WSL)

### 1. Programas

```bash
sudo apt update
sudo apt install -y git vim curl ripgrep fd-find fzf python3-pylsp python3-pyflakes python3-pylsp-mypy
```

En Debian/Ubuntu el programa `fd` se llama `fdfind`. Para poder usarlo como `fd`:

```bash
mkdir -p ~/.local/bin
ln -s /usr/bin/fdfind ~/.local/bin/fd
```

### 2. Rust y rust-analyzer

Solo si vas a programar en Rust:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.cargo/env
rustup component add rust-analyzer
```

### 3. Clave SSH para GitHub

```bash
ssh-keygen -t ed25519 -C "nombre-de-esta-pc"
cat ~/.ssh/id_ed25519.pub
```

Copiá la línea que muestra y agregala en GitHub → Settings → SSH and GPG keys → New SSH key.
Probá la conexión con `ssh -T git@github.com`: tiene que decir `Hi 4404c!`.

### 4. Bajar la config

Si ya existe una carpeta `~/.vim`, guardala primero con `mv ~/.vim ~/.vim.viejo`.

```bash
git clone git@github.com:4404c/vim-config.git ~/.vim
```

### 5. Que fzf use fd

Agregá al final de `~/.bashrc`:

```bash
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
```

Y recargalo con `source ~/.bashrc`.

### 6. Instalar los plugins

```bash
vim
```

La primera vez aparece un error del tipo `Cannot find color scheme 'distinguished'`. Es normal,
porque el tema todavía no está descargado: apretá Enter y escribí:

```
:PlugInstall
```

Cuando diga `Finished`, cerrá vim y volvé a abrirlo. Listo.

---

## Instalar en Termux (Android)

En Termux no se usa `sudo` ni `apt`: el gestor de paquetes es `pkg`.

### 1. Programas

```bash
pkg update
pkg install -y git vim curl openssh ripgrep fd fzf python
```

En Termux `fd` ya se llama `fd`, así que no hace falta el paso del enlace.

### 2. LSP para Python

```bash
pip install python-lsp-server pyflakes pylsp-mypy
```

### 3. Rust y rust-analyzer

Solo si vas a programar en Rust. En Termux no se usa rustup:

```bash
pkg install -y rust rust-analyzer
```

### 4. Clave SSH, bajar la config y fzf

Igual que en Debian: pasos 3, 4 y 5 de arriba.

### 5. Instalar los plugins

Igual que en Debian: paso 6 de arriba.

### Consejos para Termux

- **Esc y Ctrl:** el teclado del celular no los tiene. Termux muestra una fila extra de teclas
  arriba del teclado con `ESC`, `CTRL`, flechas, etc. Si no la ves, apretá volumen arriba + `Q`.
- **Espacio (líder):** funciona igual que en la PC: `Espacio f f`, `Espacio e`, etc.
- **Acceso a los archivos del celular:** corré `termux-setup-storage` una vez y vas a tener
  la carpeta `~/storage` con Descargas, Documentos, etc.

---

## Mantener la config al día

Después de cambiar algo:

```bash
cd ~/.vim
git add .
git commit -m "qué cambié"
git push
```

En otra PC, para bajar los cambios:

```bash
cd ~/.vim
git pull
```

Si en `plugins.vim` hay un plugin nuevo, abrí vim y corré `:PlugInstall`.
Si sacaste uno, corré `:PlugClean`.

## Qué hay en cada archivo

| Archivo | Qué tiene |
|---|---|
| `vimrc` | Archivo principal: carga todos los demás |
| `keybinds.vim` | Tecla líder (Espacio) y atajos |
| `plugins.vim` | Lista de plugins (vim-plug) |
| `options.vim` | Opciones: números, tabs, explorador de archivos |
| `colors.vim` | Tema de colores |
| `lightline.vim` | Barra de estado |
| `lsp.vim` | Servidores LSP (Rust, Python) y sus atajos |
| `autoload/plug.vim` | vim-plug |
| `autoload/lightline/colorscheme/distinguished.vim` | Colores de la barra a juego con el tema |
| `ATAJOS.md` | Lista de atajos |
