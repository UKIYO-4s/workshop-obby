# Workshop Obby Troubleshooting

## 足場が地面に近すぎる / 地面からゴールできる

- `src/shared/ObbyConfig.luau` の `COURSE_Y` を確認する
- コース全体が baseplate より十分高いか確認する

## 足場間が広すぎて届かない

- `Platforms` の `position` を確認する
- 実際に Play して 4→5 や 5→Goal を確認する

## 落ちても戻らない

- `FALL_RESET_Y` を確認する
- `resetPlayer()` が呼ばれているか確認する

## リスポーン後にクリア状態が残る

- `resetPlayer()` 内で `WorkshopObbyCompleted` を `false` に戻しているか確認する

## ゴールしていないのにクリアになる

- ゴール判定が `GoalTrigger` になっているか確認する
- `GoalPlatform` ではなく `GoalTrigger.Touched` で判定しているか確認する

## 星が見えない / 回転しない

- `ObbyConfig.Star.position` を確認する
- `GoalStar` が Workspace に生成されているか確認する
- `RunService.Heartbeat` 内の `PivotTo` が動いているか確認する

## Studio で古い状態が見える

- 先に `bin/roblox-harness build workshop-obby` を実行する
- `dist/workshop-obby.rbxlx` を開いているか確認する
