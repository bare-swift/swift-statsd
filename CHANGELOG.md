# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [1.0.2] - 2026-12-25

### Fixed

- Executables that use the package now link on Linux: the target links `libm`, which `Double.rounded()` needs and nothing else provides without Foundation. Found by the ecosystem link check ([RFC-0058](https://github.com/bare-swift/bare-swift/blob/main/rfcs/0058-ci-integrity.md)).

## [1.0.1] - 2026-12-20

### Changed

- Depends on swift-bytes 1.0 (was 0.x), so the package can share a build with the rest of the ecosystem (RFC-0054). In SwiftPM, `from: "0.1.0"` stops below 1.0.0. The 1.0 APIs match the last 0.x, so nothing else changes.

## [1.0.0] - 2026-12-19

First stable release under the bare-swift stability policy (docs/stability.md). The public API is unchanged from 0.1.0.

### Changed
- `StatsDError` is documented as non-frozen: later minor releases may add cases, so `switch` statements over it should include a `default:` case.
- CI now checks API stability against the latest tag on every pull request.
- Minimum toolchain raised to Swift 6.4 (`swift-tools-version: 6.4`), per [RFC-0044](https://github.com/bare-swift/bare-swift/blob/main/rfcs/0044-swift-6.4-toolchain-floor.md). CI now builds and tests on Swift 6.4 on macOS and Linux. No source or API changes.

## [0.1.0] - 2026-05-07

### Added
- `StatsDPacket` value type — Sendable, Foundation-free StatsD wire-format encoder. Builder pattern with `consuming finish() -> Bytes`.
- Both dialects: `StatsD.Dialect.etsy` (universal types, no tags) and `.dogStatsD` (default; adds tags, histogram, distribution).
- Universal metric types: `counter(_:value:sampleRate:tags:)` (Int64), `gauge(_:value:sampleRate:tags:)` (Double, set semantics), `gaugeDelta(_:delta:sampleRate:tags:)` (signed adjust), `timer(_:milliseconds:sampleRate:tags:)` (Double), `set(_:member:sampleRate:tags:)` (String).
- DogStatsD-only types: `histogram(_:value:sampleRate:tags:)` (`h`), `distribution(_:value:sampleRate:tags:)` (`d`).
- Sample rate (`|@<rate>`) optional per-metric, validated to `(0, 1]`.
- Tags (`|#k:v,k:v`) optional per-metric (DogStatsD only), sorted by key for deterministic output.
- Multi-metric packets joined by `\n` (no trailing newline) for batched UDP send.
- `StatsDError` typed error enum (`invalidMetricName`, `invalidTagKey`, `invalidTagValue`, `invalidSampleRate`, `tagsNotSupportedInEtsyDialect`, `histogramNotSupportedInEtsyDialect`, `distributionNotSupportedInEtsyDialect`).
- DocC documentation, full README example, NOTICE crediting Etsy StatsD and Datadog DogStatsD docs.

### Dependencies
- `swift-bytes 0.1.0` (https://github.com/bare-swift/swift-bytes) — for the `Bytes` output type. First inter-package dependency in the bare-swift ecosystem.

### Limitations (out of scope for v0.1)
- Service checks (`_sc|...`). Defer to v0.2.
- Events (`_e{...}:...`). Defer to v0.2.
- UDP transport. Caller wires `sendto()` / NIO / etc.
- Aggregation, batching, sampling decisions, MTU enforcement.
