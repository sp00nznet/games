# 🎮 Self-Hosted Retro Games

> **Play classic DOS games directly in your browser!** A curated collection of 33 containerized retro games using js-dos emulation, deployed with Docker or Proxmox LXC. You bring your own copy of each game: none is included, linked or downloaded.

[![Games](https://img.shields.io/badge/Games-33-brightgreen)]()
[![Docker](https://img.shields.io/badge/Docker-Ready-blue)]()
[![Proxmox](https://img.shields.io/badge/Proxmox-LXC-orange)]()
[![js-dos](https://img.shields.io/badge/Emulator-js--dos-purple)]()

---

## 📚 Table of Contents

- [Quick Start](#-quick-start)
- [Game Library](#-game-library)
  - [Educational](#-educational)
  - [Platformers](#-platformers)
  - [Racing](#-racing)
  - [Strategy & Tactical](#-strategy--tactical)
  - [First-Person Shooters](#-first-person-shooters)
  - [Fighting & Action](#-fighting--action)
  - [Puzzle & Simulation](#-puzzle--simulation)
- [Deployment](#-deployment)
- [Adding Games](#-adding-games)

---

## 🚀 Quick Start

```bash
# Clone the repository
git clone <repo-url>
cd games

# Pick a game and run it
cd jazz-jackrabbit
../pack-game.sh jazz-jackrabbit /path/to/your/copy   # a folder or a zip
docker-compose up -d

# Play at http://localhost:8082
```

---

## 🎯 Game Library

### 📖 Educational

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Operation Neptune](./operation-neptune/)**<br>The Learning Company | 1991 | Underwater math adventure - solve problems to navigate your submarine! | `8080` |
| **[Gizmos & Gadgets](./gizmos-gadgets/)**<br>The Learning Company | 1993 | Build vehicles by solving science puzzles about machines & magnets | `8081` |
| **[Treasure MathStorm!](./treasure-mathstorm/)**<br>The Learning Company | 1992 | Climb the mountain solving math puzzles to save the kingdom | `8093` |
| **[Midnight Rescue!](./midnight-rescue/)**<br>The Learning Company | 1989 | Reading adventure - save Shady Glen School from paint robots! | `8098` |
| **[Mario Teaches Typing](./mario-teaches-typing/)**<br>Interplay / Nintendo | 1992 | Learn typing with Mario, Luigi & Princess Toadstool | `8101` |
| **[Richard Scarry's Busytown](./busytown/)**<br>Novotrade | 1994 | Explore Busytown with Huckle Cat and friends | `8090` |
| **[Storybook Weaver](./storybook-weaver/)**<br>MECC | 1995 | Create your own illustrated storybooks | `8095` |

---

### 🏃 Platformers

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Jazz Jackrabbit](./jazz-jackrabbit-original/)**<br>Epic MegaGames | 1994 | PC's answer to Sonic! *PC Format Arcade Game of the Year* | `8094` |
| **[Jazz Jackrabbit: Holiday Hare](./jazz-jackrabbit/)**<br>Epic MegaGames | 1995 | Festive platforming on planet Candion | `8082` |
| **[Oddworld: Abe's Oddysee](./oddworld-abes-oddysee/)**<br>Oddworld Inhabitants | 1997 | Cinematic platformer masterpiece - escape RuptureFarms! | `8103` |

---

### 🏎️ Racing

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Carmageddon Max Pack](./carmageddon/)**<br>Stainless Games | 1998 | Vehicular mayhem! *PC Zone GOTY 1997* ⚠️ 18+ | `8084` |
| **[Destruction Derby 2](./destruction-derby-2/)**<br>Reflections Interactive | 1996 | Smash and crash your way to victory! | `8085` |
| **[Interstate '76](./interstate-76/)**<br>Activision | 1997 | 70s muscle cars with guns & funky soundtrack | `8089` |
| **[Whiplash](./whiplash/)**<br>Gremlin Interactive | 1995 | Futuristic racing with weapons | `8099` |
| **[P.O.D.: Planet of Death](./pod/)**<br>Ubisoft | 1997 | Race to escape a dying planet! Bundled with Pentium MMX | `8102` |
| **[Hover!](./hover/)**<br>Microsoft | 1995 | Classic Windows 95 hovercraft maze game | `8097` |
| **[Stunt Driver](./stunt-driver/)**<br>Spectrum HoloByte | 1990 | Early 3D stunt driving with loops and jumps | `8107` |

---

### 🎖️ Strategy & Tactical

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Jagged Alliance](./jagged-alliance/)**<br>Sir-tech | 1994 | Hire mercenaries, liberate Metavira - cult classic! | `8086` |
| **[Syndicate Plus](./syndicate-plus/)**<br>Bullfrog | 1994 | Cyberpunk tactical action + American Revolt expansion | `8087` |
| **[MechWarrior](./mechwarrior/)**<br>Dynamix / Activision | 1989 | Pilot BattleMechs in the 31st century | `8105` |
| **[M.A.X.](./max-mechanized-assault/)**<br>Interplay | 1996 | Mechanized Assault & Exploration - turn-based strategy | `8111` |

---

### 🔫 First-Person Shooters

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Redneck Rampage](./redneck-rampage/)**<br>Xatrix / Interplay | 1997 | Build Engine FPS - aliens meet Arkansas! ⚠️ 17+ | `8091` |
| **[Redneck Rampage Rides Again](./redneck-rampage-rides-again/)**<br>Xatrix / Interplay | 1998 | More redneck mayhem! ⚠️ 17+ | `8088` |
| **[NAM](./nam/)**<br>TNT Team / GT Interactive | 1998 | Build Engine Vietnam warfare | `8092` |
| **[Shadow Warrior](./shadow-warrior/)**<br>3D Realms | 1997 | Build Engine ninja action - "Lo Wang" cult classic | `8112` |
| **[Descent](./descent/)**<br>Parallax / Interplay | 1995 | 6DOF shooter - navigate mines and destroy robots | `8109` |
| **[Descent II](./descent-2/)**<br>Parallax / Interplay | 1996 | Enhanced 6DOF action with guide bot & thief bot | `8108` |

---

### 👊 Fighting & Action

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[One Must Fall 2097](./one-must-fall-2097/)**<br>Diversions / Epic | 1994 | Giant robot fighting tournament - now freeware! | `8096` |
| **[Weird Dreams](./weird-dreams/)**<br>Rainbird Software | 1989 | Surreal nightmare action - fight killer lawn mowers! | `8104` |

---

### 🧩 Puzzle & Simulation

| Game | Year | Description | Port |
|------|------|-------------|:----:|
| **[Epic Pinball](./epic-pinball/)**<br>Digital Extremes | 1993 | 3rd best-selling shareware ever! Funded Unreal Engine | `8083` |
| **[The Incredible Machine](./incredible-machine/)**<br>Sierra / Dynamix | 1993 | Rube Goldberg puzzle perfection | `8100` |
| **[Catz](./catz/)**<br>PF Magic | 1998 | Adopt and raise virtual kittens | `8106` |
| **[Virtual Pool](./virtual-pool/)**<br>Interplay / Celeris | 1995 | Realistic billiards simulation | `8110` |

---

## 📦 Deployment

### 🐳 Docker (Recommended)

Each game is fully containerized:

```bash
cd <game-directory>
../pack-game.sh <game-directory> /path/to/your/copy   # Pack your own copy
docker-compose up -d                                  # Start the container
```

`pack-game.sh` turns the folder (or zip) of your installed game into the
`.jsdos` bundle its page loads. If it can't tell which program starts the game,
it lists them: give one as the last argument. It needs `zip` and `unzip`.

### 📦 Proxmox LXC

One-liner installer for Proxmox hosts:

```bash
bash lxc/proxmox-install.sh
```

### 🎮 Run Multiple Games

```bash
# Start several games at once
for game in jazz-jackrabbit carmageddon mechwarrior; do
  (cd $game && docker-compose up -d)
done
```

---

## 🔢 Quick Port Reference

| Port | Game | Port | Game |
|:----:|------|:----:|------|
| `8080` | Operation Neptune | `8097` | Hover! |
| `8081` | Gizmos & Gadgets | `8098` | Midnight Rescue! |
| `8082` | Jazz: Holiday Hare | `8099` | Whiplash |
| `8083` | Epic Pinball | `8100` | Incredible Machine |
| `8084` | Carmageddon | `8101` | Mario Teaches Typing |
| `8085` | Destruction Derby 2 | `8102` | P.O.D. |
| `8086` | Jagged Alliance | `8103` | Oddworld |
| `8087` | Syndicate Plus | `8104` | Weird Dreams |
| `8088` | Redneck Rampage 2 | `8105` | MechWarrior |
| `8089` | Interstate '76 | `8106` | Catz |
| `8090` | Busytown | `8107` | Stunt Driver |
| `8091` | Redneck Rampage | `8108` | Descent II |
| `8092` | NAM | `8109` | Descent |
| `8093` | Treasure MathStorm | `8110` | Virtual Pool |
| `8094` | Jazz Jackrabbit | `8111` | M.A.X. |
| `8095` | Storybook Weaver | `8112` | Shadow Warrior |
| `8096` | One Must Fall 2097 | | |

---

## ➕ Adding New Games

1. **Create directory:**
   ```bash
   mkdir -p new-game/{game,lxc}
   ```

2. **Copy template** from any existing game

3. **Customize:**
   - `index.html` — Web interface & js-dos config
   - `pack-game.sh` — a row for the game: directory, bundle name, start program
   - `docker-compose.yml` — Unique port

4. **Bundle format:** ZIP containing game files + `.jsdos/dosbox.conf`

---

## 📜 License

Infrastructure code provided as-is under MIT license. Individual games retain their original copyrights. No game is included or linked here: bring your own copy.

---

<div align="center">

**Powered by [js-dos](https://js-dos.com)**

Made with ❤️ for retro gaming enthusiasts

</div>
