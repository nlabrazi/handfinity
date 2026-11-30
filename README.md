<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![LinkedIn][linkedin-shield]][linkedin-url]

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#description">Description</a></li>
        <li><a href="#privacy-and-webcam-processing">Privacy &amp; Webcam Processing</a></li>
        <li><a href="#gesture-engine-and-controls">Gesture Engine &amp; Controls</a></li>
        <li><a href="#planned-features">Planned Features</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#configuration">Configuration</a></li>
        <li><a href="#usage">Usage</a></li>
        <li><a href="#tests">Tests</a></li>
      </ul>
    </li>
    <li>
      <a href="#contributing">Contributing</a>
      <ul>
        <li><a href="#license">License</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
<a id="about-the-project"></a>
# 🖐️ About The Project — Handfinity

<p align="center">
  <a href="https://github.com/nlabrazi/handfinity">
    <img src="public/screenshot.png" alt="Handfinity Screenshot" width="100%" />
  </a>
</p>

<a id="description"></a>
### ℹ️ Description

**Handfinity** is a privacy-first, webcam-based gesture interface designed to progressively replace the **mouse and keyboard on PC** across everyday desktop applications. Organized as an **npm Workspaces** monorepo, it combines a shared computer-vision and gesture-recognition core with web diagnostic tools and a native Windows Electron desktop app.

- 🧭 **Three complementary applications (`apps/`)**:
  - **Hub (`apps/hub`)**: Product landing page with GSAP animations and embedded access to the diagnostic playground.
  - **Vision Playground (`apps/playground`)**: Web diagnostic lab for inspecting tracked hand identities, 3D poses, pointer stability, active-zone mapping, and simulated input commands.
  - **Handfinity Desktop (`apps/desktop`)**: Standalone **Electron 45** desktop application (Windows 11 x64) driving the real OS cursor and keyboard in the background, complete with a **Windows System Tray**, a separate **on-top HUD status capsule**, and a **draggable transparent focusless overlay virtual keyboard** (`focusable: false`, `WS_EX_NOACTIVATE`).
- 📦 **Two shared workspace packages (`packages/`)**:
  - **`@handfinity/vision`**: Local webcam capture, MediaPipe `HandLandmarker` (GPU with automatic CPU fallback), offline local WASM/model asset loading (`npm run setup:assets`) with CDN fallback, and tracking session lifecycle.
  - **`@handfinity/engine`**: Dual-hand identity tracking, 3D posture recognition, *One Euro Filter* adaptive smoothing, early chord-onset freeze for click precision, active-zone projection, gesture pause, and normalized input command generation.
- ⚙️ **Quality & automation**: Shared `@nlabrazi/config-biome` linting/formatting, `@nlabrazi/config-vitest` unit testing with per-workspace coverage thresholds, Jenkins CI (`nabster-ci` on Node 24), Docker dev/static builds, and Renovate (`dev-platform` base preset).

See [docs/architecture.md](docs/architecture.md) and [docs/roadmap.md](docs/roadmap.md) for deep technical details and milestones.

---

<a id="privacy-and-webcam-processing"></a>
### ⚖️ Privacy & Webcam Processing

1. **100% local processing**: Webcam capture and **MediaPipe Tasks Vision** run entirely on your machine inside the browser or Electron desktop app. No video frames or landmarks are ever transmitted to an external server.
2. **Offline-capable MediaPipe assets**: Run `npm run setup:assets` to bundle MediaPipe WASM binaries and the `hand_landmarker.task` model under `public/mediapipe/`, with automatic CDN fallback when local assets are absent.
3. **Explicit user control**: **Start camera** initiates capture; **Stop camera** immediately releases video tracks and disposes the detector. The Electron desktop app restricts media permissions strictly to its internal `handfinity://app/` origin.

---

<a id="gesture-engine-and-controls"></a>
### 🎮 Gesture Engine & Controls

The shared `@handfinity/vision` and `@handfinity/engine` core produces identical normalized input commands for both the web Playground simulator and the Windows Desktop input controller:

