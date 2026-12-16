# C phase01 evidence

## 実取得と局所検査 2026-12-16T01:00:43.584Z
{
  "role": "C",
  "roots": [
    {
      "path": "ROADMAP.md",
      "sha": "9ed58df06c531c5ab382bed6e9f5977aca71c9bb"
    },
    {
      "path": "GAME_REQUIREMENTS.md",
      "sha": "c72bf6475fd8db5e23f8f386c0bb5fcab0822114"
    }
  ],
  "acquisition": {
    "repo": "religa/stepfever",
    "commit": "bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268",
    "source": "packages/web/src/engine/InputManager.ts",
    "dst": "research/source-examples/stepfever/bfc32322-InputManager.ts",
    "sha": "04b207f126fb8d525883bbcde63540685120d803",
    "license": "research/source-examples/licenses/religa--stepfever-bfc323222aae.txt",
    "license_sha": null,
    "tests": [
      {
        "kind": "static",
        "name": "file nonempty",
        "pass": true
      },
      {
        "kind": "static",
        "name": "named symbol",
        "pass": true
      },
      {
        "kind": "static",
        "name": "license notice",
        "pass": true
      }
    ],
    "real_runtime": false,
    "permission": "MIT",
    "verified": true,
    "discoveryQuery": "handleRelease"
  },
  "operations": 13,
  "static_pass": 3,
  "runtime_executed": false,
  "stage_pass": false,
  "missing": "Physical VRM, motion, AI weights, licensed 3 songs/15 charts, independent ground truth and browser tests remain unverified until actual evidence.",
  "next": "Recheck GAME_REQUIREMENTS missing capability, discover different license-compatible source/model/data; use separate direct retrieval and tests."
}

## 実取得と局所検査 2026-12-16T01:02:34.991Z
{
  "role": "C",
  "roots": [
    {
      "path": "ROADMAP.md",
      "sha": "9ed58df06c531c5ab382bed6e9f5977aca71c9bb"
    },
    {
      "path": "GAME_REQUIREMENTS.md",
      "sha": "c72bf6475fd8db5e23f8f386c0bb5fcab0822114"
    }
  ],
  "acquisition": {
    "repo": "religa/stepfever",
    "commit": "bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268",
    "source": "packages/core/src/judgment/engine.ts",
    "dst": "research/source-examples/stepfever/judgment-engine.ts",
    "sha": "99c2830eb34a2bf10b7f3613c155074f9e408846",
    "license": "research/source-examples/licenses/religa--stepfever-bfc323222aae.txt",
    "license_sha": "ad2e4e0dd70d0134fa2692be492f7edc16a476d8",
    "tests": [
      {
        "kind": "static",
        "name": "file nonempty",
        "pass": true
      },
      {
        "kind": "static",
        "name": "named symbol",
        "pass": true
      },
      {
        "kind": "static",
        "name": "license notice",
        "pass": true
      }
    ],
    "real_runtime": false,
    "permission": "MIT",
    "verified": true
  },
  "operations": 11,
  "static_pass": 3,
  "runtime_executed": false,
  "stage_pass": false,
  "missing": "Physical VRM, motion, AI weights, licensed 3 songs/15 charts, independent ground truth and browser tests remain unverified until actual evidence.",
  "next": "Recheck GAME_REQUIREMENTS missing capability, discover different license-compatible source/model/data; use separate direct retrieval and tests."
}
