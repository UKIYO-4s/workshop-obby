# Devlog: initial obby implementation

- Date: 2026-04-13
- Project: workshop-obby
- Project Key: workshop-obby
- Kind: implementation
- Session Goal: workshop 用の最小 playable な obby を作り、5足場・落下リセット・ゴール・回転報酬まで入れる
- Status: completed

## Goal

- 5つの足場で構成されたミニアスレチックを作る
- 落下したらスタート地点へ戻る処理を入れる
- ゴールで報酬オブジェクトが回転する演出を入れる
- workshop のスターターとして説明しやすい構造にする

## Scope

- 今回触る対象
  - `default.project.json`
  - `src/server/init.server.luau`
  - `src/shared/ObbyConfig.luau`
  - workshop 用ドキュメント
- 今回触らない対象
  - タイマー
  - スコア
  - チェックポイント
  - 複数プレイヤー競争

## Work Files

- File: `src/shared/ObbyConfig.luau`
  Why: 足場位置、ゴール位置、落下判定、報酬位置を一箇所で管理するため

- File: `src/server/init.server.luau`
  Why: ワールド生成、落下リセット、ゴール判定、報酬アニメーションをまとめるため

- File: `WORKSHOP_SPEC.md`
  Why: workshop 題材として何を作るか明文化するため

## Context

- 新規題材として `workshop-obby` を単独 repo 的に扱えるよう整備する必要があった
- 受講者向けに、短時間で完成実感を得られる題材が必要だった
- Roblox 初回題材として、見た目よりも「遊べること」を優先した

## Implementation Plan

1. `workshop-obby` の最小プロジェクト構成と仕様書を作る
2. 5足場、落下リセット、ゴール、回転報酬を実装する
3. ビルドして Studio で確認できる状態にする

## Changes

- File: `default.project.json`
  Reason: 新規 Rojo project として `workshop-obby` を追加するため
  Summary: DataModel, ReplicatedStorage, ServerScriptService, StarterPlayer, Lighting の最小構成を作成

- File: `src/shared/ObbyConfig.luau`
  Reason: 足場・ゴール・リセット位置を共通設定に切り出すため
  Summary: 足場5つ、ゴール、星、落下判定閾値、リセット高度を定義

- File: `src/server/init.server.luau`
  Reason: ワールド生成と最小 gameplay を server 側で完結させるため
  Summary: スタート地点、足場、ゴール、報酬オブジェクト、落下時リスポーン、ゴール判定、回転アニメーションを実装

- File: `WORKSHOP_SPEC.md`
  Reason: workshop 題材としての仕様を明文化するため
  Summary: 5足場、落下リセット、報酬演出、成功条件、対象外スコープを記載

## Verification

- Command: `./bin/roblox-harness build workshop-obby`
  Result: `dist/workshop-obby.rbxlx` の生成に成功

- Command: `bin/roblox-harness list`
  Result: `workshop-obby` がハーネスから認識されることを確認

- Command: `open -a /Applications/RobloxStudio.app dist/workshop-obby.rbxlx`
  Result: Studio で初期 playable 版を確認できた

## Blockers / Stuck Points

- Issue: 最初の案では高低差を使ったレイアウトにしていた
  Cause: 「アスレチックらしさ」を優先したが、初回題材としては難度が高かった
  Resolution: 後続の FB で同一高度レイアウトへ修正する方針に切り替えた

## Decisions

- Decision: 題材は単独 repo として扱える `workshop-obby` にした
  Why: 受講者が迷わず clone / build / play できる構成にしたかったため

- Decision: server 1ファイルに gameplay をまとめ、shared に設定だけ切り出した
  Why: 初回 workshop の説明コストを抑えたかったため

## Follow-up

- Next action: 実際の playtest フィードバックを受けて足場距離・高さ・見た目を詰める
  Owner: implementation / review

- Next action: workshop 向け README と手順書を追加する
  Owner: implementation

## Workshop Notes

- Before / After: 0 から workshop 題材を起こす段階から、ビルドして Studio で確認できる playable 版まで到達した
- Teaching point: 初回 workshop 題材は「世界観」より「すぐ遊べること」を優先すると成功体験が出やすい
- Pitfall: 最初から高低差や複雑な導線を入れると、初学者向け題材としては崩れやすい
- Reusable pattern: `shared に配置定義 / server に最小 gameplay / spec で成功条件を固定` は他の Roblox 題材にも流用しやすい