- 🖱️ **Dual-hand identity tracking (`createHandIdentityTracker`)**: Matches up to two hands across frames, handles brief occlusions (120 ms), and flags ambiguous crossings.
- 🎯 **Stabilized 3D postures (`createHandPoseTracker`)**: Recognizes pointing, finger chords, fist grab, pinch, and open palm with entry/exit hysteresis from 3D landmarks `{ x, y, z }`.
- 🧭 **Precision pointer & active zone (`createHandPointerTracker`, `createActiveZoneMapper`)**: Palm-anchored cursor control with *One Euro Filter* smoothing and configurable active-zone projection to all four screen corners.
- ⌨️ **Multimodal gesture vocabulary**:
  - **☝️ 1 finger (Index)**: Move cursor across the active zone.
  - **✌️ 2 fingers (Index + Middle)**: Left click (with early chord-onset cursor freeze).
  - **🤟 3 fingers (Index + Middle + Ring)**: Right click.
  - **✊ Closed fist (0.6 s hold with progress bar)**: Grab & drag using palm movement (also used to drag the overlay keyboard).
  - **🤏 Pinch + Up/Down**: Continuous joystick-style scrolling.
  - **🖐️ Open palm (1.5 s hold)**: Pause or resume command emission (`createGestureControl`).
  - **👐 Palms together then apart**: Toggle the floating focusless virtual keyboard overlay.
- 🛡️ **Emergency stop (`apps/desktop`)**: Click **Stop Windows pointer** or press **`Ctrl + Alt + Esc`** at any time to immediately release OS input control (`ReleaseAll`).

---

<a id="planned-features"></a>
## 🚀 Planned Features

Detailed roadmap and phase history are tracked in [docs/roadmap.md](docs/roadmap.md):

- [x] **Phase 0–2**: Unified `@handfinity/vision` + `@handfinity/engine` workspaces, Windows OS mouse/keyboard input layer, palm-anchored pointer with *One Euro Filter* and active-zone mapping
- [x] **Phase 3**: Multimodal gesture model (finger-chord clicks, fist grab & drag, pinch joystick scroll)
- [x] **Phase 4**: Bimanual-toggled transparent focusless virtual keyboard overlay (`WS_EX_NOACTIVATE`), draggable across its full surface, plus dedicated top-of-screen HUD status capsule
- [x] **Phase 5 (in progress)**: Offline local MediaPipe WASM/model bundling (`npm run setup:assets`) and Windows System Tray with background tracking
- [ ] Settings persistence across sessions
- [ ] Distributable Windows installer (`electron-builder`)

---

<a id="built-with"></a>
### 🏗️ Built With

