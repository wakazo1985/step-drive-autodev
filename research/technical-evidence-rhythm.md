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
