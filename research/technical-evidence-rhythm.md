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


## C追加：3曲分のCC0生成コード確保（固定版）
{
  "repository": "uncle-sheepsky/hyak-cc0-bgm",
  "commit": "0ec68c92558fe2cb3007d74b932ca0947bde3cb1",
  "license": "CC0 1.0",
  "licensed_source_files": [
    "research/source-examples/hyak-bgm/hyak_synth.py",
    "research/source-examples/hyak-bgm/build_track_ep1_fullver.py",
    "research/source-examples/hyak-bgm/build_track_ep4_fullver.py",
    "research/source-examples/hyak-bgm/build_track_ep5_fullver.py"
  ],
  "bpm": {
    "ep1": 180,
    "ep4": 200,
    "ep5": 210
  },
  "newly_saved": [
    {
      "path": "research/source-examples/hyak-bgm/build_track_ep4_fullver.py",
      "sha": "5860e87f5c1244f1814831c4437a31e98148c22f",
      "source_sha": "5860e87f5c1244f1814831c4437a31e98148c22f",
      "commit": "12db1c90c60b0383f0231da7504149f0b1aaa3b9",
      "verified": true,
      "license": "CC0",
      "executed_python": false
    },
    {
      "path": "research/source-examples/hyak-bgm/build_track_ep5_fullver.py",
      "sha": "2861a279249a3bb125eba06510a46f7d2362882c",
      "source_sha": "2861a279249a3bb125eba06510a46f7d2362882c",
      "commit": "e7d52c0b97901addeee0ebb35e33717530209184",
      "verified": true,
      "license": "CC0",
      "executed_python": false
    }
  ],
  "distinction": "3曲の合法な生成ソースの実取得。WAV/MP3自体は未取得、生成/拍解析のPython実行も未実施。3曲利用可能のPASSではない。",
  "dependencies": "Python NumPy SciPy",
  "next": "実コード実行でWAV生成・SHA・実BPM/拍検査、形式/容量/楽曲再配布可否と実ゲーム適合検証。15譜面とSEも未取得。"
}


## C: independently pinned additional upstream test fixture
{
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
  "commit": "bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268",
  "upstream_src": "packages/core/tests/lift-notes.test.ts",
  "sha": "1df597abbee807114f6b18eab92f4e533542318b",
  "license": "MIT",
  "license_sha": "ad2e4e0dd70d0134fa2692be492f7edc16a476d8",
  "repo_path": "research/source-examples/stepfever/lift-notes.test.ts",
  "saved": {
    "sha": "1df597abbee807114f6b18eab92f4e533542318b",
    "commit": "61fa407c7b0d436a899baa28aff5fbe55a7cc636",
    "verified": true
  },
  "static_check": {
    "tree_matches_source": true,
    "functions": "describe/it",
    "license_verified": true
  },
  "runtime_test": "NOT_EXECUTED",
  "not_production_threshold": true
}
\n\n## C: externally pinned additional source\n{
  "upstream": "https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/packages/core/tests/conductor.test.ts",
  "repo": "religa/stepfever",
  "commit": "bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268",
  "license": "MIT",
  "license_sha": "ad2e4e0dd70d0134fa2692be492f7edc16a476d8",
  "source_sha": "f9262f0f6f3f52bdabdebdf7a3b563edca1ba68a",
  "path": "research/source-examples/stepfever/conductor.test.ts",
  "blob_sha": "f9262f0f6f3f52bdabdebdf7a3b563edca1ba68a",
  "static_checks": {
    "tree_sha": true,
    "test_declaration": true,
    "license": true
  },
  "runtime_test": "NOT_EXECUTED",
  "verified_saved": true,
  "missing": "Independently execute tests and collect 3 playable licensed audio tracks, 15 charts and hold expected outputs."
}\n

## C parser fuzz test 2026-12-16
- Upstream: https://github.com/religa/stepfever/blob/bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268/packages/core/tests/parser.fuzz.test.ts
- Fixed commit: `bfc323222aae35bbc9a35c7ec2ab7ccf3d0a9268`; MIT LICENSE blob `ad2e4e0dd70d0134fa2692be492f7edc16a476d8`.
- Actual source blob `af02819bbc68e2b8d2b0980a61a58f237d970279`, dst `research/source-examples/stepfever/parser.fuzz.test.ts`, 5115 chars. Source content and GitHub blob reread exact match. Static `describe` marker and file nonempty PASS. Upstream vitest execution 0; generated fuzz and invalid charts not tested; 3 songs×5 playable charts absent. This is a supplemental test source, not full chart acquisition.