* [![Vue.js][Vue.js]][Vue-url]
* [![Vite][Vite.io]][Vite-url]
* [![TypeScript][TypeScript.io]][TypeScript-url]
* [![Tailwind CSS][TailwindCSS.io]][TailwindCSS-url]
* [![Electron][Electron.io]][Electron-url]
* [![MediaPipe][MediaPipe.io]][MediaPipe-url]
* [![Vitest][Vitest.io]][Vitest-url]
* [![Biome][Biome.io]][Biome-url]
* [![Docker][Docker.io]][Docker-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
<a id="getting-started"></a>
# ✅ Getting Started

<a id="prerequisites"></a>
### 📋 Prerequisites

- **Node.js 24+** and **npm** (workspaces)
- A working webcam
- **Windows 11 x64** (native or launched from WSL2) for `apps/desktop` — see [apps/desktop/README.md](apps/desktop/README.md)
- Optional: **Docker & Docker Compose** for running the web Hub and Playground containers

<a id="installation"></a>
### 💻 Installation

```bash
# Clone the repository
git clone https://github.com/nlabrazi/handfinity.git
cd handfinity

# Install workspace dependencies
npm ci

# Optional: prepare local offline MediaPipe WASM binaries & hand_landmarker.task model
npm run setup:assets
```

<a id="configuration"></a>
### 🧩 Configuration

- **GitHub Packages registry**: Shared `@nlabrazi/*` packages are resolved through `.npmrc` (`@nlabrazi:registry=https://npm.pkg.github.com`).
- **Offline MediaPipe assets**: `npm run setup:assets` copies `@mediapipe/tasks-vision` WASM files into `public/mediapipe/wasm` and downloads `hand_landmarker.task` into `public/mediapipe/models`. If skipped, `@handfinity/vision` falls back automatically to the remote CDN.
- **Desktop guide**: Windows 11 / WSL2 execution details and overlay notes are documented in [apps/desktop/README.md](apps/desktop/README.md).

<a id="usage"></a>
### ▶️ Usage

```bash
# Launch the Hub and integrated Playground (http://localhost:3000)
npm run dev

# Launch the standalone Playground (http://localhost:3002)
npm run dev -w playground

# Build and launch the Windows Electron desktop app
npm run dev:desktop

# Build web apps (playground + hub) or desktop app
npm run build
npm run build:desktop
npm run start:desktop

# Or run web services via Docker Compose (ports 3000 & 3002)
docker compose up --build
```

<a id="tests"></a>
### 🧪 Tests

```bash
# Run Biome lint, formatting, and import checks
npm run check

# Run unit tests across all workspaces (Vitest)
npm test

# Run unit tests with per-workspace coverage thresholds
npm run test:coverage
```

Workspace coverage thresholds enforced in Vitest: `@handfinity/engine` (90% lines), `@handfinity/vision` (90% lines), `apps/playground` (80% lines), `apps/desktop` (75% lines), `apps/hub` (15% lines).

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
<a id="contributing"></a>
# 🙌 Contributing

Contributions are welcome! Whether it is fixing a bug, improving gesture accuracy, expanding test coverage, or refining documentation, every contribution helps.

To contribute:
1. 🍴 Fork the repository
2. 🔧 Create a feature branch (`git checkout -b feat/my-feature`)
3. 💬 Commit your changes (`git commit -m "feat: add my feature"`)
4. 🚀 Push your branch (`git push origin feat/my-feature`)
5. 📨 Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- LICENSE -->
<a id="license"></a>
### 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for full details.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
<a id="contact"></a>
### 📬 Contact

- 💼 [LinkedIn][linkedin-url]
- 🌐 [Portfolio](https://www.nabster.dev/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/nlabrazi/handfinity.svg?style=for-the-badge
[contributors-url]: https://github.com/nlabrazi/handfinity/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/nlabrazi/handfinity.svg?style=for-the-badge
[forks-url]: https://github.com/nlabrazi/handfinity/network/members
[stars-shield]: https://img.shields.io/github/stars/nlabrazi/handfinity.svg?style=for-the-badge
[stars-url]: https://github.com/nlabrazi/handfinity/stargazers
[issues-shield]: https://img.shields.io/github/issues/nlabrazi/handfinity.svg?style=for-the-badge
[issues-url]: https://github.com/nlabrazi/handfinity/issues
[license-shield]: https://img.shields.io/badge/license-MIT-green?style=for-the-badge
[license-url]: LICENSE
[linkedin-shield]: https://img.shields.io/badge/-LinkedIn-black.svg?style=for-the-badge&logo=linkedin&colorB=555
[linkedin-url]: https://www.linkedin.com/in/nabil-labrazi/
[Vue.js]: https://img.shields.io/badge/Vue_3-4FC08D?style=for-the-badge&logo=vuedotjs&logoColor=white
[Vue-url]: https://vuejs.org/
[Vite.io]: https://img.shields.io/badge/Vite-646CFF?style=for-the-badge&logo=vite&logoColor=white
[Vite-url]: https://vite.dev/
[TypeScript.io]: https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white
[TypeScript-url]: https://www.typescriptlang.org/
[TailwindCSS.io]: https://img.shields.io/badge/Tailwind_CSS_v4-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white
[TailwindCSS-url]: https://tailwindcss.com/
[Electron.io]: https://img.shields.io/badge/Electron-47848F?style=for-the-badge&logo=electron&logoColor=white
[Electron-url]: https://www.electronjs.org/
[MediaPipe.io]: https://img.shields.io/badge/MediaPipe-0097A7?style=for-the-badge&logo=google&logoColor=white
[MediaPipe-url]: https://ai.google.dev/edge/mediapipe/solutions/vision/hand_landmarker
[Vitest.io]: https://img.shields.io/badge/Vitest-6E9F18?style=for-the-badge&logo=vitest&logoColor=white
[Vitest-url]: https://vitest.dev/
[Biome.io]: https://img.shields.io/badge/Biome-60A5FA?style=for-the-badge&logo=biome&logoColor=white
[Biome-url]: https://biomejs.dev/
[Docker.io]: https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white
[Docker-url]: https://www.docker.com/
