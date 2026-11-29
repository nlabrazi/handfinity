# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v0.4.4] - 2026-11-24

### Changed

- Update vue and electron dependencies
- Update renovate configuration with npm registry

## [v0.4.3] - 2026-11-19

### Changed

- Set coverage thresholds for all vitest configs
- Update vitest config and remove direct vitest dependencies

## [v0.4.2] - 2026-11-18

### Changed

- Add test coverage configuration and update dependencies

## [v0.4.1] - 2026-11-15

### Changed

- Replace typescript transpile with oxc transform in preload tests
- Remove renovate pr notification stage
- Configure npm registry and update CI pipeline

## [v0.4.0] - 2026-11-13

### Added

- Separate on-top HUD capsule at screen top and fix keyboard dragging
- Add draggable overlay keyboard and on-top HUD status with fist grab progress bar
- Add transparent focusless overlay window for virtual keyboard and HUD feedback
- Add Windows System Tray with background minimization and live status
- Support offline local MediaPipe assets with automatic remote CDN fallback
- Improve click accuracy with early chord onset freeze and One Euro Filter smoothing
- Make virtual keyboard a floating pop-up toggled by bimanual gesture
- Add bimanual palms together-apart gesture to toggle virtual keyboard
- Integrate active zone projection to reach screen corners effortlessly
- Add fist-grab progress gauge, joystick scroll status, and updated gesture docs
- Implement palm-anchored fist grab, finger-chord clicks, and joystick scroll
- Add virtual keyboard and gesture action feedback
- Support mouse clicks, drag, scroll, and keyboard input in Windows driver
- Add primary click, drag, right-click, and scroll commands
- Add One Euro Filter and active zone projection
- Prefer GPU delegate with CPU fallback in HandLandmarker
- Improve hand pointer selection and tracking logic
- Implement main hand selection and prevent automatic reassignment
- Implement palm hold gesture for pause and resume functionality
- Add desktop application with Electron and update documentation
- Add interactions package with hand pointers and target detection
- Add hand pose tracking with pinch, pointing, open palm and unknown states

### Changed

- Add renovate configuration file
- Update docker configuration and remove screenshot
- Document draggable overlay keyboard and on-top HUD status
- Document system tray and transparent focusless overlay features
- Document active zone mapping and bimanual keyboard pop-up gesture
- Replace commit-log documentation with concise architecture and roadmap
- Update documentation for background tracking and timer scheduling
- Update documentation for shared packages and gesture engine
- Update documentation for playground interactions and shared packages
- Update documentation for playground navigation and shared packages
- Decouple desktop renderer from playground app
- Organize imports flagged by biome check

### Fixed

- Enable universal dragging across entire keyboard surface and use setBounds for window positioning
- Enable dragging across any keyboard area, improve fist detection robustness, and keep overlay above Start Menu
- Render virtual keyboard exclusively in Windows overlay with high transparency and strict topmost z-order

## [v0.3.0] - 2026-10-23

### Added

- Set up GSAP and shared motion preferences
- Add gesture navigation sandbox

### Changed

- Update documentation for tracking sessions and camera management
- Document hand identity tracking feature and playground updates
- Update documentation for shared hand observation model
- Migrate ambience and page transitions to GSAP
- Separate drawing, session and UI responsibilities
- Update docker build to use hub app and add missing package.json copy

## [v0.2.0] - 2026-10-21

### Added

- Clarify gesture and tracking feedback
- Add stroke-based undo and redo
- Add brush color and width controls
- Stabilize drawing and stroke endings
- Add vision package integration for hand tracking and drawing
- Add pinch gesture detection functionality
- Add hand tracking functionality with canvas rendering
- Add camera utilities and playground integration

### Changed

- Add initial project documentation and assets

## [v0.1.0] - 2026-10-19

### Changed

- Add Jenkinsfile and update docker build configuration
- Setup docker infrastructure and initial project structure
- Remove node_modules and package-lock.json
- Initialize Handfinity monorepo
