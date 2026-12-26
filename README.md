# DCS Santa Claus AI by Yaja

DCS Worldのミッションに、9頭のトナカイが引くサンタのそりをAI機として配置できるModです。プレイヤーは搭乗できません。単体で動作し、ほかのModは不要です。

**確認済みのDCS: `2.9.34.31370`**

English instructions are [below](#english).

## 追加するファイル

| 位置（`Saved Games\DCS\`から） | 内容 |
|---|---|
| `Mods\aircraft\Santa Claus\` | 機体定義、外装モデル、灯火、塗装、メニュー画像、プレゼントを収めています。 |

追加するのはこのフォルダだけです。DCS本体、操作設定、スクリプトは変更しません。

## 導入

1. DCSを終了します。
2. `Mods\aircraft\`に`Santa Claus`フォルダがすでにある場合は、先に`Mods`の外へ移します。同じ機種IDを使うサンタのModとは同時に使えません。
3. ZIPを展開し、中の`Mods`フォルダを使っているプロファイル（通常は`Saved Games\DCS`）へコピーします。既存の`Mods`フォルダは消さないでください。
4. `Saved Games\DCS\Mods\aircraft\Santa Claus\entry.lua`があることを確認し、DCSを起動します。

更新するときは、古い`Santa Claus`フォルダを取り除いてから同じ手順で入れ直します。削除するときは、DCSを終了して`Santa Claus`フォルダだけを取り除きます。

## ミッションに配置する

1. Mission Editorで航空機を追加し、機種に`Santa Claus`を選びます。
2. `Skill`に`Excellent`などのAIレベルを選びます。`Player`と`Client`は使えません。
3. 空中から始める場合は、最初のウェイポイントを`Turning Point`にします。
4. 飛行先のウェイポイントを追加します。

- **空中給油**　ブーム式の給油機から受けられます。受油口はサンタの口元です。
- **プレゼント**　搭載画面で選べます。

## 既知の制限

- 航行中の空母の上では、停止中もトナカイが走り続けることがあります。
- AIによるプレゼントの投下は成功していません。
- マルチプレイでは確認していません。

## English

This Mod adds Santa's sleigh with nine reindeer to DCS World as an AI aircraft. It cannot be flown by a player. No other Mod is required. Tested with DCS `2.9.34.31370`.

**Install**

1. Close DCS.
2. If `Mods\aircraft\` already contains a `Santa Claus` folder, move it out of `Mods` first. This Mod cannot be used together with another Santa Mod that has the same aircraft ID.
3. Extract the ZIP and copy its `Mods` folder into your profile, usually `Saved Games\DCS`. Do not delete your existing `Mods` folder.
4. Check that `Saved Games\DCS\Mods\aircraft\Santa Claus\entry.lua` exists, then start DCS.

To update, remove the old `Santa Claus` folder and install again. To uninstall, close DCS and remove only that folder. Nothing outside it is changed.

**Use it in a mission**

Add an aircraft in the Mission Editor, choose the type `Santa Claus` and an AI skill such as `Excellent`. For an air start, set the first waypoint to `Turning Point`. The sleigh can refuel from boom tankers, and presents can be loaded in the payload page.

**Known limits**

- On a moving carrier the reindeer may keep running while the sleigh stands still.
- AI has not dropped presents successfully in our tests.
- Multiplayer has not been tested.
