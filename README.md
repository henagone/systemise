# customize

Dotfiles bureau i3wm : `i3`, `polybar`, `dunst`, `kitty`, `k9s` et plus.
Géré par [mise](https://mise.jdx.dev) via `mise bootstrap` et `mise dotfiles`.

## Contenu

```
configs/
├── autorandr/             # Profils de disposition des moniteurs
├── dunst/dunstrc          # Notifications
├── easyeffects/           # Preset RNNoise (réduction de bruit)
├── i3/config              # Gestionnaire de fenêtres
├── k9s/                   # TUI Kubernetes
├── kitty/kitty.conf       # Terminal
├── polybar/               # Barre de statut + scripts
├── rofi/config.rasi       # Launcher
├── screenlayout/          # Raccourcis xrandr
└── zsh/.zshrc             # Shell (oh-my-zsh + powerlevel10k)
cursors/Future-dark-cursors/   # Thème de curseur
wallpapers/                    # Fonds d'écran
mise.toml                      # Config mise (bootstrap + dotfiles)
```

---

## Prise en main rapide

### 1. Installer mise

```bash
curl https://mise.run | sh
```

### 2. Cloner et appliquer

```bash
git clone <url> ~/repos/perso/customize
cd ~/repos/perso/customize
mise bootstrap
```

`mise bootstrap` effectue dans l'ordre :
1. Installation des paquets apt (i3, polybar, dunst, kitty…)
2. Clone de oh-my-zsh et powerlevel10k
3. Déploiement des dotfiles (symlinks dans `~/.config/`, `~/.screenlayout/`…)
4. Installation des outils mise (k9s, lazygit, neovim, claude-code, bw)
5. Exécution de la tâche `bootstrap` : polices MesloLGS NF, Bitwarden, Teams, YubiOATH, EasyEffects

---

## Paquets installés

### Via apt

| Paquet | Rôle |
|---|---|
| `i3` | Gestionnaire de fenêtres |
| `polybar` | Barre de statut |
| `dunst` | Daemon de notifications |
| `picom` | Compositeur (transparence, ombres) |
| `feh` | Fond d'écran |
| `rofi` | Launcher |
| `flameshot` | Capture d'écran |
| `autorandr` | Profils moniteurs automatiques |
| `arandr` / `x11-xserver-utils` | GUI xrandr / xrandr |
| `kitty` | Terminal |
| `easyeffects` | Réduction de bruit RNNoise |
| `firefox` | Navigateur |
| `blueman` | Gestionnaire Bluetooth |
| `brightnessctl` | Contrôle luminosité |
| `fonts-font-awesome` | Icônes polybar |

### Via mise tools

| Outil | Rôle |
|---|---|
| `k9s` | TUI Kubernetes |
| `lazygit` | TUI Git |
| `neovim` | Éditeur |
| `claude-code` | Assistant IA CLI |
| `bw` (bitwarden-cli) | Gestionnaire de mots de passe CLI |

### Via tâche bootstrap (`.deb` / Snap)

| Paquet | Rôle |
|---|---|
| Bitwarden Desktop | Gestionnaire de mots de passe GUI |
| Teams for Linux | Client Microsoft Teams |
| YubiOATH Flutter | Authentificateur OATH YubiKey |
| MesloLGS NF | Polices Powerlevel10k |

---

## Dotfiles déployés

| Destination | Source |
|---|---|
| `~/.config/i3/config` | `configs/i3/config` |
| `~/.config/dunst/dunstrc` | `configs/dunst/dunstrc` |
| `~/.config/kitty/kitty.conf` | `configs/kitty/kitty.conf` |
| `~/.config/k9s/` | `configs/k9s/` |
| `~/.config/rofi/config.rasi` | `configs/rofi/config.rasi` |
| `~/.config/polybar/` | `configs/polybar/` |
| `~/.config/wallpaper/` | `wallpapers/` |
| `~/.config/autorandr/<profil>/` | `configs/autorandr/` |
| `~/.config/easyeffects/input/rnnoise.json` | `configs/easyeffects/rnnoise.json` |
| `~/.screenlayout/` | `configs/screenlayout/` |
| `~/.local/share/icons/Future-dark-cursors` | `cursors/Future-dark-cursors` |
| `~/.zshrc` | `configs/zsh/.zshrc` |
| `~/.xsessionrc` | (inline) |
| `~/.xprofile` | (inline) |
| `~/.local/share/xsessions/i3.desktop` | (inline) |

---

## Mise à jour des dotfiles

```bash
cd ~/repos/perso/customize
git pull
mise bootstrap --only dotfiles,tools
```

Ou pour tout mettre à jour (paquets inclus) :

```bash
mise bootstrap --update --upgrade
```

Le service systemd `customize-update.service` fait automatiquement un `git pull` + `mise bootstrap --only dotfiles,tools` à chaque démarrage de session graphique.

---

## Post-installation

### Shell (zsh + oh-my-zsh + powerlevel10k)

Le shell est changé automatiquement via `[bootstrap.user]`.
Si la commande échoue sous Ubuntu (zsh non dans `/etc/shells`) :

```bash
echo "/usr/bin/zsh" | sudo tee -a /etc/shells
chsh -s /usr/bin/zsh
```

Puis configurer le thème de prompt :

```bash
p10k configure
```

Cela génère `~/.p10k.zsh`, chargé automatiquement.

### Session i3 sous GDM3

GDM3 (Ubuntu par défaut) ne lit pas `~/.local/share/xsessions/`. Exécuter une fois :

```bash
sudo cp ~/.local/share/xsessions/i3.desktop /usr/share/xsessions/
```

### Interfaces réseau (polybar)

Adapter les noms d'interfaces dans `configs/polybar/config.ini` :

```ini
[module/wired-network]
interface = enx00e04c36046a   # ← vérifier avec : ip link

[module/wireless-network]
interface = wlp9s0            # ← vérifier avec : ip link
```

### Applications auto-démarrées (i3)

La config i3 lance automatiquement AWS VPN Client, YubiOATH et Bitwarden.
Commenter si non utilisé (`configs/i3/config`, lignes 55-57).
