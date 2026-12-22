# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.12.0+1] - 2026-12-21

### Fixed
- Updated the native `actions-sdk-ios` dependency from `2.2.0` to `2.4.0` in `Package.swift` and the podspec, fixing a crash that sometimes happened when scheduled and additional actions loaded at the same time.

### Changed
- `actions-sdk-ios` `2.4.0` removed `Action.launchableStatus`, so the status now comes from `completedAt` and `isLaunchable`: `completed:<timestamp>`, `launchable` or `not_launchable`. iOS no longer sends `before:` or `after:` statuses.
- Removed the ActionsKit call queue added in `0.11.2+1`, so calls can run in parallel again.

## [0.11.2+1] - 2026-11-27

### Fixed
- Queue ActionsKit calls so refreshing and opening actions run one at a time.
- Return a success result to Flutter after ActionsKit opens an action.

## [0.11.1+1] - 2026-07-16

### Fixed
- Pinned the native `actions-sdk-ios` dependency to exactly `2.2.0` in `Package.swift` (previously `from: "2.2.0"`), preventing unintended upgrades to newer minor versions such as `2.3.0`.

### Changed
- Bumped package and podspec version to `0.11.1`.

## [0.11.0+1] - 2026-07-14

### Added
- Swift Package Manager (SPM) support via a `Package.swift` manifest, so the iOS implementation can be consumed through SwiftPM alongside CocoaPods. Sources now live under the Swift Package layout shared by both.

### Changed
- Bumped package and podspec version to `0.11.0`.
- Updated platform interface dependency constraint to `^0.11.0`.

## [0.10.3+1] - 2026-07-14

### Added
- Added support for logging out and clearing the iOS SDK session.

## [0.10.2+1] - 2026-07-06

### Changed
- Bumped package and podspec version to `0.10.2`.
- Updated platform interface dependency constraint to `^0.10.2`.

## [0.10.1+1] - 2026-06-29

### Fixed
- Fixed an iOS-specific bug by explicitly setting the production environment.

### Changed
- Bumped package and podspec version to `0.10.1`.
- Updated platform interface dependency constraint to `^0.10.1`.

## [0.10.0+1] - 2026-05-12

### Changed
- Bumped package and podspec version to `0.10.0`.
- Updated platform interface dependency constraint to `^0.10.0`.

## [0.9.0+1] - 2026-03-23

### Added
- Added caching layer, improving the speed of `launchAction` by keeping action objects in memory.

### Changed
- Bumped native Luscii iOS SDK from 2.0.0 to 2.1.0.

## [0.8.1+1] - 2026-01-23

### Fixed
- Fixed bug where `isPlanned`, `isSelfCare` and `isExtra` were null.
- Renamed `getSelfcareActions` to `getSelfCareActions`.

## [0.8.0+2] - 2026-01-21

### Fixed
- Updated iOS Podspec version to match package version.

## [0.8.0+1] - 2026-01-21

### Added
- Added support for configuring SDK environments (Production, Acceptance, Test) via `initialize` method.

## [0.7.0+1] - 2026-01-20

### Added
- Added getSelfcareActions call for iOS and Android

## [0.6.0+1] - 2025-11-24

### Changed
- Updated dependencies to latest versions

## [0.5.0+1] - 2025-10-20

### Changed
- Initial release preparation
- iOS implementation of luscii_patient_actions_sdk plugin
- Requires iOS 15.5+

[unreleased]: https://github.com/Luscii/luscii_patient_actions_sdk/compare/v0.7.0+1...HEAD
[0.7.0+1]: https://github.com/Luscii/luscii_patient_actions_sdk/compare/v0.6.0+1...v0.7.0+1
[0.6.0+1]: https://github.com/Luscii/luscii_patient_actions_sdk/compare/v0.5.0+1...v0.6.0+1
[0.5.0+1]: https://github.com/Luscii/luscii_patient_actions_sdk/releases/tag/v0.5.0+1
