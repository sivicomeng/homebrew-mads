# MADS V5 CLI — Homebrew tap & Scoop bucket

Paquetes de instalación de la herramienta de línea de comandos MADS V5.
Requiere un JDK 21 o superior (desde la 6.0; la 5.1 funcionaba con Java 8).

> **¿Ya tienes `mads` instalado con `git clone`?** Quítalo antes, o seguirá
> ejecutándose en lugar del nuevo: en macOS/Linux `sudo rm /usr/local/bin/mads`
> (o quita su `bin` del `PATH`); en Windows quita `...\git\madsv5\bin` de la
> variable `Path`. Después borra la carpeta clonada.

## macOS / Linux (Homebrew)

```bash
brew tap sivicomeng/mads
brew trust --formula sivicomeng/mads/mads   # Homebrew solo carga fórmulas de taps de terceros de confianza
brew install mads
mads --version
```

Actualizar: `brew upgrade mads`

## Windows (Scoop)

```powershell
# Solo si no tienes Scoop (desde una PowerShell normal, no como administrador):
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
irm get.scoop.sh | iex

scoop install git                           # Scoop necesita Git para añadir buckets
scoop bucket add java                       # solo si no tienes un JDK 21 o superior
scoop install java/temurin-lts-jdk          # solo si no tienes un JDK 21 o superior
scoop bucket add mads https://github.com/sivicomeng/homebrew-mads
scoop install mads/mads
mads --version
```

Actualizar: `scoop update mads`

## Versión 5.1

El CLI 6.0 también genera y publica módulos 4.6 y 5.1 (igual que el 5.1), pero
necesita Java 21 en el equipo de desarrollo. Si no puedes usarlo, la 5.1 sigue
disponible (`5.1.0-b20261019`). Instala el `mads` de una sola versión a la vez:

| | Instalar la 5.1 | Volver a la 6.0 |
|---|---|---|
| Homebrew | `brew uninstall mads`<br>`brew trust --formula sivicomeng/mads/mads51`<br>`brew install sivicomeng/mads/mads51` | `brew uninstall mads51`<br>`brew install mads` |
| Scoop | `scoop uninstall mads`<br>`scoop install mads/mads@5.1.0-b20261019`<br>`scoop hold mads` | `scoop unhold mads`<br>`scoop update mads` |
| Zip | [release v5.1.0-b20261019](https://github.com/sivicomeng/homebrew-mads/releases/tag/v5.1.0-b20261019) | |

El CLI 5.1 avisa de que hay una versión nueva; `MADS_NO_UPDATE_CHECK=1` lo oculta.
No ejecutes `mads --update` con la 5.1.

## Publicar una versión nueva

Se hace desde el repo privado `madsv5-platform` con `mads-tool/scripts/deploy.sh`,
que compila la herramienta, la sube a `madsv5/mads-cli` y llama a
`scripts/release.sh --publish` de este repo. Ese script genera el zip desde git,
actualiza la fórmula y el manifiesto, y crea la release con el zip, `version.txt`
(que `mads` consulta para avisar de versiones nuevas) y las notas del CHANGELOG.
