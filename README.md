# workshop-obby

Roblox Studio で作る、5つの足場を渡ってゴールを目指すシンプルなワークショップ用アスレチックです。  
短時間で「自分にも作れた」という成功体験を作ることを目的にしています。

## この repo でできること

- 5つの足場を持つミニアスレチックを作る
- 落下判定とリスポーンを学ぶ
- ゴール判定とクリア演出を学ぶ
- MCP を使った修正・確認・記録の流れを体験する

## 必要環境

- Roblox Studio
- Rojo
- jq
- この repo を開けるローカル環境

## よく使うコマンド

```bash
bin/roblox-harness list
bin/roblox-harness build workshop-obby
bin/roblox-harness devlog new workshop-obby "initial obby implementation"
bin/roblox-harness devlog feedback workshop-obby "playtest feedback pass"
bin/roblox-harness devlog result workshop-obby "workshop starter milestone"
bin/roblox-harness devlog index workshop-obby
```

## ファイル構成

- `default.project.json`: Rojo の project 定義
- `src/shared/ObbyConfig.luau`: 足場やゴール位置などの共通設定
- `src/server/init.server.luau`: ワールド生成、落下リセット、ゴール判定、星アニメーション
- `WORKSHOP_SPEC.md`: ワークショップの仕様
- `WORKSHOP_STEPS.md`: 受講者向け手順
- `WORKSHOP_GUARDRAILS.md`: 崩れやすい点と固定条件
- `WORKSHOP_CHECKLIST.md`: 完成判定
- `TROUBLESHOOTING.md`: つまずいた時の確認ポイント

## Workshop の進め方

1. `WORKSHOP_SPEC.md` で何を作るか確認する
2. `WORKSHOP_STEPS.md` に沿って作業する
3. 迷ったら `WORKSHOP_GUARDRAILS.md` を見る
4. 完成したら `WORKSHOP_CHECKLIST.md` で確認する
5. `devlog` を残す

## 補足

この repo は単独で workshop 題材として成立するように設計しています。  
将来的にはチェックポイント、タイマー、スコア、別テーマの見た目変更などへ発展できます。
