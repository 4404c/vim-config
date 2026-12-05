# Atajos de vim

`Espacio` = tecla líder. `Ctrl+x` = mantener Ctrl y apretar x.
Casi todo acepta un número delante: `5j` baja 5 líneas, `3dd` borra 3 líneas.

---

## Modos

| Tecla | Qué hace |
|---|---|
| `Esc` | Volver a modo normal (desde cualquier modo) |
| `i` | Insertar antes del cursor |
| `a` | Insertar después del cursor |
| `I` / `A` | Insertar al principio / al final de la línea |
| `o` / `O` | Línea nueva abajo / arriba, y entrar en inserción |
| `v` | Visual: seleccionar caracteres |
| `V` | Visual de líneas enteras |
| `Ctrl+v` | Visual de bloque (columnas) |
| `R` | Reemplazar: escribe encima del texto |

## Guardar y salir

| Comando | Qué hace |
|---|---|
| `:w` | Guardar |
| `:q` | Salir |
| `:wq` o `ZZ` | Guardar y salir |
| `:q!` | Salir sin guardar |
| `:wa` / `:qa` | Guardar todo / salir de todo |

## Moverse

| Tecla | Qué hace |
|---|---|
| `h` `j` `k` `l` | Izquierda, abajo, arriba, derecha |
| `w` / `b` | Palabra siguiente / anterior |
| `e` | Final de la palabra |
| `0` / `^` / `$` | Principio de línea / primer carácter / final de línea |
| `gg` / `G` | Principio / final del archivo |
| `15G` o `:15` | Ir a la línea 15 |
| `5j` / `5k` | Bajar / subir 5 líneas (mirá los números relativos) |
| `Ctrl+d` / `Ctrl+u` | Media pantalla abajo / arriba |
| `{` / `}` | Párrafo (bloque) anterior / siguiente |
| `%` | Saltar al paréntesis, llave o corchete que cierra o abre |
| `f` + letra | Saltar a esa letra en la línea (`;` repite) |
| `Ctrl+o` / `Ctrl+i` | Volver / avanzar a donde estabas antes de un salto |
| `zz` | Centrar la pantalla en el cursor |

## Editar

| Tecla | Qué hace |
|---|---|
| `x` | Borrar el carácter bajo el cursor |
| `dd` | Borrar (cortar) la línea |
| `dw` | Borrar hasta el final de la palabra |
| `D` | Borrar hasta el final de la línea |
| `dG` | Borrar hasta el final del archivo |
| `cc` | Borrar la línea y entrar en inserción |
| `cw` | Cambiar la palabra |
| `ciw` | Cambiar la palabra entera (estés donde estés dentro de ella) |
| `ci"` / `ci(` | Cambiar lo que está entre comillas / paréntesis |
| `di"` / `di(` | Borrar lo que está entre comillas / paréntesis |
| `r` + letra | Reemplazar un carácter |
| `J` | Unir la línea de abajo con esta |
| `>>` / `<<` | Indentar / desindentar la línea |
| `Ctrl+t` / `Ctrl+d` | (en modo inserción) Indentar / desindentar 4 espacios |
| Backspace | Borra de a un espacio (Tab mete 4) |
| `.` | Repetir el último cambio |
| `u` | Deshacer |
| `Ctrl+r` | Rehacer |

**La lógica:** acción + movimiento. `d` (borrar), `c` (cambiar), `y` (copiar) se combinan con
cualquier movimiento: `d$`, `y3j`, `cG`, `diw`...

## Copiar y pegar

| Tecla | Qué hace |
|---|---|
| `yy` | Copiar la línea |
| `yiw` | Copiar la palabra |
| `p` / `P` | Pegar después / antes del cursor |
| `:set paste` / `:set nopaste` | Activar / desactivar antes de pegar desde Windows (evita la sangría en escalera) |

## Modo visual (después de seleccionar)

| Tecla | Qué hace |
|---|---|
| `d` | Borrar la selección |
| `y` | Copiar la selección |
| `c` | Cambiar la selección |
| `>` / `<` | Indentar / desindentar |
| `~` | Cambiar mayúsculas/minúsculas |

## Buscar y reemplazar

| Comando | Qué hace |
|---|---|
| `/texto` | Buscar hacia abajo |
| `?texto` | Buscar hacia arriba |
| `n` / `N` | Siguiente / anterior resultado |
| `*` | Buscar la palabra bajo el cursor |
| `:noh` | Quitar el resaltado de la búsqueda |
| `:%s/viejo/nuevo/g` | Reemplazar en todo el archivo |
| `:%s/viejo/nuevo/gc` | Igual, pero preguntando en cada uno |

## Ventanas y archivos abiertos

| Tecla | Qué hace |
|---|---|
| `:vsp archivo` | Abrir archivo en una ventana a la derecha |
| `:sp archivo` | Abrir archivo en una ventana abajo |
| `Ctrl+w w` | Pasar a la siguiente ventana |
| `Ctrl+w h/j/k/l` | Ir a la ventana de la izquierda, abajo, arriba, derecha |
| `Ctrl+w q` | Cerrar la ventana |
| `:e archivo` | Abrir un archivo |
| `:bn` / `:bp` | Archivo abierto siguiente / anterior |
| `Ctrl+^` | Alternar entre los dos últimos archivos |

---

# Tus atajos (keybinds.vim)

