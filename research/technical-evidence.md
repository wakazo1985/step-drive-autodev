# A phase01 evidence

## 実取得と局所検査 2026-12-16T00:59:56.551Z
{
  "role": "A",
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
    "repo": "pixiv/three-vrm",
    "commit": "52e006029a3180f004a3fcbcdbfe2cb8ee193d89",
    "source": "packages/three-vrm-core/src/humanoid/VRMHumanoid.ts",
    "dst": "research/source-examples/three-vrm/VRMHumanoid.ts",
    "sha": "8d6e4c1ac64442dee26f77494050c6487e84d3f1",
    "license": "research/source-examples/licenses/pixiv--three-vrm-52e006029a31.txt",
    "license_sha": "ed87d5f2705cf27f2bba838cfb7aebaba004ba49",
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
  "operations": 13,
  "static_pass": 3,
  "runtime_executed": false,
  "stage_pass": false,
  "missing": "Physical VRM, motion, AI weights, licensed 3 songs/15 charts, independent ground truth and browser tests remain unverified until actual evidence.",
  "next": "Recheck GAME_REQUIREMENTS missing capability, discover different license-compatible source/model/data; use separate direct retrieval and tests."
}