| Atajo | Qué hace |
|---|---|
| `Espacio c d` | Explorador de archivos en la ventana actual |
| `Espacio e` | Árbol de archivos a la izquierda (abrir/cerrar) |
| `Espacio f f` | Buscar archivos por nombre (fzf) |
| `Espacio f g` | Buscar texto dentro de los archivos (ripgrep) |
| `Espacio f b` | Elegir entre archivos abiertos |
| `Espacio t` | Terminal abajo |
| `Espacio g g` | lazygit en pantalla completa (`q` para salir) |
| `Espacio ?` | Abrir esta lista de atajos a la derecha |
| `:Comandos` | Abrir esta lista en pantalla completa (`:q` para cerrar) |
| `Alt ↑/↓` o `Alt j/k` | Mover la línea actual, o el bloque seleccionado con `V` (también en insert) |
| `Tab` / `Shift Tab` (en visual) | Indentar / desindentar las líneas seleccionadas, sin perder la selección (también `>` y `<`) |

## Terminal dentro de vim

| Tecla | Qué hace |
|---|---|
| `Ctrl+w w` | Saltar entre la terminal y el código |
| `Ctrl+w N` | Modo normal en la terminal: scrollear y copiar (`i` para volver a escribir) |
| `exit` o `Ctrl+d` | Cerrar la terminal |

Dentro de la terminal, `Ctrl+w` es de vim, no de bash.

## Dentro de fzf

| Tecla | Qué hace |
|---|---|
| escribir | Filtrar (no hace falta escribir el nombre exacto) |
| `Ctrl+j` / `Ctrl+k` o flechas | Moverse |
| `Enter` | Abrir |
| `Ctrl+v` / `Ctrl+x` | Abrir en ventana a la derecha / abajo |
| `Esc` | Cancelar |

## Explorador de archivos (netrw)

| Tecla | Qué hace |
|---|---|
| `Enter` | Abrir archivo o desplegar carpeta |
| `-` | Subir una carpeta |
| `%` | Crear archivo |
| `d` | Crear carpeta |
| `D` | Borrar |
| `R` | Renombrar |
| `mf` | Marcar archivo (para borrar varios: marcar, `D`, `a`) |
| `Espacio r` o `Ctrl+l` | Recargar (ver archivos nuevos, por ejemplo después de `cargo build`) |
| `a` | Mostrar / ocultar los archivos `.swp` |
| `i` | Cambiar el estilo de vista |

Borrar es definitivo: no hay papelera. No abras ni borres archivos `.swp`: vim los maneja solo.

---

# LSP: Rust y Python (lsp.vim)

| Atajo | Qué hace |
|---|---|
| `gd` | Ir a la definición |
| `gr` | Ver dónde se usa |
| `K` | Documentación de lo que está bajo el cursor |
| `]d` / `[d` | Error siguiente / anterior |
| `Espacio d` | Ver el error completo de la línea actual |
| `Espacio D` | Lista de todos los errores del archivo (Enter salta al elegido) |
| `Ctrl+d` (en la lista) | Cerrar la lista de errores (también `:lclose`) |
| `Espacio r n` | Renombrar en todo el proyecto |
| `Espacio c a` | Arreglos automáticos sugeridos |
| `Espacio l f` | Formatear el archivo |
| `Ctrl+o` | Volver de un `gd` |

Los errores se muestran al final de su línea y se actualizan mientras escribís.
Rust necesita un proyecto de Cargo (`cargo new nombre`), no un archivo suelto.
En Rust, guardá seguido (`:w`): los errores de `cargo check` se recalculan al guardar.
Si un error parece estar en una línea que no tiene sentido, guardá primero.

## Autocompletado (en modo inserción)

| Tecla | Qué hace |
|---|---|
| `Ctrl+n` / `Ctrl+p` | Elegir sugerencia (bajar / subir) |
| `Tab` | Aceptar la elegida (si no elegiste ninguna, la primera) |
| `Enter` | Aceptar la elegida; si no elegiste ninguna, salto de línea |
| `Ctrl+Espacio` | Pedir sugerencias a mano (si dejaron de aparecer) |
| `Esc` | Cerrar el menú |

## Cierre automático (auto-pairs)

| Escribís | Pasa |
|---|---|
| `(` `[` `{` `"` `'` | Se agrega el que cierra, con el cursor en el medio |
| el que cierra, justo antes de uno igual | Salta por encima en vez de duplicarlo |
| Backspace entre `()` | Borra los dos |
| Enter entre `{}` | Abre el bloque en tres líneas con el cursor en el medio |

---

# Plugins (vim-plug)

| Comando | Qué hace |
|---|---|
| `:PlugInstall` | Instalar los plugins nuevos de plugins.vim |
| `:PlugUpdate` | Actualizar todos |
| `:PlugClean` | Borrar los que sacaste de plugins.vim |
| `:PlugStatus` | Ver qué hay instalado |

# Barra de estado (lightline)

NORMAL en dorado, INSERT en verde, VISUAL en azul, REPLACE en naranja.
`[+]` al lado del nombre = hay cambios sin guardar.

---

# Ayuda

| Comando | Qué hace |
|---|---|
| `:help tema` | Ayuda de vim sobre cualquier cosa (`:help ciw`, `:help netrw`) |
| `:verbose set opción?` | Ver qué archivo cambió una opción (`:verbose set softtabstop?`) |
| `:echo $MYVIMRC` | Ver qué vimrc se cargó |
| `vimtutor` | (en la terminal) tutorial interactivo de 30 minutos |
